#!/bin/bash

# Build script for Spiritus Pitch Deck
# Author: Sudheesh P

echo "=========================================="
echo "Building Spiritus Pitch Deck"
echo "=========================================="
echo ""

# Check if xelatex is available
if ! command -v xelatex &> /dev/null; then
    echo "Error: xelatex not found. Please install TeX Live or MiKTeX."
    echo "On Ubuntu/Debian: sudo apt-get install texlive-xetex texlive-latex-extra"
    exit 1
fi

# Clean previous build artifacts
echo "Cleaning previous build files..."
rm -f main.aux main.log main.nav main.out main.snm main.toc main.vrb

# Build the presentation (run twice for proper references)
echo ""
echo "Compiling presentation (first pass)..."
xelatex -interaction=nonstopmode main.tex > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "Error during first compilation. Check main.log for details."
    exit 1
fi

echo "Compiling presentation (second pass)..."
xelatex -interaction=nonstopmode main.tex > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "Error during second compilation. Check main.log for details."
    exit 1
fi

# Clean auxiliary files
echo "Cleaning auxiliary files..."
rm -f main.aux main.log main.nav main.out main.snm main.toc main.vrb

echo ""
echo "=========================================="
echo "Build successful! PDF: main.pdf"
echo "=========================================="
