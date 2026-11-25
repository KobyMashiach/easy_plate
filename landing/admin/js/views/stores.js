// Store downloads: the exact figures behind the listings' "500+" tags,
// pulled by the server from Google Play's install reports and Apple's
// sales reports (one document per day each). Everything here reads from
// those documents; "Sync now" asks the server to fetch again.
import { t, fmtNumber, fmtAgo, fmtDate, currentLang } from "../i18n.js";
import { h, clear, spinner, button, busy, chips, hbars, table, toast, toastError, modal, field, input, textarea, select, kv, badge, copyText } from "../ui.js";
import { call } from "../api.js";
import { db, collection, getDocs, query, limit } from "../firebase.js";
import { isPersona } from "../data.js";

const RANGES = [["7", "stores.range.d7"], ["30", "stores.range.d30"], ["90", "stores.range.d90"], ["365", "stores.range.y1"], ["all", "stores.range.all"]];
// Validated on the console's dark surface (dataviz six checks): both pass
// lightness, chroma, CVD separation and contrast.
const COLORS = { android: "#22b06a", ios: "#8c6bff" };
// The device pie also has accounts on the web and accounts with no device
// recorded yet: two recessive greys, so the two stores stay the story.
const SLICE_COLORS = { ...COLORS, web: "#8a8fa8", unknown: "#4a4e63" };
const DAY_MS = 86400000;

// The menu names the store consoles show, per interface language, as the
// official help pages print them (Play Console Help answers 6135870 and
// 9844686; App Store Connect Help, published in English only). A language
// whose names are not published has a free translation instead, listed in
// FREE_TRANSLATIONS, and the settings say so under the instructions.
// Play Console has no Arabic interface; Apple publishes no list at all.
const STORE_LABELS = {
  play: {
    en: { downloadReports: "Download reports", statistics: "Statistics", copyUri: "Copy Cloud Storage URI", users: "Users and permissions", invite: "Invite user", perm: "View app information and download bulk reports (read-only)" },
    fr: { downloadReports: "Télécharger des rapports", statistics: "Statistiques", copyUri: "Copier l'URI Cloud Storage", users: "Utilisateurs et autorisations", invite: "Inviter un utilisateur", perm: "Afficher les informations sur les applications et télécharger les rapports groupés (lecture seule)" },
    ru: { downloadReports: "Скачивание отчетов", statistics: "Статистика", copyUri: "Копировать Cloud Storage URI", users: "Пользователи и разрешения", invite: "Пригласить пользователя", perm: "Просмотр информации о приложении и массовое скачивание отчетов (только чтение)" },
    // Free translation: Google publishes no Hebrew menu names.
    he: { downloadReports: "הורדת דוחות", statistics: "סטטיסטיקה", copyUri: "העתקת ה-URI של Cloud Storage", users: "משתמשים והרשאות", invite: "הזמנת משתמש", perm: "הצגת פרטי האפליקציה והורדת דוחות בכמות גדולה (לקריאה בלבד)" },
  },
  apple: {
    en: { usersAccess: "Users and Access", integrations: "Integrations", api: "App Store Connect API", teamKeys: "Team Keys", generate: "Generate API Key", sales: "Sales", admin: "Admin", vendor: "Vendor Number", payments: "Payments and Financial Reports" },
    // Free translations: Apple publishes its menu names in English only.
    he: { usersAccess: "משתמשים וגישה", integrations: "שילובים", api: "App Store Connect API", teamKeys: "מפתחות צוות", generate: "יצירת מפתח API", sales: "מכירות", admin: "מנהל", vendor: "מספר ספק (Vendor Number)", payments: "תשלומים ודוחות כספיים" },
    ar: { usersAccess: "المستخدمون والوصول", integrations: "عمليات التكامل", api: "App Store Connect API", teamKeys: "مفاتيح الفريق", generate: "إنشاء مفتاح API", sales: "المبيعات", admin: "المسؤول", vendor: "رقم المورّد (Vendor Number)", payments: "المدفوعات والتقارير المالية" },
    fr: { usersAccess: "Utilisateurs et accès", integrations: "Intégrations", api: "App Store Connect API", teamKeys: "Clés d’équipe", generate: "Générer une clé API", sales: "Ventes", admin: "Admin", vendor: "numéro de fournisseur (Vendor Number)", payments: "Paiements et rapports financiers" },
    ru: { usersAccess: "Пользователи и доступ", integrations: "Интеграции", api: "App Store Connect API", teamKeys: "Ключи команды", generate: "Создать ключ API", sales: "Продажи", admin: "Администратор", vendor: "Номер поставщика (Vendor Number)", payments: "Платежи и финансовые отчеты" },
  },
};
const FREE_TRANSLATIONS = { play: new Set(["he"]), apple: new Set(["he", "ar", "fr", "ru"]) };
// The interface languages each console offers.
const STORE_LANGS = {
  play: ["en", "he", "fr", "ru"],
  apple: ["en", "he", "ar", "fr", "ru"],
};
const LANG_NAMES = { en: "English", he: "עברית", ar: "العربية", fr: "Français", ru: "Русский" };

