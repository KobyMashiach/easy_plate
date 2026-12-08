const test = require("node:test");
const assert = require("node:assert/strict");
const action = require("./notificationAction");

test("no action is null", () => {
  assert.equal(action.sanitize({}), null);
  assert.equal(action.sanitize({ actionKind: "none" }), null);
  assert.deepEqual(action.fields(null), {});
});

test("the paywall needs no target", () => {
  assert.deepEqual(action.sanitize({ actionKind: "paywall", actionTarget: "x", actionLabel: " לנסות " }), { actionKind: "paywall", actionTarget: "", actionLabel: "לנסות" });
});

test("a screen must be one the app knows", () => {
  assert.equal(action.sanitize({ actionKind: "screen", actionTarget: "groceries" }).actionTarget, "groceries");
  assert.throws(() => action.sanitize({ actionKind: "screen", actionTarget: "admin_dashboard" }), /pick a screen/);
});

test("a link must be https", () => {
  assert.equal(action.sanitize({ actionKind: "url", actionTarget: "https://aieasyplate.app/x" }).actionTarget, "https://aieasyplate.app/x");
  assert.throws(() => action.sanitize({ actionKind: "url", actionTarget: "http://a.com" }), /https/);
  assert.throws(() => action.sanitize({ actionKind: "url", actionTarget: "javascript:alert(1)" }), /https/);
  assert.throws(() => action.sanitize({ actionKind: "url", actionTarget: "nope" }), /valid/);
});

test("unknown kinds are refused, labels are cut", () => {
  assert.throws(() => action.sanitize({ actionKind: "delete" }), /unknown/);
  assert.equal(action.sanitize({ actionKind: "paywall", actionLabel: "x".repeat(90) }).actionLabel.length, 40);
});

test("push data is strings, empty when there is no action", () => {
  assert.deepEqual(action.pushData({}), { actionKind: "", actionTarget: "", actionLabel: "" });
  assert.deepEqual(action.pushData({ actionKind: "screen", actionTarget: "books", actionLabel: "" }), { actionKind: "screen", actionTarget: "books", actionLabel: "" });
});
