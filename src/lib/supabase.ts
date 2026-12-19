import { createClient } from "@supabase/supabase-js";

// Javni (anon) ključ sme na frontend — pristup podacima ograničava RLS u bazi.
// service_role i ključ za slanje mejlova (Brevo) NIKAD ne idu ovde.
const url = import.meta.env.VITE_SUPABASE_URL;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const isSupabaseConfigured = Boolean(url && anonKey);

if (!isSupabaseConfigured) {
  console.warn(
    "Supabase nije podešen: dodajte VITE_SUPABASE_URL i VITE_SUPABASE_ANON_KEY u .env fajl.",
  );
}

const isBrowser = typeof window !== "undefined";

export const supabase = createClient(
  url ?? "http://localhost:54321",
  anonKey ?? "missing-anon-key",
  {
    auth: {
      // Sesija (admin prijava) postoji samo u browseru; na serveru (SSR) klijent je anoniman.
      persistSession: isBrowser,
      autoRefreshToken: isBrowser,
      detectSessionInUrl: false,
    },
  },
);
