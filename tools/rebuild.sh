#!/usr/bin/env bash
# Rebuild the whole archive history from versions.txt into a NEW local repo.
# One commit + one tag per versions.txt line, then one commit that adds the
# repo's own files (README etc.) on top. Pushes nothing.
#
# Same versions.txt + same sources => same commit ids, every run.
#
# Usage (Git Bash):  tools/rebuild.sh <new-output-folder>
# Env:               BACKUP=<folder with the two *.git mirrors>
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
g fetch -q --no-tags "$BACKUP/Plazma_Burst_FTTP_Archive.git" '+refs/heads/*:refs/src/fttp/*'
g fetch -q --no-tags "$BACKUP/Plazma_Burst_2_Archive.git"    '+refs/heads/*:refs/src/pb2/*'
export GIT_INDEX_FILE="$OUT/.git/build-index"

ME_NAME=$(git config user.name); ME_EMAIL=$(git config user.email)
parent=() n=0 count=0

while IFS= read -r line || [ -n "$line" ]; do
  n=$((n + 1))
  line=$(trim "$line")
  [ -z "$line" ] || [ "${line:0:1}" = "#" ] && continue

  IFS='|' read -r tag src date flags title <<<"$line"
  tag=$(trim "$tag") src=$(trim "$src") date=$(trim "$date") title=$(trim "$title")
  [ -n "$tag" ] && [ -n "$src" ] && [ -n "$title" ] || die "need: tag | source | date | flags | title"

  case $src in
    fttp:*|pb2:*)                                     # a branch/commit in a mirror
      ref=${src#*:}
      c=$(g rev-parse -q --verify "refs/src/${src%%:*}/$ref^{commit}" ||
          g rev-parse -q --verify "$ref^{commit}") || die "no such ref: $src"
      tree=$(g rev-parse "$c^{tree}")
      IFS=$'\n' read -r -d '' a_name a_email a_date < <(g log -1 --format='%an%n%ae%n%aI' "$c") || true
      origin="$src ($c)" ;;
    *)                                                # a folder of files
      [ -d "$src" ] || die "folder not found: $src"
      [ "$date" != "-" ] || die "a folder source needs a date"
      rm -f "$GIT_INDEX_FILE"
      git --git-dir="$OUT/.git" --work-tree="$src" -C "$src" add -A -f .
      tree=$(g write-tree)
      a_name=$ME_NAME a_email=$ME_EMAIL
      origin="$src" ;;
  esac
  [ "$date" = "-" ] || a_date=$date

  c=$(GIT_AUTHOR_NAME=$a_name GIT_AUTHOR_EMAIL=$a_email GIT_AUTHOR_DATE=$a_date \
      GIT_COMMITTER_NAME=$a_name GIT_COMMITTER_EMAIL=$a_email GIT_COMMITTER_DATE=$a_date \
      g commit-tree "$tree" "${parent[@]}" -m "$title" -m "Source: $origin")
  g tag "$tag" "$c" || die "tag $tag used twice?"
  parent=(-p "$c") count=$((count + 1))
  echo "  $tag  <- $src"
done < "$HERE/versions.txt"

[ "$count" -gt 0 ] || { echo "error: versions.txt has no versions" >&2; exit 1; }

# Repo's own files on top of the newest version.
rm -f "$GIT_INDEX_FILE"
g read-tree "$c"
have=(); for f in "${TOP[@]}"; do [ -e "$HERE/$f" ] && have+=("$f"); done
[ ${#have[@]} -eq 0 ] || git --git-dir="$OUT/.git" --work-tree="$HERE" -C "$HERE" add -f -- "${have[@]}"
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
