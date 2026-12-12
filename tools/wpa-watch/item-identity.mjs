// WPA Watch: article URL identity; publisher GUID is provenance, never authority.
export const WATCH_IDENTITY_POLICY = "ARTICLE_LINK_V1";

export function watchArticleIdentity(rawLink, rawSourceId = null) {
  if (typeof rawLink !== "string") return null;
  const link = rawLink.trim();
  if (!/^https?:\/\//i.test(link) || /[\s\\]/.test(link)) return null;
  try {
    const url = new URL(link);
    if (!["http:", "https:"].includes(url.protocol) || !url.hostname || url.username || url.password) return null;
  } catch {
    return null;
  }
  const source_item_id = typeof rawSourceId === "string" && rawSourceId.trim() ? rawSourceId : null;
  // Preserve the exact supplied article URL (including query or fragment).
  return { id: link, link, source_item_id };
}

export function assertWatchIdentities(items) {
  if (!Array.isArray(items)) throw new Error("Invalid Watch item array");
  const seen = new Set();
  for (const [index, item] of items.entries()) {
    const identity = watchArticleIdentity(item?.link, item?.source_item_id);
    if (!identity || item.id !== identity.id || item.link !== identity.link) {
      throw new Error("Invalid article identity at index " + index);
    }
    if (!Object.hasOwn(item, "source_item_id") || (item.source_item_id !== null && typeof item.source_item_id !== "string")) {
      throw new Error("Invalid source identity provenance at index " + index);
    }
    if (seen.has(item.id)) throw new Error("Duplicate Watch article identity at index " + index);
    seen.add(item.id);
  }
  return true;
}
