import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { Phone } from "lucide-react";
import { site } from "@/config/site";
import { formatDateTime } from "@/lib/admin-orders";
import { formatPrice } from "@/lib/catalog";
import { fetchPublicOrder, publicStatusLabel } from "@/lib/orders";
import { btn } from "@/components/site/buttons";

// Stranica koju kupac otvara skeniranjem QR koda (sa stranice „Hvala” ili iz mejla).
// Id u adresi je tajni ključ porudžbine: podaci se učitavaju tek u pregledaču,
// stranica se ne indeksira, a analitika se na njoj ne učitava (Analytics.tsx).
export const Route = createFileRoute("/porudzbina/$id")({
  head: () => ({
    meta: [
      { title: `Vaša porudžbina | ${site.name}` },
      { name: "robots", content: "noindex, nofollow" },
      { name: "referrer", content: "no-referrer" },
    ],
  }),
  component: Porudzbina,
});

function Porudzbina() {
  const { id } = Route.useParams();
  const order = useQuery({
    queryKey: ["porudzbina", id],
    queryFn: () => fetchPublicOrder(id),
    retry: 1,
  });
  const o = order.data;

  return (
    <section className="container-x pt-10 pb-24">
      <div className="mx-auto max-w-2xl">
        {order.isPending ? (
          <p className="py-16 text-center text-muted-foreground" role="status">
            Učitavanje porudžbine…
          </p>
        ) : order.isError ? (
          <div className="py-16 text-center" role="alert">
            <h1 className="display-3">Porudžbina se nije učitala</h1>
            <p className="mt-3 text-muted-foreground">{order.error.message}</p>
            <button
              type="button"
              onClick={() => void order.refetch()}
              className={`${btn({ variant: "spruce" })} mt-6`}
            >
              Pokušaj ponovo
            </button>
          </div>
        ) : !o ? (
          <div className="py-16 text-center">
            <h1 className="display-3">Porudžbinu nismo pronašli</h1>
            <p className="mt-3 text-muted-foreground">
              Link nije ispravan ili porudžbina više ne postoji. Za sva pitanja pozovite nas na{" "}
              {site.phone}.
            </p>
            <Link to="/" className={`${btn({ variant: "outline" })} mt-6`}>
              Na početnu
            </Link>
          </div>
        ) : (
          <>
            <p className="eyebrow text-muted-foreground">Vaša porudžbina</p>
            <div className="mt-2 flex flex-wrap items-center justify-between gap-3">
              <h1 className="display-2">#{o.order_number}</h1>
              <span className="rounded-full bg-secondary px-4 py-1.5 text-sm font-semibold text-secondary-foreground">
                {publicStatusLabel[o.status] ?? o.status}
              </span>
            </div>
            <p className="mt-2 text-sm text-muted-foreground">
              Naručeno: {formatDateTime(o.created_at)}
            </p>

            <h2 className="eyebrow mt-10 text-muted-foreground">Naručene sadnice</h2>
            <ul className="mt-3 divide-y divide-border border-y border-border">
              {o.items.map((i, n) => (
                <li
                  key={`${n}-${i.plant_name}`}
                  className="flex items-start justify-between gap-4 py-3"
                >
                  <div className="min-w-0">
                    <p className="font-medium">{i.plant_name}</p>
                    <p className="text-sm text-muted-foreground">
                      {i.quantity} × {formatPrice(i.unit_price)}
                    </p>
                  </div>
                  <span className="shrink-0 font-semibold tabular-nums">
                    {formatPrice(i.line_total)}
                  </span>
                </li>
              ))}
            </ul>
            <dl className="mt-4 space-y-2 text-sm">
              <div className="flex justify-between gap-4">
                <dt className="text-muted-foreground">Međuzbir</dt>
                <dd className="font-semibold tabular-nums">{formatPrice(o.subtotal)}</dd>
              </div>
              <div className="flex justify-between gap-4">
                <dt className="text-muted-foreground">Dostava</dt>
                <dd className="font-semibold tabular-nums">
                  {o.shipping_cost > 0 ? formatPrice(o.shipping_cost) : "dogovara se telefonom"}
                </dd>
              </div>
              <div className="flex items-baseline justify-between gap-4 border-t border-border pt-3">
                <dt className="font-semibold uppercase tracking-[0.12em]">Ukupno</dt>
                <dd className="font-serif text-3xl tabular-nums">{formatPrice(o.total)}</dd>
              </div>
            </dl>

            <h2 className="eyebrow mt-10 text-muted-foreground">Dostava i plaćanje</h2>
            <div className="mt-3 rounded-2xl border border-border bg-card p-5">
              <p className="font-semibold">
                {o.first_name} {o.last_name}
              </p>
              <p className="mt-1 text-sm text-muted-foreground">
                {o.address}
                <br />
                {o.postal_code} {o.city}
              </p>
              <p className="mt-4 border-t border-border pt-4 text-sm">
                <strong>Plaćanje pouzećem.</strong> Iznos plaćate kuriru kada preuzmete sadnice.
              </p>
            </div>

            <a href={site.phoneHref} className={`${btn({ variant: "outline" })} mt-8`}>
              <Phone className="h-4 w-4" />
              Pitanje o porudžbini? {site.phone}
            </a>
          </>
        )}
      </div>
    </section>
  );
}
