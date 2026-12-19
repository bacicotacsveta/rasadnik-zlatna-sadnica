import { createFileRoute, Link } from "@tanstack/react-router";
import { site } from "@/config/site";
import { pageHead } from "@/lib/seo";
import { ContactWays, LegalPage, type LegalSection } from "@/components/site/Legal";

export const Route = createFileRoute("/povracaj")({
  head: () =>
    pageHead({
      title: "Povraćaj i reklamacije",
      description:
        "Odustanak od kupovine u roku od 14 dana od preuzimanja, vraćanje sadnica, povraćaj novca i šta da uradite ako pošiljka stigne oštećena.",
      path: "/povracaj",
    }),
  component: Povracaj,
});

const sections: LegalSection[] = [
  {
    id: "odustanak",
    title: "Odustanak od kupovine (14 dana)",
    body: (
      <>
        <p>
          Sadnice poručene preko sajta ili telefonom možete da vratite{" "}
          <strong>u roku od 14 dana</strong> od dana kada ste ih preuzeli. Razlog ne morate da
          navodite.
        </p>
        <p>
          Dovoljno je da nam to javite pre isteka roka: <ContactWays />. Recite nam broj porudžbine
          i koje sadnice vraćate.
        </p>
      </>
    ),
  },
  {
    id: "vracanje",
    title: "Kako se sadnice vraćaju",
    body: (
      <ul>
        <li>
          Sadnice pošaljite nazad najkasnije 14 dana od dana kada ste nam javili da odustajete.
        </li>
        <li>Troškove slanja sadnica nazad snosi kupac.</li>
        <li>
          Sadnice treba da budu u stanju u kom su stigle: neposađene, sa zaštićenim i vlažnim
          korenom. Sadnica je živa biljka, pa je čuvajte na hladnom mestu i ne ostavljajte je da se
          osuši.
        </li>
        <li>
          Ako je sadnica oštećena zato što nije čuvana kako treba, iznos koji vraćamo umanjujemo za
          tu štetu.
        </li>
      </ul>
    ),
  },
  {
    id: "novac",
    title: "Povraćaj novca",
    body: (
      <>
        <p>
          Novac koji ste platili za sadnice vraćamo najkasnije 14 dana od dana kada ste nam javili
          da odustajete. Možemo da sačekamo dok sadnice ne stignu nazad ili dok nam ne pošaljete
          dokaz da ste ih poslali.
        </p>
        <p>
          Pošto se sadnice plaćaju pouzećem, novac vraćamo uplatom na tekući račun koji nam
          navedete.
        </p>
      </>
    ),
  },
  {
    id: "reklamacija",
    title: "Oštećena ili pogrešna pošiljka",
    body: (
      <>
        <p>
          Pošiljku pregledajte pri preuzimanju. Ako je paket vidljivo oštećen, prijavite to kuriru i
          pozovite nas odmah.
        </p>
        <p>
          Ako ste dobili pogrešnu sadnicu ili sadnicu sa nedostatkom, pozovite nas na{" "}
          <a href={site.phoneHref}>{site.phone}</a> ili pišite na{" "}
          <a href={`mailto:${site.complaintsEmail}`}>{site.complaintsEmail}</a> i navedite broj
          porudžbine; fotografija pomaže. Odgovaramo najkasnije u roku od 8 dana. Sadnicu
          zamenjujemo ili vraćamo novac.
        </p>
        <p>
          Prijem sadnice posle sadnje zavisi i od sadnje, zalivanja, zemljišta i vremena, pa sadnica
          koja se nije primila zbog nege nije osnov za reklamaciju.
        </p>
      </>
    ),
  },
  {
    id: "otkazivanje",
    title: "Otkazivanje pre slanja",
    body: (
      <p>
        Dok pošiljka nije poslata, porudžbinu možete da otkažete besplatno, pozivom na{" "}
        <a href={site.phoneHref}>{site.phone}</a>. Ostala pravila kupovine su u{" "}
        <Link to="/uslovi-koriscenja">Uslovima korišćenja i kupovine</Link>.
      </p>
    ),
  },
];

function Povracaj() {
  return (
    <LegalPage
      title="Povraćaj i reklamacije"
      intro="Kako da vratite sadnice, kada vraćamo novac i šta da uradite ako pošiljka nije u redu."
      sections={sections}
    />
  );
}
