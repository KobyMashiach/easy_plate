// "On tap": what a message does when it is tapped — nothing more than the
// inbox, the Premium screen, one of the app's screens, or a link — and the
// button's words. Shared by every compose dialog and the template editor.
// The server checks it again (functions/notificationAction.js); the screen
// keys are the same list.
import { t } from "./i18n.js";
import { h, field, input, select } from "./ui.js";

export const SCREENS = [
  "recipes", "books", "mealPlans", "groceries", "community",
  "addRecipe", "assistant", "priceBook", "settings", "preferences",
  "notificationSettings", "support", "household", "tutorial", "homeWidgets",
];

export function actionControl(initial = {}) {
  const kind = select([
    ["", t("notif.action.none")],
    ["paywall", t("notif.action.paywall")],
    ["screen", t("notif.action.screen")],
    ["url", t("notif.action.url")],
  ], { value: initial.actionKind || "" });
  const screen = select(SCREENS.map((k) => [k, t(`notif.action.screens.${k}`)]), { value: initial.actionKind === "screen" ? initial.actionTarget : "recipes" });
  const url = input({ placeholder: "https://", style: { direction: "ltr" }, value: initial.actionKind === "url" ? initial.actionTarget || "" : "" });
  const label = input({ maxlength: 40, placeholder: t("notif.action.labelPlaceholder"), value: initial.actionLabel || "" });
  const screenField = field(t("notif.action.whichScreen"), screen);
  const urlField = field(t("notif.action.link"), url, t("notif.action.linkHint"));
  const labelField = field(t("notif.action.label"), label, t("notif.action.labelHint"));
  const sync = () => {
    screenField.hidden = kind.value !== "screen";
    urlField.hidden = kind.value !== "url";
    labelField.hidden = !kind.value;
  };
  kind.addEventListener("change", sync);
  sync();
  const el = h("div.stack", field(t("notif.action.title"), kind, t("notif.action.hint")), screenField, urlField, labelField);
  return {
    el,
    // The three fields every send and save carries; empty = no action.
    value() {
      const k = kind.value;
      if (!k) return { actionKind: "", actionTarget: "", actionLabel: "" };
      const target = k === "screen" ? screen.value : k === "url" ? url.value.trim() : "";
      return { actionKind: k, actionTarget: target, actionLabel: label.value.trim() };
    },
    // A message for a form that cannot be sent as it is, or null.
    check() {
      if (kind.value === "url" && !/^https:\/\/[^\s/]+\.[^\s]+/.test(url.value.trim())) return t("notif.action.badLink");
      return null;
    },
  };
}

// The three fields of a stored template, for a re-save that must keep them.
export function storedAction(tpl) {
  return { actionKind: tpl.actionKind || "", actionTarget: tpl.actionTarget || "", actionLabel: tpl.actionLabel || "" };
}
