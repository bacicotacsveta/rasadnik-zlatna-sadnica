import { Link } from "@tanstack/react-router";
import { cn } from "@/lib/utils";

/** Znak rasadnika (public/logo-mark.webp), zaobljen. */
export function LogoMark({ className }: { className?: string }) {
  return (
    <img
      src="/logo-mark.webp"
      alt="Logo Rasadnik Zlatna Sadnica"
      aria-hidden="true"
      width={48}
      height={48}
      decoding="async"
      className={cn(
        "h-11 w-11 shrink-0 rounded-full bg-white object-cover ring-1 ring-black/10",
        className,
      )}
    />
  );
}

/** Klik na logo uvek vodi na vrh početne (i kad je posetilac već na početnoj). */
export function toHomeTop() {
  if (window.location.pathname === "/")
    window.scrollTo({
      top: 0,
      behavior: window.matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth",
    });
}

export function Logo({
  className,
  tone = "dark",
}: {
  className?: string;
  tone?: "dark" | "light";
}) {
  return (
    <Link
      to="/"
      onClick={toHomeTop}
      aria-label="Rasadnik Zlatna Sadnica — početna"
      className={cn("flex min-h-11 shrink-0 items-center gap-2.5", className)}
    >
      <LogoMark />
      <span className="leading-none">
        <span
          className={cn(
            "block font-serif text-[1.1rem] font-bold min-[400px]:text-[1.35rem] tracking-[-0.03em] sm:text-2xl",
            tone === "light" ? "text-bark-foreground" : "text-foreground",
          )}
        >
          Zlatna Sadnica
        </span>
        <span
          className={cn(
            "mt-1 block text-[0.55rem] font-bold uppercase tracking-[0.12em] min-[400px]:text-[0.66rem] min-[400px]:tracking-[0.18em]",
            tone === "light" ? "text-lime" : "text-olive",
          )}
        >
          Rasadnik · Velika Drenova
        </span>
      </span>
    </Link>
  );
}
