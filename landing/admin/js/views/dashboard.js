// The overview: accounts, payments, AI spend — the same figures the app's
// dashboard tab shows, read from the same documents.
import { db, collection, getDocs, query, where, orderBy, limit, documentId, getCountFromServer, Timestamp } from "../firebase.js";
import { t, fmtNumber, fmtMoney, fmtDate, fmtAgo } from "../i18n.js";
import { h, clear, spinner, button, busy, chips, bars, hbars, table, toast, toastError, avatar, modal } from "../ui.js";
import { pricing, tally, addTally, ZERO, costUsd, costIls, isOnline, premiumActive, platformLabel, modelName } from "../data.js";
import { call } from "../api.js";
import { platformPies, donut } from "./stores.js";
import { actionTallies, actionKey, categoryTallies } from "../aiActions.js";

const CLAUDE_UID = "claude";

// The cost table's sort: a heading click sorts by that column (numbers
// biggest first, the name A→Z), a second click reverses. The top 15 of
// that order are shown; "claude" is always the last row.
const COST_SORTS = {
  name: (r, profiles) => String((profiles[r.uid] || {}).fullName || r.uid).toLowerCase(),
  calls: (r) => r.total.calls,
  input: (r) => r.total.input,
  output: (r) => r.total.output + r.total.thoughts,
  cached: (r) => r.total.cached,
  cost: (r) => r.cost,
};
function sortCostRows(rows, sort, profiles) {
  const key = COST_SORTS[sort.key] || COST_SORTS.cost;
  const sign = sort.dir === "asc" ? 1 : -1;
  const cmp = (a, b) => {
    const x = key(a, profiles), y = key(b, profiles);
    const byKey = typeof x === "string" ? x.localeCompare(y) : x - y;
    return sign * byKey || b.cost - a.cost;
  };
  return [
    ...rows.filter((r) => r.uid !== CLAUDE_UID).sort(cmp).slice(0, 15),
    ...rows.filter((r) => r.uid === CLAUDE_UID),
  ];
}

const RANGES = [["today", "dash.range.today"], ["30", "dash.range.d30"], ["60", "dash.range.d60"], ["all", "dash.range.all"]];
const PAYMENT_TYPES = new Set(["INITIAL_PURCHASE", "RENEWAL", "NON_RENEWING_PURCHASE", "UNCANCELLATION", "PRODUCT_CHANGE"]);

// The OS rows of the "Users and Premium by OS" card: users/{uid}.platform.
function osOf(platform) {
  const p = String(platform || "").toLowerCase();
  return p === "ios" || p === "android" ? p : "other";
}

// The store a payment was charged by: Google, Apple, or a web checkout
// (Paddle / Stripe / PayPlus / RevenueCat Billing).
function storeOf(store) {
  const s = String(store || "").toUpperCase();
  if (s === "PLAY_STORE") return "google";
  if (s === "APP_STORE" || s === "MAC_APP_STORE") return "apple";
  return "web";
}

// A payment in shekels: ILS as is, USD at the pricing rate; any other
// currency is left out (null) rather than guessed.
function toIls(price, currency, usdToIls) {
  const c = String(currency || "").toUpperCase();
  if (c === "ILS") return price;
  if (c === "USD") return price * (usdToIls || 3.7);
  return null;
}

// A share with one decimal, or "—" when there is nothing to divide by.
function pct(part, whole) {
  return whole > 0 ? `${fmtNumber((part / whole) * 100, 1)}%` : "—";
}

function dayKey(d) {
  return d.toISOString().slice(0, 10);
}

function sinceDay(range, now) {
  if (range === "all") return null;
  const days = range === "today" ? 0 : Number(range) - 1;
  const d = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate() - days));
  return dayKey(d);
}

