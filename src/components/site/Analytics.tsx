import { useEffect } from "react";
import { site } from "@/config/site";
import { track } from "@/lib/analytics";
import { useConsent } from "@/lib/consent";

declare global {
  interface Window {
    dataLayer?: unknown[];
  }
}

/**
 * Google Tag Manager (site.gtmIds) i Google Analytics 4 (gtag.js, site.gaId). Učitava se tek kad posetilac izabere "Prihvatam sve";
 * sa "Samo neophodno" se ne učitava ništa.
 */
export function Analytics() {
  const consent = useConsent();
  useEffect(() => {
    if (consent !== "all") return;
    // Stranica porudžbine ima tajni id u adresi — analitika se tu ne učitava, da adresa ne ode Google-u.
    if (window.location.pathname.startsWith("/porudzbina/")) return;
    // Consent Mode podrazumevane vrednosti su u <head> (__root.tsx); ovde javljamo saglasnost.
    window.dataLayer = window.dataLayer || [];
    // gtag mora da šalje objekat `arguments`, a ne običan niz.
    function gtagCmd(..._args: unknown[]) {
      // eslint-disable-next-line prefer-rest-params
      window.dataLayer!.push(arguments);
    }
    gtagCmd("consent", "update", {
      ad_storage: "granted",
      ad_user_data: "granted",
      ad_personalization: "granted",
      analytics_storage: "granted",
    });
    // Google Tag Manager (GTM-…): standardni početni događaj „gtm.js", pa skripta kontejnera.
    for (const gtm of site.gtmIds) {
      const sid = `gtm-${gtm}`;
      if (document.getElementById(sid)) continue;
      window.dataLayer.push({ "gtm.start": Date.now(), event: "gtm.js" });
      const g = document.createElement("script");
      g.id = sid;
      g.async = true;
      g.src = `https://www.googletagmanager.com/gtm.js?id=${encodeURIComponent(gtm)}`;
      document.head.appendChild(g);
    }
    const id = site.gaId;
    if (!id || document.getElementById("ga-script")) return;
    window.dataLayer = window.dataLayer || [];
    // gtag mora da šalje objekat `arguments`, a ne običan niz.
    function gtag(..._args: unknown[]) {
      // eslint-disable-next-line prefer-rest-params
      window.dataLayer!.push(arguments);
    }
    gtag("js", new Date());
    gtag("config", id);
    const s = document.createElement("script");
    s.id = "ga-script";
    s.async = true;
    s.src = `https://www.googletagmanager.com/gtag/js?id=${encodeURIComponent(id)}`;
    document.head.appendChild(s);
  }, [consent]);

  // Klik na telefon ili mejl bilo gde na sajtu (mnogi kupci zovu umesto da naruče preko sajta).
  // Jedan osluškivač na dokumentu, pa linkove ne treba posebno označavati.
  useEffect(() => {
    const onClick = (e: MouseEvent) => {
      const link = (e.target as Element | null)?.closest?.("a[href]");
      const href = link?.getAttribute("href") ?? "";
      if (href.startsWith("tel:"))
        track("phone_click", { link_url: href, page_path: window.location.pathname });
      else if (href.startsWith("mailto:"))
        track("email_click", {
          link_url: href.split("?")[0],
          page_path: window.location.pathname,
        });
    };
    document.addEventListener("click", onClick);
    return () => document.removeEventListener("click", onClick);
  }, []);
  return null;
}
