// Podaci o prodavcu za pravne stranice (Uslovi korišćenja, Politika privatnosti).
// Prodavac je fizičko lice — nema matičnog broja firme ni PIB-a.
// Prazno polje ("") se ne prikazuje na sajtu.
export const legal = {
  /** datum poslednje izmene pravnih tekstova */
  updated: "11. novembra 2026.",
  seller: {
    /** ime i prezime prodavca (ako je prazno, prikazuje se samo naziv rasadnika) */
    name: "",
    address: "Velika Drenova, 37245, opština Trstenik, Srbija",
    /** email za pitanja kupaca (opciono) */
    email: "zlatnasadnica@gmail.com",
  },
} as const;
