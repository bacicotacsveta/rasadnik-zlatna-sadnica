# Puštanje domena agrokomonline.com — lista koraka

Redosled je bitan. Sve što je u kodu već je pripremljeno na grani `seo-geo-optimization`; ovde su koraci koje može da uradi samo vlasnik naloga (Netlify, GoDaddy, Google).

Nazivi opcija u Netlify i GoDaddy panelu mogu neznatno da se razlikuju od ovde napisanih.

## 0. Pre svega

- [ ] Grana `seo-geo-optimization` je pregledana i spojena u `main` (to pokreće build na Netlify-ju).
- [ ] Lokalno prolaze: `npm run check:deploy` i `npm run check:seo`.
- [ ] Zapišite koji DNS zapisi sada postoje kod GoDaddy-ja (slika ekrana). Zapisi za mejl (Zoho: MX, SPF, DKIM; Resend: `send.agrokomonline.com`, `resend._domainkey`) **moraju ostati netaknuti**.

## 1. Netlify: promenljive okruženja

Site configuration → Environment variables:

- [ ] `VITE_SUPABASE_URL` i `VITE_SUPABASE_ANON_KEY` postoje (već jesu, sajt radi).
- [ ] `VITE_SITE_URL` — **nije potrebna**. Adresa sajta je u kodu (`src/config/site-url.json`). Ako promenljiva postoji, mora biti tačno `https://agrokomonline.com` (bez www, bez kose crte na kraju) ili je obrišite. Vrednost `localhost` ili `*.netlify.app` build sada ignoriše i ispiše upozorenje.

## 2. Netlify: dodavanje domena

Domain management → Add a domain → `agrokomonline.com` → potvrdite da ste vlasnik.

- [ ] Netlify sam dodaje i `www.agrokomonline.com`.
- [ ] **Primary domain = `agrokomonline.com`** (bez www). Ako je kao glavni označen `www`, kliknite Options → Set as primary domain na varijanti bez www.

## 3. DNS kod GoDaddy-ja

Najmanje rizičan način je da DNS ostane kod GoDaddy-ja (tako se ne diraju zapisi za mejl) i da dodate samo dva zapisa. **Vrednosti prepišite iz Netlify-ja** (Domain management → domen → „Awaiting External DNS” / „Check DNS configuration”), ne iz ovog dokumenta:

| Tip | Naziv | Vrednost |
|---|---|---|
| A (ili ALIAS/ANAME ako ga GoDaddy nudi) | `@` | IP adresa koju prikaže Netlify |
| CNAME | `www` | `peaceful-frangipane-236be4.netlify.app` |

- [ ] Obrišite postojeći A zapis za `@` koji pokazuje na GoDaddy „parked” stranicu i isključite GoDaddy „Forwarding” ako je uključen.
- [ ] Ne menjajte nameservere (prebacivanje DNS-a na Netlify bi tražilo ručno prepisivanje svih zapisa za mejl).
- [ ] Sačekajte da se DNS proširi (obično do sat vremena, ponekad duže).

## 4. HTTPS

Domain management → HTTPS:

