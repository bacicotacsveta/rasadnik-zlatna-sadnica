import { createFileRoute, Link } from "@tanstack/react-router";
import { AnimatePresence, motion } from "framer-motion";
import { ArrowRight, Search, X } from "lucide-react";
import { useMemo, useState } from "react";
import { categoryImage, fetchPlants, useCategories } from "@/lib/catalog";
import { pageHead, breadcrumbLd, webPageLd } from "@/lib/seo";
import { PageIntro, CtaBanner } from "@/components/site/Blocks";
import { Reveal } from "@/components/site/Reveal";
import { ProductCard } from "@/components/site/ProductCard";
import { cn } from "@/lib/utils";

const TITLE = "Sadnice – sve kategorije i cene";
const DESCRIPTION =
  "Sve kategorije sadnica rasadnika Zlatna Sadnica: voće, vinova loza, jagodičasto i bobičasto voće, ruže, stare sorte i ukrasno bilje, sa cenama.";

export const Route = createFileRoute("/sadnice/")({
  loader: async () => ({ plants: await fetchPlants() }),
  head: () =>
    pageHead({
      title: TITLE,
      description: DESCRIPTION,
      path: "/sadnice",
      jsonLd: [
        breadcrumbLd([
          { name: "Početna", path: "/" },
          { name: "Sadnice", path: "/sadnice" },
        ]),
        webPageLd("CollectionPage", { path: "/sadnice", name: TITLE, description: DESCRIPTION }),
      ],
    }),
  component: Ponuda,
  errorComponent: () => (
    <div className="container-x py-20">
      <h1 className="display-2">Ponuda se trenutno ne može učitati.</h1>
      <p className="mt-4 text-muted-foreground">Pokušajte ponovo za koji trenutak.</p>
    </div>
  ),
});

const norm = (s: string) =>
  s
    .toLowerCase()
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/đ/g, "dj");

