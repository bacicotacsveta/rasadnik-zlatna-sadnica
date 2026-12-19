import { Link } from "@tanstack/react-router";
import { ArrowUpRight } from "lucide-react";
import { useState } from "react";
import {
  discountPercent,
  formatPrice,
  isOnSale,
  plantImage,
  plantSrcSet,
  priceLabel,
  stockLabel,
  type Plant,
  type StockStatus,
} from "@/lib/catalog";
import { plantAlt } from "@/lib/seo";
import { plainText } from "@/lib/rich-text";
import { AddToCart } from "./AddToCart";
import { cn } from "@/lib/utils";

/** Oznaka „−20%” (boja šljive). */
export function SaleBadge({ p, className }: { p: Plant; className?: string }) {
  if (!isOnSale(p)) return null;
  return (
    <span
      className={cn(
        "inline-flex items-center gap-1 rounded-full bg-plum px-3 py-1 text-xs font-extrabold tracking-wide text-plum-foreground shadow-soft",
        className,
      )}
    >
      AKCIJA −{discountPercent(p)}%
    </span>
  );
}

/** Cena; na akciji prikazuje staru (precrtanu) i novu cenu. */
export function PriceTag({ p, size = "md" }: { p: Plant; size?: "md" | "lg" }) {
  const big = size === "lg";
  if (!isOnSale(p))
    return (
      <span
        className={cn(
          "font-serif font-bold tabular-nums tracking-tight",
          big ? "text-4xl" : "text-lg",
        )}
      >
        {priceLabel(p)}
      </span>
    );
  return (
    <span className="flex flex-wrap items-baseline gap-x-2">
      <span
        className={cn(
          "font-serif font-bold tabular-nums tracking-tight text-plum",
          big ? "text-4xl" : "text-lg",
        )}
      >
        {priceLabel(p)}
      </span>
      <s className={cn("tabular-nums text-muted-foreground", big ? "text-lg" : "text-sm")}>
        {formatPrice(p.price as number)}
      </s>
    </span>
  );
}

export function StockBadge({ status, className }: { status: StockStatus; className?: string }) {
  const label = stockLabel(status);
  if (!label) return null;
  return (
    <span
      className={cn(
        "inline-block rounded-full px-3 py-1 text-xs font-semibold elev-1",
        status === "out_of_stock" ? "bg-bark text-bark-foreground" : "bg-lime text-amber-foreground",
        className,
      )}
    >
      {label}
    </span>
  );
}

export function ProductImage({
  p,
  className,
  eager,
}: {
  p: Plant;
  className?: string;
  eager?: boolean;
}) {
  const src = plantImage(p);
  return (
    <img
      src={src}
      srcSet={plantSrcSet(src)}
      // Kartica: 1 kolona na telefonu, do 4 u redu na računaru.
      sizes="(min-width: 1280px) 300px, (min-width: 640px) 45vw, 92vw"
      alt={plantAlt(p)}
      width={900}
      height={900}
      loading={eager ? "eager" : "lazy"}
      decoding="async"
      className={cn(
        "h-full w-full object-cover transition-transform duration-700 ease-out group-hover:scale-[1.05]",
        className,
      )}
    />
  );
}

export function ProductCard({
  p,
  view = "grid",
  eager,
}: {
  p: Plant;
  view?: "grid" | "list";
  /** slika se učitava odmah (prvi red na stranici), ne tek kad dođe na ekran */
  eager?: boolean;
}) {
  const list = view === "list";
  const out = p.stock_status === "out_of_stock";
  const params = { kategorija: p.category.slug, sadnica: p.slug };
  // Druga slika se učitava tek kad miš prvi put pređe preko kartice.
  const [hovered, setHovered] = useState(false);
  return (
    <article
      onPointerEnter={(e) => {
        if (e.pointerType === "mouse") setHovered(true);
      }}
      className={cn(
        "group relative flex h-full rounded-[1.75rem] border border-border bg-card p-2 text-card-foreground transition-[box-shadow,transform,border-color] duration-300 hover:-translate-y-1 hover:border-spruce/30 hover:shadow-lift",
        list ? "flex-col sm:flex-row" : "flex-col",
      )}
    >
      <Link
        to="/sadnice/$kategorija/$sadnica"
        params={params}
        className={cn(
          "relative block overflow-hidden rounded-[1.35rem] bg-paper",
          list ? "aspect-square shrink-0 sm:w-56" : "aspect-square",
        )}
      >
        <ProductImage p={p} className={cn(out && "opacity-60 grayscale-[40%]")} {...(eager ? { eager } : {})} />
        {hovered && p.hover_image_url && (
          <img
            src={p.hover_image_url}
            alt=""
            width={900}
            height={900}
            decoding="async"
            className="absolute inset-0 h-full w-full scale-105 object-cover opacity-0 transition-all duration-500 ease-out group-hover:scale-100 group-hover:opacity-100"
          />
        )}
        <div className="absolute left-2.5 top-2.5 flex flex-col items-start gap-1.5">
          <SaleBadge p={p} />
          <StockBadge status={p.stock_status} />
        </div>
        <span
          aria-hidden="true"
          className="absolute bottom-2.5 right-2.5 grid h-10 w-10 translate-y-2 place-items-center rounded-full bg-background/95 text-foreground opacity-0 shadow-soft transition-all duration-300 group-hover:translate-y-0 group-hover:opacity-100"
        >
          <ArrowUpRight className="h-4 w-4" />
        </span>
      </Link>
      <div className="flex flex-1 flex-col gap-3 px-2.5 pb-2.5 pt-3.5 sm:px-3">
        <div>
          <p className="text-[0.68rem] font-bold uppercase tracking-[0.14em] text-olive">
            {p.category.name}
          </p>
          <p className="mt-1 font-serif text-[1.05rem] font-semibold leading-snug tracking-[-0.015em] sm:text-lg">
            <Link
              to="/sadnice/$kategorija/$sadnica"
              params={params}
              className="after:absolute after:inset-0 after:content-[''] focus-visible:outline-none"
            >
              {p.name}
            </Link>
          </p>
        </div>
        {list && p.description && (
          <p className="line-clamp-3 text-sm text-muted-foreground">{plainText(p.description)}</p>
        )}
        <div className="relative z-10 mt-auto flex flex-col gap-3">
          <PriceTag p={p} />
          <AddToCart p={p} />
        </div>
      </div>
    </article>
  );
}