function storeLang(store) {
  try {
    const saved = localStorage.getItem(`ep-admin-store-lang-${store}`);
    if (saved && STORE_LANGS[store].includes(saved)) return saved;
  } catch (_) {}
  return STORE_LANGS[store].includes(currentLang()) ? currentLang() : "en";
}

function setStoreLang(store, lang) {
  try {
    localStorage.setItem(`ep-admin-store-lang-${store}`, lang);
  } catch (_) {}
}

// The instructions for one store: the sentence in the console's language,
// the menu names in the store's.
function storeHelp(store, key) {
  const lang = storeLang(store);
  const labels = STORE_LABELS[store][lang] || STORE_LABELS[store].en;
  // Each name is a bidi island (FSI…PDI), so an English name inside a
  // Hebrew sentence keeps its place; and the path's arrows follow the
  // reading direction.
  const isolated = Object.fromEntries(Object.entries(labels).map(([k, v]) => [k, `\u2068${v}\u2069`]));
  let text = t(key, isolated);
  if (document.documentElement.dir === "rtl") text = text.split("→").join("←");
  return { text, verified: Boolean(STORE_LABELS[store][lang]) && !FREE_TRANSLATIONS[store].has(lang) };
}

function storeHelpBlock(store, key) {
  const box = h("div.stack");
  const render = () => {
    clear(box);
    const { text, verified } = storeHelp(store, key);
    // One bullet per action (where the value comes from, what to grant).
    box.append(h("ul.small.muted", { dir: document.documentElement.dir || "auto", style: { margin: "0", paddingInlineStart: "1.2em" } },
      text.split("\n").map((line) => h("li", line))));
    if (!verified) box.append(h("p.small.muted", "ⓘ ", t("stores.storeLangUnverified")));
  };
  const picker = select(STORE_LANGS[store].map((l) => [l, LANG_NAMES[l]]), { value: storeLang(store), dir: "auto" });
  picker.addEventListener("change", () => { setStoreLang(store, picker.value); render(); });
  render();
  return h("div.stack", field(t("stores.storeLang"), picker, t("stores.storeLangHint")), box);
}

function dayKey(d) {
  return d.toISOString().slice(0, 10);
}

function regionName(code) {
  try {
    return new Intl.DisplayNames([currentLang()], { type: "region" }).of(code) || code;
  } catch (_) {
    return code;
  }
}

// The day documents of both platforms merged onto one calendar, padded
// so every day of the range has a point.
function merge(data, range) {
  const android = Object.fromEntries((data.days.android || []).map((d) => [d.date, d]));
  const ios = Object.fromEntries((data.days.ios || []).map((d) => [d.date, d]));
  const all = [...new Set([...Object.keys(android), ...Object.keys(ios)])].sort();
  if (!all.length) return [];
  const today = new Date();
  const end = dayKey(new Date(Date.UTC(today.getUTCFullYear(), today.getUTCMonth(), today.getUTCDate() - 1)));
  let start = all[0];
  if (range !== "all") {
    const since = dayKey(new Date(Date.parse(`${end}T00:00:00Z`) - (Number(range) - 1) * DAY_MS));
    if (since > start) start = since;
  }
  const last = all[all.length - 1] > end ? all[all.length - 1] : end;
  const out = [];
  for (let ms = Date.parse(`${start}T00:00:00Z`); ms <= Date.parse(`${last}T00:00:00Z`); ms += DAY_MS) {
    const key = dayKey(new Date(ms));
    const a = android[key] || null;
    const i = ios[key] || null;
    out.push({ day: key, android: a ? a.installs || 0 : 0, ios: i ? i.downloads || 0 : 0, a, i, known: !!(a || i) });
  }
  return out;
}

function sum(points, key) {
  return points.reduce((n, p) => n + (p[key] || 0), 0);
}

