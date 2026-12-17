#!/bin/sh
set -eu
cd "$(git rev-parse --show-toplevel)"
branch=codex/jekyll-source
if [ "$(git branch --show-current)" != "$branch" ] || [ -n "$(git status --porcelain)" ]; then
  echo "Commit your changes on $branch before publishing." >&2
  exit 1
fi
git fetch origin
base=$(git rev-parse origin/main)
if git show-ref --verify --quiet refs/heads/main && [ "$(git rev-parse main)" != "$base" ]; then
  echo 'Local and remote main differ. Review before publishing.' >&2
  exit 1
fi
tmp=$(mktemp -d)
tmp=$(cd "$tmp" && pwd -P)
trap 'rm -rf "$tmp"' EXIT
git checkout-index --all --prefix="$tmp/src/"
(cd "$tmp/src" && JEKYLL_ENV=production bundle exec jekyll build --safe --destination "$tmp/site")
touch "$tmp/site/.nojekyll"
for page in index.html cv/index.html publications/index.html ai-notes/index.html assets/css/site.css; do
  test -s "$tmp/site/$page"
done
tree=$(
  export GIT_INDEX_FILE="$tmp/index"
  git --work-tree="$tmp/site" add -f --all -- .
  git write-tree
)
git ls-tree -r --name-only "$tree"
commit=$(git commit-tree "$tree" -p "$base" -m "Publish static site from $(git rev-parse --short HEAD)")
git push --atomic origin "HEAD:refs/heads/$branch" "$commit:refs/heads/main"
git branch --set-upstream-to="origin/$branch" "$branch"
if git show-ref --verify --quiet refs/heads/main; then
  git update-ref refs/heads/main "$commit" "$base"
fi
