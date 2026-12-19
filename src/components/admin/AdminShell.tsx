import { LogoMark } from "@/components/site/Logo";
import { Link } from "@tanstack/react-router";
import { ClipboardList, ExternalLink, LayoutGrid, LogOut, Sprout, Users } from "lucide-react";
import type { ReactNode } from "react";

const nav = [
  { to: "/admin/sadnice", label: "Sadnice", icon: Sprout },
  { to: "/admin/kategorije", label: "Kategorije", icon: LayoutGrid },
  { to: "/admin/porudzbine", label: "Porudžbine", icon: ClipboardList },
  { to: "/admin/kupci", label: "Kupci", icon: Users },
] as const;

const item =
  "inline-flex min-h-11 shrink-0 items-center gap-3 rounded-lg px-3 text-sm font-semibold text-muted-foreground transition-colors hover:bg-muted hover:text-foreground";
const itemActive = "bg-secondary text-foreground hover:bg-secondary";

/** Layout admin panela: svetao bočni meni na računaru, traka sa menijem na vrhu na telefonu. */
export function AdminShell({
  email,
  onSignOut,
  children,
}: {
  email: string | null;
  onSignOut: () => void;
  children: ReactNode;
}) {
  return (
    <div className="min-h-screen bg-muted/50 lg:grid lg:grid-cols-[15rem_1fr]">
      <aside className="border-b border-border bg-card lg:sticky lg:top-0 lg:flex lg:h-screen lg:flex-col lg:border-r lg:border-b-0">
        <div className="flex items-center justify-between gap-3 px-4 py-4">
          <div className="flex min-w-0 items-center gap-3">
            <LogoMark className="h-9 w-9 shrink-0" />
            <div className="min-w-0 leading-tight">
              <p className="truncate text-sm font-bold">Rasadnik Zlatna Sadnica</p>
              <p className="text-xs text-muted-foreground">Admin panel</p>
            </div>
          </div>
          <button
            type="button"
            onClick={onSignOut}
            className="grid h-11 w-11 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground lg:hidden"
            aria-label="Odjava"
          >
            <LogOut className="h-5 w-5" />
          </button>
        </div>
        <nav
          aria-label="Admin meni"
          className="no-scrollbar flex gap-1 overflow-x-auto px-3 pb-3 lg:flex-1 lg:flex-col lg:overflow-visible lg:pt-2"
        >
          {nav.map(({ to, label, icon: Icon }) => (
            <Link key={to} to={to} className={item} activeProps={{ className: itemActive }}>
              <Icon className="h-4 w-4" />
              {label}
            </Link>
          ))}
        </nav>
        <div className="hidden flex-col gap-1 border-t border-border p-3 lg:flex">
          {email && <p className="truncate px-3 py-2 text-xs text-muted-foreground">{email}</p>}
          <Link to="/" className={item}>
            <ExternalLink className="h-4 w-4" />
            Pogledaj sajt
          </Link>
          <button type="button" onClick={onSignOut} className={item}>
            <LogOut className="h-4 w-4" />
            Odjava
          </button>
        </div>
      </aside>
      <main className="min-w-0 px-4 py-6 sm:px-8 sm:py-8">
        <div className="mx-auto max-w-5xl">{children}</div>
      </main>
    </div>
  );
}
