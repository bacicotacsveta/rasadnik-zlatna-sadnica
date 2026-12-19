// Sezonska poruka na početnoj. Računa se iz datuma, pa nikad ne ostaje zastarela
// („Sezona sadnje je počela" usred leta bi bilo netačno).
// Periodi su isti kao u savetu „Kada saditi voćke" (src/data/saveti.ts). Menjaju se samo ovde.

type MonthDay = [month: number, day: number];

interface Season {
  from: MonthDay;
  to: MonthDay;
  /** kratak tekst iznad naslova u prvom slajdu */
  label: string;
}

export const SEASONS: Season[] = [
  { from: [10, 20], to: [12, 15], label: "Sezona jesenje sadnje je u toku" },
  { from: [2, 20], to: [4, 30], label: "Sezona prolećne sadnje je u toku" },
];

/** Poruka van sezone sadnje. */
export const OFF_SEASON_LABEL = "Online prodavnica sadnica";

const key = ([month, day]: MonthDay) => month * 100 + day;

/** Poruka za dati datum (podrazumevano danas). */
export function seasonLabel(date: Date = new Date()): string {
  const today = key([date.getMonth() + 1, date.getDate()]);
  const season = SEASONS.find((s) => today >= key(s.from) && today <= key(s.to));
  return season?.label ?? OFF_SEASON_LABEL;
}
