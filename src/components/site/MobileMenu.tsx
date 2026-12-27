import { Link, useNavigate } from "@tanstack/react-router";
import { AnimatePresence, motion, type Variants } from "framer-motion";
import {
  ArrowLeft,
  ArrowUpRight,
  ChevronRight,
  HandCoins,
  Mail,
  Phone,
  Search,
  ShieldCheck,
  ShoppingBag,
  Sprout,
  Truck,
  X,
} from "lucide-react";
import { useState, type FormEvent } from "react";
import { formatPrice, useCategories, type Category } from "@/lib/catalog";
import { useCart } from "@/lib/cart";
import { site } from "@/config/site";
import { mainNav } from "@/site-routes";
import { cn } from "@/lib/utils";
import { AllIcon, CategoryIcon, SaleIcon } from "./CategoryIcon";

type Tab = "proizvodi" | "info";

const list: Variants = { show: { transition: { staggerChildren: 0.035, delayChildren: 0.05 } } };
const item: Variants = {
  hidden: { opacity: 0, y: 14, scale: 0.97 },
  show: { opacity: 1, y: 0, scale: 1, transition: { type: "spring", stiffness: 380, damping: 30 } },
};

/**
 * Mobilni meni preko celog ekrana (desno). Zaglavlje sa pretragom i korpom, tabovi
 * Proizvodi / Informacije, kategorije kao foto-pločice; kategorija sa podkategorijama
 * otvara poseban ekran (drill-down). Dno: poziv i mejl.
 */
export function MobileMenu({ onClose }: { onClose: () => void }) {
  const categories = useCategories();
  const [tab, setTab] = useState<Tab>("proizvodi");
  const [parent, setParent] = useState<Category | null>(null);

  return (
    <motion.div
      className="fixed inset-0 z-[60] lg:hidden"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0, transition: { delay: 0.1 } }}
    >
      <button
        type="button"
        aria-label="Zatvori meni"
        onClick={onClose}
        className="absolute inset-0 bg-bark/60 backdrop-blur-[2px]"
      />
      <motion.div
        role="dialog"
        aria-modal="true"
        aria-label="Meni"
        initial={{ x: "100%" }}
        animate={{ x: 0 }}
        exit={{ x: "100%" }}
        transition={{ type: "spring", stiffness: 320, damping: 34 }}
        className="absolute inset-y-0 right-0 flex w-full max-w-md flex-col overflow-hidden bg-paper shadow-2xl"
      >
        <Hero onClose={onClose} />

        {/* Tabovi kao segmentirani prekidač */}
        <div className="relative z-10 -mt-6 px-5">
          <div
            role="tablist"
            className="grid grid-cols-2 rounded-2xl bg-card p-1 shadow-lift ring-1 ring-black/5"
          >
            {(
              [
                ["proizvodi", "Proizvodi"],
                ["info", "Informacije"],
              ] as const
            ).map(([id, label]) => (
              <button
                key={id}
                type="button"
                role="tab"
                aria-selected={tab === id}
                onClick={() => {
                  setTab(id);
                  setParent(null);
                }}
                className={cn(
                  "relative h-11 rounded-xl text-sm font-bold transition-colors",
                  tab === id ? "text-spruce-foreground" : "text-muted-foreground",
                )}
              >
                {tab === id && (
                  <motion.span
                    layoutId="mm-tab"
                    className="absolute inset-0 rounded-xl bg-spruce"
                    transition={{ type: "spring", stiffness: 420, damping: 34 }}
                  />
                )}
                <span className="relative">{label}</span>
              </button>
            ))}
          </div>
        </div>

        <div className="relative flex-1 overflow-y-auto overscroll-contain">
          <AnimatePresence mode="wait" initial={false}>
            {tab === "info" ? (
              <InfoPanel key="info" onClose={onClose} />
            ) : parent ? (
              <SubPanel
                key={`sub-${parent.slug}`}
                parent={parent}
                onBack={() => setParent(null)}
                onClose={onClose}
              />
            ) : (
              <motion.div
                key="cats"
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                exit={{ opacity: 0, x: -20 }}
                transition={{ duration: 0.18 }}
                className="px-5 pb-6 pt-5"
              >
                {/* Istaknuto: akcija preko cele širine */}
                <Link
                  to="/akcija"
                  onClick={onClose}
                  className="flex items-center gap-4 rounded-3xl bg-plum p-4 text-plum-foreground"
                >
                  <span className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-white/15">
                    <SaleIcon className="h-6 w-6" />
                  </span>
                  <span className="flex-1">
                    <span className="block text-xs font-bold uppercase tracking-wider text-white/70">
                      Popusti dok traju zalihe
                    </span>
                    <span className="block font-serif text-xl leading-tight">
                      Proizvodi na akciji
                    </span>
                  </span>
                  <ArrowUpRight className="h-5 w-5" />
                </Link>

                <div className="mb-3 mt-6 flex items-end justify-between">
                  <p className="font-serif text-xl">Kategorije</p>
                  <Link
                    to="/svi-artikli"
                    onClick={onClose}
                    className="inline-flex items-center gap-1 text-sm font-bold text-spruce"
                  >
                    Svi proizvodi
                    <ChevronRight className="h-4 w-4" />
                  </Link>
                </div>

                <motion.ul
                  variants={list}
                  initial="hidden"
                  animate="show"
                  className="grid grid-cols-2 gap-2.5"
                >
                  <motion.li variants={item}>
                    <Link
                      to="/svi-artikli"
                      onClick={onClose}
                      className="flex h-full flex-col justify-between rounded-3xl bg-lime p-3.5 text-bark active:scale-[0.98]"
                    >
                      <AllIcon className="h-14 w-14 ring-2! ring-white/60!" />
                      <span className="mt-3 block font-bold leading-snug">Cela ponuda</span>
                    </Link>
                  </motion.li>
                  {categories.map((c) => (
                    <motion.li key={c.id} variants={item}>
                      {c.children.length ? (
                        <Tile
                          slug={c.slug}
                          name={c.name}
                          more={c.children.length}
                          onClick={() => setParent(c)}
                        />
                      ) : (
                        <Tile slug={c.slug} name={c.name} onClick={onClose} />
                      )}
                    </motion.li>
                  ))}
                </motion.ul>

                <Perks />
              </motion.div>
            )}
          </AnimatePresence>
        </div>

        <Footer />
      </motion.div>
    </motion.div>
  );
}

