#!/bin/bash
# Usage: ./search.sh keyword   (example: ./search.sh tar   or   ./search.sh "sticky bit")
if [ -z "$1" ]; then echo "Usage: $0 keyword"; exit 1; fi
cd "$(dirname "$0")/txt" || exit 1
grep -il -- "$1" *.txt | while read f; do
  echo "== $f"; sed -n '2p' "$f"
done
