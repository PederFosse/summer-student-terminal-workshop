#!/usr/bin/env bash
# Treasure hunt #2 generator.
# Scatters a 3-part secret across 30 noise files under ~/finale.
# Find all parts with one search:  grep -rn "part" ~/finale | sort
set -euo pipefail

ROOT=~/finale
rm -rf "$ROOT"
mkdir -p "$ROOT"

for n in $(seq 1 30); do
  printf -v f "%s/note_%02d.log" "$ROOT" "$n"
  echo "nothing here" > "$f"
done

echo "part1=JEG" >> "$ROOT/note_07.log"
echo "part2=MÅ"  >> "$ROOT/note_19.log"
echo "part3=BADE" >> "$ROOT/note_25.log"

echo "Finale scattered across $ROOT 🗺️"
echo "Reassemble the secret with grep — no peeking at this script!"
