# Uputstvo: mejlovi o porudžbinama (Brevo + Supabase)

Mejlove šalje servis Brevo, sa adrese `rasadniknakic@gmail.com`. Domen nije potreban.
Nazivi dugmadi u Brevu i Supabase-u mogu malo da se razlikuju od ovde napisanih.

## Koji mejlovi se šalju
- **Kupcu:** potvrda porudžbine; promena statusa (U pripremi, Poslata, Otkazana, Vraćena); „porudžbina je otkazana" kad obrišeš porudžbinu ili kupca (samo ako još nije poslata).
- **Tebi** (`rasadniknakic@gmail.com`): obaveštenje o svakoj novoj porudžbini.
- Kad kupac odgovori na mejl, odgovor stiže na `rasadniknakic@gmail.com`.

Ako mejl ne prođe, porudžbina, promena statusa i brisanje i dalje rade normalno.

## 1. Brevo nalog
1. Na https://www.brevo.com napravi besplatan nalog sa adresom `rasadniknakic@gmail.com`.
2. Potvrdi adresu (link u mejlu) i popuni tražene podatke o firmi. Brevo ume da traži i potvrdu broja telefona.

## 2. Potvrda pošiljaoca
1. U Brevu: **Settings** (dole levo) → **Senders, Domains, IPs** → **Senders**.
2. Ako `rasadniknakic@gmail.com` već stoji na listi kao potvrđen, preskoči ostatak ovog koraka.
3. Inače: **Add a sender** → From name: `Rasadnik Nastić`, From email: `rasadniknakic@gmail.com` → **Save**.
4. Na tu adresu stiže kod od 6 cifara. Upiši ga u Brevo i klikni **Verify sender**.

## 3. API ključ
1. U Brevu: **Settings** → **SMTP & API** → kartica **API Keys** → **Generate a new API key**. Ime: `rasadnik`.
2. Kopiraj ključ (obično počinje sa `xkeysib-`). Prikazuje se samo jednom.
3. Ključ ne šalji nikome i ne upisuj ga u projekat. Ide samo u Supabase (korak 6).

## 4. SQL (jedna nova kolona)
Ako ovo već nisi pokrenuo: Supabase → **SQL Editor**:

```sql
alter table public.orders
  add column if not exists confirmation_email_sent_at timestamptz;
```

## 5. Postavljanje funkcije u Supabase
1. Supabase → **Edge Functions** → **Deploy a new function** → **Via Editor**.
2. Ime funkcije mora biti tačno: `send-order-email`.
3. Obriši primer koda i nalepi ceo sadržaj fajla `supabase/functions/send-order-email/index.ts`.
4. Klikni **Deploy**.
5. Otvori funkciju → **Details** (ili Settings) → **isključi** opciju „Verify JWT" → sačuvaj. Bez ovoga funkcija odbija sve pozive sa sajta.

Ako si funkciju već napravio ranije (verzija za Resend): otvori je, zameni ceo kod novim i ponovo klikni **Deploy**.

## 6. Tajne
Supabase → **Edge Functions** → **Secrets** → dodaj:

| Ime | Vrednost |
|---|---|
| `BREVO_API_KEY` | ključ iz koraka 3 |
| `OWNER_EMAIL` | `rasadniknakic@gmail.com` |

Ako si ranije dodao `RESEND_API_KEY`, slobodno ga obriši.

## 7. Proba
1. Na sajtu napravi porudžbinu sa nekom svojom drugom mejl adresom kao kupac.
2. Treba da stignu dva mejla: potvrda na adresu kupca i „Nova porudžbina #…" na `rasadniknakic@gmail.com`.
3. U adminu promeni status porudžbine u „U pripremi", pa „Poslata". Kupcu stiže po jedan mejl.
4. Napravi još jednu porudžbinu i obriši je iz admina. Kupcu stiže mejl da je otkazana.
5. Pogledaj i folder **Spam / Nepoželjno** kod kupca.

## Ako mejl ne stigne
1. Supabase → Edge Functions → `send-order-email` → **Logs**. Tu piše šta je Brevo odgovorio.
2. Brevo → **Transactional** → **Logs** (ili Statistics): vidi se da li je mejl primljen i isporučen.
3. Česti uzroci:
   - **U logu piše „Key not found" (401)** — tajna `BREVO_API_KEY` nije važeći API ključ. Najčešće je nalepljen SMTP ključ (počinje sa `xsmtpsib-`) umesto API ključa (počinje sa `xkeysib-`), ili je ključ nalepljen sa razmakom ili navodnicima. Napravi nov ključ na kartici **API Keys** i ponovo ga upiši u Supabase tajnu.
   - **„Verify JWT" nije isključen** (korak 5) — u logu nema ničeg, sajt dobija grešku 401.
   - **Pošiljalac nije potvrđen** (korak 2) — Brevo odbija mejl.
   - **Brevo blokira nepoznate IP adrese** — u logu piše nešto kao „unrecognised IP address". Tada u Brevu: **Settings** → **Security** → **Authorized IPs** → u redu „API keys" klikni **Deactivate for API keys**. Odobravanje pojedinačne adrese nije dovoljno, jer Supabase svaki put može da pozove sa druge adrese.
   - **Nalog još nije odobren za slanje** — Brevo ponekad traži da se nalog prvo aktivira; piše u njihovom panelu.
4. Ako ne možeš da rešiš, pošalji mi tekst iz Supabase logova.

## Šta treba da znaš
- **Besplatan Brevo nalog šalje do 300 mejlova dnevno** (proveri trenutno ograničenje u Brevu). Svaka porudžbina troši 2 mejla (kupac + ti), a svaka promena statusa još 1.
- **Spam:** mejlovi koji stižu sa Gmail adrese preko drugog servisa lakše završe u spamu nego mejlovi sa sopstvenog domena. Brevo zbog toga ume da prikaže drugačiju adresu pošiljaoca (na svom domenu), uz ime „Rasadnik Nastić". Odgovori kupaca i tada stižu na `rasadniknakic@gmail.com`.
- **Promena teksta mejlova ili telefona:** menjaju se na vrhu fajla `supabase/functions/send-order-email/index.ts`, posle čega fajl treba ponovo nalepiti u Supabase i kliknuti Deploy.

## Ako ikad kupiš domen
1. Brevo → **Senders, Domains, IPs** → **Domains** → dodaj domen i unesi DNS zapise koje Brevo prikaže.
2. Dodaj pošiljaoca na tom domenu (npr. `porudzbine@tvoj-domen.rs`).
3. U Supabase tajne dodaj `SENDER_EMAIL` sa tom adresom. Kod se ne menja.

Prelazak na drugi servis (npr. Resend) traži izmenu samo jedne funkcije (`sendEmail`) u istom fajlu.
