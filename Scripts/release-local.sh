#!/usr/bin/env bash
# Builds the macOS and Linux release archives on this Mac and starts the GitHub Release.
# Windows is built by the Release workflow (.github/workflows/release.yml), which the tag push
# starts: it adds the Windows MSI and zip plus SHA256SUMS.txt to the draft this script creates,
# sets the notes from the changelog and publishes it.
#
#   Scripts/release-local.sh              build both archives, tag vX.Y.Z, push main and the tag,
#                                         create the draft release with the archives
#   Scripts/release-local.sh --build-only build both archives into Build/release/vX.Y.Z only
#
# Before running: move the CHANGELOG's Unreleased entries under "## [X.Y.Z] - date" (X.Y.Z from
# Scripts/version.sh) and commit (the pre-commit hook may bump the version: re-check
# Scripts/version.sh after committing). Needs a clean tree on main, Docker Desktop running and,
# to publish, `gh` signed in.
#
# macOS: Scripts/package-release.sh (Editor.app, Apple silicon).
# Linux: Scripts/linux-docker-ci.sh package with PLATFORM=linux/amd64 (x86_64 under emulation,
# so the first build is slow; later ones reuse the Docker volume).
set -euo pipefail
cd "$(dirname "$0")/.."

build_only=0
case ${1:-} in
    --build-only) build_only=1 ;;
    "") ;;
    *) echo "usage: Scripts/release-local.sh [--build-only]" >&2; exit 2 ;;
esac

version=$(Scripts/version.sh)
tag="v$version"
fail() { echo "release-local.sh: $*" >&2; exit 1; }

git diff --quiet HEAD -- || fail "commit or stash your changes first (the archives are built from the working tree)"
if [ "$build_only" = 0 ]; then
    [ "$(git rev-parse --abbrev-ref HEAD)" = main ] || fail "release from main"
    grep -q "^## \[$version\]" CHANGELOG.md || fail "CHANGELOG.md has no \"## [$version]\" section"
    git rev-parse -q --verify "refs/tags/$tag" >/dev/null && fail "tag $tag already exists"
    git ls-remote --exit-code --tags origin "$tag" >/dev/null 2>&1 && fail "tag $tag already exists on origin"
    command -v gh >/dev/null || fail "gh (GitHub CLI) is needed to create the release"
    gh auth status >/dev/null 2>&1 || fail "sign in with gh auth login first"
fi
docker info >/dev/null 2>&1 || fail "start Docker Desktop first (the Linux archive builds in Docker)"

out="Build/release/$tag"
rm -rf "$out"
mkdir -p "$out"

echo "== macOS ($tag)"
Scripts/package-release.sh "$out"

echo "== Linux x86_64 ($tag, Docker)"
PLATFORM=linux/amd64 Scripts/linux-docker-ci.sh package
cp .build/linux-ci/release/Acro-"$version"-linux-*.tar.gz "$out/" \
    || fail "no Linux archive for $version in .build/linux-ci/release (see .build/linux-ci/package.log)"

ls -l "$out"
if [ "$build_only" = 1 ]; then
    echo "Built $out (nothing tagged or published)."
    exit 0
fi

echo "== Tag and draft release"
git tag "$tag"
git push origin main "$tag"
gh release create "$tag" "$out"/Acro-*.zip "$out"/Acro-*.tar.gz --draft --verify-tag --title "Acro $version" \
    --notes "Windows build in progress (Release workflow). This draft is published with the changelog notes when it finishes."
echo "Draft release $tag created with the macOS and Linux archives."
echo "The Release workflow (started by the tag) adds the Windows files and publishes it: gh run watch"