async function load(range) {
  const now = new Date();
  const since = sinceDay(range, now);
  const chartSince = since || dayKey(new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate() - 60)));
  const sinceTs = since ? Timestamp.fromDate(new Date(`${since}T00:00:00Z`)) : null;

  const events = sinceTs
    ? query(collection(db, "purchase_events"), where("eventAt", ">=", sinceTs), orderBy("eventAt", "desc"), limit(5000))
    : query(collection(db, "purchase_events"), orderBy("eventAt", "desc"), limit(2000));
  const daily = query(collection(db, "ai_daily"), where(documentId(), ">=", chartSince));

  const [users, ents, statuses, eventSnap, dailySnap, usageSnap, counts, prices] = await Promise.all([
    getDocs(query(collection(db, "users"), limit(5000))),
    getDocs(query(collection(db, "entitlements"), limit(5000))),
    getDocs(query(collection(db, "account_status"), limit(5000))),
    getDocs(events),
    getDocs(daily),
    range === "all" ? getDocs(query(collection(db, "ai_usage"), limit(5000))) : Promise.resolve(null),
    Promise.all(["shared_recipes", "forum_posts", "feedback", "seed_personas", "households"].map((c) => getCountFromServer(collection(db, c)).then((s) => s.data().count).catch(() => 0))),
    pricing(),
  ]);

  const entitlements = Object.fromEntries(ents.docs.map((d) => [d.id, d.data()]));
  const status = Object.fromEntries(statuses.docs.map((d) => [d.id, d.data()]));
  const profiles = {};
  let premium = 0, disabled = 0, online = 0, withPush = 0, newUsers = 0;
  const byPlatform = {}, byVersion = {}, signups = {};
  const byOs = { ios: { users: 0, premium: 0 }, android: { users: 0, premium: 0 }, other: { users: 0, premium: 0 } };
  const nowMs = now.getTime();
  for (const d of users.docs) {
    const p = d.data();
    profiles[d.id] = p;
    const os = byOs[osOf(p.platform)];
    os.users++;
    if (premiumActive(entitlements[d.id], nowMs)) { premium++; os.premium++; }
    if (status[d.id] && status[d.id].disabled === true) disabled++;
    if (isOnline(p, nowMs)) online++;
    if (p.pushToken) withPush++;
    const platform = platformLabel(p.platform);
    byPlatform[platform] = (byPlatform[platform] || 0) + 1;
    if (p.appVersion) byVersion[p.appVersion] = (byVersion[p.appVersion] || 0) + 1;
    const created = p.createdAt && p.createdAt.toDate ? p.createdAt.toDate() : null;
    if (created) {
      const day = dayKey(created);
      if (!since || day >= since) newUsers++;
      if (day >= chartSince) signups[day] = (signups[day] || 0) + 1;
    }
  }
  for (const uid of Object.keys(entitlements)) if (!profiles[uid] && premiumActive(entitlements[uid], nowMs)) premium++;

  const payments = {};
  const paymentRows = [];
  const revenue = { byStore: { google: 0, apple: 0, web: 0 }, byOs: { android: 0, ios: 0, web: 0, unknown: 0 } };
  let paymentsCount = 0, sandbox = 0;
  for (const d of eventSnap.docs) {
    const e = d.data();
    if (!PAYMENT_TYPES.has(e.type) || !(e.price > 0)) continue;
    if (String(e.environment || "").toUpperCase() === "SANDBOX") { sandbox++; continue; }
    paymentsCount++;
    const cur = String(e.currency || "").toUpperCase() || "?";
    payments[cur] = (payments[cur] || 0) + e.price;
    const ils = toIls(e.price, cur, prices.usdToIls);
    const rawOs = String((profiles[e.uid] || {}).platform || "").toLowerCase();
    paymentRows.push({ os: rawOs === "android" || rawOs === "ios" ? rawOs : rawOs ? "web" : "unknown", uid: e.uid, at: e.eventAt && e.eventAt.toDate ? e.eventAt.toDate() : null, type: e.type, store: storeOf(e.store), productId: e.planId || e.productId || "", price: e.price, currency: cur, ils });
    if (ils === null) continue;
    revenue.byStore[storeOf(e.store)] += ils;
    // Where the payer is today (users/{uid}.platform), like the Accounts page.
    const raw = String((profiles[e.uid] || {}).platform || "").toLowerCase();
    revenue.byOs[raw === "android" || raw === "ios" ? raw : raw ? "web" : "unknown"] += ils;
  }

  const days = dailySnap.docs.map((d) => ({ day: d.id, data: d.data() })).sort((a, b) => a.day.localeCompare(b.day));
  const inRange = days.filter((d) => !since || d.day >= since);
  let total = { ...ZERO };
  const byModel = {}, byAction = {}, byUser = {};
  for (const { data } of inRange) {
    total = addTally(total, tally(data));
    for (const [k, v] of Object.entries(data.models || {})) byModel[k] = addTally(byModel[k] || ZERO, tally(v));
    // Per day: its `actions` map, or (older days) its kinds mapped to actions.
    for (const [k, v] of Object.entries(actionTallies(data))) byAction[k] = addTally(byAction[k] || ZERO, tally(v));
    if (!usageSnap) for (const [uid, u] of Object.entries(data.users || {})) {
      byUser[uid] = byUser[uid] || {};
      for (const [k, v] of Object.entries(u.models || {})) byUser[uid][k] = addTally(byUser[uid][k] || ZERO, tally(v));
    }
  }
  if (usageSnap) for (const d of usageSnap.docs) {
    const models = d.data().models || {};
    if (Object.keys(models).length) byUser[d.id] = Object.fromEntries(Object.entries(models).map(([k, v]) => [k, tally(v)]));
  }
  // "claude" is every live server test folded into one row (tools/claude_probe):
  // it is always the last row, whatever its cost.
  const costRows = Object.entries(byUser).map(([uid, models]) => ({ uid, models, cost: costIls(models, prices), total: Object.values(models).reduce((a, b) => addTally(a, b), { ...ZERO }) }));
  // Every row; the table sorts and cuts to 15 (sortCostRows).
  const usersByCost = costRows;

  // Pad the chart: one point per day of a bounded range.
  const chart = [];
  if (since) {
    const map = Object.fromEntries(days.map((d) => [d.day, d.data]));
    for (let d = new Date(`${since}T00:00:00Z`); d <= now; d.setUTCDate(d.getUTCDate() + 1)) {
      const key = dayKey(d);
      chart.push({ day: key, cost: costIls((map[key] || {}).models, prices), signups: signups[key] || 0 });
    }
  } else {
    for (const d of days) chart.push({ day: d.day, cost: costIls(d.data.models, prices), signups: signups[d.day] || 0 });
  }

  return {
    usersTotal: users.docs.length, newUsers, premium, disabled, online, withPush, byPlatform, byVersion,
    payments, paymentRows, paymentsCount, sandbox, revenue, total, byModel, byAction, byOs, usersByCost, profiles, entitlements, chart, prices,
    counts: { recipes: counts[0], posts: counts[1], tickets: counts[2], personas: counts[3], households: counts[4] },
  };
}