function Ponuda() {
  const { plants } = Route.useLoaderData();
  const categories = useCategories();
  const [q, setQ] = useState("");
  // Slika kategorije: fotografija prve sadnice iz nje (ili iz njenih podkategorija); inače slika kategorije.
  const imageFor = (c: (typeof categories)[number]) => {
    const slugs = new Set([c.slug, ...c.children.map((x) => x.slug)]);
    return (
      plants.find((p) => p.image_url && slugs.has(p.category.slug))?.image_url ??
      c.children.find((x) => x.image_url)?.image_url ??
      categoryImage(c)
    );
  };
  const active = q.trim().length > 1;
  const results = useMemo(() => {
    const nq = norm(q.trim());
    return plants.filter((p) => norm(`${p.name} ${p.category.name}`).includes(nq));
  }, [q, plants]);

  return (
    <>
      <PageIntro
        eyebrow="Naša ponuda"
        title={
          <>
            Sve vrste voćnih i loznih sadnica, ukrasnog bilja, južnog voća{" "}
            <span className="hand text-olive">i još mnogo više</span>
          </>
        }
        crumbs={[{ label: "Početna", to: "/" }, { label: "Sadnice" }]}
      >
        <p>
          Izaberite kategoriju ili pretražite sadnice po nazivu. Uz svaku sadnicu vidite cenu i da
          li je trenutno na stanju.
        </p>
      </PageIntro>

      <section className="container-x">
        <div className="sticky top-14 z-30 -mx-5 bg-background/95 px-5 py-4 backdrop-blur sm:mx-0 sm:rounded-2xl sm:border sm:border-border sm:px-6">
          <label htmlFor="pretraga" className="sr-only">
            Pretraga sadnica po nazivu
          </label>
          <div className="relative">
            <Search
              className="pointer-events-none absolute left-4 top-1/2 h-5 w-5 -translate-y-1/2 text-muted-foreground"
              aria-hidden="true"
            />
            <input
              id="pretraga"
              type="search"
              value={q}
              onChange={(e) => setQ(e.target.value)}
              placeholder="Pretražite: jabuka, malina, ruža…"
              className="h-14 w-full rounded-full border border-input bg-card pl-12 pr-12 text-base outline-none focus:border-amber"
            />
            {q && (
              <button
                type="button"
                onClick={() => setQ("")}
                className="absolute right-2 top-1/2 grid h-11 w-11 -translate-y-1/2 place-items-center"
                aria-label="Obriši pretragu"
              >
                <X className="h-5 w-5" />
              </button>
            )}
          </div>
        </div>

        <div aria-live="polite">
          <AnimatePresence mode="wait">
            {active ? (
              <motion.div
                key="res"
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
                className="py-10"
              >
                <p className="text-sm text-muted-foreground">
                  Pronađeno: <strong className="text-foreground">{results.length}</strong>
                </p>
                {results.length ? (
                  <div className="mt-6 grid gap-5 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
                    {results.map((p) => (
                      <ProductCard key={p.id} p={p} />
                    ))}
                  </div>
                ) : (
                  <p className="mt-6 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
                    Nismo pronašli tu sadnicu u katalogu. Pozovite nas — možda je imamo u rasadniku
                    ili znamo ko je ima.
                  </p>
                )}
              </motion.div>
            ) : categories.length ? (
              <motion.ul
                key="cats"
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
                className="divide-y divide-border py-10"
              >
                {categories.map((c, i) => (
                  <Reveal as="li" key={c.id} className="group">
                    <Link
                      to="/sadnice/$kategorija"
                      params={{ kategorija: c.slug }}
                      className={cn(
                        "grid items-center gap-6 py-8 md:grid-cols-[1fr_1.2fr]",
                        i % 2 && "md:[&>*:first-child]:order-2",
                      )}
                    >
                      <div
                        className={cn(
                          "relative aspect-[16/10] overflow-hidden bg-muted",
                          i % 2 ? "rounded-[2rem] rounded-tl-[7rem]" : "arch aspect-[16/11]",
                        )}
                      >
                        <img
                          src={imageFor(c)}
                          alt={c.name}
                          width={1024}
                          height={1024}
                          loading={i < 1 ? "eager" : "lazy"}
                          className="absolute inset-0 h-full w-full object-cover transition-transform duration-[1.4s] group-hover:scale-[1.06]"
                        />
                      </div>
                      <div>
                        <p className="eyebrow text-olive">
                          {String(i + 1).padStart(2, "0")} · {c.plantCount} u ponudi
                        </p>
                        <h2 className="display-2 mt-3">{c.name}</h2>
                        {c.description && (
                          <p className="mt-4 max-w-lg text-muted-foreground">{c.description}</p>
                        )}
                        <span className="mt-6 inline-flex min-h-11 items-center gap-2 font-semibold link-underline">
                          Pogledaj {c.name.toLowerCase()}{" "}
                          <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
                        </span>
                      </div>
                    </Link>
                  </Reveal>
                ))}
              </motion.ul>
            ) : (
              <p className="my-10 rounded-2xl border border-dashed border-border p-10 text-center text-muted-foreground">
                Ponuda se trenutno ažurira. Pozovite nas za informacije o sadnicama.
              </p>
            )}
          </AnimatePresence>
        </div>
      </section>
      <section className="container-x pb-16" aria-labelledby="sve-kategorije">
        <h2 id="sve-kategorije" className="display-2">
          Sve kategorije i podkategorije
        </h2>
        <ul className="mt-8 grid gap-x-10 gap-y-8 sm:grid-cols-2 lg:grid-cols-3">
          {categories.map((c) => (
            <li key={c.id}>
              <Link
                to="/sadnice/$kategorija"
                params={{ kategorija: c.slug }}
                className="font-serif text-xl link-underline"
              >
                {c.name}
              </Link>
              <span className="ml-2 text-sm text-muted-foreground">({c.plantCount})</span>
              {c.children.length > 0 && (
                <ul className="mt-2 space-y-1 text-muted-foreground">
                  {/* Prazne podkategorije se ne nabrajaju (nemaju šta da ponude ni kupcu ni pretraživaču). */}
                  {c.children
                    .filter((x) => x.plantCount > 0)
                    .map((x) => (
                      <li key={x.id}>
                        <Link
                          to="/sadnice/$kategorija"
                          params={{ kategorija: x.slug }}
                          className="link-underline"
                        >
                          {x.name}
                        </Link>{" "}
                        <span className="text-sm">({x.plantCount})</span>
                      </li>
                    ))}
                </ul>
              )}
            </li>
          ))}
        </ul>
        <p className="mt-10 text-muted-foreground">
          Tražite određenu sortu? Pogledajte{" "}
          <Link to="/svi-artikli" className="font-semibold link-underline">
            spisak svih proizvoda
          </Link>
          ,{" "}
          <Link to="/akcija" className="font-semibold link-underline">
            proizvode na akciji
          </Link>{" "}
          ili{" "}
          <Link to="/saveti" className="font-semibold link-underline">
            savete za sadnju
          </Link>
          .
        </p>
      </section>
      <CtaBanner
        title="Niste sigurni šta vam treba?"
        text="Pozovite nas i opišite prostor. Predložićemo sadnice koje će tu zaista uspeti."
      />
    </>
  );
}
