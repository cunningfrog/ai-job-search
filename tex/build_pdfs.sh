#!/usr/bin/env bash
# Compile one tailored CV + cover letter and check page counts.
# Usage: bash build_pdfs.sh <slug> <out_dir>
#   FW = the clone of this repo's daily branch
#   expects  $FW/cv/main_<slug>.tex  and  $FW/cover_letters/cover_<slug>.tex
#   writes   <out_dir>/main_<slug>.pdf, <out_dir>/cover_<slug>.pdf, <out_dir>/main_<slug>.txt (ATS text layer)
set -u
FW="${FW:-$(cd "$(dirname "$0")/.." && pwd)}"
SLUG="$1"; OUT="$2"; mkdir -p "$OUT"
source "$FW/tex/setup_tex.sh" >/dev/null
B=$(mktemp -d /tmp/build_XXXX); cp -r "$FW/cv" "$FW/cover_letters" "$B/"
ok=1
( cd "$B/cv" && lualatex -interaction=nonstopmode -halt-on-error "main_$SLUG.tex" > build.log 2>&1 && lualatex -interaction=nonstopmode -halt-on-error "main_$SLUG.tex" >> build.log 2>&1 ) || { echo "CV COMPILE FAILED:"; grep -A3 '^!' "$B/cv/build.log" | head -20; ok=0; }
( cd "$B/cover_letters" && xelatex -interaction=nonstopmode -halt-on-error "cover_$SLUG.tex" > build.log 2>&1 ) || { echo "COVER COMPILE FAILED:"; grep -A3 '^!' "$B/cover_letters/build.log" | head -20; ok=0; }
[ $ok = 1 ] || { echo "build dir kept at $B"; exit 1; }
cp "$B/cv/main_$SLUG.pdf" "$B/cover_letters/cover_$SLUG.pdf" "$OUT/"
python3 - "$OUT/main_$SLUG.pdf" "$OUT/cover_$SLUG.pdf" "$OUT/main_$SLUG.txt" <<'PY'
import sys, pypdf
cv, cl, txt = sys.argv[1:4]
n_cv = len(pypdf.PdfReader(cv).pages); n_cl = len(pypdf.PdfReader(cl).pages)
text = "\n".join(p.extract_text() or "" for p in pypdf.PdfReader(cv).pages)
open(txt, "w").write(text)
bad = ("(cid:" in text) or ("�" in text)
print(f"CV pages: {n_cv} (need 2) | cover pages: {n_cl} (need 1) | text layer clean: {not bad}")
print("PASS" if (n_cv == 2 and n_cl == 1 and not bad) else "FIX LAYOUT AND REBUILD")
PY
rm -rf "$B"