function bucketBy(points, keyOf) {
  const map = new Map();
  for (const p of points) {
    const k = keyOf(p.day);
    const row = map.get(k) || { label: k, android: 0, ios: 0 };
    row.android += p.android;
    row.ios += p.ios;
    map.set(k, row);
  }
  return [...map.values()];
}

function isoWeek(day) {
  const d = new Date(`${day}T00:00:00Z`);
  const dayNum = d.getUTCDay() || 7;
  d.setUTCDate(d.getUTCDate() + 4 - dayNum);
  const year = d.getUTCFullYear();
  const week = Math.ceil(((d - Date.UTC(year, 0, 1)) / DAY_MS + 1) / 7);
  return `${year}-W${String(week).padStart(2, "0")}`;
}

function countries(data, platform) {
  const out = {};
  for (const d of data.days[platform] || []) for (const [c, n] of Object.entries(d.countries || {})) out[c] = (out[c] || 0) + n;
  return out;
}

function pct(part, whole) {
  return whole > 0 ? `${Math.round((part / whole) * 100)}%` : "—";
}

// Two series on one axis as grouped bars, a crosshair tooltip, a legend;
// the day table under it is the readable twin.
function chart(points) {
  if (!points.length) return h("p.muted", t("stores.noData"));
  const W = 900, H = 220, padL = 36, padB = 24, padT = 10;
  const max = Math.max(1, ...points.map((p) => Math.max(p.android, p.ios)));
  const innerW = W - padL - 6;
  const innerH = H - padB - padT;
  const slot = innerW / points.length;
  const gap = Math.min(2, slot * 0.1);
  const barW = Math.max(1, (slot - gap * 2) / 2);
  const y = (v) => padT + innerH - (v / max) * innerH;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
  svg.setAttribute("class", "chart");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", t("stores.perDay"));
  const ns = (tag, attrs) => {
    const el = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [k, v] of Object.entries(attrs)) el.setAttribute(k, v);
    return el;
  };
  // Four recessive gridlines with their values.
  for (let i = 0; i <= 4; i++) {
    const v = Math.round((max / 4) * i);
    const yy = y(v);
    svg.append(ns("line", { x1: padL, x2: W - 6, y1: yy, y2: yy, class: "grid" }));
    const label = ns("text", { x: padL - 6, y: yy + 4, class: "axis", "text-anchor": "end" });
    label.textContent = fmtNumber(v);
    svg.append(label);
  }
  points.forEach((p, idx) => {
    const x0 = padL + idx * slot + gap;
    for (const [key, offset] of [["android", 0], ["ios", barW]]) {
      const v = p[key];
      const top = y(v);
      const hgt = Math.max(v > 0 ? 2 : 0, padT + innerH - top);
      svg.append(ns("rect", { x: x0 + offset, y: padT + innerH - hgt, width: barW, height: hgt, rx: Math.min(3, barW / 2), fill: COLORS[key], "data-series": key }));
    }
    // One hit target per day, wider than the marks.
    const hit = ns("rect", { x: padL + idx * slot, y: padT, width: slot, height: innerH, fill: "transparent", class: "hit" });
    hit.dataset.idx = String(idx);
    svg.append(hit);
  });
  // Date labels: first, last and a few in between.
  const every = Math.max(1, Math.ceil(points.length / 6));
  points.forEach((p, idx) => {
    if (idx % every !== 0 && idx !== points.length - 1) return;
    const label = ns("text", { x: padL + idx * slot + slot / 2, y: H - 6, class: "axis", "text-anchor": "middle" });
    label.textContent = p.day.slice(5);
    svg.append(label);
  });
  const cross = ns("line", { x1: 0, x2: 0, y1: padT, y2: padT + innerH, class: "cross" });
  cross.setAttribute("visibility", "hidden");
  svg.append(cross);
  const tip = h("div.chart-tip", { hidden: true });
  const wrap = h("div.chart-wrap", svg, tip);
  svg.addEventListener("mousemove", (e) => {
    const target = e.target.closest(".hit");
    if (!target) return;
    const idx = Number(target.dataset.idx);
    const p = points[idx];
    cross.setAttribute("x1", padL + idx * slot + slot / 2);
    cross.setAttribute("x2", padL + idx * slot + slot / 2);
    cross.setAttribute("visibility", "visible");
    clear(tip);
    tip.append(h("div.tip-title", p.day), h("div.tip-row", h("i", { style: { background: COLORS.android } }), `${t("stores.android")}: ${fmtNumber(p.android)}`), h("div.tip-row", h("i", { style: { background: COLORS.ios } }), `${t("stores.ios")}: ${fmtNumber(p.ios)}`), h("div.tip-row.muted", `${t("common.total")}: ${fmtNumber(p.android + p.ios)}`));
    tip.hidden = false;
    const rect = wrap.getBoundingClientRect();
    const left = e.clientX - rect.left;
    tip.style.left = `${Math.min(rect.width - 170, Math.max(0, left + 12))}px`;
    tip.style.top = `${Math.max(0, e.clientY - rect.top - 10)}px`;
  });
  svg.addEventListener("mouseleave", () => { tip.hidden = true; cross.setAttribute("visibility", "hidden"); });
  const legend = h("div.legend", h("span", h("i.swatch", { style: { background: COLORS.android } }), t("stores.android")), h("span", h("i.swatch", { style: { background: COLORS.ios } }), t("stores.ios")));
  return h("div", legend, wrap);
}

