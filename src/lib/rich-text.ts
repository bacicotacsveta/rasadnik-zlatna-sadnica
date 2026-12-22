/**
 * Opis sadnice je običan tekst sa malo oznaka (bez HTML-a, bezbedno za prikaz):
 *   - prazan red razdvaja blokove
 *   - blok koji počinje sa „## ” je podnaslov
 *   - redovi koji počinju sa „• ” (ili „- ”) su nabrajanje
 */
export type RichBlock =
  | { type: "h"; text: string }
  | { type: "p"; text: string }
  | { type: "ul"; items: string[] }
  | { type: "table"; rows: string[][] };

const BULLET = /^\s*(?:•|-|\*)\s+/;
const ROW = /^\|.*\|$/;

export function parseRichText(text: string): RichBlock[] {
  return text
    .replace(/\r\n/g, "\n")
    .split(/\n\s*\n/)
    .map((b) => b.trim())
    .filter(Boolean)
    .flatMap((b): RichBlock[] => {
      if (b.startsWith("## ")) return [{ type: "h", text: b.slice(3).replace(/\*\*/g, "").trim() }];
      const lines = b
        .split("\n")
        .map((l) => l.trim())
        .filter(Boolean);
      if (lines.every((l) => ROW.test(l)))
        return [
          {
            type: "table",
            rows: lines.map((l) =>
              l
                .slice(1, -1)
                .split("|")
                .map((c) => c.trim()),
            ),
          },
        ];
      if (lines.every((l) => BULLET.test(l)))
        return [{ type: "ul", items: lines.map((l) => l.replace(BULLET, "")) }];
      return [{ type: "p", text: lines.join(" ") }];
    });
}

/** „**podebljano**” u tekstu → delovi za prikaz (bold = neparni indeksi). */
export function splitBold(text: string): { text: string; bold: boolean }[] {
  return text
    .split(/\*\*(.+?)\*\*/g)
    .map((t, i) => ({ text: t, bold: i % 2 === 1 }))
    .filter((x) => x.text);
}

/** Isti tekst bez oznaka (za izvode, meta opise i šemu). */
export function plainText(text: string): string {
  return text
    .replace(/^##\s+/gm, "")
    .replace(/^\s*(?:•|-|\*)\s+/gm, "")
    .replace(/\*\*/g, "")
    .replace(
      /^\|(.*)\|$/gm,
      (_, r: string) =>
        r
          .split("|")
          .map((c) => c.trim())
          .join(": ") + ".",
    )
    .replace(/\s+/g, " ")
    .trim();
}
