// What a tap on an administrator's message does, beyond opening the inbox:
//   paywall  the Premium screen
//   screen   one of the app's screens, by key (SCREENS)
//   url      an https link, opened outside the app
// with an optional button label. Stored flat on the inbox item and carried
// in the push's data as actionKind / actionTarget / actionLabel; an app
// that predates it ignores the three and opens the inbox as before.

const KINDS = ["paywall", "screen", "url"];

// The screens the app knows how to open from a message (keep in step with
// lib/features/notifications/domain/notification_action.dart).
const SCREENS = [
  "recipes", "books", "mealPlans", "groceries", "community",
  "addRecipe", "assistant", "priceBook", "settings", "preferences",
  "notificationSettings", "support", "household", "tutorial", "homeWidgets",
  "premium",
];

const MAX_URL = 500;
const MAX_LABEL = 40;

// Pure: the action as stored, or null for none. Throws a 400 for an action
// that was asked for but cannot be followed (unknown screen, not https).
function sanitize(request = {}) {
  const kind = String(request.actionKind || "").trim();
  if (!kind || kind === "none") return null;
  const bad = (message) => Object.assign(new Error(message), { status: 400 });
  if (!KINDS.includes(kind)) throw bad("unknown action");
  const label = String(request.actionLabel || "").trim().slice(0, MAX_LABEL);
  let target = String(request.actionTarget || "").trim();
  if (kind === "paywall") target = "";
  if (kind === "screen" && !SCREENS.includes(target)) throw bad("pick a screen");
  if (kind === "url") {
    let parsed;
    try {
      parsed = new URL(target);
    } catch (_) {
      throw bad("the link is not a valid address");
    }
    if (parsed.protocol !== "https:" || target.length > MAX_URL) throw bad("the link must start with https://");
  }
  return { actionKind: kind, actionTarget: target, actionLabel: label };
}

// Pure: the fields an inbox item / log row carries (none for no action).
function fields(action) {
  return action ? { actionKind: action.actionKind, actionTarget: action.actionTarget, actionLabel: action.actionLabel } : {};
}

// Pure: the strings the push's data carries (FCM data values are strings).
function pushData(source) {
  return {
    actionKind: String((source && source.actionKind) || "").slice(0, 20),
    actionTarget: String((source && source.actionTarget) || "").slice(0, MAX_URL),
    actionLabel: String((source && source.actionLabel) || "").slice(0, MAX_LABEL),
  };
}

module.exports = { KINDS, SCREENS, sanitize, fields, pushData };
