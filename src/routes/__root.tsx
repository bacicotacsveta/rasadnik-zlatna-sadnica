import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  Outlet,
  Link,
  createRootRouteWithContext,
  useRouter,
  useRouterState,
  HeadContent,
  Scripts,
  type ErrorComponentProps,
} from "@tanstack/react-router";
import { useEffect, type ReactNode } from "react";
import appCss from "../styles.css?url";
import { reportLovableError } from "../lib/lovable-error-reporting";
import { Header } from "@/components/site/Header";
import { Footer } from "@/components/site/Footer";
import { AboutStrip } from "@/components/site/AboutStrip";
import { ScrollPopup } from "@/components/site/ScrollPopup";
import { CatalogLive } from "@/components/site/CatalogLive";
import { CartDrawer } from "@/components/site/Cart";
import { CookieBanner } from "@/components/site/CookieBanner";
import { Analytics } from "@/components/site/Analytics";
import { CartProvider } from "@/lib/cart";
import { TreeRings } from "@/components/site/Ornaments";
import { fetchCategories, useCategories, type Category } from "@/lib/catalog";
import { site } from "@/config/site";
import { ldScript, localBusinessLd, organizationLd, SITE_LANG, websiteLd } from "@/lib/seo";
import { btn } from "@/components/site/buttons";

function NotFoundComponent() {
  const categories = useCategories();
  return (
    <section className="paper-grain relative flex min-h-[80vh] items-center overflow-hidden pt-8 pb-16">
      <TreeRings className="spin-slow absolute -right-40 top-10 h-[40rem] w-[40rem] text-olive/15" />
      <div className="container-x relative">
        <p className="eyebrow text-olive">Greška 404</p>
        <h1 className="display-1 mt-4 max-w-3xl">Ova staza ne vodi nikud — ali rasadnik je tu.</h1>
        <p className="mt-6 max-w-xl text-lg text-muted-foreground">
          Stranica koju tražite ne postoji ili je presađena na drugo mesto. Potražite sadnicu po
          nazivu ili izaberite kategoriju:
        </p>
        {/* Običan GET obrazac: radi i bez JavaScripta. */}
        <form action="/svi-artikli" method="get" role="search" className="mt-6 flex max-w-xl gap-2">
          <label htmlFor="pretraga-404" className="sr-only">
            Pretraga sadnica
          </label>
          <input
            id="pretraga-404"
            type="search"
            name="q"
            placeholder="npr. trešnja, ruža, malina"
            className="h-12 min-w-0 flex-1 rounded-full border border-input bg-card px-5 outline-none focus:border-amber"
          />
          <button type="submit" className={btn({ variant: "spruce" })}>
            Traži
          </button>
        </form>
        <ul className="mt-8 flex flex-wrap gap-2">
          {categories.map((c) => (
            <li key={c.slug}>
              <Link
                to="/sadnice/$kategorija"
                params={{ kategorija: c.slug }}
                className="inline-flex min-h-11 items-center rounded-full border border-border bg-card px-4 text-sm font-semibold hover:border-amber"
              >
                {c.name}
              </Link>
            </li>
          ))}
        </ul>
        <div className="mt-8 flex flex-wrap gap-3">
          <Link to="/" className={btn({ variant: "spruce" })}>
            Na početnu
          </Link>
          <Link to="/sadnice" className={btn({ variant: "outline" })}>
            Sve kategorije
          </Link>
          <a href={site.phoneHref} className={btn({ variant: "amber" })}>
            Pozovite nas
          </a>
        </div>
      </div>
    </section>
  );
}

function ErrorComponent({ error, reset }: ErrorComponentProps) {
  console.error(error);
  const router = useRouter();
  useEffect(() => {
    reportLovableError(error, { boundary: "tanstack_root_error_component" });
  }, [error]);
  return (
    <div className="flex min-h-screen items-center justify-center bg-background px-4">
      <div className="max-w-md text-center">
        <h1 className="text-2xl">Stranica se nije učitala</h1>
        <p className="mt-2 text-sm text-muted-foreground">
          Nešto je pošlo naopako. Pokušajte ponovo ili nas pozovite.
        </p>
        <div className="mt-6 flex flex-wrap justify-center gap-2">
          <button
            onClick={() => {
              router.invalidate();
              reset();
            }}
            className={btn({ variant: "spruce" })}
          >
            Pokušaj ponovo
          </button>
          <a href="/" className={btn({ variant: "outline" })}>
            Na početnu
          </a>
        </div>
      </div>
    </div>
  );
}

