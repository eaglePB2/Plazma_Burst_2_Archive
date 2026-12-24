#!/usr/bin/env bash
# Rebuild the whole archive history from versions.txt into a NEW local repo.
# One commit + one tag per versions.txt line, then one commit that adds the
# repo's own files (README etc.) on top. Pushes nothing.
#
# Same versions.txt + same sources => same commit ids, every run.
#
# Usage (Git Bash):  tools/rebuild.sh <new-output-folder>
# Env:               BACKUP=<folder with the two old *.git mirrors> (only for fttp:/pb2: sources)
#
# Sources: git:<tag> = that tag in THIS repo (tree, author, date, message body kept);
#          fttp:<ref> / pb2:<ref> = a ref in the BACKUP mirrors; anything else = a folder.
# Optional 6th column "base": a side build. Its parent is the base tag, and it does
# not become part of main (e.g. April Fools builds).
set -euo pipefail

HERE=$(cd "$(dirname "$0")/.." && pwd)               # repo root
BACKUP=${BACKUP:-/d/Owner/Backup/PlazmaBurst-2026-12-22}
TOP=(README.md README.zh-CN.md Intro.mp4 versions.txt tools)   # repo's own files

OUT=${1:?usage: tools/rebuild.sh <new-output-folder>}
[ -e "$OUT" ] && { echo "error: $OUT already exists, pick a new folder" >&2; exit 1; }
mkdir -p "$OUT" && OUT=$(cd "$OUT" && pwd)

g() { git --git-dir="$OUT/.git" "$@"; }
die() { echo "error: line $n: $*" >&2; exit 1; }
trim() { local s=${1%$'\r'}; s=${s#"${s%%[![:space:]]*}"}; printf '%s' "${s%"${s##*[![:space:]]}"}"; }

git init -q "$OUT"
g config core.autocrlf false
g fetch -q --no-tags "$HERE" '+refs/tags/*:refs/src/git/*'
[ ! -d "$BACKUP" ] || {
  g fetch -q --no-tags "$BACKUP/Plazma_Burst_FTTP_Archive.git" '+refs/heads/*:refs/src/fttp/*'
  g fetch -q --no-tags "$BACKUP/Plazma_Burst_2_Archive.git"    '+refs/heads/*:refs/src/pb2/*'; }
export GIT_INDEX_FILE="$OUT/.git/build-index"

ME_NAME=$(git config user.name); ME_EMAIL=$(git config user.email)
parent=() main=() n=0 count=0

while IFS= read -r line || [ -n "$line" ]; do
  n=$((n + 1))
  line=$(trim "$line")
  [ -z "$line" ] || [ "${line:0:1}" = "#" ] && continue

  IFS='|' read -r tag src date flags title base <<<"$line"
  tag=$(trim "$tag") src=$(trim "$src") date=$(trim "$date") title=$(trim "$title") base=$(trim "${base:-}")
  [ -n "$tag" ] && [ -n "$src" ] && [ -n "$title" ] || die "need: tag | source | date | flags | title [| base]"

  body=
  case $src in
    git:*|fttp:*|pb2:*)                               # a tag in this repo, or a ref in a mirror
      ref=${src#*:}
      c=$(g rev-parse -q --verify "refs/src/${src%%:*}/$ref^{commit}") || die "no such ref: $src"
      tree=$(g rev-parse "$c^{tree}")
      IFS=$'\n' read -r -d '' a_name a_email a_date < <(g log -1 --format='%an%n%ae%n%aI' "$c") || true
      if [ "${src%%:*}" = git ]; then body=$(g log -1 --format=%b "$c"); else body="Source: $src ($c)"; fi ;;
    *)                                                # a folder of files
      [ -d "$src" ] || die "folder not found: $src"
      [ "$date" != "-" ] || die "a folder source needs a date"
      rm -f "$GIT_INDEX_FILE"
      git --git-dir="$OUT/.git" --work-tree="$src" -C "$src" add -A -f .
      tree=$(g write-tree)
      a_name=$ME_NAME a_email=$ME_EMAIL
      body="Source: $src" ;;
  esac
  [ "$date" = "-" ] || a_date=$date

  if [ -n "$base" ]; then                             # side build: hangs off its base tag
    p=$(g rev-parse -q --verify "refs/tags/$base^{commit}") || die "base tag $base not built yet"
    parent=(-p "$p")
  else parent=("${main[@]}"); fi
  msg=(-m "$title"); [ -z "$body" ] || msg+=(-m "$body")
  c=$(GIT_AUTHOR_NAME=$a_name GIT_AUTHOR_EMAIL=$a_email GIT_AUTHOR_DATE=$a_date \
      GIT_COMMITTER_NAME=$a_name GIT_COMMITTER_EMAIL=$a_email GIT_COMMITTER_DATE=$a_date \
      g commit-tree "$tree" "${parent[@]}" "${msg[@]}")
  g tag "$tag" "$c" || die "tag $tag used twice?"
  [ -n "$base" ] || { main=(-p "$c"); last=$c; }
  count=$((count + 1))
  echo "  $tag  <- $src${base:+  (side build on $base)}"
done < "$HERE/versions.txt"

[ -n "${last:-}" ] || { echo "error: versions.txt has no main-line versions" >&2; exit 1; }
c=$last parent=("${main[@]}")

# Repo's own files on top of the newest version.
rm -f "$GIT_INDEX_FILE"
g read-tree "$c"
have=(); for f in "${TOP[@]}"; do [ -e "$HERE/$f" ] && have+=("$f"); done
# autocrlf=true here: these come from a Windows checkout and are stored with LF, as a
# normal commit would. (Version exports above stay byte-for-byte as FFDec wrote them.)
# Drop them from the index first: git skips that conversion for a path whose indexed
# copy already has CRLF.
g rm -r -q -f --cached --ignore-unmatch -- "${TOP[@]}"
[ ${#have[@]} -eq 0 ] || git --git-dir="$OUT/.git" --work-tree="$HERE" -C "$HERE" -c core.autocrlf=true add -f -- "${have[@]}"
tree=$(g write-tree)
if [ "$tree" != "$(g rev-parse "$c^{tree}")" ]; then
  c=$(GIT_AUTHOR_NAME=$ME_NAME GIT_AUTHOR_EMAIL=$ME_EMAIL \
      GIT_COMMITTER_NAME=$ME_NAME GIT_COMMITTER_EMAIL=$ME_EMAIL \
      g commit-tree "$tree" "${parent[@]}" -m "Add archive README and tools")
fi

g update-ref refs/heads/main "$c"
g symbolic-ref HEAD refs/heads/main
g for-each-ref --format='%(refname)' refs/src | while read -r r; do g update-ref -d "$r"; done
rm -f "$GIT_INDEX_FILE"
g gc -q --prune=now

echo "built $count versions into $OUT (branch main, $(g tag | wc -l) tags, $(du -sh "$OUT/.git" | cut -f1))"
echo "nothing was pushed. Look at it with:  git -C \"$OUT\" log --oneline --decorate"
