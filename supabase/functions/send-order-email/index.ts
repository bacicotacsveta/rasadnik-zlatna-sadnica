// Supabase Edge Function: mejlovi o porudžbinama (šalje ih Resend, a Brevo je rezerva —
// vidi funkciju sendEmail).
//
// Poziv (POST, JSON): { "type": "...", "order_id": "<uuid>" }
//   order_confirmation — potvrda kupcu + obaveštenje vlasniku. Sme da je traži i anonimni kupac,
//                        ali samo jednom po porudžbini i samo kratko posle naručivanja.
//   status_change      — mejl kupcu za trenutni status porudžbine. Samo admin.
//   order_cancelled    — mejl „porudžbina je otkazana" pre brisanja porudžbine. Samo admin.
//
// Funkcija ne veruje podacima iz zahteva: sve o porudžbini čita iz baze.
// U podešavanjima funkcije mora biti ISKLJUČENO „Verify JWT" (proveru radimo ovde).
//
// Tajne (Supabase → Edge Functions → Secrets):
//   RESEND_API_KEY — ključ za Resend (domen pošiljaoca mora biti potvrđen u Resend-u).
//   BREVO_API_KEY  — rezerva: koristi se samo ako RESEND_API_KEY nije upisan.
//   OWNER_EMAIL   — obavezno; adresa vlasnika: prima obaveštenja i na nju stižu odgovori kupaca
//   SENDER_EMAIL  — opciono; adresa pošiljaoca (domen mora biti potvrđen kod provajdera).
//                   Ako se ne navede, pošiljalac je OWNER_EMAIL.
//   SITE_URL      — preporučeno; adresa sajta (npr. https://www.primer.rs) za link i QR kod
//                   porudžbine u mejlu. Ako se ne navede, koristi se adresa sa koje je stigao zahtev.
import { createClient } from "npm:@supabase/supabase-js@2";
import qrcode from "npm:qrcode-generator@1.4.4";

const SHOP_NAME = "Rasadnik Zlatna Sadnica"; // ujedno i ime pošiljaoca u mejlu
const SHOP_PHONE = "062/1-855-082"; // isto kao u src/config/site.ts
const SHOP_PHONE_HREF = "tel:+381621855082";
const CONFIRMATION_WINDOW_MINUTES = 15;

const RESEND_API_KEY = Deno.env.get("RESEND_API_KEY") ?? "";
const BREVO_API_KEY = Deno.env.get("BREVO_API_KEY") ?? "";
const OWNER_EMAIL = Deno.env.get("OWNER_EMAIL") ?? "";
const SENDER_EMAIL = Deno.env.get("SENDER_EMAIL") || OWNER_EMAIL;
const SITE_URL = Deno.env.get("SITE_URL") ?? "";

/** Adresa sajta bez kose crte na kraju: tajna SITE_URL, inače Origin zahteva. "" ako nije ispravna. */
function siteOrigin(req: Request): string {
  try {
    const u = new URL(SITE_URL || req.headers.get("Origin") || "");
    return u.protocol === "https:" || u.protocol === "http:" ? u.origin : "";
  } catch {
    return "";
  }
}

const db = createClient(
  Deno.env.get("SUPABASE_URL") ?? "",
  Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
  { auth: { persistSession: false, autoRefreshToken: false } },
);

type EmailType = "order_confirmation" | "status_change" | "order_cancelled";
const TYPES: EmailType[] = ["order_confirmation", "status_change", "order_cancelled"];
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
/** Porudžbine koje još nisu poslate — samo za njih brisanje šalje mejl o otkazivanju. */
const OPEN_STATUSES = ["new", "in_preparation"];

interface Item {
  plant_name: string;
  unit_price: number;
  quantity: number;
  line_total: number;
}
interface Order {
  id: string;
  order_number: number;
  first_name: string;
  last_name: string;
  phone: string;
  email: string | null;
  address: string;
  city: string;
  postal_code: string;
  subtotal: number;
  shipping_cost: number;
  total: number;
  status: string;
  order_items: Item[];
}

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { ...cors, "Content-Type": "application/json" },
  });

