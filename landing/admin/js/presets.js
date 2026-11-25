// Ready-made messages for every compose dialog (everyone, an audience, one
// user): five built-in ones in the console's language, then the
// administrator's own templates. Picking one fills the title and the text,
// which stay editable before sending. No support-reply preset: answering a
// ticket already pushes to the one who opened it (tickets view, adminReply).
import { db, collection, getDocs, query, orderBy, limit } from "./firebase.js";
import { t } from "./i18n.js";
import { h, field } from "./ui.js";

export const PRESETS = ["update", "fixed", "maintenance", "cook", "rate"];

let saved = null;
async function loadSaved() {
  if (saved) return saved;
  try {
    const snap = await getDocs(query(collection(db, "notification_templates"), orderBy("updatedAt", "desc"), limit(50)));
    saved = snap.docs.map((d) => ({ id: d.id, ...d.data() })).filter((x) => x.body);
  } catch (_) {
    saved = [];
  }
  return saved;
}

// Sets an input's value and lets withEmoji's counter and any listener know.
function fill(ctl, value) {
  ctl.value = value || "";
  ctl.dispatchEvent(new Event("input", { bubbles: true }));
}

export function presetPicker(titleCtl, bodyCtl) {
  const el = h("select.select");
  el.append(h("option", { value: "" }, t("notif.presetPick")));
  const builtIn = h("optgroup", { label: t("notif.presetBuiltIn") });
  for (const k of PRESETS) builtIn.append(h("option", { value: `p:${k}` }, t(`notif.presets.${k}.label`)));
  el.append(builtIn);
  const mine = new Map();
  loadSaved().then((list) => {
    if (!list.length) return;
    const group = h("optgroup", { label: t("notif.presetMine") });
    for (const tpl of list) {
      mine.set(tpl.id, tpl);
      group.append(h("option", { value: `t:${tpl.id}` }, tpl.name || tpl.title || tpl.body.slice(0, 40)));
    }
    el.append(group);
  });
  el.addEventListener("change", () => {
    const v = el.value;
    if (v.startsWith("p:")) {
      const k = v.slice(2);
      fill(titleCtl, t(`notif.presets.${k}.title`));
      fill(bodyCtl, t(`notif.presets.${k}.body`));
    } else if (v.startsWith("t:")) {
      const tpl = mine.get(v.slice(2));
      if (tpl) { fill(titleCtl, tpl.title); fill(bodyCtl, tpl.body); }
    }
  });
  return field(t("notif.preset"), el, t("notif.presetHint"));
}
