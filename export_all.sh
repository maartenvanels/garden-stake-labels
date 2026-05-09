#!/bin/bash
# ============================================
# Export every label to STL
# Usage: bash export_all.sh
# ============================================

OPENSCAD="/c/Program Files/OpenSCAD/openscad.com"
SCAD_FILE="garden_stake.scad"
OUTPUT_DIR="stl"

mkdir -p "$OUTPUT_DIR"

# Labels: filename|label_text
LABELS=(
    "Winter_Erwt|WINTER ERWT"
    "Peultjes|PEULTJES"
    "Pompoen|POMPOEN"
    "Meiraap|MEIRAAP"
    "Rode_Bieten|RODE BIETEN"
    "Chioggia|CHIOGGIA"
    "Koriander|KORIANDER"
    "Nz_Spinazie|NZ. SPINAZIE"
    "Tomaat|TOMAAT"
    "Wortel|WORTEL"
    "Aardappel|AARDAPPEL"
    "Paksoi|PAKSOI"
    "Courgette|COURGETTE"
    "Aardbeien|AARDBEIEN"
    "Basilicum|BASILICUM"
    "Punt_Paprika|PUNT PAPRIKA"
    "Tros_Tomaat|TROS TOMAAT"
    "Kamille|KAMILLE"
    "Lavendel|LAVENDEL"
    "Oregano_Tijm|OREGANO-TIJM"
    "Rozemarijn|ROZEMARIJN"
)

echo "=== Garden Stake Label Export ==="
echo "Total: ${#LABELS[@]} labels"
echo ""

SUCCESS=0
FAIL=0

for entry in "${LABELS[@]}"; do
    IFS='|' read -r filename label_text <<< "$entry"
    output="$OUTPUT_DIR/${filename}.stl"
    echo -n "Exporting: $label_text -> $output ... "
    "$OPENSCAD" -o "$output" \
        -D "label=\"$label_text\"" \
        "$SCAD_FILE" 2>&1 | tail -1
    if [ $? -eq 0 ]; then
        echo "  OK"
        ((SUCCESS++))
    else
        echo "  FAILED!"
        ((FAIL++))
    fi
done

echo ""
echo "=== Export complete ==="
echo "Succeeded: $SUCCESS / ${#LABELS[@]}"
[ $FAIL -gt 0 ] && echo "Failed: $FAIL"
echo ""
echo "Files in: $OUTPUT_DIR/"