/** Tamno-zeleno zaglavlje: pozdrav, korpa, zatvaranje i pretraga. */
function Hero({ onClose }: { onClose: () => void }) {
  const { count, subtotal, setOpen } = useCart();
  return (
    <div className="relative overflow-hidden bg-spruce px-5 pb-10 pt-4 text-spruce-foreground">
      <div className="relative flex items-center gap-2">
        <span className="inline-flex items-center gap-1.5 rounded-full bg-white/10 px-3 py-1.5 text-[0.7rem] font-bold uppercase tracking-[0.16em] text-lime">
          <Sprout className="h-3.5 w-3.5" aria-hidden="true" />
          {site.shortName}
        </span>
        <button
          type="button"
          onClick={() => {
            onClose();
            setOpen(true);
          }}
          aria-label={`Korpa: ${count} kom, ukupno ${formatPrice(subtotal)}`}
          className="ml-auto inline-flex h-11 items-center gap-2 rounded-full bg-white/10 pl-3 pr-4 text-sm font-bold tabular-nums transition-colors hover:bg-white/20"
        >
          <span className="relative">
            <ShoppingBag className="h-5 w-5" />
            {count > 0 && (
              <span className="absolute -right-2 -top-2 grid h-4 min-w-4 place-items-center rounded-full bg-lime px-1 text-[0.6rem] text-bark">
                {count}
              </span>
            )}
          </span>
          {formatPrice(subtotal)}
        </button>
        <button
          type="button"
          onClick={onClose}
          aria-label="Zatvori meni"
          className="grid h-11 w-11 place-items-center rounded-full bg-lime text-bark transition-transform active:scale-95"
        >
          <X className="h-5 w-5" />
        </button>
      </div>
      <p className="mt-5 font-serif text-3xl leading-tight">
        Šta sadite <span className="italic text-lime">ove sezone?</span>
      </p>
      <MenuSearch onDone={onClose} />
    </div>
  );
}

