// Bezbednosna zaglavlja za sve odgovore servera (HTML stranice), samo u produkciji.
// U razvoju se ne dodaju: smetala bi Vite-u (HMR) i pregledu sajta unutar editora.
// Statički fajlovi dobijaju osnovna zaglavlja iz netlify.toml.

function supabaseOrigin(): string | null {
  try {
    return new URL(import.meta.env.VITE_SUPABASE_URL ?? "").origin;
  } catch {
    return null;
  }
}

/**
 * Šta browser sme da učita i sa kim sajt sme da razgovara.
 * Ako se doda spoljni servis (analitika, mapa, fontovi, plaćanje), njegova adresa mora ovde.
 * 'unsafe-inline' za skripte je potreban jer TanStack Start ubacuje inline skripte za hidrataciju.
 */
function contentSecurityPolicy(): string {
  const supabase = supabaseOrigin();
  const api = supabase ? ` ${supabase}` : "";
  const realtime = supabase ? ` ${supabase.replace(/^http/, "ws")}` : "";
  return [
    "default-src 'self'",
    "script-src 'self' 'unsafe-inline' https://www.googletagmanager.com https://connect.facebook.net", // + Google Analytics (gtag.js)
    "style-src 'self' 'unsafe-inline'",
    "img-src 'self' data: blob: https:", // slike sadnica: Supabase Storage ili nalepljen spoljni link
    "font-src 'self' data:",
    `connect-src 'self'${api}${realtime} https://www.googletagmanager.com https://*.google-analytics.com https://*.analytics.google.com https://www.facebook.com https://connect.facebook.net`, // Supabase + Google Analytics
    "frame-src https://www.google.com https://maps.google.com https://www.googletagmanager.com", // mapa na stranici Kontakt + GTM pregled
    "object-src 'none'",
    "base-uri 'self'",
    "form-action 'self'",
    "frame-ancestors 'none'",
  ].join("; ");
}

const headers: Record<string, string> = {
  "Content-Security-Policy": contentSecurityPolicy(),
  "Strict-Transport-Security": "max-age=31536000; includeSubDomains",
  "X-Content-Type-Options": "nosniff",
  "X-Frame-Options": "DENY",
  "Referrer-Policy": "strict-origin-when-cross-origin",
  "Permissions-Policy": "camera=(), microphone=(), geolocation=(), payment=(), usb=()",
  "Cross-Origin-Opener-Policy": "same-origin",
};

export function withSecurityHeaders(response: Response): Response {
  if (!import.meta.env.PROD) return response;
  // Nova Response jer zaglavlja originalnog odgovora mogu biti zaključana.
  const secured = new Response(response.body, response);
  for (const [name, value] of Object.entries(headers)) secured.headers.set(name, value);
  return secured;
}