- [ ] „Verify DNS configuration” → „Provision certificate” (Let's Encrypt, besplatno).
- [ ] Sertifikat pokriva i `agrokomonline.com` i `www.agrokomonline.com`.
- [ ] HSTS zaglavlje sajt već šalje (`netlify.toml`).

## 5. Provera preusmeravanja

Svaki red mora da završi na `https://agrokomonline.com/…` u **jednom** koraku:

```
curl -sI http://agrokomonline.com/            | grep -i "^HTTP\|^location"
curl -sI http://www.agrokomonline.com/        | grep -i "^HTTP\|^location"
curl -sI https://www.agrokomonline.com/sadnice | grep -i "^HTTP\|^location"
curl -sI https://peaceful-frangipane-236be4.netlify.app/sadnice | grep -i "^HTTP\|^location"
curl -sI https://agrokomonline.com/nema-ove-stranice | grep -i "^HTTP\|x-robots"
curl -sI https://agrokomonline.com/vrste/sadnice-jabuke | grep -i "^HTTP\|^location"
```

Očekivano: 301 → `https://agrokomonline.com/…`; pretposlednji 404 sa `x-robots-tag: noindex`; poslednji 301 → `/sadnice/sadnice-jabuke`.

- [ ] Adresa `*.netlify.app` preusmerava na domen. To Netlify radi sam kad je postavljen Primary domain. Ako i dalje vraća 200, proverite korak 2.

## 6. Provera sajta na domenu

- [ ] `https://agrokomonline.com/robots.txt` — poslednji red je `Sitemap: https://agrokomonline.com/sitemap.xml`.
- [ ] `https://agrokomonline.com/sitemap.xml` — četiri mape, sve adrese na domenu.
- [ ] `https://agrokomonline.com/llms.txt` — telefon, adresa i pravila kupovine su tačni.
- [ ] Izvorni kod početne (Ctrl+U): `canonical` i `og:url` su `https://agrokomonline.com/`.
- [ ] `https://agrokomonline.com/og.jpg` se otvara.
- [ ] Probna porudžbina do kraja (korpa → plaćanje → „Hvala” → mejl).
- [ ] Konzola pregledača (F12) na početnoj, kategoriji i proizvodu: bez crvenih grešaka. Posebno proverite da CSP ne blokira slike i Supabase.

## 7. Supabase

- [ ] Authentication → URL Configuration → **Site URL** = `https://agrokomonline.com`; u Redirect URLs dodati `https://agrokomonline.com/**`.
- [ ] Edge Functions → Secrets: `SITE_URL` = `https://agrokomonline.com` (link i QR kod porudžbine u mejlu).

## 8. Netlify: roboti i zaštita

- [ ] Site configuration → Access & security: **Password protection / Visitor access** je isključen (sajt je javan). Dok je uključen, i Google i AI roboti dobijaju 401.
- [ ] Ako postoji podešavanje za blokiranje AI robota ili „Bot protection / Firewall rules” — ne blokirati: Googlebot, Bingbot, OAI-SearchBot, ChatGPT-User, GPTBot, ClaudeBot, Claude-SearchBot, Claude-User, PerplexityBot, Perplexity-User, Applebot. U kodu nema nikakvog blokiranja po korisničkom agentu ni po IP adresi.
- [ ] Rate limiting (ako se uključi) ne postavljati nisko: sitemap ima 311 adresa.

## 9. Google Search Console

- [ ] search.google.com/search-console → Add property → **Domain** → `agrokomonline.com`.
- [ ] Google prikaže TXT zapis → dodati ga kod GoDaddy-ja (Tip TXT, Naziv `@`). To je **drugi** TXT zapis pored SPF-a; SPF se ne dira.
- [ ] Sitemaps → dodati `https://agrokomonline.com/sitemap.xml`.
- [ ] URL Inspection → početna, jedna kategorija, jedan proizvod, jedan savet → „Request indexing”.
- [ ] Posle 1–2 nedelje: Pages (šta nije indeksirano i zašto), Merchant listings i Product snippets (greške u šemi).
- [ ] Ako u Search Console-u postoji property za `*.netlify.app` adresu, ostavite ga (preusmerenja prenose signal); ništa ne uklanjati.

## 10. Bing Webmaster Tools

- [ ] bing.com/webmasters → Import from Google Search Console (najbrže) ili DNS potvrda.
- [ ] Proveriti da je sitemap preuzet. Bing-ov indeks koriste i ChatGPT pretraga i Copilot.

## 11. Google Analytics 4 (opciono, ali preporučeno)

- [ ] analytics.google.com → novi property → Web stream za `https://agrokomonline.com` → Measurement ID (`G-…`).
- [ ] Upisati ga u `src/config/site.ts` → `gaId`. Analitika se učitava samo posetiocima koji prihvate kolačiće.
- [ ] Admin → Events → označiti kao ključne događaje: `purchase`, `phone_click`.
- [ ] Kanal „AI asistenti”: uputstvo je u `docs/ai-visibility-prompts.md`.

## 12. Mejl: SPF, DKIM, DMARC

Domen već šalje mejlove preko Zoho-a (sandučići) i Resend-a (potvrde porudžbina). Proverite (mxtoolbox.com → SuperTool, ili `dig TXT agrokomonline.com`):

- [ ] **MX** pokazuje na Zoho (`mx.zoho.eu` / `mx2` / `mx3`, ili `.com` varijanta — prema Zoho panelu).
- [ ] **SPF**: tačno **jedan** TXT zapis na `@` koji počinje sa `v=spf1` i sadrži Zoho (`include:zoho.eu` ili `zohomail.com`, prema Zoho panelu). Resend koristi poddomen `send`, pa se u glavni SPF ne dodaje. Dva SPF zapisa = oba nevažeća.
- [ ] **DKIM**: Zoho selektor (`zmail._domainkey` ili kako je prikazano u Zoho-u) i Resend (`resend._domainkey`) — oba „verified” u svojim panelima.
- [ ] **DMARC**: TXT zapis `_dmarc` . Ako ne postoji, dodati za početak: `v=DMARC1; p=none; rua=mailto:agrokom@agrokomonline.com`. Posle mesec dana bez problema pooštriti na `p=quarantine`.
- [ ] Adresa `reklamacije@agrokomonline.com` postoji u Zoho-u (sandučić ili alias) — objavljena je na sajtu.
- [ ] Probna porudžbina: mejl kupcu stiže u Inbox (Gmail → „Show original”: SPF, DKIM i DMARC = PASS).

## 13. Posle puštanja (prve dve nedelje)

- [ ] Google Business Profile: u polje „Website” upisati `https://agrokomonline.com/`; adresu profila upisati u `src/config/site.ts` → `social.googleBusiness`.
- [ ] Facebook/Instagram i svi imenici: zameniti staru adresu sajta novom.
- [ ] Facebook Sharing Debugger (developers.facebook.com/tools/debug) → uneti adresu početne → „Scrape Again” (osvežava sliku i opis pri deljenju).
- [ ] Rich Results Test (search.google.com/test/rich-results) na jednoj stranici proizvoda i jednom savetu.
- [ ] Ponoviti Lighthouse merenje na domenu i upisati u `docs/seo-geo-report.md`.
- [ ] Prvo mesečno merenje iz `docs/ai-visibility-prompts.md`.

## Ako klijent dobije pristup domenu sadniceprodaja.com

To je stari sajt rasadnika i sa njega se trenutno učitavaju sve slike proizvoda.

- [ ] **Pre bilo kakve promene na tom domenu** prebaciti slike u Supabase Storage (inače prodavnica ostaje bez slika).
- [ ] Zatim domen usmeriti na Netlify kao „domain alias” i dodati 301 preusmerenja starih adresa na nove u `netlify.toml` — tako novi sajt nasleđuje pozicije starog.
