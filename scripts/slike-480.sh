#!/bin/sh
# Pravi manje verzije slika sadnica (480 px širine) za kartice i male prikaze:
#   public/sadnice/<slug>.webp  →  public/sadnice-480/<slug>.webp
# Sajt ih koristi preko srcset-a (src/lib/catalog.ts → plantSrcSet), pa telefon i kartice
# ne skidaju sliku od 1024 px. Pokrenuti posle dodavanja/zamene slika u public/sadnice:
#   npm run slike
# Potreban je cwebp (macOS: brew install webp). Postojeće male slike se preskaču ako su novije.
set -e
cd "$(dirname "$0")/../public"
mkdir -p sadnice-480
n=0
for f in sadnice/*.webp; do
  out="sadnice-480/$(basename "$f")"
  if [ ! -f "$out" ] || [ "$f" -nt "$out" ]; then
    cwebp -quiet -q 78 -m 6 -resize 480 0 -metadata none "$f" -o "$out"
    n=$((n + 1))
  fi
done
# Male slike čije velike više ne postoje.
for f in sadnice-480/*.webp; do
  [ -f "sadnice/$(basename "$f")" ] || { rm "$f"; echo "obrisana: $f"; }
done
echo "[slike] napravljeno/osveženo: $n, ukupno: $(ls sadnice-480 | wc -l | tr -d ' ')"

# JPG kopije za Meta katalog (feed /meta-feed.xml, src/lib/meta-feed.ts): Meta pouzdano prima
# samo JPG/PNG. Koristi macOS „sips" (ili dwebp + ImageMagick ako sips ne postoji).
mkdir -p sadnice-jpg
j=0
for f in sadnice/*.webp; do
  out="sadnice-jpg/$(basename "$f" .webp).jpg"
  if [ ! -f "$out" ] || [ "$f" -nt "$out" ]; then
    if command -v sips >/dev/null 2>&1; then
      sips -s format jpeg -s formatOptions 70 "$f" --out "$out" >/dev/null
    else
      dwebp -quiet "$f" -o - | magick - -quality 70 "$out"
    fi
    j=$((j + 1))
  fi
done
for f in sadnice-jpg/*.jpg; do
  [ -f "sadnice/$(basename "$f" .jpg).webp" ] || { rm "$f"; echo "obrisana: $f"; }
done
echo "[slike] JPG za Meta: napravljeno/osveženo: $j, ukupno: $(ls sadnice-jpg | wc -l | tr -d ' ')"