// A donut of [{ key, label, value }]: the total in the hole, a legend with
// count and share under it. Zero slices stay in the legend, off the ring.
// [format] prints a value (counts by default, money for the revenue pies).
// [onPick], when given, makes each slice and its legend row clickable.
export function donut(slices, ariaLabel, format = fmtNumber, onPick = null) {
  const total = slices.reduce((n, s) => n + s.value, 0);
  const size = 160, r = 62, stroke = 22, c = 2 * Math.PI * r;
  const ns = (tag, attrs) => {
    const el = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [k, v] of Object.entries(attrs)) el.setAttribute(k, v);
    return el;
  };
  const svg = ns("svg", { viewBox: `0 0 ${size} ${size}`, width: size, height: size, role: "img", "aria-label": ariaLabel });
  svg.append(ns("circle", { cx: size / 2, cy: size / 2, r, fill: "none", stroke: "rgba(255,255,255,0.06)", "stroke-width": stroke }));
  let offset = 0;
  const drawn = slices.filter((s) => s.value > 0);
  for (const s of drawn) {
    const len = (s.value / total) * c;
    // A hairline gap between slices (only when there is more than one).
    const gap = drawn.length > 1 ? Math.min(2, len / 3) : 0;
    const arc = ns("circle", {
      cx: size / 2, cy: size / 2, r, fill: "none", stroke: SLICE_COLORS[s.key] || "#8a8fa8", "stroke-width": stroke,
      "stroke-dasharray": `${Math.max(0, len - gap)} ${c}`, "stroke-dashoffset": -offset,
      transform: `rotate(-90 ${size / 2} ${size / 2})`,
    });
    const title = ns("title", {});
    title.textContent = `${s.label}: ${format(s.value)} (${pct(s.value, total)})`;
    arc.append(title);
    if (onPick) { arc.style.cursor = "pointer"; arc.addEventListener("click", () => onPick(s)); }
    svg.append(arc);
    offset += len;
  }
  const num = ns("text", { x: size / 2, y: size / 2 + 2, "text-anchor": "middle", "dominant-baseline": "middle", fill: "currentColor", "font-size": 28, "font-weight": 700 });
  num.textContent = format(total);
  const sub = ns("text", { x: size / 2, y: size / 2 + 24, "text-anchor": "middle", fill: "currentColor", opacity: 0.6, "font-size": 11 });
  sub.textContent = t("common.total");
  svg.append(num, sub);
  const legend = h("div.stack", { style: { gap: "4px", width: "100%" } }, slices.map((s) => {
    const row = h(`div.row${onPick ? ".pick" : ""}`, { style: { justifyContent: "space-between", fontSize: "13px" } },
      h("span.row", h("i.swatch", { style: { background: SLICE_COLORS[s.key] || "#8a8fa8" } }), s.label),
      h("span", { style: { fontVariantNumeric: "tabular-nums" } }, `${format(s.value)} · ${pct(s.value, total)}`));
    if (onPick) {
      row.setAttribute("role", "link");
      row.tabIndex = 0;
      row.addEventListener("click", () => onPick(s));
      row.addEventListener("keydown", (e) => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); onPick(s); } });
    }
    return row;
  }));
  return h("div.stack", { style: { alignItems: "center", gap: "12px", flex: "1 1 180px", minWidth: "0" } }, svg, legend);
}

