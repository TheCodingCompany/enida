#!/bin/sh
# ENIDA v145: installs ENIDA on Linux (x86_64, with systemd) or macOS (13 or newer, Apple silicon).
#   curl -fsSL https://github.com/TheCodingCompany/enida/releases/download/v145/install.sh | sudo sh
#   ... | sudo sh -s connect      Linux: connect to a gateway of your own (asks for the code from its dashboard)
# It downloads the package of this release from GitHub, checks it against the SHA-256 below, and only then installs it.
# Windows: download enida-windows-setup.exe from https://github.com/TheCodingCompany/enida/releases
set -eu
TAG=v145
BASE=https://github.com/TheCodingCompany/enida/releases/download/$TAG
LINUX_FILE=enida-linux-x86_64.sh
LINUX_SHA256=e7aa21ef17ba0e922c93a0321221450b48702acff0df8bf78f4a016f7585b07a
MAC_FILE=enida-macos-arm64.tar.gz
MAC_SHA256=9c4d0ebbc3be8183a6dc5c7ddfce96230e0591a2d14eec6ebf5425ae32fb6a4c
say(){ echo "ENIDA: $*"; }
die(){ echo "ENIDA: $*" >&2; exit 1; }
[ "$(id -u)" = 0 ] || die "needs root: curl -fsSL $BASE/install.sh | sudo sh"
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) FILE=$LINUX_FILE; WANT=$LINUX_SHA256;;
  Darwin-arm64) FILE=$MAC_FILE; WANT=$MAC_SHA256;;
  Linux-*) die "this release is for Linux on x86_64; this is $(uname -m)";;
  Darwin-*) die "this release is for Macs with Apple silicon; this Mac has $(uname -m)";;
  *) die "use enida-windows-setup.exe on Windows: https://github.com/TheCodingCompany/enida/releases";;
esac
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT INT TERM
say "downloading $FILE ($TAG)"
if command -v curl >/dev/null 2>&1; then curl -fsSL --proto '=https' --tlsv1.2 -o "$W/$FILE" "$BASE/$FILE"
elif command -v wget >/dev/null 2>&1; then wget -q --https-only -O "$W/$FILE" "$BASE/$FILE"
else die "needs curl or wget"; fi
GOT=$( (sha256sum "$W/$FILE" 2>/dev/null || shasum -a 256 "$W/$FILE") | cut -d' ' -f1)
[ "$GOT" = "$WANT" ] || die "the download does not match this release (SHA-256 $GOT); nothing was installed"
say "checked (SHA-256 $WANT)"
# The installer may ask something (the code of a gateway): from the terminal, not from this script.
IN=/dev/null; if [ -r /dev/tty ] && (exec < /dev/tty) 2>/dev/null; then IN=/dev/tty; fi
case $FILE in
  *.sh) bash "$W/$FILE" "$@" < "$IN";;
  *.tar.gz) tar -xzf "$W/$FILE" -C "$W" && "$W/enida/install.sh" "$@" < "$IN";;
esac
