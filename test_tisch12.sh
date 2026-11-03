#!/usr/bin/env bash
# Prüft den Bon von Tisch 12 (Weihnachtsfeier, 12 Personen).
# Richtig ist: Summe 132,00 EUR
# Exit-Code 0 = richtig, 1 = falsch (so versteht es auch git bisect run)
if bash kasse.sh tisch12.txt | grep -q "^Summe .* 132,00 EUR"; then
  echo "Tisch 12: richtig"
  exit 0
else
  echo "Tisch 12: FALSCH"
  exit 1
fi