// Accounts by the device they use (the Device column on the Accounts page),
// demo personas left out: one { platform, seen } per account, where `seen`
// is the last heartbeat in ms (0 = never recorded).
async function deviceAccounts() {
  const snap = await getDocs(query(collection(db, "users"), limit(5000)));
  const out = [];
  for (const d of snap.docs) {
    if (isPersona(d.id)) continue;
    const raw = String(d.get("platform") || "").toLowerCase();
    const platform = raw === "android" || raw === "ios" ? raw : raw ? "web" : "unknown";
    const ls = d.get("lastSeenAt");
    out.push({ platform, seen: ls && typeof ls.toMillis === "function" ? ls.toMillis() : 0 });
  }
  return out;
}

function countPlatforms(accounts) {
  const counts = { android: 0, ios: 0, web: 0, unknown: 0 };
  for (const a of accounts) counts[a.platform]++;
  return counts;
}

// The activity windows of the second pair of pies. "older" = everything
// before a month (and accounts never seen).
const WINDOWS = [["1", "stores.win.d1"], ["3", "stores.win.d3"], ["7", "stores.win.w1"], ["30", "stores.win.m1"], ["older", "stores.win.older"]];

function inWindow(ms, win, now) {
  if (win === "older") return ms < now - 30 * DAY_MS;
  return ms >= now - Number(win) * DAY_MS;
}

function tile(label, value, sub, color) {
  return h("div.tile", h("div.label", color ? h("span.row", h("i.swatch", { style: { background: color } }), label) : label), h("div.value", value), sub ? h("div.sub", sub) : null);
}

function statusLine(name, state, color) {
  const parts = [h("span.row", h("i.swatch", { style: { background: color } }), h("b", name))];
  if (!state.configured) parts.push(badge(t("stores.notConfigured"), "amber"));
  else if (state.error) parts.push(badge(t("stores.failed"), "red"), h("span.small.error", state.error));
  else if (state.lastSyncAt) parts.push(badge(t("stores.synced"), "green"), h("span.small.muted", t("stores.lastSync", { when: fmtAgo(state.lastSyncAt) })));
  else parts.push(badge(t("stores.neverSynced"), "amber"));
  if (state.configured && state.lastDay) parts.push(h("span.small.muted", t("stores.through", { date: state.lastDay })));
  return h("div.row", parts);
}

function openSettings(state, onSaved) {
  const c = state.config || {};
  const f = {
    playBucket: input({ value: c.playBucket || "", placeholder: "pubsite_prod_1234567890", dir: "ltr" }),
    playPackage: input({ value: c.playPackage || "", dir: "ltr" }),
    appleVendor: input({ value: c.appleVendor || "", placeholder: "8xxxxxxx", dir: "ltr" }),
    appleIssuerId: input({ value: c.appleIssuerId || "", placeholder: "69a6de7e-xxxx-xxxx-xxxx-xxxxxxxxxxxx", dir: "ltr" }),
    appleKeyId: input({ value: c.appleKeyId || "", placeholder: "ABC123DEFG", dir: "ltr" }),
    appleAppId: input({ value: c.appleAppId || "", dir: "ltr" }),
    iosSince: input({ value: c.iosSince || "", type: "date", dir: "ltr" }),
    applePrivateKey: textarea({ placeholder: state.ios && state.ios.keyPresent ? t("stores.keyStored") : "-----BEGIN PRIVATE KEY-----\n…\n-----END PRIVATE KEY-----", rows: 5, dir: "ltr", style: { fontFamily: "ui-monospace, Menlo, monospace", fontSize: "12px" } }),
  };
  const sa = state.serviceAccount || "";
  const body = h("div.stack",
    h("div.card.stack",
      h("h3", t("stores.android")),
      storeHelpBlock("play", "stores.playHelp"),
      sa ? h("div.row", h("span.small.muted", t("stores.serviceAccount")), h("code.mono", { dir: "ltr", style: { unicodeBidi: "isolate" } }, sa), button(t("common.copy"), { kind: "small ghost", onclick: () => copyText(sa) })) : null,
      field(t("stores.playBucket"), f.playBucket, t("stores.playBucketHint")),
      field(t("stores.playPackage"), f.playPackage),
    ),
    h("div.card.stack",
      h("h3", t("stores.ios")),
      storeHelpBlock("apple", "stores.appleHelp"),
      field(t("stores.appleVendor"), f.appleVendor, t("stores.appleVendorHint")),
      field(t("stores.appleIssuerId"), f.appleIssuerId),
      field(t("stores.appleKeyId"), f.appleKeyId),
      field(t("stores.applePrivateKey"), f.applePrivateKey, state.ios && state.ios.keyPresent ? t("stores.keyStoredHint") : t("stores.keyHint")),
      field(t("stores.appleAppId"), f.appleAppId),
      field(t("stores.iosSince"), f.iosSince, t("stores.iosSinceHint")),
    ),
  );
  const close = modal({
    title: t("stores.settings"),
    body,
    wide: true,
    actions: [
      button(t("common.cancel"), { onclick: () => close() }),
      (() => {
        const save = button(t("common.save"), { kind: "primary" });
        save.addEventListener("click", busy(save, async () => {
          const payload = {};
          for (const [k, el] of Object.entries(f)) {
            const v = el.value.trim();
            if (k === "applePrivateKey") { if (v) payload[k] = v; }
            else payload[k] = v;
          }
          try {
            await call("stores.config", payload);
            toast(t("common.saved"), "ok");
            close();
            onSaved();
          } catch (err) {
            toastError(err);
          }
        }));
        return save;
      })(),
    ],
  });
}

