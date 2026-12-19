import { Link } from "@tanstack/react-router";
import { Leaf } from "lucide-react";
import { site } from "@/config/site";

/** Kratak tekst o rasadniku — prikazuje se na svakoj stranici, iznad footera. */
export function AboutStrip() {
  return (
    <section aria-labelledby="o-rasadniku" className="container-x mt-16">
      <div className="relative overflow-hidden rounded-3xl border border-border bg-card p-6 elev-1 sm:p-8 lg:flex lg:items-center lg:gap-10">
        <span className="grid h-14 w-14 shrink-0 place-items-center rounded-2xl bg-spruce text-spruce-foreground">
          <Leaf className="h-7 w-7" />
        </span>
        <div className="mt-4 lg:mt-0">
          <h2 id="o-rasadniku" className="font-serif text-2xl">
            O rasadniku Zlatna Sadnica
          </h2>
          <p className="mt-2 max-w-4xl text-muted-foreground">{site.about}</p>
        </div>
        <Link
          to="/o-nama"
          className="mt-4 inline-flex min-h-11 shrink-0 items-center font-bold text-spruce link-underline lg:mt-0"
        >
          Više o nama →
        </Link>
      </div>
    </section>
  );
}
