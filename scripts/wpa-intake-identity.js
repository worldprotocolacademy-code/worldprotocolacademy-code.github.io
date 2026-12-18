/* Shared browser contract for public intake. URLs identify records, not facts. */
(function(root, factory) {
  const api = factory();
  if (typeof module === 'object' && module.exports) module.exports = api;
  else root.WPAIntakeIdentity = api;
})(globalThis, function() {
  'use strict';

  function articleKey(value) {
    if (typeof value !== 'string') return '';
    const input = value.trim();
    if (!/^https?:\/\//i.test(input) || /[\s\\]/.test(input)) return '';
    try {
      const url = new URL(input);
      if (!url.hostname || url.username || url.password) return '';
      const dw = ['dw.com', 'www.dw.com'].includes(url.hostname);
      for (const key of [...url.searchParams.keys()]) {
        if (/^(utm_|mc_)|^(fbclid|gclid)$/i.test(key) || (dw && /^maca$/i.test(key))) {
          url.searchParams.delete(key);
        }
      }
      // Use the same form encoding as the Python contract; retain value case and order.
      url.search = url.searchParams.toString();
      url.hash = '';
      return url.href;
    } catch {
      return '';
    }
  }

  function sourceHost(value) {
    const key = articleKey(value);
    return key ? new URL(key).hostname.replace(/^www\./, '') : '';
  }

  function catalogMatch(value, catalog) {
    const host = sourceHost(value);
    if (!host || !Array.isArray(catalog)) return null;
    const roots = catalog.filter(row => sourceHost(row?.official_url) === host && row?.id);
    return roots.length === 1 ? roots[0] : null;
  }

  return Object.freeze({articleKey, sourceHost, catalogMatch});
});