export async function mount({ view, actions }) {
  let range = "30";
  try { range = localStorage.getItem("ep-admin-stores-range") || "30"; } catch (_) {}
  const body = h("div.stack");
  let data = null;
  view.append(chips(RANGES.map(([k, l]) => [k, t(l)]), range, (v) => { range = v; try { localStorage.setItem("ep-admin-stores-range", v); } catch (_) {} draw(); }), body);

  const sync = button(t("stores.syncNow"), { kind: "primary small" });
  sync.addEventListener("click", busy(sync, async () => {
    try {
      const r = await call("stores.sync", { platform: "all" });
      const problems = Object.entries(r.errors || {}).filter(([, v]) => v !== "not_configured");
      if (problems.length) toast(problems.map(([k, v]) => `${t(`stores.${k}`)}: ${v}`).join(" · "), "error");
      else toast(t("stores.syncDone"), "ok");
      await load();
    } catch (err) { toastError(err); }
  }));
  const backfill = button(t("stores.backfill"), { kind: "small" });
  backfill.addEventListener("click", busy(backfill, async () => {
    try {
      await call("stores.sync", { platform: "ios", backfill: true });
      toast(t("stores.syncDone"), "ok");
      await load();
    } catch (err) { toastError(err); }
  }));
  const settings = button(t("stores.settings"), { kind: "small" });
  settings.addEventListener("click", async () => {
    try {
      const state = data || (await call("stores.status"));
      openSettings(state, load);
    } catch (err) { toastError(err); }
  });
  actions.append(backfill, settings, sync);

  async function load() {
    clear(body);
    body.append(spinner());
    try {
      const [stats, accounts] = await Promise.all([call("stores.stats"), deviceAccounts().catch((err) => { console.error(err); return null; })]);
      data = stats;
      data.accounts = accounts;
      draw();
    } catch (err) {
      clear(body);
      body.append(h("div.card.error", err.message));
      console.error(err);
    }
  }

  function draw() {
    if (!data) return;
    clear(body);
    const tot = data.totals || { android: {}, ios: {} };
    const allTotal = (tot.android.installs || 0) + (tot.ios.downloads || 0);
    const points = merge(data, range);
    const inRange = { android: sum(points, "android"), ios: sum(points, "ios") };
    const rangeTotal = inRange.android + inRange.ios;
    const latestAndroid = (data.days.android || []).slice(-1)[0] || null;
    const androidUninstalls = points.reduce((n, p) => n + (p.a ? p.a.uninstalls || 0 : 0), 0);
    const iosUpdates = points.reduce((n, p) => n + (p.i ? p.i.updates || 0 : 0), 0);
    const iosRedownloads = points.reduce((n, p) => n + (p.i ? p.i.redownloads || 0 : 0), 0);
    const neither = !data.android.configured && !data.ios.configured;

    body.append(h("div.card.stack", statusLine(t("stores.android"), data.android, COLORS.android), statusLine(t("stores.ios"), data.ios, COLORS.ios),
      neither ? h("p.small.muted", t("stores.setupIntro")) : null));

    body.append(h("div.tiles",
      tile(t("stores.totalAll"), fmtNumber(allTotal), t("stores.sinceFirst")),
      tile(t("stores.android"), fmtNumber(tot.android.installs || 0), t("stores.share", { p: pct(tot.android.installs || 0, allTotal) }), COLORS.android),
      tile(t("stores.ios"), fmtNumber(tot.ios.downloads || 0), t("stores.share", { p: pct(tot.ios.downloads || 0, allTotal) }), COLORS.ios),
      tile(t("stores.inRange"), fmtNumber(rangeTotal), `${t("stores.android")} ${fmtNumber(inRange.android)} · ${t("stores.ios")} ${fmtNumber(inRange.ios)}`),
      tile(t("stores.perDayAvg"), fmtNumber(points.length ? rangeTotal / points.length : 0, 1), t("stores.daysCounted", { n: fmtNumber(points.length) })),
      tile(t("stores.activeDevices"), fmtNumber(latestAndroid ? latestAndroid.activeDevices || 0 : 0), t("stores.playOnly")),
      tile(t("stores.playCounter"), fmtNumber(data.android.totalUserInstalls || 0), t("stores.playCounterHint")),
      tile(t("stores.uninstalls"), fmtNumber(androidUninstalls), t("stores.playOnly")),
      tile(t("stores.updates"), fmtNumber(iosUpdates), t("stores.iosOnly")),
      tile(t("stores.redownloads"), fmtNumber(iosRedownloads), t("stores.iosOnly")),
      tile(t("stores.iap"), fmtNumber(tot.ios.iap || 0), t("stores.iosOnly")),
    ));

    body.append(h("div.card", h("h2", t("stores.perDay")), chart(points)));

    const share = [[t("stores.android"), tot.android.installs || 0], [t("stores.ios"), tot.ios.downloads || 0]];
    const weeks = bucketBy(points, isoWeek).slice(-12).reverse();
    const months = bucketBy(merge(data, "all"), (d) => d.slice(0, 7)).reverse();
    const periodTable = (rows) => table([
      { label: t("stores.period"), cell: (r) => h("span.mono", r.label) },
      { label: t("stores.android"), num: true, cell: (r) => fmtNumber(r.android) },
      { label: t("stores.ios"), num: true, cell: (r) => fmtNumber(r.ios) },
      { label: t("common.total"), num: true, cell: (r) => h("b", fmtNumber(r.android + r.ios)) },
      { label: t("stores.androidShare"), num: true, cell: (r) => pct(r.android, r.android + r.ios) },
    ], rows, { emptyText: t("stores.noData") });
    body.append(h("div.grid2",
      h("div.card", h("h2", t("stores.platformShare")),
        h("h3", { style: { margin: "0 0 6px", fontSize: "14px" } }, t("stores.byStores")), hbars(share, fmtNumber), h("p.small.muted", t("stores.shareNote")),
        h("h3", { style: { margin: "16px 0 6px", fontSize: "14px" } }, t("stores.byUser")),
        data.accounts ? hbars([[t("stores.android"), countPlatforms(data.accounts).android], [t("stores.ios"), countPlatforms(data.accounts).ios]], fmtNumber) : h("p.small.muted", t("stores.noData")),
        h("p.small.muted", t("stores.shareDevicesNote"))),
      h("div.card", h("h2", t("stores.byWeek")), periodTable(weeks)),
    ));
    body.append(h("div.card", h("h2", t("stores.byMonth")), periodTable(months)));

    const ca = countries(data, "android");
    const ci = countries(data, "ios");
    const codes = [...new Set([...Object.keys(ca), ...Object.keys(ci)])].map((c) => ({ code: c, android: ca[c] || 0, ios: ci[c] || 0 })).sort((a, b) => (b.android + b.ios) - (a.android + a.ios)).slice(0, 15);
    body.append(h("div.card", h("h2", t("stores.byCountry")), table([
      { label: t("stores.country"), cell: (r) => `${regionName(r.code)} (${r.code})` },
      { label: t("stores.android"), num: true, cell: (r) => fmtNumber(r.android) },
      { label: t("stores.ios"), num: true, cell: (r) => fmtNumber(r.ios) },
      { label: t("common.total"), num: true, cell: (r) => h("b", fmtNumber(r.android + r.ios)) },
    ], codes, { emptyText: t("stores.noData") })));

    let running = 0;
    const dayRows = merge(data, "all").map((p) => { running += p.android + p.ios; return { ...p, running }; }).reverse().filter((p) => points.some((q) => q.day === p.day)).slice(0, 120);
    body.append(h("div.card", h("h2", t("stores.dayTable")), table([
      { label: t("common.date"), cell: (r) => h("span.mono", r.day) },
      { label: t("stores.android"), num: true, cell: (r) => fmtNumber(r.android) },
      { label: t("stores.ios"), num: true, cell: (r) => fmtNumber(r.ios) },
      { label: t("common.total"), num: true, cell: (r) => h("b", fmtNumber(r.android + r.ios)) },
      { label: t("stores.cumulative"), num: true, cell: (r) => fmtNumber(r.running) },
      { label: t("stores.activeDevices"), num: true, cell: (r) => (r.a ? fmtNumber(r.a.activeDevices || 0) : "—") },
      { label: t("stores.uninstalls"), num: true, cell: (r) => (r.a ? fmtNumber(r.a.uninstalls || 0) : "—") },
      { label: t("stores.updates"), num: true, cell: (r) => (r.i ? fmtNumber(r.i.updates || 0) : "—") },
    ], dayRows, { emptyText: t("stores.noData") })));

    body.append(h("p.small.muted", t("stores.footnote")));
  }

  load();
  return () => {};
}