export const Route = createRootRouteWithContext<{ queryClient: QueryClient }>()({
  // Kategorije za header, footer i početnu. Ako baza nije dostupna, sajt radi sa praznom listom.
  // renderedAt: kada su podaci učitani — po njemu browser zna da li je dobio stari (statički) HTML.
  loader: async (): Promise<{ categories: Category[]; renderedAt: number }> => {
    try {
      return { categories: await fetchCategories(), renderedAt: Date.now() };
    } catch (error) {
      console.error(error);
      return { categories: [], renderedAt: Date.now() };
    }
  },
  staleTime: 60_000,
  head: () => ({
    meta: [
      { charSet: "utf-8" },
      { name: "viewport", content: "width=device-width, initial-scale=1, viewport-fit=cover" },
      { title: `${site.name} — sadnice voća, vinove loze, ruža i ukrasnog bilja` },
      { name: "description", content: site.description },
      { name: "theme-color", content: site.themeColor },
      {
        name: "robots",
        content: "index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1",
      },
      // Potvrda vlasništva (Search Console / Bing) — samo ako je vrednost upisana u site.ts.
      // Google: više naloga (npr. naš i klijentov) → po jedna oznaka za svaki kod.
      ...site.verification.google
        .filter(Boolean)
        .map((content) => ({ name: "google-site-verification", content })),
      ...(site.verification.bing
        ? [{ name: "msvalidate.01", content: site.verification.bing }]
        : []),
      { property: "og:site_name", content: site.name },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
    ],
    links: [
      { rel: "stylesheet", href: appCss },
      { rel: "icon", href: "/favicon.ico", sizes: "any" },
      { rel: "icon", type: "image/png", href: "/icon-192.png", sizes: "192x192" },
      { rel: "apple-touch-icon", href: "/apple-touch-icon.png" },
      { rel: "manifest", href: "/site.webmanifest" },
    ],
    scripts: [
      // Consent Mode: sve odbijeno dok posetilac ne prihvati (Analytics.tsx javlja izbor).
      {
        children:
          "window.dataLayer=window.dataLayer||[];function gtag(){dataLayer.push(arguments);}" +
          "try{gtag('consent','default',{ad_storage:'denied',ad_user_data:'denied',ad_personalization:'denied',analytics_storage:'denied',wait_for_update:500});" +
          "if(localStorage.getItem('nale-kolacici-v1')==='all'){gtag('consent','update',{ad_storage:'granted',ad_user_data:'granted',ad_personalization:'granted',analytics_storage:'granted'});}}catch(e){}",
      },
      // Jedan povezan graf: Organization ← GardenStore (parentOrganization), WebSite (publisher).
      ldScript(organizationLd),
      ldScript(localBusinessLd),
      ldScript(websiteLd),
    ],
  }),
  shellComponent: RootShell,
  component: RootComponent,
  notFoundComponent: NotFoundComponent,
  errorComponent: ErrorComponent,
});

function RootShell({ children }: { children: ReactNode }) {
  return (
    <html lang={SITE_LANG} suppressHydrationWarning>
      <head>
        {/* Pre prvog iscrtavanja: oznaka da JS radi (.reveal) i da li je posetilac već birao
            kolačiće (tada se baner iz HTML-a odmah sakriva, bez treptaja).
            Netlify (besplatni plan) u <head> ubacuje komentar i prazan red; React ih vidi kao
            razliku od HTML-a sa servera (greška #418), pa se ovde uklanjaju pre hidratacije. */}
        <script
          dangerouslySetInnerHTML={{
            __html:
              "var d=document.documentElement;" +
              "for(var n=document.head.firstChild,x;n;n=x){x=n.nextSibling;if(n.nodeType===8||(n.nodeType===3&&!n.data.trim()))n.remove()}" +
              "d.classList.add('js');" +
              "try{var c=localStorage.getItem('nale-kolacici-v1');if(c==='all'||c==='necessary')d.classList.add('kolacici-izabrani')}catch(e){}",
          }}
        />
        <HeadContent />
      </head>
      <body>
        {children}
        <Scripts />
      </body>
    </html>
  );
}

function RootComponent() {
  const { queryClient } = Route.useRouteContext();
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  // Admin panel ima sopstveni layout (bez headera, footera i korpe sajta).
  if (pathname === "/admin" || pathname.startsWith("/admin/"))
    return (
      <QueryClientProvider client={queryClient}>
        <Outlet />
      </QueryClientProvider>
    );
  return (
    <QueryClientProvider client={queryClient}>
      <CartProvider>
        <a
          href="#sadrzaj"
          className="sr-only focus:not-sr-only focus:fixed focus:left-4 focus:top-4 focus:z-[100] focus:rounded-full focus:bg-amber focus:px-5 focus:py-3 focus:text-amber-foreground"
        >
          Preskoči na sadržaj
        </a>
        <Header />
        <main id="sadrzaj" key={pathname} className="page-enter">
          <Outlet />
        </main>
        <AboutStrip />
        <Footer />
        <CartDrawer />
        <ScrollPopup />
        <CatalogLive />
        <CookieBanner />
        <Analytics />
      </CartProvider>
    </QueryClientProvider>
  );
}
