#!/usr/bin/env bash
# Apply the mizXplore rebrand patches to a pristine Arke 0.12.3 checkout,
# then regenerate the binary brand assets from the Ribbon SVGs.
#
# Usage: bash scripts/apply-patches.sh <arke-dir> <patches-dir>
#   <arke-dir>    : Arke checkout at commit 588f3303 (default: ./arke)
#   <patches-dir> : directory with mizxplore-01..04.patch (default: ./patches)
#
# The patches are text-only: the 17 binary brand files (arke/mizxplore
# PNG+ICO, installer wizard BMPs) are NOT in them. The old Arke binaries
# are deleted here, and `cargo run -p genicon` (Arke's own tool, kept in
# the tree) re-renders every binary from the SVGs the patches add.
set -euo pipefail

ARKE_DIR="${1:-./arke}"
PATCHES_DIR="${2:-./patches}"

# Absolutize both paths: `git -C "$ARKE_DIR" apply "$p"` resolves a
# relative patch path inside $ARKE_DIR, not the caller's directory,
# which fails with exit 128 ("can't open patch './patches/...'").
ARKE_DIR="$(cd "$ARKE_DIR" && pwd)"
PATCHES_DIR="$(cd "$PATCHES_DIR" && pwd)"

# Normalize patches to LF before applying: on the Windows runner the
# patch files can be checked out with CRLF line endings (this repo had
# no .gitattributes), while the Arke tree is forced to LF by its own
# .gitattributes (* text=auto eol=lf). A CRLF patch does not match LF
# context lines and `git apply` fails immediately with exit 1.
PATCH_TMP="$(mktemp -d)"
trap 'rm -rf "$PATCH_TMP"' EXIT

for p in "$PATCHES_DIR"/mizxplore-*.patch; do
  base="$(basename "$p")"
  tr -d '\r' < "$p" > "$PATCH_TMP/$base"
  echo "applying $base"
  git -C "$ARKE_DIR" apply --whitespace=fix "$PATCH_TMP/$base"
done

# Old Arke brand binaries: deleted in the fork, removed here explicitly
# because a text patch cannot carry binary deletions.
rm -f "$ARKE_DIR/crates/app/assets/brand/arke-32.png" \
      "$ARKE_DIR/crates/app/assets/brand/arke-96.png" \
      "$ARKE_DIR/crates/app/assets/brand/arke.ico"

# Re-render mizxplore.ico, mizxplore-32.png, mizxplore-96.png and
# installer/wizard-*.bmp from crates/app/assets/brand/*.svg.
# Run cargo from inside the Arke tree instead of passing an MSYS/Git-Bash
# path (/d/a/...) via --manifest-path, which native cargo.exe may not
# resolve on the Windows runner.
echo "regenerating brand assets with genicon"
(cd "$ARKE_DIR" && cargo run -p genicon)

# mizxplore-256.png is not referenced by any code, but the fork ships it:
# render it with genicon's preview mode (256 px, detailed SVG).
# Relative paths + a preview dir inside the tree, for the same
# native-Windows-path reason as above.
mkdir -p "$ARKE_DIR/target/genicon-preview"
(cd "$ARKE_DIR" && cargo run -p genicon -- preview \
  crates/app/assets/brand/mizxplore.svg target/genicon-preview)
cp "$ARKE_DIR/target/genicon-preview/256.png" \
  "$ARKE_DIR/crates/app/assets/brand/mizxplore-256.png"

echo "mizXplore tree ready in $ARKE_DIR"