// ---------------------------------------------------------------------------
// Platform pies for the overview page: Android vs iOS by the stores'
// reports and by the accounts' devices, all-time and for one activity
// window. Loads its own data; a failure on one side leaves that pie empty.
// ---------------------------------------------------------------------------
export function platformPies() {
  const root = h("div.grid2", spinner());
  let activeWindow = "3";
  try { activeWindow = localStorage.getItem("ep-admin-stores-window") || "3"; } catch (_) {}
  // A download slice opens the Downloads page; a device slice opens the
  // Accounts page filtered to that device.
  const toStores = () => { location.hash = "#/stores"; };
  const toAccounts = (s) => { location.hash = `#/users?f=${s.key}`; };
  const pieBlock = (title, slices, note) => h("div.stack", { style: { flex: "1 1 220px", minWidth: "0", gap: "8px" } },
    h("h3", { style: { margin: "0", fontSize: "14px" } }, title),
    slices ? donut(slices, title, fmtNumber, title === t("stores.shareStore") ? toStores : toAccounts) : h("p.small.muted", t("stores.noData")),
    h("p.small.muted", { style: { margin: "0" } }, note));
  const pair = (left, right) => h("div.row", { style: { flexWrap: "wrap", gap: "24px", alignItems: "flex-start", marginTop: "12px" } }, left, right);
  const storeSlices = (android, ios) => [
    { key: "android", label: t("stores.android"), value: android },
    { key: "ios", label: t("stores.ios"), value: ios },
  ];
  const deviceSlices = (accounts) => {
    if (!accounts) return null;
    const c = countPlatforms(accounts);
    return [
      { key: "android", label: t("stores.android"), value: c.android },
      { key: "ios", label: t("stores.ios"), value: c.ios },
      { key: "web", label: t("stores.web"), value: c.web },
      { key: "unknown", label: t("stores.unknownDevice"), value: c.unknown },
    ].filter((x) => x.key === "android" || x.key === "ios" || x.value > 0);
  };

  Promise.all([
    call("stores.stats").catch((err) => { console.error(err); return null; }),
    deviceAccounts().catch((err) => { console.error(err); return null; }),
  ]).then(([stats, accounts]) => {
    clear(root);
    const tot = stats && stats.totals ? stats.totals : null;
    const days = stats && stats.days ? stats.days : {};
    root.append(h("div.card", h("h2", t("stores.platformShare")), pair(
      pieBlock(t("stores.shareStore"), tot ? storeSlices(tot.android.installs || 0, tot.ios.downloads || 0) : null, t("stores.shareNote")),
      pieBlock(t("stores.shareDevices"), deviceSlices(accounts), t("stores.shareDevicesNote")))));

    // The same two pies for one window: store downloads inside it (the
    // stores report no logins), accounts last seen inside it.
    const card = h("div.card");
    const render = () => {
      clear(card);
      const now = Date.now();
      const todayKey = dayKey(new Date(now));
      const add = (list, field) => (list || []).filter((d) => d.date <= todayKey && inWindow(Date.parse(`${d.date}T12:00:00Z`), activeWindow, now)).reduce((n, d) => n + (d[field] || 0), 0);
      card.append(
        h("h2", t("stores.activeTitle")),
        chips(WINDOWS.map(([k, l]) => [k, t(l)]), activeWindow, (v) => { activeWindow = v; try { localStorage.setItem("ep-admin-stores-window", v); } catch (_) {} render(); }),
        pair(
          pieBlock(t("stores.shareStore"), stats ? storeSlices(add(days.android, "installs"), add(days.ios, "downloads")) : null, t("stores.activeStoreNote")),
          pieBlock(t("stores.shareDevices"), deviceSlices(accounts && accounts.filter((x) => inWindow(x.seen, activeWindow, now))), t("stores.activeDevicesNote"))),
      );
    };
    render();
    root.append(card);
  });
  return root;
}
