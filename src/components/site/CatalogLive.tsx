import { useLoaderData, useRouter } from "@tanstack/react-router";
import { useEffect, useRef } from "react";
import { isSupabaseConfigured, supabase } from "@/lib/supabase";

/** Posle koliko vremena se HTML smatra starim (statičke stranice se prave pri buildu). */
const STALE_AFTER_MS = 60_000;

/**
 * Live katalog: kad se u bazi promeni sadnica ili kategorija (npr. stanje u adminu),
 * ponovo učitava podatke otvorene stranice. Osvežava i kad se korisnik vrati na karticu,
 * i odmah po otvaranju ako je stranica stigla kao statički HTML sa starim podacima.
 */
export function CatalogLive() {
  const router = useRouter();
  const root = useLoaderData({ from: "__root__" }) as unknown as { renderedAt?: number };
  const renderedAt = useRef(root?.renderedAt);
  useEffect(() => {
    if (!isSupabaseConfigured) return;
    let timer: ReturnType<typeof setTimeout> | undefined;
    const refresh = () => {
      clearTimeout(timer);
      timer = setTimeout(() => void router.invalidate(), 300);
    };
    if (renderedAt.current && Date.now() - renderedAt.current > STALE_AFTER_MS) refresh();
    const channel = supabase
      .channel("catalog-live")
      .on("postgres_changes", { event: "*", schema: "public", table: "plants" }, refresh)
      .on("postgres_changes", { event: "*", schema: "public", table: "categories" }, refresh)
      .subscribe();
    const onVisible = () => {
      if (document.visibilityState === "visible") refresh();
    };
    document.addEventListener("visibilitychange", onVisible);
    return () => {
      clearTimeout(timer);
      document.removeEventListener("visibilitychange", onVisible);
      void supabase.removeChannel(channel);
    };
  }, [router]);
  return null;
}
