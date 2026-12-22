import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { zodResolver } from "@hookform/resolvers/zod";
import { Loader2, ShoppingBag } from "lucide-react";
import { useEffect, useRef, useState } from "react";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { MIN_ORDER_TOTAL } from "@/config/shop";
import { formatPrice } from "@/lib/catalog";
import { trackCommerce } from "@/lib/analytics";
import { cartImage, useCart } from "@/lib/cart";
import { placeOrder } from "@/lib/orders";
import { pageHead } from "@/lib/seo";
import { Breadcrumbs } from "@/components/site/Blocks";
import { CartSummary } from "@/components/site/Cart";
import { btn } from "@/components/site/buttons";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/placanje")({
  head: () => {
    const h = pageHead({
      title: "Plaćanje",
      description: "Unos podataka za dostavu i slanje porudžbine.",
      path: "/placanje",
    });
    return { ...h, meta: [...h.meta, { name: "robots", content: "noindex" }] };
  },
  component: Placanje,
});

// Ista pravila kao u funkciji create_order (supabase/schema.sql).
const schema = z.object({
  firstName: z.string().trim().min(1, "Unesite ime").max(60, "Ime je predugačko"),
  lastName: z.string().trim().min(1, "Unesite prezime").max(60, "Prezime je predugačko"),
  phone: z
    .string()
    .trim()
    .min(1, "Unesite broj telefona")
    .max(30, "Broj telefona je predugačak")
    .refine(
      (v) => /^\+?\d{6,15}$/.test(v.replace(/[ ./()-]/g, "")),
      "Unesite ispravan broj telefona, npr. 062 123 4567",
    ),
  // Email je opcion: prazno je dozvoljeno, a ako je upisan mora biti ispravan.
  email: z
    .string()
    .trim()
    .max(254, "Email adresa je predugačka")
    .refine(
      (v) => v === "" || z.string().email().safeParse(v).success,
      "Unesite ispravnu email adresu",
    ),
  address: z.string().trim().min(1, "Unesite adresu").max(120, "Adresa je predugačka"),
  city: z.string().trim().min(1, "Unesite grad").max(80, "Naziv grada je predugačak"),
  postalCode: z
    .string()
    .trim()
    .min(1, "Unesite poštanski broj")
    .regex(/^\d{5}$/, "Poštanski broj mora imati 5 cifara"),
  terms: z.boolean().refine((v) => v, "Potvrdite da prihvatate uslove kupovine"),
});
type Form = z.infer<typeof schema>;

const fieldClass =
  "mt-2 block w-full min-w-0 max-w-full rounded-xl border border-input bg-card px-4 py-3 text-base outline-none focus:border-amber aria-[invalid=true]:border-destructive";

const fields: {
  name: Exclude<keyof Form, "terms">;
  label: string;
  type?: string;
  autoComplete: string;
  inputMode?: "tel" | "email" | "numeric";
  placeholder?: string;
}[] = [
  { name: "firstName", label: "Ime", autoComplete: "given-name" },
  { name: "lastName", label: "Prezime", autoComplete: "family-name" },
  {
    name: "phone",
    label: "Broj telefona",
    type: "tel",
    autoComplete: "tel",
    inputMode: "tel",
    placeholder: "06x xxx xxxx",
  },
  {
    name: "email",
    label: "Email (opciono)",
    type: "email",
    autoComplete: "email",
    inputMode: "email",
    placeholder: "Za potvrdu porudžbine mejlom",
  },
  {
    name: "address",
    label: "Adresa (ulica i broj)",
    autoComplete: "street-address",
    placeholder: "npr. Kneza Miloša 12",
  },
  { name: "city", label: "Grad", autoComplete: "address-level2" },
  {
    name: "postalCode",
    label: "Poštanski broj",
    autoComplete: "postal-code",
    inputMode: "numeric",
    placeholder: "npr. 37240",
  },
];

