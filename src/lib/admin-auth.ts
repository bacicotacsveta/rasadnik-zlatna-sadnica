// Prijava u admin panel (Supabase Auth, email + lozinka).
// Ovo određuje samo šta se PRIKAZUJE — podatke štiti RLS u bazi (funkcija is_admin()).
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";

export type AdminStatus = "loading" | "signed_out" | "not_admin" | "error" | "admin";

export function useAdminSession(): { status: AdminStatus; email: string | null } {
  // undefined = još ne znamo da li postoji sesija
  const [user, setUser] = useState<{ id: string; email: string | null } | null | undefined>(
    undefined,
  );
  const [status, setStatus] = useState<AdminStatus>("loading");
  const userId = user === undefined ? undefined : (user?.id ?? null);

  useEffect(() => {
    // Javlja i početnu sesiju (INITIAL_SESSION). U ovom callback-u se ne zovu drugi Supabase upiti.
    const { data } = supabase.auth.onAuthStateChange((_event, session) => {
      setUser(session ? { id: session.user.id, email: session.user.email ?? null } : null);
    });
    return () => data.subscription.unsubscribe();
  }, []);

  useEffect(() => {
    if (userId === undefined) return;
    if (userId === null) {
      setStatus("signed_out");
      return;
    }
    let active = true;
    setStatus("loading");
    void supabase.rpc("is_admin").then(({ data, error }) => {
      if (!active) return;
      setStatus(error ? "error" : data === true ? "admin" : "not_admin");
    });
    return () => {
      active = false;
    };
  }, [userId]);

  return { status, email: user?.email ?? null };
}

/** Vraća poruku greške za prikaz, ili null ako je prijava uspela. */
export async function signInAdmin(email: string, password: string): Promise<string | null> {
  const { error } = await supabase.auth.signInWithPassword({ email, password });
  if (!error) return null;
  return error.code === "invalid_credentials" || error.status === 400
    ? "Pogrešan email ili lozinka."
    : "Prijava nije uspela. Proverite internet vezu i pokušajte ponovo.";
}

export async function signOutAdmin(): Promise<void> {
  await supabase.auth.signOut();
}
