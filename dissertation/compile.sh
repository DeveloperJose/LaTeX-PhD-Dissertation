#!/bin/bash

set -e
MODE="fast"

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
    --fast)
        MODE="fast"
        shift
        ;;
    --full)
        MODE="full"
        shift
        ;;
    --watch)
        MODE="watch"
        shift
        ;;
    --clean)
        MODE="clean"
        shift
        ;;
    *)
        echo "Unknown option: $1"
        echo "Usage: $0 [--fast|--full|--watch|--clean]"
        exit 1
        ;;
    esac
done

# Run biber to process bibliography
cp library.bib build/ && cd build && biber --quiet 00_main && cd ..

case $MODE in
fast)
    echo "🚀 Fast compile (optimized for development)..."
    latexmk -pdf -quiet -interaction=nonstopmode 00_main.tex
    ;;
full)
    echo "📚 Full compile (all passes)..."
    latexmk -pdf -interaction=nonstopmode 00_main.tex
    # Run latexmk again to include bibliography
    latexmk -pdf -interaction=nonstopmode 00_main.tex
    ;;
watch)
    echo "👀 Watch mode (auto-recompile on changes)..."
    latexmk -pdf -pvc -interaction=nonstopmode 00_main.tex
    ;;
clean)
    echo "🧹 Cleaning build files..."
    latexmk -c
    rm -rf build/
    ;;
esac

if [ "$MODE" != "clean" ]; then
    echo "✅ Build complete! PDF: build/00_main.pdf"
fi
