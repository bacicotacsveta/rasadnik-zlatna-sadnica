// Podešavanja prodavnice na jednom mestu.
// Dostava se NE naplaćuje preko sajta — cena nije fiksna i dogovara se telefonom.

/** Najveća količina jedne sadnice u korpi (isto ograničenje važi i u create_order). */
export const MAX_QTY = 99;

/** Najmanji ukupni iznos porudžbine (RSD), bez dostave (≈10 €). Isto se proverava i u create_order. */
export const MIN_ORDER_TOTAL = 1200;
