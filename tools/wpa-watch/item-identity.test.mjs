import test from "node:test";
import assert from "node:assert/strict";
import { watchArticleIdentity, assertWatchIdentities, WATCH_IDENTITY_POLICY } from "./item-identity.mjs";

test("reused publisher GUID does not conflate distinct article links", () => {
  const guid = "https://example.org/news/";
  const a = watchArticleIdentity("https://example.org/news/a", guid);
  const b = watchArticleIdentity("https://example.org/news/b", guid);
  const c = watchArticleIdentity("https://example.org/news/c", guid);
  assert.equal(new Set([a.id, b.id, c.id]).size, 3);
  assert.equal(a.source_item_id, guid);
  assert.equal(b.source_item_id, guid);
  assert.equal(assertWatchIdentities([a, b, c]), true);
  assert.equal(watchArticleIdentity(a.link, null).id, a.id);
});
test("article links are retained exactly and missing GUID is explicit", () => {
  const link = "https://example.org/news/a?lang=en#section";
  assert.deepEqual(watchArticleIdentity(link), {id:link, link, source_item_id:null});
  assert.equal(WATCH_IDENTITY_POLICY, "ARTICLE_LINK_V1");
});
test("reject missing, relative, non-web and credential-bearing links", () => {
  for (const value of [null, "", "#", "/news/a", "javascript:alert(1)", "https://u:p@example.org/a", "https://example.org/a b", "https://example.org\\a"]) {
    assert.equal(watchArticleIdentity(value), null, String(value));
  }
});
test("publication gate rejects duplicate or mismatched identities and missing provenance", () => {
  const a = watchArticleIdentity("https://example.org/news/a", "source-guid");
  assert.throws(() => assertWatchIdentities([a, {...a}]), /Duplicate/);
  assert.throws(() => assertWatchIdentities([{...a, id:"wrong"}]), /Invalid article identity/);
  assert.throws(() => assertWatchIdentities([{id:a.id, link:a.link}]), /Invalid source identity provenance/);
});
