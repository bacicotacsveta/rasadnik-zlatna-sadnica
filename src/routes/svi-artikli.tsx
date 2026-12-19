import { createFileRoute, Link } from "@tanstack/react-router";
import { ChevronDown, Search, Shuffle, X } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { effectivePrice, fetchPlants, shuffle, type Plant } from "@/lib/catalog";
import { pageHead, breadcrumbLd } from "@/lib/seo";
import { ProductCard } from "@/components/site/ProductCard";
import { ShopLayout, ShopTitle } from "@/components/site/ShopLayout";

type Sort = "random" | "price-asc" | "price-desc" | "az";

/** Koliko prvih kartica ne menja mesto pri mešanju (prva dva reda na računaru). */
const KEEP = 8;

export const Route = createFileRoute("/svi-artikli")({
  validateSearch: (s: Record<string, unknown>): { q?: string } =>
    typeof s["q"] === "string" && s["q"].trim() ? { q: s["q"].trim().slice(0, 80) } : {},
  loader: async () => ({ plants: await fetchPlants() }),
  head: ({ match }) =>
    pageHead({
      title: "Svi proizvodi – spisak svih sadnica sa cenama",
      description:
        "Sve sadnice rasadnika Zlatna Sadnica na jednom mestu, sa cenama i pretragom po nazivu. Dostava u celoj Srbiji, plaćanje pouzećem.",
      path: "/svi-artikli",
      // Rezultati pretrage (?q=…) se ne indeksiraju; canonical ostaje čista adresa.
      noindex: !!match.search.q,
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Svi proizvodi", path: "/svi-artikli" },
        ]),
      ],
    }),
  component: AllProducts,
  errorComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Proizvodi se trenutno ne mogu učitati.</h1>
      <p className="mt-4 text-muted-foreground">Pokušajte ponovo za koji trenutak.</p>
    </div>
  ),
});

const norm = (s: string) =>
  s
    .toLowerCase()
    .replace(/đ/g, "dj")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "");

function AllProducts() {
  const { plants } = Route.useLoaderData();
  const { q: initialQ } = Route.useSearch();
  // Pretraga iz adrese (?q=…) se primenjuje tek u browseru: stranica se služi i kao statički
  // HTML (bez pretrage), pa prvi prikaz mora biti isti na serveru i u browseru.
  const [q, setQ] = useState("");
  const [sort, setSort] = useState<Sort>("random");
  // Nasumičan redosled se pravi tek u browseru (server i browser moraju prvo da prikažu isto).
  // Prvih 8 kartica ostaje na mestu: one su već na ekranu, pa bi premeštanje pomeralo sadržaj
  // pred očima posetioca (CLS). Mešaju se samo kartice ispod.
  const [mixed, setMixed] = useState<Plant[]>(plants);
  useEffect(() => setMixed([...plants.slice(0, KEEP), ...shuffle(plants.slice(KEEP))]), [plants]);
  useEffect(() => setQ(initialQ ?? ""), [initialQ]);

  const list = useMemo(() => {
    const nq = norm(q.trim());
    let out = nq ? mixed.filter((p) => norm(`${p.name} ${p.category.name}`).includes(nq)) : mixed;
    const price = (p: Plant) => effectivePrice(p) ?? Infinity;
    if (sort === "price-asc") out = [...out].sort((a, b) => price(a) - price(b));
    if (sort === "price-desc")
      out = [...out].sort((a, b) => (effectivePrice(b) ?? -1) - (effectivePrice(a) ?? -1));
    if (sort === "az") out = [...out].sort((a, b) => a.name.localeCompare(b.name, "sr"));
    return out;
  }, [mixed, q, sort]);

  return (
    <ShopLayout>
      <ShopTitle
        eyebrow="Online prodavnica"
        title="Svi proizvodi"
        text="Sve sadnice iz svih kategorija, izmešane — otkrijte nešto novo za svoje dvorište."
      >
        <div className="flex flex-wrap items-center gap-2">
          <button
            type="button"
            onClick={() => {
              setSort("random");
              setMixed(shuffle(plants));
            }}
            className="inline-flex min-h-11 items-center gap-2 rounded-full border border-border bg-card px-4 text-sm font-semibold hover:border-amber"
          >
            <Shuffle className="h-4 w-4" /> Promešaj
          </button>
          <label htmlFor="sortiranje" className="sr-only">
            Sortiranje
          </label>
          <div className="relative">
            <select
              id="sortiranje"
              value={sort}
              onChange={(e) => setSort(e.target.value as Sort)}
              className="min-h-11 cursor-pointer appearance-none rounded-full border border-border bg-card py-2 pl-4 pr-10 text-sm font-semibold hover:border-amber focus:border-spruce focus:outline-none"
            >
              <option value="random">Nasumično</option>
              <option value="price-asc">Cena: od najniže</option>
              <option value="price-desc">Cena: od najviše</option>
              <option value="az">Naziv: A–Š</option>
            </select>
            <ChevronDown
              className="pointer-events-none absolute right-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground"
              aria-hidden="true"
            />
          </div>
        </div>
      </ShopTitle>

      <div className="relative mb-6">
        <label htmlFor="pretraga-svi" className="sr-only">
          Pretraga po nazivu
        </label>
        <Search
          className="pointer-events-none absolute left-4 top-1/2 h-5 w-5 -translate-y-1/2 text-muted-foreground"
          aria-hidden="true"
        />
        <input
          id="pretraga-svi"
          type="search"
          value={q}
          onChange={(e) => setQ(e.target.value)}
          placeholder="Filtrirajte po nazivu…"
          className="h-12 w-full rounded-full border border-input bg-card pl-12 pr-12 outline-none focus:border-amber"
        />
        {q && (
          <button
            type="button"
            onClick={() => setQ("")}
            className="absolute right-1 top-1/2 grid h-11 w-11 -translate-y-1/2 place-items-center"
            aria-label="Obriši pretragu"
          >
            <X className="h-5 w-5" />
          </button>
        )}
      </div>

      <h2 className="sr-only">Spisak sadnica sa cenama</h2>
      <p className="mb-4 text-sm text-muted-foreground" aria-live="polite">
        {list.length} {list.length === 1 ? "proizvod" : "proizvoda"}
        {q.trim() && ` za „${q.trim()}”`}
      </p>

      {list.length ? (
        <div className="grid grid-cols-2 gap-3 sm:gap-5 md:grid-cols-3 xl:grid-cols-4">
          {list.map((p) => (
            <ProductCard key={p.id} p={p} />
          ))}
        </div>
      ) : (
        <div className="rounded-2xl border border-dashed border-border p-10 text-center">
          <p className="font-serif text-2xl">Nema proizvoda za ovu pretragu.</p>
          <p className="mt-2 text-muted-foreground">
            Pokušajte drugi naziv ili nas{" "}
            <Link to="/kontakt" className="link-underline font-semibold">
              pitajte direktno
            </Link>
            .
          </p>
        </div>
      )}
    </ShopLayout>
  );
}
