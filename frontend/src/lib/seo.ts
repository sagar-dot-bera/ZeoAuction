import { useEffect } from "react";

const BRAND = "ZeoAuction";

function setMeta(selector: string, attr: string, key: string, value: string) {
  let el = document.head.querySelector<HTMLMetaElement>(selector);
  if (!el) {
    el = document.createElement("meta");
    el.setAttribute(attr, key);
    document.head.appendChild(el);
  }
  el.content = value;
}

/** Sets the tab title, description, social title and robots for the current page. */
export function useSeo(title: string | null, description?: string, noindex = false) {
  useEffect(() => {
    if (title === null) return;
    const full = title ? `${title} | ${BRAND}` : "ZeoAuction: live auctions with verified sellers";
    document.title = full;
    setMeta('meta[property="og:title"]', "property", "og:title", full);
    setMeta('meta[name="twitter:title"]', "name", "twitter:title", full);
    setMeta('meta[name="robots"]', "name", "robots", noindex ? "noindex,nofollow" : "index,follow");
    if (description) {
      setMeta('meta[name="description"]', "name", "description", description);
      setMeta('meta[property="og:description"]', "property", "og:description", description);
    }
  }, [title, description, noindex]);
}

const PAGES: Array<[RegExp, string, boolean]> = [
  [/^\/$/, "", false],
  [/^\/auctions$/, "Live auctions", false],
  [/^\/login/, "Log in", true],
  [/^\/register/, "Create account", true],
  [/^\/(verify-email|forgot-password|reset-password)/, "Account access", true],
  [/^\/account/, "Your account", true],
  [/^\/sell/, "Seller hub", true],
  [/^\/admin/, "Admin", true],
];

/** The title for a path, or null when the page sets its own (auction detail). */
export function seoForPath(path: string): { title: string | null; noindex: boolean } {
  if (/^\/auctions\/[^/]+/.test(path)) return { title: null, noindex: false };
  const hit = PAGES.find(([re]) => re.test(path));
  return hit ? { title: hit[1], noindex: hit[2] } : { title: "Page not found", noindex: true };
}
