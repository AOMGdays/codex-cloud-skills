#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
runtime="$root/.skill-runtime"
if [ -L "$runtime" ]; then echo 'Refusing a symlink runtime directory' >&2; exit 1; fi
mkdir -p "$runtime"
stage="$(mktemp -d "$runtime/stage.XXXXXXXX")"
trap 'rm -rf -- "$stage"' EXIT
mkdir -p "$stage/skills" "$stage/licenses"
fetch_group() {
  local upstream="$1" sha="$2" spec src name cache
  shift 2
  cache="$stage/source"
  mkdir "$cache"
  git -C "$cache" init -q
  git -C "$cache" -c core.hooksPath=/dev/null fetch -q --depth=1 "https://github.com/$upstream.git" "$sha"
  test "$(git -C "$cache" rev-parse FETCH_HEAD)" = "$sha"
  for spec in "$@"; do
    src="${spec%%:*}"; name="${spec##*:}"
    if git -C "$cache" ls-tree -r "$sha" -- "skills/$src" | grep -E '^(120000|160000) ' >/dev/null; then
      echo "Refusing links or submodules in $upstream/$src" >&2; exit 1
    fi
    mkdir -p "$stage/skills/$name"
    git -C "$cache" archive "$sha" -- "skills/$src" | tar -xf - -C "$stage/skills/$name" --strip-components=2
    test -s "$stage/skills/$name/SKILL.md"
    grep -Fx "name: $name" "$stage/skills/$name/SKILL.md" >/dev/null
    for license in LICENSE LICENSE-MIT NOTICE; do
      if git -C "$cache" cat-file -e "$sha:$license" 2>/dev/null; then
        mkdir -p "$stage/licenses/$upstream"
        git -C "$cache" show "$sha:$license" > "$stage/licenses/$upstream/$license"
      fi
    done
  done
  mv -- "$cache" "$stage/source-${upstream##*/}"
}
fetch_group 'hugohe3/ppt-master' 'cedaf60449a91a16e14a530d124cd9e230f8ad1a' 'ppt-master'
fetch_group 'microsoft/playwright-cli' 'd959ce0253a77c2d3762a7d723991c27b42911b4' 'playwright-cli'
fetch_group 'greensock/gsap-skills' 'aed9cfd3277740755f6bfc1155c7aa645403b760' 'gsap-core' 'gsap-frameworks' 'gsap-performance' 'gsap-plugins' 'gsap-react' 'gsap-scrolltrigger' 'gsap-timeline' 'gsap-utils'
fetch_group 'JuliusBrussee/caveman' 'c5fea1e0b4f1a619f1c92f0ca5faa78d746bff97' 'caveman'
fetch_group 'Leonxlnx/taste-skill' '952435f63acece7d2fcb4b4d3c1786c1c43603e0' 'taste-skill:design-taste-frontend'
bundle="$runtime/upstream"
if [ -e "$bundle" ] || [ -L "$bundle" ]; then
  echo 'Existing bundle left intact. To refresh, rename .skill-runtime/upstream and rerun.' >&2
  exit 1
fi
mkdir "$stage/upstream"
mv "$stage/skills" "$stage/licenses" "$stage/upstream/"
mv -- "$stage/upstream" "$bundle"
echo 'Verified 12 upstream SKILL.md files.'