// Two donuts of the range's real payments in shekels: by the store that
// charged them, and by the device the payer uses now.
function revenueCard(d) {
  const revenue = d.revenue, rate = d.prices.usdToIls;
  const money = (v) => `₪${fmtNumber(Math.round(v))}`;
  const total = Object.values(revenue.byStore).reduce((a, b) => a + b, 0);
  // One card per pie, side by side like the daily-cost / sign-ups pair.
  const card = (title, slices, onPick, ...notes) => h("div.card", h("h2", title),
    h("div.row", { style: { justifyContent: "center", marginTop: "12px" } },
      total > 0 ? h("div.row", { style: { width: "100%", maxWidth: "320px" } }, donut(slices, title, money, onPick)) : h("p.small.muted", t("revenue.none"))),
    notes.map((n) => h("p.small.muted", { style: { margin: "8px 0 0" } }, n)));
  // The store pie borrows the platform colours: Google green, Apple purple.
  const storeSlices = [
    { key: "android", label: t("revenue.google"), value: revenue.byStore.google },
    { key: "ios", label: t("revenue.apple"), value: revenue.byStore.apple },
    { key: "web", label: t("revenue.web"), value: revenue.byStore.web },
  ].filter((x) => x.key !== "web" || x.value > 0);
  const osSlices = [
    { key: "android", label: t("stores.android"), value: revenue.byOs.android },
    { key: "ios", label: t("stores.ios"), value: revenue.byOs.ios },
    { key: "web", label: t("stores.web"), value: revenue.byOs.web },
    { key: "unknown", label: t("stores.unknownDevice"), value: revenue.byOs.unknown },
  ].filter((x) => x.key === "android" || x.key === "ios" || x.value > 0);
  return h("div.grid2",
    // A slice opens the payments behind it.
    card(t("revenue.byStore"), storeSlices, (s) => openPayments(d, { store: { android: "google", ios: "apple", web: "web" }[s.key] }), t("revenue.storeNote"), t("revenue.note", { rate: fmtNumber(rate || 3.7, 2) })),
    card(t("revenue.byPlatform"), osSlices, (s) => openPayments(d, { os: s.key }), t("revenue.platformNote")));
}