// --- Pomoćne funkcije ---------------------------------------------------------

/** Sve što dolazi od kupca (ime, grad…) mora kroz ovo pre ubacivanja u HTML. */
const esc = (value: unknown) =>
  String(value ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");

function price(value: number): string {
  const n = Number(value);
  const [int = "0", dec] = (Number.isInteger(n) ? String(n) : n.toFixed(2)).split(".");
  const grouped = int.replace(/\B(?=(\d{3})+(?!\d))/g, ".");
  return `${dec ? `${grouped},${dec}` : grouped} RSD`;
}

async function isAdmin(req: Request): Promise<boolean> {
  const token = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!token) return false;
  const { data, error } = await db.auth.getUser(token);
  if (error || !data.user) return false;
  const { data: row } = await db
    .from("admins")
    .select("user_id")
    .eq("user_id", data.user.id)
    .maybeSingle();
  return Boolean(row);
}

async function loadOrder(id: string): Promise<Order | null> {
  const { data, error } = await db
    .from("orders")
    .select(
      "id,order_number,first_name,last_name,phone,email,address,city,postal_code,subtotal,shipping_cost,total,status,order_items(plant_name,unit_price,quantity,line_total)",
    )
    .eq("id", id)
    .maybeSingle();
  if (error) throw error;
  return data as Order | null;
}

/**
 * JEDINO mesto u projektu koje zna ko šalje mejlove i sa koje adrese.
 * Resend ako postoji RESEND_API_KEY, inače Brevo (BREVO_API_KEY).
 * Vraća true ako je provajder prihvatio mejl. Greška se samo loguje.
 */
