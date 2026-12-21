import { createFileRoute, Link } from "@tanstack/react-router";
import { site } from "@/config/site";
import { pageHead } from "@/lib/seo";
import { ContactWays, LegalPage, SellerInfo, type LegalSection } from "@/components/site/Legal";

export const Route = createFileRoute("/politika-privatnosti")({
  head: () =>
    pageHead({
      title: "Politika privatnosti",
      description:
        "Koje lične podatke prikupljamo kada poručite sadnice, zašto, kome ih dajemo, koliko ih čuvamo i koja prava imate.",
      path: "/politika-privatnosti",
    }),
  component: Privatnost,
});

const sections: LegalSection[] = [
  {
    id: "rukovalac",
    title: "Ko obrađuje vaše podatke",
    body: (
      <>
        <p>
          Vaše podatke obrađuje prodavac — fizičko lice koje prodaje sadnice pod nazivom {site.name}
          . Podatke obrađujemo u skladu sa Zakonom o zaštiti podataka o ličnosti Republike Srbije.
        </p>
        <SellerInfo />
      </>
    ),
  },
  {
    id: "podaci",
    title: "Koje podatke prikupljamo",
    body: (
      <>
        <p>
          <strong>Kada pošaljete porudžbinu:</strong> ime i prezime, broj telefona, email adresu,
          grad i poštanski broj, kao i šta ste poručili, po kojoj ceni i kada. Adresu za isporuku
          dobijamo od vas telefonom.
        </p>
        <p>
          <strong>Kada posetite sajt:</strong> serveri na kojima se sajt nalazi beleže tehničke
          podatke o poseti (IP adresa, vreme, vrsta pregledača). To je uobičajeno za svaki sajt i
          služi za rad i bezbednost.
        </p>
        <p>
          <strong>U vašem pregledaču:</strong> sadržaj korpe i izbor o kolačićima. Ti podaci ostaju
          na vašem uređaju; vidite <Link to="/politika-kolacica">Politiku kolačića</Link>.
        </p>
        <p>
          <strong>Brojanje poseta:</strong> ako izaberete „Prihvatam sve” na obaveštenju o
          kolačićima, učitavaju se Google Analytics i Meta Pixel (Facebook/Instagram), koji mere
          posete i uspešnost oglasa i mogu da postave kolačiće. Vaši podaci iz porudžbine im se ne
          šalju.
        </p>
        <p>
          Ne prikupljamo podatke o platnim karticama (plaća se pouzećem), ne pravimo korisničke
          naloge i ne koristimo alate za oglašavanje.
        </p>
      </>
    ),
  },
  {
    id: "svrha",
    title: "Zašto ih obrađujemo i po kom osnovu",
    body: (
      <ul>
        <li>
          <strong>Izvršenje porudžbine:</strong> da primimo i isporučimo porudžbinu, pošaljemo vam
          potvrdu i obaveštenja o porudžbini mejlom i pozovemo vas radi dogovora o dostavi.
        </li>
        <li>
          <strong>Legitimni interes:</strong> zaštita sajta od zloupotrebe (na primer, od lažnih
          porudžbina).
        </li>
      </ul>
    ),
  },
  {
    id: "primaoci",
    title: "Kome dajemo podatke",
    body: (
      <>
        <p>Podatke ne prodajemo i ne dajemo ih drugima radi oglašavanja. Pristup imaju samo:</p>
        <ul>
          <li>kurirska služba koja dostavlja pošiljku (ime, telefon i adresa);</li>
          <li>Supabase — servis na kome se nalazi baza sa porudžbinama;</li>
          <li>Netlify — servis na kome se nalazi sajt;</li>
          <li>Brevo — servis preko koga šaljemo mejlove o porudžbini;</li>
          <li>državni organi, kada nas na to obavezuje zakon.</li>
        </ul>
        <p>
          Navedeni servisi podatke obrađuju po našem nalogu. Njihovi serveri mogu se nalaziti van
          Republike Srbije, pa se podaci mogu obrađivati i u inostranstvu.
        </p>
      </>
    ),
  },
  {
    id: "rok",
    title: "Koliko čuvamo podatke",
    body: (
      <ul>
        <li>
          Podatke o porudžbini čuvamo dok je to potrebno radi isporuke i eventualnih pitanja u vezi
          sa porudžbinom. Posle toga ih brišemo, a možete i sami da tražite brisanje.
        </li>
        <li>
          Tehničke zapise o posetama čuvaju servisi na kojima je sajt, u rokovima koje oni određuju.
        </li>
        <li>Korpa ostaje u vašem pregledaču dok je ne ispraznite ili ne obrišete podatke sajta.</li>
      </ul>
    ),
  },
  {
    id: "prava",
    title: "Vaša prava",
    body: (
      <>
        <p>U vezi sa svojim podacima imate pravo da:</p>
        <ul>
          <li>saznate da li ih obrađujemo i dobijete njihovu kopiju;</li>
          <li>tražite ispravku netačnih ili dopunu nepotpunih podataka;</li>
          <li>tražite brisanje, kada za dalje čuvanje nema zakonskog osnova;</li>
          <li>tražite ograničenje obrade;</li>
          <li>uložite prigovor na obradu koja se zasniva na legitimnom interesu;</li>
          <li>dobijete podatke u obliku pogodnom za prenos drugom rukovaocu.</li>
        </ul>
        <p>
          Zahtev podnosite <ContactWays />. Odgovaramo najkasnije u roku od 30 dana.
        </p>
        <p>
          Ako smatrate da podatke obrađujemo protivno zakonu, možete podneti pritužbu Povereniku za
          informacije od javnog značaja i zaštitu podataka o ličnosti, Bulevar kralja Aleksandra 15,
          11120 Beograd,{" "}
          <a href="https://www.poverenik.rs" target="_blank" rel="noopener noreferrer">
            www.poverenik.rs
          </a>
          .
        </p>
      </>
    ),
  },
  {
    id: "obaveznost",
    title: "Da li morate da date podatke",
    body: (
      <p>
        Podaci iz obrasca za porudžbinu su neophodni da bismo porudžbinu primili i isporučili. Bez
        njih ne možete da poručite preko sajta, ali uvek možete da nas pozovete ili dođete u
        rasadnik.
      </p>
    ),
  },
  {
    id: "bezbednost",
    title: "Kako čuvamo podatke",
    body: (
      <p>
        Sajt koristi šifrovanu vezu (HTTPS). Podacima o porudžbinama može da pristupi samo prodavac,
        preko naloga zaštićenog lozinkom. Nijedan sistem nije potpuno siguran; ako dođe do povrede
        podataka koja može da ugrozi vaša prava, postupićemo kako zakon nalaže.
      </p>
    ),
  },
  {
    id: "izmene",
    title: "Izmene politike",
    body: (
      <p>Ako promenimo način obrade podataka, izmenićemo ovaj tekst i datum na vrhu stranice.</p>
    ),
  },
];

function Privatnost() {
  return (
    <LegalPage
      title="Politika privatnosti"
      intro="Koje podatke o vama prikupljamo, zašto, i šta možete da tražite od nas."
      sections={sections}
    />
  );
}