// [go] makes the tile a link: a "#/…" hash to open, or a function to run.
function tile(label, value, sub, accent, go) {
  const el = h(`div.tile${accent ? ".accent" : ""}${go ? ".link" : ""}`, h("div.label", label), h("div.value", value), sub ? h("div.sub", sub) : null);
  if (go) {
    const open = () => (typeof go === "function" ? go() : (location.hash = go));
    el.setAttribute("role", "link");
    el.tabIndex = 0;
    el.addEventListener("click", open);
    el.addEventListener("keydown", (e) => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); open(); } });
  }
  return el;
}

// A card further down this page, for the tiles that summarise it.
function scrollTo(id) {
  const el = document.getElementById(id);
  if (el) el.scrollIntoView({ behavior: "smooth", block: "start" });
}

// The payments behind the "Payments" tile: one row per real charge in the
// range, newest first; a row opens that account.
// [only] narrows it to one store ({ store }) or one current device ({ os }).
function openPayments(d, only = {}) {
  const label = { google: t("revenue.google"), apple: t("revenue.apple"), web: t("revenue.web") };
  const osLabel = { android: t("stores.android"), ios: t("stores.ios"), web: t("stores.web"), unknown: t("stores.unknownDevice") };
  const rows = d.paymentRows.filter((r) => (!only.store || r.store === only.store) && (!only.os || r.os === only.os));
  const scope = only.store ? label[only.store] : only.os ? osLabel[only.os] : null;
  modal({
    title: scope ? `${t("dash.payments")} · ${scope}` : t("dash.payments"),
    wide: true,
    body: (close) => h("div.stack",
      table([
        { label: t("payments.when"), cell: (r) => (r.at ? fmtDate(r.at) : "—") },
        { label: t("common.name"), cell: (r) => { const p = d.profiles[r.uid] || {}; return h("div.row", avatar(p.fullName || r.uid || "?", p.photoUrl, "sm"), h("span", p.fullName || p.email || r.uid || "—")); } },
        { label: t("payments.store"), cell: (r) => label[r.store] },
        { label: t("payments.type"), cell: (r) => r.type },
        { label: t("payments.product"), cell: (r) => h("span.small", r.productId) },
        { label: t("payments.amount"), num: true, cell: (r) => fmtMoney(r.price, r.currency) },
        { label: "₪", num: true, cell: (r) => (r.ils === null ? "—" : fmtMoney(r.ils)) },
      ], rows, { onRow: (r) => { if (r.uid) { close(); location.hash = `#/users/${r.uid}`; } }, emptyText: t("revenue.none") }),
      d.sandbox ? h("p.small.muted", t("dash.sandbox", { n: d.sandbox })) : null),
  });
}