async function sendEmail(
  to: string,
  subject: string,
  html: string,
  replyTo: string,
): Promise<boolean> {
  if (!SENDER_EMAIL || (!RESEND_API_KEY && !BREVO_API_KEY)) {
    console.error("Nedostaje tajna RESEND_API_KEY (ili BREVO_API_KEY) ili OWNER_EMAIL — mejl nije poslat.");
    return false;
  }
  if (RESEND_API_KEY) {
    try {
      const res = await fetch("https://api.resend.com/emails", {
        method: "POST",
        headers: {
          Authorization: `Bearer ${RESEND_API_KEY}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          from: `${SHOP_NAME} <${SENDER_EMAIL}>`,
          to: [to],
          subject,
          html,
          ...(replyTo ? { reply_to: replyTo } : {}),
        }),
      });
      if (!res.ok) {
        console.error(`Resend je odbio mejl "${subject}" (${res.status}): ${await res.text()}`);
        return false;
      }
      return true;
    } catch (error) {
      console.error(`Slanje mejla "${subject}" nije uspelo:`, error);
      return false;
    }
  }
  try {
    const res = await fetch("https://api.brevo.com/v3/smtp/email", {
      method: "POST",
      headers: {
        "api-key": BREVO_API_KEY,
        "Content-Type": "application/json",
        Accept: "application/json",
      },
      body: JSON.stringify({
        sender: { name: SHOP_NAME, email: SENDER_EMAIL },
        to: [{ email: to }],
        subject,
        htmlContent: html,
        ...(replyTo ? { replyTo: { email: replyTo } } : {}),
      }),
    });
    if (!res.ok) {
      console.error(`Brevo je odbio mejl "${subject}" (${res.status}): ${await res.text()}`);
      return false;
    }
    return true;
  } catch (error) {
    console.error(`Slanje mejla "${subject}" nije uspelo:`, error);
    return false;
  }
}

// --- HTML ---------------------------------------------------------------------
// Mejl klijenti traže tabele i stilove upisane direktno u elemente (bez CSS fajla i bez slika).

const SHOP_TAGLINE = "Porodični rasadnik · od 2000.";
const SERIF = "Georgia,'Times New Roman',serif";
const C = {
  green: "#2f4a3d",
  amber: "#c98a3c",
  ink: "#22271f",
  muted: "#6b6b63",
  line: "#e6e1d6",
  page: "#f4f1ea",
  panel: "#f8f5ee",
};

type Tone = "green" | "amber" | "red" | "gray";
const TONES: Record<Tone, { fg: string; bg: string }> = {
  green: { fg: "#2f4a3d", bg: "#e3ede6" },
  amber: { fg: "#8a5a17", bg: "#fbefdc" },
  red: { fg: "#9a3d27", bg: "#f8e6e0" },
  gray: { fg: "#55554e", bg: "#ecebe5" },
};

/** Samo cifre i „+" — bezbedno za tel: link. */
const tel = (phone: string) => phone.replace(/[^+\d]/g, "");

const link = `color:${C.green};font-weight:bold;text-decoration:underline;`;

const p = (text: string) =>
  `<p style="margin:0 0 12px;font-size:15px;line-height:1.65;color:${C.ink};">${text}</p>`;

const h2 = (text: string) =>
  `<h2 style="margin:32px 0 10px;font-size:12px;letter-spacing:2px;text-transform:uppercase;color:${C.muted};">${text}</h2>`;

const panel = (inner: string) =>
  `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:${C.panel};border:1px solid ${C.line};border-radius:12px;border-collapse:separate;">
    <tr><td style="padding:18px 20px;">${inner}</td></tr>
  </table>`;

const button = (href: string, label: string) =>
  `<a href="${href}" style="display:inline-block;background:${C.green};color:#ffffff;font-size:14px;font-weight:bold;text-decoration:none;padding:12px 22px;border-radius:999px;">${label}</a>`;

/**
 * QR kod porudžbine + dugme sa istim linkom. Mejl klijenti ne prikazuju ugrađene slike
 * (data: adrese) ni SVG, pa se kod crta kao tabela crnih i belih polja — radi bez slika.
 */
function qrBlock(url: string): string {
  const qr = qrcode(0, "L");
  qr.addData(url);
  qr.make();
  const n = qr.getModuleCount();
  const size = 5; // piksela po polju
  let rows = "";
  for (let r = 0; r < n; r++) {
    let cells = "";
    for (let c = 0; c < n; c++)
      cells += `<td width="${size}" height="${size}"${qr.isDark(r, c) ? ' bgcolor="#000000"' : ""}></td>`;
    rows += `<tr>${cells}</tr>`;
  }
  return `${h2("QR kod porudžbine")}
  ${panel(
    `<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr><td align="center">
      <table role="presentation" cellpadding="0" cellspacing="0" border="0" bgcolor="#ffffff" style="background:#ffffff;border-radius:8px;border-collapse:separate;"><tr><td style="padding:${size * 4}px;">
        <table role="presentation" cellpadding="0" cellspacing="0" border="0" width="${n * size}" style="border-collapse:collapse;font-size:0;line-height:0;">${rows}</table>
      </td></tr></table>
      <div style="padding-top:14px;font-size:14px;line-height:1.6;color:${C.ink};">Skenirajte kod kamerom telefona da otvorite celu porudžbinu.</div>
      <div style="padding-top:14px;">${button(esc(url), "Pogledaj porudžbinu")}</div>
    </td></tr></table>`,
  )}`;
}

/** Broj porudžbine i iznos na vrhu mejla. */
function summary(o: Order, totalLabel: string): string {
  const label = `font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:${C.muted};`;
  const value = `font-family:${SERIF};font-size:24px;color:${C.ink};padding-top:4px;white-space:nowrap;`;
  return `<div style="padding-top:8px;">${panel(
    `<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
      <td><div style="${label}">Broj porudžbine</div><div style="${value}">#${o.order_number}</div></td>
      <td align="right"><div style="${label}">${totalLabel}</div><div style="${value}">${price(o.total)}</div></td>
    </tr></table>`,
  )}</div>`;
}

/** Tok porudžbine: 1 = primljena, 2 = u pripremi, 3 = poslata. */
function progress(step: number): string {
  const cells = ["Primljena", "U pripremi", "Poslata"]
    .map((name, i) => {
      const done = i < step;
      return `<td width="33%" style="padding:0 3px;">
        <div style="height:6px;border-radius:3px;font-size:0;line-height:0;background:${done ? C.green : C.line};">&nbsp;</div>
        <div style="padding-top:8px;font-size:12px;font-weight:${done ? "bold" : "normal"};color:${done ? C.green : C.muted};">${name}</div>
      </td>`;
    })
    .join("");
  return `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="margin:10px 0 14px;"><tr>${cells}</tr></table>`;
}

function itemsTable(o: Order): string {
  const cell = `padding:14px 0;border-bottom:1px solid ${C.line};`;
  const rows = o.order_items
    .map(
      (i) => `<tr>
        <td style="${cell}">
          <div style="font-size:15px;font-weight:bold;color:${C.ink};">${esc(i.plant_name)}</div>
          <div style="padding-top:3px;font-size:13px;color:${C.muted};">${i.quantity} × ${price(i.unit_price)}</div>
        </td>
        <td align="right" valign="top" style="${cell}font-size:15px;color:${C.ink};white-space:nowrap;">${price(i.line_total)}</td>
      </tr>`,
    )
    .join("");
  const small = `font-size:14px;color:${C.muted};`;
  return `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="border-collapse:collapse;">
    ${rows}
    <tr><td style="padding:14px 0 4px;${small}">Međuzbir</td>
        <td align="right" style="padding:14px 0 4px;${small}white-space:nowrap;">${price(o.subtotal)}</td></tr>
    ${
      o.shipping_cost > 0
        ? `<tr><td style="padding:4px 0 16px;${small}">Dostava</td>
        <td align="right" style="padding:4px 0 16px;${small}white-space:nowrap;">${price(o.shipping_cost)}</td></tr>`
        : `<tr><td colspan="2" style="padding:4px 0 16px;${small}">Dostava nije uračunata — cenu dogovaramo telefonom.</td></tr>`
    }
  </table>
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:${C.green};border-radius:12px;border-collapse:separate;">
    <tr><td style="padding:18px 20px;color:#ffffff;font-size:12px;font-weight:bold;letter-spacing:2px;text-transform:uppercase;">Ukupno</td>
        <td align="right" style="padding:18px 20px;color:#ffffff;font-family:${SERIF};font-size:26px;white-space:nowrap;">${price(o.total)}</td></tr>
  </table>`;
}

/** Ime, mesto i kontakt kupca (telefon i email su linkovi). */
function customerBlock(o: Order, withEmail = false): string {
  return `<div style="font-size:16px;font-weight:bold;color:${C.ink};">${esc(o.first_name)} ${esc(o.last_name)}</div>
  <div style="padding-top:6px;font-size:14px;line-height:1.8;color:${C.muted};">
    ${esc(o.address)}<br>
    ${esc(o.postal_code)} ${esc(o.city)}<br>
    Telefon: <a href="tel:${tel(o.phone)}" style="${link}">${esc(o.phone)}</a>${
      withEmail && o.email
        ? `<br>Email: <a href="mailto:${esc(o.email)}" style="${link}">${esc(o.email)}</a>`
        : ""
    }
  </div>`;
}

function layout(o: {
  preheader: string;
  badge: string;
  tone: Tone;
  heading: string;
  content: string;
  footerNote: string;
}): string {
  const tone = TONES[o.tone];
  return `<!doctype html>
<html lang="sr-Latn">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>${o.heading}</title></head>
<body style="margin:0;padding:0;background:${C.page};font-family:Arial,Helvetica,sans-serif;color:${C.ink};">
  <div style="display:none;max-height:0;overflow:hidden;opacity:0;font-size:1px;line-height:1px;color:${C.page};">${o.preheader}</div>
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:${C.page};">
    <tr><td align="center" style="padding:28px 12px;">
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:600px;background:#ffffff;border:1px solid ${C.line};border-radius:16px;border-collapse:separate;overflow:hidden;">
        <tr><td align="center" style="background:${C.green};padding:32px 28px 28px;border-radius:15px 15px 0 0;">
          <div style="font-size:11px;letter-spacing:3px;text-transform:uppercase;color:#cbd9cf;">${SHOP_TAGLINE}</div>
          <div style="padding-top:8px;font-family:${SERIF};font-size:30px;color:#ffffff;">${SHOP_NAME}</div>
        </td></tr>
        <tr><td style="background:${C.amber};height:4px;font-size:0;line-height:0;">&nbsp;</td></tr>
        <tr><td style="padding:34px 32px 36px;">
          <span style="display:inline-block;padding:6px 14px;border-radius:999px;background:${tone.bg};color:${tone.fg};font-size:11px;font-weight:bold;letter-spacing:1.5px;text-transform:uppercase;">${o.badge}</span>
          <h1 style="margin:16px 0 14px;font-family:${SERIF};font-size:28px;line-height:1.25;font-weight:normal;color:${C.ink};">${o.heading}</h1>
          ${o.content}
        </td></tr>
        <tr><td align="center" style="padding:24px 28px 26px;background:${C.panel};border-top:1px solid ${C.line};">
          <div style="font-family:${SERIF};font-size:18px;color:${C.ink};">${SHOP_NAME}</div>
          <div style="padding-top:6px;font-size:13px;color:${C.muted};">
            Telefon: <a href="${SHOP_PHONE_HREF}" style="${link}">${SHOP_PHONE}</a>
          </div>
          <div style="padding-top:10px;font-size:12px;line-height:1.6;color:${C.muted};">${o.footerNote}</div>
        </td></tr>
      </table>
    </td></tr>
  </table>
</body>
</html>`;
}

interface MailCopy {
  heading: string;
  text: string;
  badge: string;
  tone: Tone;
  /** korak u toku porudžbine (1–3); bez njega se ne prikazuju tok, dostava i plaćanje */
  step?: number;
}

function customerHtml(o: Order, mail: MailCopy, origin: string): string {
  const active = mail.step !== undefined;
  // QR samo za porudžbine koje su u toku (otkazana se briše, pa bi link bio mrtav).
  const qr = active && origin ? qrBlock(`${origin}/porudzbina/${o.id}`) : "";
  return layout({
    preheader: `${mail.heading} · Porudžbina #${o.order_number}`,
    badge: mail.badge,
    tone: mail.tone,
    heading: mail.heading,
    footerNote: "Imate pitanje? Odgovorite na ovaj mejl ili nas pozovite.",
    content: `${p(`Poštovani/a ${esc(o.first_name)},`)}
     ${p(mail.text)}
     ${mail.step !== undefined ? progress(mail.step) : ""}
     ${summary(o, active ? "Ukupno za plaćanje" : "Vrednost porudžbine")}
     ${h2("Naručene sadnice")}
     ${itemsTable(o)}
     ${
       active
         ? `${h2("Dostava i plaćanje")}
            ${panel(
              `${customerBlock(o)}
               <div style="margin-top:14px;padding-top:14px;border-top:1px solid ${C.line};font-size:14px;line-height:1.6;color:${C.ink};">
                 <strong>Plaćanje pouzećem.</strong> Iznos plaćate kuriru kada preuzmete sadnice.
                 Cenu dostave dogovaramo telefonom — pozvaćemo vas.
               </div>`,
            )}`
         : ""
     }
     ${qr}`,
  });
}

function ownerHtml(o: Order): string {
  return layout({
    preheader: `${esc(o.first_name)} ${esc(o.last_name)}, ${esc(o.city)} · ${price(o.total)}`,
    badge: "Nova porudžbina",
    tone: "amber",
    heading: `Stigla je porudžbina #${o.order_number}`,
    footerNote:
      "Ovo je automatsko obaveštenje sa sajta. Ako odgovorite na ovaj mejl, odgovor ide direktno kupcu.",
    content: `${p("Nova porudžbina sa sajta. Detalje i promenu statusa imate u admin panelu.")}
     ${summary(o, "Ukupno")}
     ${h2("Kupac")}
     ${panel(
       `${customerBlock(o, true)}
        <div style="padding-top:16px;">${button(`tel:${tel(o.phone)}`, "Pozovi kupca")}</div>`,
     )}
     ${h2("Naručene sadnice")}
     ${itemsTable(o)}`,
  });
}

const CONFIRMATION_MAIL: MailCopy = {
  heading: "Hvala na porudžbini!",
  text: "Primili smo vašu porudžbinu. Javićemo vam kada bude poslata.",
  badge: "Porudžbina primljena",
  tone: "green",
  step: 1,
};

const STATUS_MAIL: Record<string, MailCopy> = {
  in_preparation: {
    heading: "Vaša porudžbina je u pripremi",
    text: "Pripremamo vaše sadnice za slanje. Javićemo vam čim ih predamo kurirskoj službi.",
    badge: "U pripremi",
    tone: "amber",
    step: 2,
  },
  shipped: {
    heading: "Vaša porudžbina je poslata",
    text: "Sadnice su predate kurirskoj službi i uskoro stižu na vašu adresu.",
    badge: "Poslata",
    tone: "green",
    step: 3,
  },
  cancelled: {
    heading: "Vaša porudžbina je otkazana",
    text: "Porudžbina je otkazana i neće biti isporučena. Ako mislite da je došlo do greške ili želite da naručite ponovo, pozovite nas.",
    badge: "Otkazana",
    tone: "red",
  },
  returned: {
    heading: "Vaša porudžbina je vraćena",
    text: "Pošiljka nam je vraćena. Ako želite da vam je pošaljemo ponovo, pozovite nas.",
    badge: "Vraćena",
    tone: "gray",
  },
};

// --- Obrada zahteva -----------------------------------------------------------

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "Metod nije dozvoljen." }, 405);

  let body: { type?: unknown; order_id?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "Neispravan zahtev." }, 400);
  }
  const type = body?.type as EmailType;
  const orderId = body?.order_id;
  if (!TYPES.includes(type) || typeof orderId !== "string" || !UUID.test(orderId))
    return json({ error: "Neispravan zahtev." }, 400);

  try {
    if (type === "order_confirmation") {
      // „Zauzmi" potvrdu: prolazi samo prvi poziv, i samo za svežu porudžbinu.
      const since = new Date(Date.now() - CONFIRMATION_WINDOW_MINUTES * 60_000).toISOString();
      const { data: claimed, error } = await db
        .from("orders")
        .update({ confirmation_email_sent_at: new Date().toISOString() })
        .eq("id", orderId)
        .is("confirmation_email_sent_at", null)
        .gte("created_at", since)
        .select("id");
      if (error) throw error;
      if (!claimed?.length) return json({ sent: false, reason: "already_sent_or_expired" });
    } else if (!(await isAdmin(req))) {
      return json({ error: "Nemate pristup." }, 403);
    }

    const order = await loadOrder(orderId);
    if (!order) return json({ sent: false, reason: "not_found" });

    if (type === "order_confirmation") {
      // Email kupca je opcion — bez njega se šalje samo obaveštenje vlasniku.
      const customer = order.email
        ? await sendEmail(
            order.email,
            `Potvrda porudžbine #${order.order_number} — ${SHOP_NAME}`,
            customerHtml(order, CONFIRMATION_MAIL, siteOrigin(req)),
            OWNER_EMAIL,
          )
        : false;
      const owner = OWNER_EMAIL
        ? await sendEmail(
            OWNER_EMAIL,
            `Nova porudžbina #${order.order_number} — ${order.first_name} ${order.last_name}`,
            ownerHtml(order),
            order.email ?? "",
          )
        : false;
      return json({ sent: { customer, owner } });
    }

    const key =
      type === "order_cancelled"
        ? OPEN_STATUSES.includes(order.status)
          ? "cancelled"
          : ""
        : order.status;
    const mail = STATUS_MAIL[key];
    if (!mail) return json({ sent: false, reason: "no_email_for_status" });
    if (!order.email) return json({ sent: false, reason: "no_customer_email" });

    const customer = await sendEmail(
      order.email,
      `${mail.heading.replace("Vaša porudžbina", `Porudžbina #${order.order_number}`)} — ${SHOP_NAME}`,
      customerHtml(order, mail, siteOrigin(req)),
      OWNER_EMAIL,
    );
    return json({ sent: { customer } });
  } catch (error) {
    console.error("send-order-email:", error);
    return json({ error: "Mejl nije poslat." }, 500);
  }
});
