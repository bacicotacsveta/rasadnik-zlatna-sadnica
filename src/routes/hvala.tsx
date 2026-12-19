import { createFileRoute, Link } from "@tanstack/react-router";
import { Check } from "lucide-react";
import { QRCodeSVG } from "qrcode.react";
import { useEffect, useState } from "react";
import { site } from "@/config/site";
import { orderPath, rememberedOrderId } from "@/lib/orders";
import { pageHead } from "@/lib/seo";
import { btn } from "@/components/site/buttons";

export const Route = createFileRoute("/hvala")({
  // ?broj=1001 — broj porudžbine koji je vratila baza (0 ako nije prosleđen)
  validateSearch: (search: Record<string, unknown>): { broj: number } => {
    const n = Number(search["broj"]);
    return { broj: Number.isInteger(n) && n > 0 ? n : 0 };
  },
  head: () => {
    const h = pageHead({
      title: "Hvala na porudžbini",
      description: "Vaša porudžbina je primljena.",
      path: "/hvala",
    });
    return { ...h, meta: [...h.meta, { name: "robots", content: "noindex" }] };
  },
  component: Hvala,
});

function Hvala() {
  const { broj } = Route.useSearch();
  // Link ka porudžbini za QR kod; id je zapamćen pri slanju (sessionStorage, samo u pregledaču).
  const [orderLink, setOrderLink] = useState<{ path: string; url: string } | null>(null);
  useEffect(() => {
    const id = broj > 0 ? rememberedOrderId(broj) : null;
    if (id) setOrderLink({ path: orderPath(id), url: window.location.origin + orderPath(id) });
  }, [broj]);

  return (
    <section className="container-x pt-16 pb-24 text-center">
      <span className="mx-auto grid h-16 w-16 place-items-center rounded-full bg-spruce text-spruce-foreground">
        <Check className="h-8 w-8" />
      </span>
      <h1 className="display-2 mt-6">Hvala na porudžbini!</h1>
      {broj > 0 && (
        <p className="mt-4 text-lg">
          Broj vaše porudžbine: <strong className="font-serif text-2xl">#{broj}</strong>
        </p>
      )}
      <p className="mx-auto mt-4 max-w-xl text-muted-foreground">
        Porudžbina je primljena. Sadnice plaćate pouzećem — kuriru, kada ih preuzmete. Za sva
        pitanja pozovite nas na {site.phone}.
      </p>
      {orderLink && (
        <div className="mx-auto mt-8 max-w-sm rounded-2xl border border-border bg-card p-6 elev-1">
          <h2 className="font-sans text-lg font-bold">QR kod vaše porudžbine</h2>
          <p className="mt-1 text-sm text-muted-foreground">
            Skenirajte ga kamerom telefona i otvoriće se cela porudžbina. Ako ste uneli email, isti
            kod stiže vam i mejlom.
          </p>
          <QRCodeSVG
            value={orderLink.url}
            size={220}
            marginSize={2}
            title={`QR kod porudžbine ${broj}`}
            className="mx-auto mt-4 h-auto w-full max-w-[220px] rounded-xl"
          />
          {/* običan link (puno učitavanje), da adresa sa id-em ne ode u analitiku */}
          <a href={orderLink.path} className={`${btn({ variant: "outline", size: "sm" })} mt-4`}>
            Pogledaj porudžbinu
          </a>
        </div>
      )}
      <div className="mt-8 flex flex-wrap justify-center gap-3">
        <Link to="/sadnice" className={btn({ variant: "spruce" })}>
          Nastavi kupovinu
        </Link>
        <Link to="/" className={btn({ variant: "outline" })}>
          Na početnu
        </Link>
      </div>
    </section>
  );
}
