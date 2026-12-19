import { createFileRoute, Outlet } from "@tanstack/react-router";
import { Loader2 } from "lucide-react";
import type { ReactNode } from "react";
import { signOutAdmin, useAdminSession } from "@/lib/admin-auth";
import { AdminLogin } from "@/components/admin/AdminLogin";
import { AdminShell } from "@/components/admin/AdminShell";
import { btn } from "@/components/site/buttons";

// Layout za sve /admin/* stranice. Sadržaj (Outlet) se prikazuje samo ulogovanom adminu.
export const Route = createFileRoute("/admin")({
  head: () => ({
    meta: [
      { title: "Admin panel | Rasadnik Zlatna Sadnica" },
      { name: "robots", content: "noindex, nofollow" },
    ],
  }),
  component: AdminLayout,
});

function Screen({ children }: { children: ReactNode }) {
  return (
    <div className="grid min-h-screen place-items-center bg-background px-5 text-center">
      <div className="max-w-sm">{children}</div>
    </div>
  );
}

function AdminLayout() {
  const { status, email } = useAdminSession();
  const signOut = () => void signOutAdmin();

  if (status === "loading")
    return (
      <Screen>
        <p className="inline-flex items-center gap-2 text-muted-foreground" role="status">
          <Loader2 className="h-5 w-5 animate-spin" />
          Učitavanje…
        </p>
      </Screen>
    );

  if (status === "signed_out") return <AdminLogin />;

  if (status !== "admin")
    return (
      <Screen>
        <h1 className="font-serif text-3xl">
          {status === "not_admin" ? "Nemate pristup" : "Provera pristupa nije uspela"}
        </h1>
        <p className="mt-3 text-muted-foreground">
          {status === "not_admin"
            ? "Ovaj nalog nema pristup admin panelu."
            : "Proverite internet vezu i pokušajte ponovo."}
        </p>
        <div className="mt-6 flex flex-wrap justify-center gap-2">
          {status === "error" && (
            <button
              type="button"
              onClick={() => window.location.reload()}
              className={btn({ variant: "spruce" })}
            >
              Pokušaj ponovo
            </button>
          )}
          <button type="button" onClick={signOut} className={btn({ variant: "outline" })}>
            Odjavi se
          </button>
        </div>
      </Screen>
    );

  return (
    <AdminShell email={email} onSignOut={signOut}>
      <Outlet />
    </AdminShell>
  );
}
