#!/bin/bash
# verify.sh — One-command verification for SPDR suite
# Usage: ./verify.sh
#
# Measures all images and compares against published JSON data.
# Requires: Python 3.8+, NumPy, Pillow
#   python3 -m pip install -r requirements.txt

set -e

echo ""
echo "============================================================"
echo "  SPDR Verification Suite — Baetzel (2026)"
echo "  Kodak PCD0992 Lossless True Color Image Suite"
echo "============================================================"
echo ""

# Check dependencies
if ! python3 -c "import numpy, PIL" 2>/dev/null; then
    echo "  Installing dependencies..."
    python3 -m pip install -r requirements.txt --quiet
    echo ""
fi

# Each run writes to its own new temporary directory, so earlier results
# are never overwritten or deleted. (The direct Python command in the README
# keeps the default verification_output/ path used by codecheck.yml.)
OUT_DIR=$(mktemp -d "${TMPDIR:-/tmp}/spdr_verification.XXXXXX")
echo "  Output directory: $OUT_DIR"
echo ""

# Run verification with comparison against published data
python3 scripts/verify_suite.py \
    --clean images/clean \
    --fb1 images/fb1 \
    --fb2 images/fb2 \
    --output "$OUT_DIR" \
    --compare data/json/clean data/json/fb1 data/json/fb2

echo ""
echo "  Verification results saved in: $OUT_DIR"
