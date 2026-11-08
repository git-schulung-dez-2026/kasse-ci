#!/usr/bin/env bash
# Kasse des Bistros „Zum fröhlichen Commit“
# Aufruf:  bash kasse.sh               Bon für Tisch 7
#          bash kasse.sh tisch12.txt   Bon für einen anderen Tisch
bestellung="${1:-tisch7.txt}"

preis() { grep "^$1;" preise.txt | cut -d';' -f2; }
euro()  { printf '%d,%02d' $(( $1 / 100 )) $(( $1 % 100 )); }

echo "Bistro „Zum fröhlichen Commit“"
echo "Commitgasse 1 · 12345 Gitstadt"
echo "Bon: $bestellung"
echo "============================================="
summe=0
while IFS=';' read -r anzahl gericht; do
  gericht="${gericht%$'\r'}"
  [ -z "$gericht" ] && continue
  p=$(preis "$gericht")
  betrag=$(( anzahl * p ))
  summe=$(( summe + betrag ))
  printf '%3d x %-18s %8s EUR\n' "$anzahl" "$gericht" "$(euro "$betrag")"
done < "$bestellung"
echo "============================================="
printf '%-24s %8s EUR\n' "Summe" "$(euro "$summe")"