function MenuSearch({ onDone }: { onDone: () => void }) {
  const navigate = useNavigate();
  const [q, setQ] = useState("");
  const submit = (e: FormEvent) => {
    e.preventDefault();
    const term = q.trim();
    navigate({ to: "/svi-artikli", search: term ? { q: term } : {} });
    onDone();
  };
  return (
    <form
      role="search"
      onSubmit={submit}
      className="mt-4 flex h-14 w-full items-center gap-2 overflow-hidden rounded-2xl bg-white p-1.5 pl-4 text-foreground shadow-lg ring-2 ring-transparent transition-shadow focus-within:ring-lime"
    >
      <label htmlFor="pretraga-m" className="sr-only">
        Pretraga sadnica
      </label>
      <Search className="h-5 w-5 shrink-0 text-spruce" aria-hidden="true" />
      <input
        id="pretraga-m"
        type="text"
        inputMode="search"
        enterKeyHint="search"
        autoComplete="off"
        value={q}
        onChange={(e) => setQ(e.target.value)}
        placeholder="Trešnja, ruža, malina…"
        className="h-full min-w-0 flex-1 bg-transparent text-base text-foreground outline-none placeholder:text-muted-foreground"
      />
      {q && (
        <button
          type="button"
          onClick={() => setQ("")}
          aria-label="Obriši pretragu"
          className="grid h-8 w-8 shrink-0 place-items-center rounded-full text-muted-foreground hover:bg-muted"
        >
          <X className="h-4 w-4" />
        </button>
      )}
      <button
        type="submit"
        className="inline-flex h-full shrink-0 items-center gap-1.5 rounded-xl bg-lime px-4 text-sm font-bold text-bark transition-colors hover:bg-lime/85 active:scale-95"
      >
        Traži
      </button>
    </form>
  );
}

/** Foto-pločica kategorije: link, ili dugme koje otvara podkategorije (kad je `more` zadat). */
function Tile({
  slug,
  name,
  more,
  onClick,
}: {
  slug: string;
  name: string;
  more?: number;
  onClick: () => void;
}) {
  const body = (
    <>
      <span className="flex w-full items-start justify-between gap-2">
        <CategoryIcon slug={slug} className="h-14 w-14 shrink-0 bg-paper! text-spruce" />
        {more ? (
          <span className="rounded-full bg-lime/25 px-2 py-0.5 text-xs font-bold text-olive">
            +{more}
          </span>
        ) : null}
      </span>
      <span className="mt-3 flex w-full items-end justify-between gap-1">
        <span className="text-sm font-semibold leading-snug">{name}</span>
        <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
      </span>
    </>
  );
  const cls =
    "flex h-full w-full flex-col items-start justify-between rounded-3xl bg-card p-3.5 text-left ring-1 ring-border transition-all hover:ring-spruce/50 active:scale-[0.98]";
  return more ? (
    <button
      type="button"
      onClick={onClick}
      aria-label={`${name}: ${more} podkategorija`}
      className={cls}
    >
      {body}
    </button>
  ) : (
    <Link
      to="/sadnice/$kategorija"
      params={{ kategorija: slug }}
      onClick={onClick}
      className={cls}
      activeProps={{ className: "ring-2! ring-spruce! bg-spruce/5" }}
    >
      {body}
    </Link>
  );
}

function SubPanel({
  parent,
  onBack,
  onClose,
}: {
  parent: Category;
  onBack: () => void;
  onClose: () => void;
}) {
  return (
    <motion.div
      initial={{ opacity: 0, x: 24 }}
      animate={{ opacity: 1, x: 0 }}
      exit={{ opacity: 0, x: 24 }}
      transition={{ duration: 0.18 }}
      className="px-5 pb-6 pt-5"
    >
      <button
        type="button"
        onClick={onBack}
        className="inline-flex min-h-10 items-center gap-2 rounded-full bg-card px-4 text-sm font-bold text-spruce ring-1 ring-border"
      >
        <ArrowLeft className="h-4 w-4" />
        Sve kategorije
      </button>

      <Link
        to="/sadnice/$kategorija"
        params={{ kategorija: parent.slug }}
        onClick={onClose}
        className="group mt-4 flex items-center gap-4 rounded-3xl bg-gradient-to-br from-spruce to-olive p-4 text-spruce-foreground"
      >
        <CategoryIcon
          slug={parent.slug}
          className="h-16 w-16 shrink-0 bg-paper! ring-2! ring-white/40!"
        />
        <span className="flex-1">
          <span className="block font-serif text-xl leading-tight">{parent.name}</span>
          <span className="mt-1 inline-flex items-center gap-1 text-xs font-bold text-lime">
            Pogledaj celu kategoriju <ArrowUpRight className="h-3.5 w-3.5" />
          </span>
        </span>
      </Link>

      <motion.ul
        variants={list}
        initial="hidden"
        animate="show"
        className="mt-4 divide-y divide-border overflow-hidden rounded-3xl bg-card ring-1 ring-border"
      >
        {parent.children.map((s) => (
          <motion.li key={s.id} variants={item}>
            <Link
              to="/sadnice/$kategorija"
              params={{ kategorija: s.slug }}
              onClick={onClose}
              className="flex min-h-16 items-center gap-3 px-3.5 py-2.5 transition-colors active:bg-muted"
              activeProps={{ className: "bg-spruce/5 font-bold text-spruce" }}
            >
              <CategoryIcon slug={s.slug} className="h-11 w-11 shrink-0 bg-paper! text-spruce" />
              <span className="flex-1 text-[0.95rem] font-semibold leading-snug">{s.name}</span>
              <ChevronRight className="h-4 w-4 text-muted-foreground" />
            </Link>
          </motion.li>
        ))}
      </motion.ul>
    </motion.div>
  );
}

