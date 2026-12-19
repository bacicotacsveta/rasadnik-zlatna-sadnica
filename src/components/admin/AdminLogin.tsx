import { LogoMark } from "@/components/site/Logo";
import { Link } from "@tanstack/react-router";
import { Loader2 } from "lucide-react";
import { useState, type FormEvent } from "react";
import { signInAdmin } from "@/lib/admin-auth";
import { btn } from "@/components/site/buttons";
import { cn } from "@/lib/utils";

const field =
  "mt-2 w-full rounded-xl border border-input bg-card px-4 py-3 text-base outline-none focus:border-amber";

export function AdminLogin() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (busy) return;
    setBusy(true);
    setError(null);
    // Posle uspešne prijave layout sam prelazi na panel (sluša promenu sesije).
    setError(await signInAdmin(email.trim(), password));
    setBusy(false);
  };

  return (
    <div className="grid min-h-screen place-items-center bg-muted/50 px-5 py-10">
      <div className="w-full max-w-sm">
        <div className="text-center">
          <LogoMark className="mx-auto h-14 w-14" />
          <h1 className="mt-4 font-sans text-2xl font-bold tracking-tight">Admin panel</h1>
          <p className="mt-1 text-sm text-muted-foreground">Rasadnik Zlatna Sadnica</p>
        </div>
        <form
          onSubmit={submit}
          className="mt-8 rounded-xl border border-border bg-card p-6 shadow-soft"
          noValidate
        >
          <label htmlFor="admin-email" className="text-sm font-semibold">
            Email
          </label>
          <input
            id="admin-email"
            type="email"
            autoComplete="username"
            inputMode="email"
            required
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            className={field}
          />
          <label htmlFor="admin-lozinka" className="mt-4 block text-sm font-semibold">
            Lozinka
          </label>
          <input
            id="admin-lozinka"
            type="password"
            autoComplete="current-password"
            required
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            className={field}
          />
          {error && (
            <p className="mt-4 text-sm text-destructive" role="alert">
              {error}
            </p>
          )}
          <button
            type="submit"
            disabled={busy || !email.trim() || !password}
            className={cn(btn({ variant: "spruce" }), "mt-6 w-full")}
          >
            {busy && <Loader2 className="h-4 w-4 animate-spin" />}
            {busy ? "Prijavljivanje…" : "Prijavi se"}
          </button>
        </form>
        <p className="mt-6 text-center text-sm">
          <Link to="/" className="link-underline text-muted-foreground">
            Nazad na sajt
          </Link>
        </p>
      </div>
    </div>
  );
}
