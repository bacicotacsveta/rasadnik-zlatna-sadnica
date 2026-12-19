// Statičke javne putanje sajta. Putanje kategorija i sadnica dolaze iz baze (src/lib/catalog.ts).
export const staticPaths = [
  "/",
  "/o-nama",
  "/sadnice",
  "/kontakt",
  "/svi-artikli",
  "/akcija",
  "/informacije-o-dostavi",
] as const;

/**
 * Trajna preusmerenja (301) starih adresa. Stranice „/vrste/…" su spojene sa kategorijama
 * (isti upit su ciljale dve stranice). ISTA pravila stoje i u netlify.toml — menjati oba mesta.
 */
export const legacyRedirects: Record<string, string> = {
  "/vrste/sadnice-jabuke": "/sadnice/sadnice-jabuke",
  "/vrste/sadnice-kruske": "/sadnice/sadnice-kruske",
  "/vrste/sadnice-sljive": "/sadnice/sadnice-sljive",
  "/vrste/sadnice-tresnje": "/sadnice/sadnice-tresnje",
  "/vrste/sadnice-visnje": "/sadnice/sadnice-visnje",
  "/vrste/sadnice-kajsije": "/sadnice/sadnice-kajsije",
  "/vrste/sadnice-breskve": "/sadnice/sadnice-breskve",
  "/vrste/sadnice-maline": "/sadnice/sadnice-maline",
  "/vrste/sadnice-kupine": "/sadnice/sadnice-kupine",
  "/vrste/sadnice-oraha-i-lesnika": "/sadnice/sadnice-oraha",
  "/vrste/lozni-kalemovi": "/sadnice/sadnice-vinove-loze",
};

/** Nova adresa za staru putanju, ili null ako nema preusmerenja. */
export function redirectFor(pathname: string): string | null {
  if (pathname === "/ponuda" || pathname.startsWith("/ponuda/"))
    return `/sadnice${pathname.slice("/ponuda".length)}`;
  const mapped = legacyRedirects[pathname];
  if (mapped) return mapped;
  if (pathname === "/vrste" || pathname.startsWith("/vrste/")) return "/sadnice";
  // Jedna adresa po stranici: bez kose crte na kraju (isto radi Netlify za statičke fajlove).
  if (pathname.length > 1 && pathname.endsWith("/")) return pathname.replace(/\/+$/, "") || "/";
  return null;
}

export const mainNav = [
  { to: "/", label: "Početna" },
  { to: "/akcija", label: "Proizvodi na akciji", sale: true },
  { to: "/svi-artikli", label: "Online prodavnica" },
  { to: "/informacije-o-dostavi", label: "Informacije o dostavi" },
  { to: "/saveti", label: "Saveti" },
  { to: "/o-nama", label: "O nama" },
  { to: "/kontakt", label: "Kontakt" },
] as const;