function Placanje() {
  const { items, loaded, canCheckout, clear, refresh } = useCart();
  const navigate = useNavigate();
  const [serverError, setServerError] = useState<string | null>(null);
  const sending = useRef(false);
  const {
    register,
    handleSubmit,
    formState: { errors, isValid, isSubmitting },
  } = useForm<Form>({
    resolver: zodResolver(schema),
    mode: "onTouched",
    defaultValues: { terms: false },
  });

  useEffect(() => {
    void refresh();
  }, [refresh]);

  const available = items.filter((i) => i.available);
  const unavailable = items.length - available.length;
  const availableTotal = available.reduce((sum, item) => sum + item.price * item.qty, 0);
  const belowMinimum = availableTotal > 0 && availableTotal < MIN_ORDER_TOTAL;
  const gaItems = () =>
    available.map((i) => ({ id: i.id, name: i.name, price: i.price, qty: i.qty }));

  // Merenje: početak plaćanja, jednom po otvaranju stranice (kad je korpa učitana).
  const checkoutTracked = useRef(false);
  useEffect(() => {
    if (!loaded || checkoutTracked.current || !available.length) return;
    checkoutTracked.current = true;
    trackCommerce("begin_checkout", gaItems());
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [loaded, available.length]);

  const onSubmit = async (data: Form) => {
    if (sending.current) return; // zaštita od duplog klika
    sending.current = true;
    setServerError(null);
    try {
      const order = await placeOrder(
        data,
        available.map((i) => ({ id: i.id, qty: i.qty })),
      );
      // Broj porudžbine nije tajna (stoji i u adresi stranice „Hvala"); podaci kupca se ne šalju.
      trackCommerce("purchase", gaItems(), {
        transaction_id: String(order.order_number),
        value: order.total,
      });
      await navigate({ to: "/hvala", search: { broj: order.order_number } });
      clear();
    } catch (e) {
      setServerError(e instanceof Error ? e.message : "Porudžbina nije poslata.");
      void refresh(); // možda se u međuvremenu promenilo stanje ili cena
    } finally {
      sending.current = false;
    }
  };

  return (
    <section className="container-x pt-6 pb-20 sm:pt-8">
      <Breadcrumbs
        items={[
          { label: "Početna", to: "/" },
          { label: "Korpa", to: "/korpa" },
          { label: "Plaćanje" },
        ]}
      />
      <h1 className="display-2 mt-4">Plaćanje</h1>

      {!loaded ? (
        <p className="mt-10 text-muted-foreground" role="status">
          Učitavamo korpu…
        </p>
      ) : !canCheckout || belowMinimum ? (
        <div className="mt-10 rounded-2xl border border-dashed border-border p-10 text-center">
          <ShoppingBag className="mx-auto h-10 w-10 text-muted-foreground" aria-hidden="true" />
          <p className="mt-4 text-muted-foreground">
            {belowMinimum
              ? `Najmanja porudžbina je ${formatPrice(MIN_ORDER_TOTAL)}. Trenutno imate ${formatPrice(availableTotal)}.`
              : items.length
                ? "Sadnice iz korpe trenutno nisu dostupne."
                : "Vaša korpa je prazna, pa nema šta da se naruči."}
          </p>
          <Link to="/sadnice" className={cn(btn({ variant: "spruce" }), "mt-6")}>
            Pogledaj ponudu
          </Link>
        </div>
      ) : (
        <div className="mt-6 grid items-start gap-6 lg:mt-8 lg:grid-cols-[minmax(0,1fr)_24rem] lg:gap-10">
          <form
            onSubmit={handleSubmit(onSubmit)}
            noValidate
            className="order-2 min-w-0 rounded-2xl border border-border bg-card p-4 sm:p-8 lg:order-1"
          >
            <h2 className="font-serif text-2xl">Podaci za dostavu</h2>
            <p className="mt-2 text-sm text-muted-foreground">
              Sva polja su obavezna, osim email adrese.
            </p>
            <div className="mt-6 grid grid-cols-1 gap-4 sm:grid-cols-2 sm:gap-5">
              {fields.map((f) => {
                const error = errors[f.name]?.message;
                return (
                  <div key={f.name} className="min-w-0">
                    <label htmlFor={f.name} className="text-sm font-semibold">
                      {f.label}
                    </label>
                    <input
                      id={f.name}
                      type={f.type ?? "text"}
                      autoComplete={f.autoComplete}
                      inputMode={f.inputMode}
                      placeholder={f.placeholder}
                      className={fieldClass}
                      aria-invalid={!!error}
                      aria-describedby={error ? `${f.name}-greska` : undefined}
                      {...register(f.name)}
                    />
                    {error && (
                      <p id={`${f.name}-greska`} className="mt-1 text-sm text-destructive">
                        {error}
                      </p>
                    )}
                  </div>
                );
              })}
            </div>

            <p className="mt-6 rounded-xl bg-secondary px-4 py-3 text-sm">
              <strong>Plaćanje pouzećem.</strong> Ukupan iznos plaćate kuriru kada preuzmete
              sadnice. Cena dostave nije uračunata — dogovaramo je telefonom pre slanja.
            </p>
            <p className="mt-3 text-sm text-muted-foreground">
              Najmanja porudžbina je {formatPrice(MIN_ORDER_TOTAL)}.
            </p>

            <label className="mt-5 flex items-start gap-3 text-sm">
              <input
                type="checkbox"
                className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--spruce)]"
                aria-invalid={!!errors.terms}
                {...register("terms")}
              />
              <span className="min-w-0 break-words">
                Pročitao/la sam i prihvatam{" "}
                <Link to="/uslovi-koriscenja" target="_blank" className="font-semibold underline">
                  Uslove korišćenja i kupovine
                </Link>{" "}
                i upoznat/a sam sa{" "}
                <Link
                  to="/politika-privatnosti"
                  target="_blank"
                  className="font-semibold underline"
                >
                  Politikom privatnosti
                </Link>
                .
              </span>
            </label>
            {errors.terms && (
              <p className="mt-1 text-sm text-destructive">{errors.terms.message}</p>
            )}

            {serverError && (
              <p className="mt-4 text-sm text-destructive" role="alert">
                {serverError}
              </p>
            )}

            <button
              type="submit"
              disabled={!isValid || isSubmitting}
              className={cn(btn({ variant: "amber", size: "lg" }), "mt-6 w-full sm:w-auto")}
            >
              {isSubmitting && <Loader2 className="h-5 w-5 animate-spin" />}
              {isSubmitting ? "Šaljemo porudžbinu…" : "Naruči"}
            </button>
            {!isValid && (
              <p className="mt-2 text-sm text-muted-foreground">
                Popunite sva polja i prihvatite uslove da biste poslali porudžbinu.
              </p>
            )}
          </form>

          <aside
            aria-label="Rezime porudžbine"
            className="order-1 min-w-0 rounded-2xl border border-border bg-card p-4 sm:p-6 lg:sticky lg:top-24 lg:order-2"
          >
            <h2 className="font-serif text-2xl">Vaša porudžbina</h2>
            <ul className="mt-4 divide-y divide-border">
              {available.map((i) => (
                <li key={i.id} className="flex items-center gap-3 py-3">
                  <img
                    src={cartImage(i)}
                    alt={i.name}
                    width={96}
                    height={112}
                    loading="lazy"
                    className="h-14 w-12 shrink-0 rounded-lg object-cover"
                  />
                  <div className="min-w-0 flex-1">
                    <p className="truncate text-sm font-medium">{i.name}</p>
                    <p className="text-xs text-muted-foreground">
                      {i.qty} × {formatPrice(i.price)}
                    </p>
                  </div>
                  <span className="shrink-0 text-sm font-semibold tabular-nums">
                    {formatPrice(i.price * i.qty)}
                  </span>
                </li>
              ))}
            </ul>
            {unavailable > 0 && (
              <p className="mt-2 text-sm text-destructive">
                Nedostupnih sadnica u korpi: {unavailable}. One neće biti naručene.
              </p>
            )}
            <CartSummary className="mt-4 border-t border-border pt-4" />
            <Link
              to="/korpa"
              className="mt-4 inline-flex min-h-11 items-center text-sm font-semibold link-underline"
            >
              Izmeni korpu
            </Link>
          </aside>
        </div>
      )}
    </section>
  );
}
