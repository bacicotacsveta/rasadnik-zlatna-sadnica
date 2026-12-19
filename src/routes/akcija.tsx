import { createFileRoute, Link } from "@tanstack/react-router";
import { BadgePercent } from "lucide-react";
import { discountPercent, fetchPlants } from "@/lib/catalog";
import { pageHead, breadcrumbLd } from "@/lib/seo";
import { ProductCard } from "@/components/site/ProductCard";
import { ShopLayout, ShopTitle } from "@/components/site/ShopLayout";
import { btn } from "@/components/site/buttons";

export const Route = createFileRoute("/akcija")({
  loader: async () => {
    const plants = await fetchPlants({ onSale: true });
    // Najveći popust prvi.
    return { plants: [...plants].sort((a, b) => discountPercent(b) - discountPercent(a)) };
  },
  head: () =>
    pageHead({
      title: "Proizvodi na akciji — sadnice po akcijskim cenama",
      description:
        "Sadnice na akciji u rasadniku Zlatna Sadnica: voće, vinova loza, ruže i ukrasno bilje po akcijskim cenama. Dostava u celoj Srbiji, plaćanje pouzećem.",
      path: "/akcija",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Proizvodi na akciji", path: "/akcija" },
        ]),
      ],
    }),
  component: SalePage,
  errorComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Akcije se trenutno ne mogu učitati.</h1>
      <p className="mt-4 text-muted-foreground">Pokušajte ponovo za koji trenutak.</p>
    </div>
  ),
});

function SalePage() {
  const { plants } = Route.useLoaderData();
  const best = plants[0] ? discountPercent(plants[0]) : 0;
  return (
    <ShopLayout>
      <div className="relative mb-6 overflow-hidden rounded-[2.5rem] bg-plum p-6 text-plum-foreground sm:p-8">
        <BadgePercent
          className="absolute -right-6 -top-6 h-40 w-40 opacity-15"
          aria-hidden="true"
        />
        <p className="eyebrow opacity-80">Akcija traje dok traju zalihe</p>
        <p className="mt-2 font-serif text-3xl sm:text-4xl">
          {best > 0 ? `Akcija do −${best}%` : "Akcija na odabrane sadnice"}
        </p>
      </div>
      <ShopTitle
        title="Proizvodi na akciji"
        text="Sve sadnice koje su trenutno na akciji. Svaka ostaje i u svojoj kategoriji, sa oznakom akcije."
      />
      <h2 className="sr-only">Spisak sadnica na akciji</h2>
      {plants.length ? (
        <div className="grid grid-cols-2 gap-3 sm:gap-5 md:grid-cols-3 xl:grid-cols-4">
          {plants.map((p) => (
            <ProductCard key={p.id} p={p} />
          ))}
        </div>
      ) : (
        <div className="rounded-2xl border border-dashed border-border p-10 text-center">
          <p className="font-serif text-2xl">Trenutno nema proizvoda na akciji.</p>
          <p className="mt-2 text-muted-foreground">
            Nove akcije stižu uskoro — pogledajte celu ponudu.
          </p>
          <Link to="/svi-artikli" className={`${btn({ variant: "spruce" })} mt-5`}>
            Svi proizvodi
          </Link>
        </div>
      )}
    </ShopLayout>
  );
}
