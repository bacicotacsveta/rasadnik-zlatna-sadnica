# Uputstvo: postavljanje sajta na Netlify

Nazivi dugmadi na GitHub-u i Netlify-ju mogu malo da se razlikuju od ovde napisanih.

## Pre postavljanja
1. U terminalu, u folderu projekta, pokreni: `npm run check:deploy`
   Treba da se završi sa „Sve provere su prošle." (build, stranice, bezbednosna zaglavlja, pretraga tajnih ključeva).
2. U Supabase → **SQL Editor** pokreni zaštitu od zatrpavanja lažnim porudžbinama (isti blok je u `supabase/schema.sql`, odeljak 8b):

```sql
create or replace function public.limit_order_rate()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select count(*) from public.orders where created_at > now() - interval '1 hour') >= 30
     or (select count(*) from public.orders where created_at > now() - interval '1 day') >= 120 then
    raise exception 'Trenutno ne možemo da primimo porudžbinu preko sajta. Pokušajte kasnije ili nas pozovite.';
  end if;
  return new;
end $$;

drop trigger if exists orders_rate_limit on public.orders;
create trigger orders_rate_limit
  before insert on public.orders
  for each row execute function public.limit_order_rate();
```

   Granice su 30 porudžbina na sat i 120 na dan, za ceo sajt. Ako ti je to malo, promeni brojeve.

## Važno: prevlačenje foldera na Netlify NE radi
Stranice ovog sajta pravi serverska funkcija, a ručno otpremanje foldera (drag & drop) šalje samo slike i fajlove, bez funkcije. Rezultat je Netlify stranica „Page not found". Sajt mora da se postavi na jedan od dva načina ispod.

## Način A: iz terminala, bez GitHub-a
Netlify alat (`netlify`) je već instaliran na ovom računaru.
1. Prijavi alat na nalog na kom je sajt (otvara se browser):

```bash
netlify login --new
```

2. Folder projekta je već povezan sa sajtom `poetic-lamington-70b64a`. U folderu projekta pokreni:

```bash
netlify deploy --prod
```

   Komanda sama pravi build i šalje ga zajedno sa funkcijom. Vrednosti iz tvog `.env` fajla se ugrađuju pri buildu, pa ih za ovaj način ne moraš unositi na Netlify.
   (Opcija `--site ime-sajta` ne radi sa imenom sajta. Ako folder treba ponovo povezati: `netlify link`.)
3. Za svaku sledeću izmenu ponovi korak 2.
4. Povratak na drugi Netlify nalog u terminalu: `netlify switch`.

## Način B: preko GitHub-a (automatsko objavljivanje)
Koraci 1 i 2 ispod.

## 1. Kod na GitHub
Netlify preuzima kod sa GitHub-a.
1. Na https://github.com napravi nalog i nov **privatan** repozitorijum (bez README fajla).
2. U terminalu, u folderu projekta:

```bash
git init
git add .
git commit -m "Rasadnik Nastić"
git branch -M main
git remote add origin https://github.com/TVOJ-NALOG/IME-REPOZITORIJUMA.git
git push -u origin main
```

Fajl `.env` se ne šalje na GitHub (naveden je u `.gitignore`). Tako i treba.

## 2. Sajt na Netlify-ju
1. Na https://app.netlify.com napravi nalog → **Add new project** → **Import an existing project** → GitHub → izaberi repozitorijum.
2. Podešavanja builda Netlify čita iz fajla `netlify.toml`. Ne menjaj ih.
3. Pre nego što klikneš Deploy, dodaj **Environment variables**:

| Ime | Vrednost |
|---|---|
| `VITE_SUPABASE_URL` | ista kao u tvom `.env` fajlu |
| `VITE_SUPABASE_ANON_KEY` | ista kao u tvom `.env` fajlu (počinje sa `sb_publishable_`) |

   **Ne označavaj ih kao „secret"** i ne dodaj nijednu drugu varijablu. Supabase secret ključ i Brevo ključ NE idu na Netlify.
4. Klikni **Deploy**. Kad se završi, dobijaš adresu oblika `ime-sajta.netlify.app`.

Ako build padne sa porukom o „secrets scanning": proveri da te dve varijable nisu označene kao secret.

## 3. Posle prvog postavljanja
1. Otvori sajt i prođi ceo tok: ponuda → korpa → porudžbina → `/admin` → promena statusa → mejl.
2. Supabase → **Authentication** → **URL Configuration** → u **Site URL** upiši adresu sajta.
3. Supabase → **Authentication** → **Sign In / Providers** → isključi **Allow new users to sign up**, ako već nisi. Admin nalog i dalje radi.
4. Proveri zaglavlja na https://securityheaders.com (upiši adresu sajta).

Svaki sledeći `git push` automatski objavljuje novu verziju.

## Šta je javno, a šta tajno
- **Javno (vidi se u browseru, i mora):** adresa Supabase projekta i publishable ključ. Browser bez njih ne može da čita katalog ni da pošalje porudžbinu. Ne mogu se sakriti i nisu tajna — šta sme da se radi sa njima određuju pravila u bazi (RLS).
- **Tajno (nikad u projektu, na GitHub-u ni na Netlify-ju):** Supabase secret ključ, Brevo API ključ, lozinka admin naloga. Brevo ključ je samo u Supabase → Edge Functions → Secrets.

## Ako nešto ne radi
- **Stranice prazne ili greška 500:** Netlify → Logs → Functions. Najčešće nedostaju env varijable; posle dodavanja pokreni **Trigger deploy**.
- **Slike ili mapa se ne prikazuju, a u konzoli browsera piše „Content Security Policy":** adresa tog servisa nije dozvoljena. Dozvole su u `src/lib/security-headers.ts`.
- **Ne koristi `npm run build` za Netlify.** Ta komanda pravi verziju za drugi hosting. Netlify sam pokreće `npm run build:netlify`, koja pravi i statički HTML za početnu, „O nama" i „Kontakt".
- **Ispravke u funkciji za mejlove** se ne objavljuju preko Netlify-ja: fajl `supabase/functions/send-order-email/index.ts` se i dalje ručno lepi u Supabase.
