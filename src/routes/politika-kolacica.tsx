import { createFileRoute, Link } from "@tanstack/react-router";
import { pageHead } from "@/lib/seo";
import { CookieChoice } from "@/components/site/CookieBanner";
import { LegalPage, type LegalSection } from "@/components/site/Legal";

export const Route = createFileRoute("/politika-kolacica")({
  head: () =>
    pageHead({
      title: "Politika kolačića",
      description:
        "Šta sajt čuva u vašem pregledaču (korpa i izbor o kolačićima), kada se učitava Google mapa i kako da promenite svoj izbor.",
      path: "/politika-kolacica",
    }),
  component: Kolacici,
});

const sections: LegalSection[] = [
  {
    id: "sta-su",
    title: "Šta su kolačići",
    body: (
      <p>
        Kolačići su mali zapisi koje sajt čuva u vašem pregledaču. Isto važi i za srodne načine
        čuvanja, kao što je lokalna memorija pregledača (localStorage), koju ovaj sajt koristi. Ovde
        ih sve zovemo kolačići.
      </p>
    ),
  },
  {
    id: "neophodni",
    title: "Šta ovaj sajt čuva",
    body: (
      <>
        <p>
          Sajt čuva samo ono što je neophodno da bi radio. Za to po zakonu nije potrebna vaša
          saglasnost. Sajt nema oglase. Posete brojimo alatom Rampify koji ne koristi kolačiće i ne
          šalje lične podatke. Google Analytics učitavamo samo uz vašu saglasnost (vidite niže).
        </p>
        <ul>
          <li>
            <strong>nakic-korpa-v1</strong> — sadržaj vaše korpe, da ne nestane kad zatvorite
            stranicu. Ostaje dok ne ispraznite korpu ili ne obrišete podatke sajta.
          </li>
          <li>
            <strong>nale-kolacici-v1</strong> — vaš izbor sa obaveštenja o kolačićima, da vas ne
            pitamo ponovo.
          </li>
          <li>
            <strong>zapis o prijavi</strong> — nastaje samo kada se prodavac prijavi u deo sajta za
            upravljanje. Kod kupaca ne postoji.
          </li>
        </ul>
        <p>Ovi zapisi ostaju na vašem uređaju.</p>
      </>
    ),
  },
  {
    id: "trece-strane",
    title: "Kolačići trećih strana (Google Analytics, Meta Pixel i Google mapa)",
    body: (
      <>
        <p>
          <strong>Google Analytics</strong> (preko Google Tag Manager-a) meri koje se stranice
          posećuju i odakle dolaze posetioci. Google pri tome postavlja kolačiće i prima podatke o
          poseti (na primer, IP adresu). Učitavamo ga{" "}
          <strong>samo ako izaberete „Prihvatam sve”</strong>.
        </p>
        <p>
          <strong>Meta Pixel</strong> (Facebook/Instagram) meri posete, pregledane sadnice,
          dodavanje u korpu i porudžbine, da bismo merili i prilagodili oglase. Meta pri tome
          postavlja kolačiće i prima podatke o poseti. Podaci kupca (ime, adresa, telefon, mejl) se
          ne šalju. Učitavamo ga <strong>samo ako izaberete „Prihvatam sve”</strong>.
        </p>
        <p>
          Na stranici Kontakt nalazi se <strong>Google mapa</strong>. Kada se mapa učita, Google
          može da postavi svoje kolačiće i da primi podatke o vašoj poseti. Zato mapu učitavamo{" "}
          <strong>samo ako izaberete „Prihvatam sve”</strong> ili je sami uključite na stranici
          Kontakt. Bez toga umesto mape vidite adresu i link ka mapi.
        </p>
      </>
    ),
  },
  {
    id: "izbor",
    title: "Vaš izbor",
    body: (
      <>
        <p>Izbor možete da promenite u svakom trenutku:</p>
        <CookieChoice />
      </>
    ),
  },
  {
    id: "brisanje",
    title: "Kako da obrišete kolačiće",
    body: (
      <p>
        U podešavanjima pregledača možete da obrišete podatke ovog sajta ili da zabranite njihovo
        čuvanje. Ako to uradite, korpa će se isprazniti, a obaveštenje o kolačićima će se ponovo
        prikazati. O obradi ličnih podataka pročitajte{" "}
        <Link to="/politika-privatnosti">Politiku privatnosti</Link>.
      </p>
    ),
  },
];

function Kolacici() {
  return (
    <LegalPage
      title="Politika kolačića"
      intro="Šta sajt čuva u vašem pregledaču i kako o tome odlučujete."
      sections={sections}
    />
  );
}
