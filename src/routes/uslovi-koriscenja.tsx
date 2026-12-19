import { createFileRoute, Link } from "@tanstack/react-router";
import { site } from "@/config/site";
import { pageHead } from "@/lib/seo";
import { LegalPage, SellerInfo, type LegalSection } from "@/components/site/Legal";

export const Route = createFileRoute("/uslovi-koriscenja")({
  head: () =>
    pageHead({
      title: "Uslovi korišćenja i kupovine",
      description:
        "Uslovi korišćenja sajta i poručivanja sadnica: kako se poručuje, cene, plaćanje pouzećem i dostava.",
      path: "/uslovi-koriscenja",
    }),
  component: Uslovi,
});

const sections: LegalSection[] = [
  {
    id: "prodavac",
    title: "Ko prodaje",
    body: (
      <>
        <p>
          Sadnice sa ovog sajta prodaje fizičko lice, pod nazivom {site.name} (u daljem tekstu:
          prodavac). Ovi uslovi važe za korišćenje sajta i za svaku porudžbinu poslatu preko njega.
        </p>
        <SellerInfo />
      </>
    ),
  },
  {
    id: "sajt",
    title: "Korišćenje sajta",
    body: (
      <>
        <p>
          Sajt možete slobodno da pregledate. Za poručivanje nije potrebna registracija. Tekstovi,
          fotografije i izgled sajta pripadaju prodavcu i ne smeju se koristiti u komercijalne svrhe
          bez njegove saglasnosti.
        </p>
        <p>
          Sadnice su živo bilje. Fotografije i opisi služe kao prikaz vrste, pa se isporučena
          sadnica može razlikovati po veličini, obliku i izgledu, zavisno od starosti sadnice i doba
          godine. Trudimo se da podaci na sajtu budu tačni; ako uočite grešku, javite nam.
        </p>
      </>
    ),
  },
  {
    id: "cene",
    title: "Cene",
    body: (
      <>
        <p>
          Cene su izražene u dinarima (RSD), po komadu. Važi cena koja je prikazana u trenutku
          slanja porudžbine.
        </p>
        <p>
          <strong>Cena dostave nije uračunata</strong> u cenu sadnica ni u iznos „Ukupno” u korpi,
          jer zavisi od količine i mesta isporuke. Vidite odeljak Dostava.
        </p>
        <p>
          Za sadnice sa oznakom „Cena na upit” cenu dobijate telefonom i ne mogu se poručiti preko
          sajta.
        </p>
      </>
    ),
  },
  {
    id: "porucivanje",
    title: "Poručivanje",
    body: (
      <>
        <ul>
          <li>
            Sadnice dodajete u korpu, a zatim unosite ime, prezime, telefon, email, grad i poštanski
            broj.
          </li>
          <li>
            Pre slanja vidite spisak sadnica, količine, cene i ukupan iznos, i možete da izmenite
            korpu.
          </li>
          <li>Klikom na dugme „Naruči” šaljete porudžbinu.</li>
          <li>Na email koji ste uneli stiže potvrda sa brojem porudžbine i spiskom sadnica.</li>
          <li>Posle toga vas zovemo telefonom da potvrdimo porudžbinu i dogovorimo dostavu.</li>
        </ul>
        <p>
          Ako neku sadnicu ne možemo da isporučimo, javićemo vam to; porudžbina ili njen deo se tada
          otkazuje, bez ikakvih troškova za vas. Porudžbinu možete da otkažete i vi, pozivom na{" "}
          <a href={site.phoneHref}>{site.phone}</a>, sve dok pošiljka nije poslata.
        </p>
      </>
    ),
  },
  {
    id: "placanje",
    title: "Plaćanje",
    body: (
      <p>
        Na sajtu nema plaćanja preko interneta. Plaća se isključivo pouzećem: gotovinom kuriru, u
        trenutku preuzimanja pošiljke. Ne unosite podatke o platnoj kartici i ništa ne plaćate
        unapred.
      </p>
    ),
  },
  {
    id: "dostava",
    title: "Dostava",
    body: (
      <>
        <p>
          Sadnice šaljemo kurirskom službom na teritoriji Republike Srbije. Posle porudžbine vas
          zovemo telefonom da dogovorimo adresu, termin i <strong>cenu dostave</strong>. Cenu
          dostave saznajete pre nego što pošiljka krene; ako vam ne odgovara, porudžbinu možete da
          otkažete bez troškova.
        </p>
        <p>
          Pošiljku pregledajte pri preuzimanju. Ako je paket vidljivo oštećen, prijavite to kuriru i
          javite nam odmah.
        </p>
      </>
    ),
  },
  {
    id: "problem",
    title: "Ako nešto nije u redu",
    body: (
      <>
        <p>
          Ako sadnica koju ste dobili ne odgovara porudžbini ili je stigla oštećena, pozovite nas na{" "}
          <a href={site.phoneHref}>{site.phone}</a> čim preuzmete pošiljku. Recite nam broj
          porudžbine i šta nije u redu, pa ćemo se dogovoriti kako da to rešimo.
        </p>
        <p>
          Kako da vratite sadnice i kada vraćamo novac piše na stranici{" "}
          <Link to="/povracaj">Povraćaj i reklamacije</Link>.
        </p>
        <p>
          Sadnica je živa biljka i njen prijem zavisi i od sadnje, zalivanja, zemljišta i vremena,
          na šta prodavac ne može da utiče.
        </p>
      </>
    ),
  },
  {
    id: "dostupnost",
    title: "Dostupnost sajta",
    body: (
      <p>
        Sajt povremeno može biti nedostupan zbog održavanja ili kvara. Ako porudžbina zbog toga ne
        prođe, pozovite nas.
      </p>
    ),
  },
  {
    id: "izmene",
    title: "Izmene uslova",
    body: (
      <p>
        Uslove možemo da izmenimo; izmenjeni tekst objavljujemo na ovoj stranici, sa datumom izmene.
        Na porudžbinu se primenjuju uslovi koji su važili kada je poslata. Kako obrađujemo vaše
        podatke piše u <Link to="/politika-privatnosti">Politici privatnosti</Link>, a šta sajt čuva
        u vašem pregledaču u <Link to="/politika-kolacica">Politici kolačića</Link>.
      </p>
    ),
  },
];

function Uslovi() {
  return (
    <LegalPage
      title="Uslovi korišćenja i kupovine"
      intro="Pravila po kojima radi sajt i po kojima poručujete sadnice preko njega."
      sections={sections}
    />
  );
}
