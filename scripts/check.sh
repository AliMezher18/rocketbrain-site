#!/bin/sh
# Run before every push: fails if a placeholder is left or an internal link points nowhere.
cd "$(dirname "$0")/.." || exit 1
status=0
if grep -rnE 'LLC_[A-Z_]+' --include=*.html . ; then
  echo "Fill in the placeholders above (see README, step 1)."; status=1
fi
for f in *.html; do
  for link in $(grep -oE 'href="/[^"#]*"' "$f" | sed 's/href="//;s/"$//' | sort -u); do
    p="${link#/}"
    [ -z "$p" ] && p=index.html
    if [ ! -e "$p" ] && [ ! -e "$p.html" ]; then echo "$f: broken link $link"; status=1; fi
  done
done
[ $status -eq 0 ] && echo "Site OK."
exit $status
