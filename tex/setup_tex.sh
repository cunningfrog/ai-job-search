#!/usr/bin/env bash
# Sets up a portable TeX (lualatex + xelatex + moderncv) in /tmp/tinytex. Safe to run more than once.
# Usage:  source "$FW/tex/setup_tex.sh"   (FW = the clone of this repo's daily branch)
# Downloads base TinyTeX (~200 MB, a few seconds) from its GitHub releases, then adds
# tex-extras.tar.gz (moderncv, textpos, fontawesome6, academicons, Raleway support...).
# Tested Dec 22, 2026: the master CV builds to 2 pages (layout clean) and a letter to 1 page.
FW="${FW:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
T=/tmp/tinytex/.TinyTeX
if [ ! -x "$T/bin/x86_64-linux/lualatex" ]; then
  mkdir -p /tmp/tinytex
  echo "[tex] downloading base TinyTeX from GitHub releases..."
  curl -sSL -o /tmp/TinyTeX.tar.gz https://github.com/rstudio/tinytex-releases/releases/download/daily/TinyTeX.tar.gz \
    && tar -xzf /tmp/TinyTeX.tar.gz -C /tmp/tinytex \
    && tar -xzf "$FW/tex/tex-extras.tar.gz" -C /tmp/tinytex \
    && rm -f /tmp/TinyTeX.tar.gz
fi
export PATH="$T/bin/x86_64-linux:$PATH"
mktexlsr >/dev/null 2>&1 || true
if command -v lualatex >/dev/null && command -v xelatex >/dev/null; then echo "[tex] ready: $(command -v lualatex)"; else echo "[tex] FAILED - use the PDF fallback in PLAYBOOK.md"; fi
