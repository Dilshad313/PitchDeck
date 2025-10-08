#!/bin/bash

echo "=========================================="
echo "Spiritus Pitch Deck Verification"
echo "=========================================="
echo ""

# Check required files
files=("main.tex" "01-introduction.tex" "02-solution.tex" "03-features.tex" 
       "04-technology.tex" "05-business.tex" "06-roadmap.tex" "07-team.tex" 
       "08-conclusion.tex")

missing=0
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $file exists"
    else
        echo "✗ $file MISSING"
        missing=$((missing + 1))
    fi
done

echo ""
if [ $missing -eq 0 ]; then
    echo "All required files present! ✓"
    echo ""
    echo "Word counts per section:"
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            words=$(wc -w < "$file")
            echo "  $file: $words words"
        fi
    done
else
    echo "$missing files are missing! ✗"
    exit 1
fi

echo ""
echo "=========================================="
echo "Ready to build!"
echo "Run: ./build.sh"
echo "=========================================="