// Users vs Premium per operating system: a table (users, premium, free and
// the three shares) and a stacked premium/free bar per system.
function osCard(byOs) {
  const all = Object.values(byOs).reduce((a, r) => ({ users: a.users + r.users, premium: a.premium + r.premium }), { users: 0, premium: 0 });
  const rows = [["ios", "iOS"], ["android", "Android"], ["other", t("os.other")]]
    .filter(([k]) => k !== "other" || byOs.other.users > 0)
    .map(([k, label]) => ({ label, ...byOs[k] }));
  rows.push({ label: t("os.total"), ...all, total: true });
  const strong = (r, v) => (r.total ? h("strong", v) : v);
  const card = h("div.card", h("h2", t("os.title")), table([
    { label: t("os.os"), cell: (r) => strong(r, r.label) },
    { label: t("os.users"), num: true, cell: (r) => strong(r, fmtNumber(r.users)) },
    { label: t("os.premium"), num: true, cell: (r) => strong(r, fmtNumber(r.premium)) },
    { label: t("os.free"), num: true, cell: (r) => strong(r, fmtNumber(r.users - r.premium)) },
    { label: t("os.pctPremium"), num: true, cell: (r) => strong(r, pct(r.premium, r.users)) },
    { label: t("os.pctUsers"), num: true, cell: (r) => strong(r, pct(r.users, all.users)) },
    { label: t("os.pctAllPremium"), num: true, cell: (r) => strong(r, pct(r.premium, all.premium)) },
  ], rows));
  const legend = h("div.row.small.muted", h("span.row", h("span.swatch.premium"), t("os.premium")), h("span.row", h("span.swatch.free"), t("os.free")));
  card.append(h("div.osbars", rows.filter((r) => !r.total && r.users > 0).map((r) => h("div.osbar",
    h("span.ellipsis", r.label),
    h("div.stackbar", { title: `${t("os.premium")}: ${fmtNumber(r.premium)} · ${t("os.free")}: ${fmtNumber(r.users - r.premium)}` },
      h("div.seg.premium", { style: { width: `${(r.premium / r.users) * 100}%` } }),
      h("div.seg.free", { style: { width: `${((r.users - r.premium) / r.users) * 100}%` } })),
    h("span.n", pct(r.premium, r.users)),
  ))), legend);
  return card;
}

