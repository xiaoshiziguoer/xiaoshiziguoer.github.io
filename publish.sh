#!/bin/sh
# Build the site and publish it to https://xiaoshiziguoer.github.io
# The built pages go to the gh-pages branch; the source files stay on main.
set -e
cd "$(dirname "$0")"
. scripts/node-env.sh
[ -d node_modules ] || npm ci --ignore-scripts

rm -rf out
npm run build
touch out/.nojekyll   # lets GitHub Pages serve the _next/ folder

# Turn the contents of out/ into one commit on top of gh-pages, without touching
# the files you are working on.
git fetch -q origin gh-pages
parent=$(git rev-parse FETCH_HEAD)
index=$(mktemp)
rm -f "$index"
tree=$(
  cd out
  GIT_INDEX_FILE="$index" git --git-dir=../.git --work-tree=. add -A .
  GIT_INDEX_FILE="$index" git --git-dir=../.git write-tree
)
rm -f "$index"

if [ "$tree" = "$(git rev-parse "${parent}^{tree}")" ]; then
  echo "The live site is already up to date."
  exit 0
fi

commit=$(git commit-tree "$tree" -p "$parent" -m "Publish site $(date +%Y-%m-%d)")
git push -q origin "${commit}:refs/heads/gh-pages"
echo "Published. The changes appear at https://xiaoshiziguoer.github.io within a minute or two."
