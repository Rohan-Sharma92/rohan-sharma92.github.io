#!/usr/bin/env bash
# Stops the site from being published if private details or unexpected files slip in.
set -u
fail=0
extra=$(git ls-files | grep -vE '^(index\.html|\.github/.*)$')
if [ -n "$extra" ]; then echo "Unexpected files: $extra"; fail=1; fi
if grep -nEi 'mailto:|tel:|[a-z0-9._%+-]+@[a-z0-9-]+\.[a-z]{2,}' index.html; then echo "Found an email address or phone link"; fail=1; fi
if grep -nE '\+[0-9]{1,3}[ 0-9()/-]{7,}' index.html; then echo "Found a phone number"; fail=1; fi
if grep -nEi '\.(pdf|docx?)\b' index.html; then echo "Found a link to a document"; fail=1; fi
grep -q '</html>' index.html || { echo "index.html looks incomplete"; fail=1; }
[ "$fail" = 0 ] && echo "All checks passed"
exit "$fail"