export async function mount({ view, actions }) {
  let range = "30";
  try { range = localStorage.getItem("ep-admin-range") || "30"; } catch (_) {}
  let costSort = { key: "cost", dir: "desc" };
  const body = h("div.stack");
  view.append(chips(RANGES.map(([k, l]) => [k, t(l)]), range, (v) => { range = v; try { localStorage.setItem("ep-admin-range", v); } catch (_) {} render(); }), body);

  const sync = button(t("dash.syncPricing"), { kind: "small" });
  sync.addEventListener("click", busy(sync, async () => {
    try { await call("pricing.sync"); toast(t("dash.synced"), "ok"); render(); } catch (err) { toastError(err); }
  }));
  actions.append(sync);

  // A slower range that answers after the next click must not replace it.
  let seq = 0;
  async function render() {
    const mine = ++seq;
    clear(body);
    body.append(spinner());
    try {
      const d = await load(range);
      if (mine !== seq) return;
      clear(body);
      const totalCost = costIls(d.byModel, d.prices);
      body.append(h("div.tiles",
        tile(t("dash.users"), fmtNumber(d.usersTotal), `+${fmtNumber(d.newUsers)} ${t("dash.newUsers").toLowerCase()}`, false, "#/users"),
        tile(t("dash.online"), fmtNumber(d.online), null, true, "#/users?f=online"),
        tile(t("dash.premium"), fmtNumber(d.premium), null, false, "#/users?f=premium"),
        tile(t("dash.disabled"), fmtNumber(d.disabled), null, false, "#/users?f=disabled"),
        tile(t("dash.withPush"), fmtNumber(d.withPush), null, false, "#/notifications"),
        tile(t("dash.payments"), Object.keys(d.payments).length ? Object.entries(d.payments).map(([c, v]) => fmtMoney(v, c)).join(" · ") : t("dash.unpaid"), d.sandbox ? t("dash.sandbox", { n: d.sandbox }) : `${fmtNumber(d.paymentsCount)}`, false, () => openPayments(d)),
        tile(t("dash.aiCost"), fmtMoney(totalCost), t("dash.calc", { calls: fmtNumber(d.total.calls), tokens: fmtNumber(d.total.total) }), true, () => scrollTo("dash-cost")),
        tile(t("dash.cacheHits"), fmtNumber(d.total.cacheHits), null, false, () => scrollTo("dash-ai")),
        tile(t("dash.recipes"), fmtNumber(d.counts.recipes), null, false, "#/recipes"),
        tile(t("dash.posts"), fmtNumber(d.counts.posts), null, false, "#/community"),
        tile(t("dash.tickets"), fmtNumber(d.counts.tickets), null, false, "#/tickets"),
        tile(t("dash.personas"), fmtNumber(d.counts.personas), null, false, "#/personas"),
        tile(t("dash.households"), fmtNumber(d.counts.households), null, false, "#/households"),
      ));
      body.append(h("p.small.muted", t("dash.costNote", { rate: fmtNumber(d.prices.usdToIls, 2), source: d.prices.source || "—", when: d.prices.updatedAt ? fmtAgo(d.prices.updatedAt) : "—" })));

      body.append(h("div.grid2",
        h("div.card", h("h2", t("dash.dailyCost")), d.chart.length ? bars(d.chart.map((c) => ({ label: c.day, value: c.cost })), { label: (v) => fmtMoney(v) }) : h("p.muted", t("dash.noData"))),
        h("div.card", h("h2", t("dash.signups")), d.chart.length ? bars(d.chart.map((c) => ({ label: c.day, value: c.signups }))) : h("p.muted", t("dash.noData"))),
      ));

      body.append(revenueCard(d));
      body.append(platformPies());
      body.append(osCard(d.byOs));

      const modelRows = Object.entries(d.byModel).map(([k, v]) => [modelName(k), costUsd(v, k, d.prices) * (d.prices.usdToIls || 3.7)]).sort((a, b) => b[1] - a[1]);
      const actionRows = Object.entries(d.byAction).map(([k, v]) => [actionKey(k) ? t(actionKey(k)) : k, v.calls]).sort((a, b) => b[1] - a[1]);
      const categoryRows = Object.entries(categoryTallies(d.byAction)).map(([k, v]) => [t(`ai.categories.${k}`), v.calls]).sort((a, b) => b[1] - a[1]);
      body.append(h("div.grid2", { id: "dash-ai" },
        h("div.card", h("h2", t("ai.byCategory")), categoryRows.length ? hbars(categoryRows, (v) => fmtNumber(v)) : h("p.muted", t("dash.noData"))),
        h("div.card", h("h2", t("dash.byModel")), modelRows.length ? hbars(modelRows, (v) => fmtMoney(v)) : h("p.muted", t("dash.noData"))),
        h("div.card", h("h2", t("ai.byAction")), actionRows.length ? hbars(actionRows, (v) => fmtNumber(v)) : h("p.muted", t("dash.noData"))),
        h("div.card", h("h2", t("dash.byPlatform")), hbars(Object.entries(d.byPlatform).sort((a, b) => b[1] - a[1]), fmtNumber)),
        h("div.card", h("h2", t("dash.byVersion")), hbars(Object.entries(d.byVersion).sort((a, b) => b[1] - a[1]).slice(0, 8), fmtNumber)),
      ));

      const costCard = h("div.card", { id: "dash-cost" });
      const drawCost = () => {
        clear(costCard);
        costCard.append(h("h2", t("dash.topUsers")), table([
        { label: t("common.name"), sort: "name", cell: (r) => { if (r.uid === CLAUDE_UID) return h("div.row", avatar("claude", null, "sm"), h("span", "claude"), h("span.small.muted", t("dash.claudeRow"))); const p = d.profiles[r.uid] || {}; return h("div.row", avatar(p.fullName || r.uid, p.photoUrl, "sm"), h("span", p.fullName || r.uid)); } },
        { label: t("dash.calls"), sort: "calls", num: true, cell: (r) => fmtNumber(r.total.calls) },
        { label: t("dash.input"), sort: "input", num: true, cell: (r) => fmtNumber(r.total.input) },
        { label: t("dash.output"), sort: "output", num: true, cell: (r) => fmtNumber(r.total.output + r.total.thoughts) },
        { label: t("dash.cached"), sort: "cached", num: true, cell: (r) => fmtNumber(r.total.cached) },
        { label: t("dash.cost"), sort: "cost", num: true, cell: (r) => fmtMoney(r.cost) },
      ], sortCostRows(d.usersByCost, costSort, d.profiles), {
          sort: costSort,
          onSort: (key) => {
            costSort = costSort.key === key ? { key, dir: costSort.dir === "asc" ? "desc" : "asc" } : { key, dir: key === "name" ? "asc" : "desc" };
            drawCost();
          },
          onRow: (r) => { if (r.uid !== CLAUDE_UID) location.hash = `#/users/${r.uid}`; },
          emptyText: t("dash.noData"),
        }));
      };
      drawCost();
      body.append(costCard);
    } catch (err) {
      if (mine !== seq) return;
      clear(body);
      body.append(h("div.card.error", err.message));
      console.error(err);
    }
  }
  render();
  return () => {};
}