function InfoPanel({ onClose }: { onClose: () => void }) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 8 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0 }}
      transition={{ duration: 0.18 }}
      className="px-5 pb-6 pt-5"
    >
      <motion.ul
        variants={list}
        initial="hidden"
        animate="show"
        className="overflow-hidden rounded-3xl bg-card ring-1 ring-border"
      >
        {mainNav.map((n, i) => {
          const sale = "sale" in n && n.sale;
          return (
            <motion.li key={n.to} variants={item} className="border-b border-border last:border-0">
              <Link
                to={n.to}
                onClick={onClose}
                activeOptions={{ exact: n.to === "/" }}
                className="group flex min-h-14 items-center gap-4 px-4 py-3"
              >
                {({ isActive }) => (
                  <>
                    <span
                      className={cn(
                        "grid h-9 w-9 shrink-0 place-items-center rounded-xl font-serif text-sm tabular-nums",
                        isActive
                          ? "bg-spruce text-lime"
                          : sale
                            ? "bg-plum/10 text-plum"
                            : "bg-muted text-muted-foreground",
                      )}
                    >
                      {String(i + 1).padStart(2, "0")}
                    </span>
                    <span
                      className={cn(
                        "flex-1 text-base font-semibold",
                        isActive && "text-spruce",
                        sale && "text-plum",
                      )}
                    >
                      {n.label}
                    </span>
                    <ChevronRight className="h-4 w-4 text-muted-foreground transition-transform group-active:translate-x-0.5" />
                  </>
                )}
              </Link>
            </motion.li>
          );
        })}
      </motion.ul>
      <Perks />
    </motion.div>
  );
}

/** Tri pogodnosti: pouzeće, dostava, garancija. */
function Perks() {
  const perks = [
    { icon: HandCoins, text: "Plaćanje pouzećem" },
    { icon: Truck, text: "Dostava cela Srbija" },
    { icon: ShieldCheck, text: "Garancija na sortu" },
  ];
  return (
    <ul className="mt-6 grid grid-cols-3 gap-2">
      {perks.map(({ icon: Icon, text }) => (
        <li
          key={text}
          className="flex flex-col items-center gap-2 rounded-2xl bg-lime/15 px-2 py-3 text-center"
        >
          <Icon className="h-5 w-5 text-olive" aria-hidden="true" />
          <span className="text-[0.7rem] font-bold leading-tight text-bark">{text}</span>
        </li>
      ))}
    </ul>
  );
}

function Footer() {
  return (
    <div className="flex gap-2 border-t border-border bg-card p-3 safe-bottom">
      <a
        href={site.phoneHref}
        className="flex min-w-0 flex-1 items-center gap-3 rounded-2xl bg-spruce px-4 py-2.5 text-spruce-foreground"
      >
        <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-lime text-bark">
          <Phone className="h-4 w-4" />
        </span>
        <span className="leading-tight">
          <span className="block text-xs font-bold uppercase tracking-wider text-white/70">
            Pozovite za savet
          </span>
          <span className="block font-bold tabular-nums">{site.phone}</span>
        </span>
      </a>
      <a
        href={`mailto:${site.email}`}
        aria-label={`Pošaljite mejl: ${site.email}`}
        className="grid w-14 shrink-0 place-items-center rounded-2xl bg-muted text-foreground"
      >
        <Mail className="h-5 w-5" />
      </a>
    </div>
  );
}
