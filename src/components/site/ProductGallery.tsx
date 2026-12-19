import { ChevronLeft, ChevronRight, Maximize2, X } from "lucide-react";
import { useEffect, useRef, useState, type ReactNode } from "react";
import { createPortal } from "react-dom";
import { plantGallery, plantThumb, type Plant } from "@/lib/catalog";
import { plantAlt } from "@/lib/seo";
import { cn } from "@/lib/utils";

const arrow =
  "absolute top-1/2 grid h-11 w-11 -translate-y-1/2 place-items-center rounded-full bg-background/90 text-foreground shadow-soft transition-opacity disabled:opacity-0";

/**
 * Slike sadnice na stranici proizvoda: glavna, druga (sadnica/kalem) i dodatne.
 * Listanje je običan vodoravni scroll sa „snap”-om, pa radi prstom i bez JavaScripta;
 * strelice i sličice ispod samo pomeraju taj scroll.
 */
export function ProductGallery({ p, children }: { p: Plant; children?: ReactNode }) {
  const slides = plantGallery(p);
  const scroller = useRef<HTMLDivElement>(null);
  const [index, setIndex] = useState(0);
  const many = slides.length > 1;
  const [open, setOpen] = useState(false);

  useEffect(() => {
    if (!open) return;
    const prev = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpen(false);
      if (e.key === "ArrowLeft") setIndex((i) => Math.max(0, i - 1));
      if (e.key === "ArrowRight") setIndex((i) => Math.min(slides.length - 1, i + 1));
    };
    window.addEventListener("keydown", onKey);
    return () => {
      document.body.style.overflow = prev;
      window.removeEventListener("keydown", onKey);
    };
  }, [open, slides.length]);

  const closeLightbox = () => {
    setOpen(false);
    const el = scroller.current;
    if (el) el.scrollTo({ left: index * el.clientWidth, behavior: "auto" });
  };

  const go = (i: number) => {
    const el = scroller.current;
    if (!el) return;
    const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    el.scrollTo({ left: i * el.clientWidth, behavior: reduce ? "auto" : "smooth" });
  };

  return (
    <div>
      <div className="arch relative aspect-[4/5] overflow-hidden bg-muted">
        <div
          ref={scroller}
          onScroll={(e) => {
            const el = e.currentTarget;
            setIndex(Math.round(el.scrollLeft / el.clientWidth));
          }}
          className="no-scrollbar flex h-full snap-x snap-mandatory overflow-x-auto"
          {...(many ? { role: "group", "aria-label": `Slike: ${p.name}`, tabIndex: 0 } : {})}
        >
          {slides.map((src, i) => (
            <img
              key={src}
              src={src}
              alt={many ? `${plantAlt(p)} – slika ${i + 1} od ${slides.length}` : plantAlt(p)}
              width={1024}
              height={1024}
              loading={i === 0 ? "eager" : "lazy"}
              // Prva slika je najveći element na stranici proizvoda (LCP).
              fetchPriority={i === 0 ? "high" : "auto"}
              decoding="async"
              onClick={() => setOpen(true)}
              className="h-full w-full shrink-0 cursor-zoom-in snap-center object-cover"
            />
          ))}
        </div>
        {children}
        <button
          type="button"
          onClick={() => setOpen(true)}
          className="absolute bottom-3 left-3 grid h-9 w-9 place-items-center rounded-full bg-background/90 text-foreground shadow-soft transition-transform hover:scale-105"
          aria-label="Prikaži sliku preko celog ekrana"
        >
          <Maximize2 className="h-4 w-4" />
        </button>
        {many && (
          <>
            <button
              type="button"
              onClick={() => go(index - 1)}
              disabled={index === 0}
              className={cn(arrow, "left-3")}
              aria-label="Prethodna slika"
            >
              <ChevronLeft className="h-5 w-5" />
            </button>
            <button
              type="button"
              onClick={() => go(index + 1)}
              disabled={index === slides.length - 1}
              className={cn(arrow, "right-3")}
              aria-label="Sledeća slika"
            >
              <ChevronRight className="h-5 w-5" />
            </button>
            <p className="absolute bottom-3 right-3 rounded-full bg-foreground/75 px-3 py-1 text-xs font-semibold tabular-nums text-background">
              {index + 1} / {slides.length}
            </p>
          </>
        )}
      </div>
      {many && (
        <ul className="no-scrollbar mt-3 flex gap-2 overflow-x-auto p-1">
          {slides.map((src, i) => (
            <li key={src} className="shrink-0">
              <button
                type="button"
                onClick={() => go(i)}
                aria-label={`Prikaži sliku ${i + 1}`}
                aria-current={i === index}
                className={cn(
                  "block h-20 w-16 overflow-hidden rounded-xl ring-2 ring-offset-2 ring-offset-background transition-opacity",
                  i === index ? "ring-amber" : "opacity-70 ring-transparent hover:opacity-100",
                )}
              >
                <img
                  src={plantThumb(src)}
                  alt={`${plantAlt(p)} – sličica ${i + 1}`}
                  width={80}
                  height={80}
                  loading="lazy"
                  decoding="async"
                  className="h-full w-full object-cover"
                />
              </button>
            </li>
          ))}
        </ul>
      )}
      {open &&
        createPortal(
          <div
            role="dialog"
            aria-modal="true"
            aria-label={`Slika: ${p.name}`}
            className="fixed inset-0 z-[100] flex items-center justify-center bg-black/90 p-4 backdrop-blur-sm"
            onClick={closeLightbox}
          >
            <img
              src={slides[index]}
              alt={`${plantAlt(p)} – slika ${index + 1} od ${slides.length}`}
              onClick={(e) => e.stopPropagation()}
              className="block h-auto max-h-[85vh] w-auto max-w-[92vw] rounded-2xl object-contain shadow-2xl"
            />
            <button
              type="button"
              onClick={closeLightbox}
              className="absolute right-4 top-4 grid h-11 w-11 place-items-center rounded-full bg-white/90 text-black shadow-lg"
              aria-label="Zatvori"
            >
              <X className="h-5 w-5" />
            </button>
            {many && (
              <>
                <button
                  type="button"
                  onClick={(e) => {
                    e.stopPropagation();
                    setIndex((i) => Math.max(0, i - 1));
                  }}
                  disabled={index === 0}
                  className={cn(arrow, "left-4 bg-white/90 text-black")}
                  aria-label="Prethodna slika"
                >
                  <ChevronLeft className="h-5 w-5" />
                </button>
                <button
                  type="button"
                  onClick={(e) => {
                    e.stopPropagation();
                    setIndex((i) => Math.min(slides.length - 1, i + 1));
                  }}
                  disabled={index === slides.length - 1}
                  className={cn(arrow, "right-4 bg-white/90 text-black")}
                  aria-label="Sledeća slika"
                >
                  <ChevronRight className="h-5 w-5" />
                </button>
                <p className="absolute bottom-5 left-1/2 -translate-x-1/2 rounded-full bg-white/15 px-3 py-1 text-sm font-semibold tabular-nums text-white">
                  {index + 1} / {slides.length}
                </p>
              </>
            )}
          </div>,
          document.body,
        )}
    </div>
  );
}
