#!/bin/sh
# Puts the newest release of Platelet into ~/.local, or wherever PREFIX says. The same line again updates it, and with `remove` it goes again:
#
#     curl -fsSL https://raw.githubusercontent.com/EMSTrav/platelet-releases/main/install.sh | sh
#     curl -fsSL https://raw.githubusercontent.com/EMSTrav/platelet-releases/main/install.sh | sh -s remove
#
# It comes from packaging/install.sh of Platelet's source, and from Hemoglobin's install.sh before that. GPL-3.0-only.
set -eu

stop() {
    echo "Platelet: $1" >&2
    exit 1
}

# What tools/pack.py puts into the archive, apart from the program.
remove() {
    rm -f "$to/bin/platelet" "$to/share/applications/platelet.desktop" "$to/share/metainfo/app.platelet.browser.metainfo.xml" "$to"/share/icons/hicolor/*/apps/platelet.png \
        "$to/share/icons/hicolor/scalable/apps/platelet.svg"
    rm -rf "$to/share/doc/platelet"
    echo "Platelet is gone from $to. Your bookmarks, passwords and settings are still in ${XDG_DATA_HOME:-$HOME/.local/share}/platelet: delete that folder if you don't want them."
}

# The key of our releases, which is the first of RELEASE_KEYS in browser/newer.blood, too.
KEY=MCowBQYDK2VwAyEAzdS+6ndCQ7ADoQqqBihIs7ZAnR90lBEAcjFtn4BY8N4=

# In a function, so that nothing runs of a script that arrived in part.
main() {
    to=${PREFIX:-$HOME/.local}
    [ "${1:-}" != remove ] || { remove; exit; }
    [ "$(uname -sm)" = 'Linux x86_64' ] || stop 'So far there is only a build for Linux on x86-64 here. For Windows take Platelet-Setup.exe.'
    grep -qw avx2 /proc/cpuinfo || stop 'It needs a processor with AVX2, as most since 2015 have it.'
    file=platelet-linux-x86_64.tar.gz needs='glibc 2.34 or later, from 2021' from=https://github.com/EMSTrav/platelet-releases/releases/latest/download
    [ -x /lib64/ld-linux-x86-64.so.2 ] || stop "It needs $needs."
    new=$(mktemp -d)
    trap 'rm -rf "$new"' EXIT
    curl -fL --progress-bar -o "$new/$file" "$from/$file" || stop 'The download failed.'
    for list in SHA256SUMS SHA256SUMS.sig; do curl -fsSL -o "$new/$list" "$from/$list" || stop 'The list of sums failed.'; done
    # The list is signed. OpenSSL before 3.0 can't check that, and then the sums still show a broken download. The browser checks its updates by itself.
    printf '%s\n' '-----BEGIN PUBLIC KEY-----' "$KEY" '-----END PUBLIC KEY-----' > "$new/key.pem"
    case "$(openssl version 2> /dev/null)" in
        'OpenSSL '[3-9]*) openssl pkeyutl -verify -pubin -inkey "$new/key.pem" -rawin -in "$new/SHA256SUMS" -sigfile "$new/SHA256SUMS.sig" > /dev/null 2>&1 || stop 'The list of sums is not signed with the key of Platelet.' ;;
        *) echo 'The signature is not checked, as that takes OpenSSL 3.' ;;
    esac
    want=$(awk -v f="$file" '$2 == f { print $1 }' "$new/SHA256SUMS")
    [ ${#want} -eq 64 ] || stop 'The list of sums has no sum for this file.'
    [ "$(sha256sum "$new/$file" | awk '{ print $1 }')" = "$want" ] || stop 'The file is not the one that its sum says.'
    tar -xzf "$new/$file" -C "$new"
    "$new/bin/platelet" --version > /dev/null || stop "It does not run here. It needs $needs."
    version=$(sed -n '1s/^# version //p' "$new/SHA256SUMS")
    mkdir -p "$to/bin" "$to/share"
    # A browser that is running keeps the file that it was started from.
    mv -f "$new/bin/platelet" "$to/bin/"
    # Desktops don't show a program that they can't find, and few have this folder in the PATH that they were started with.
    # Quotes only where it has to have them: xdg-settings doesn't find a program in quotes, so it could never open links.
    case $to in *[!A-Za-z0-9/._-]*) q='"' ;; *) q= ;; esac
    sed "s|^Exec=platelet|Exec=$q$to/bin/platelet$q|" "$new/share/applications/platelet.desktop" > "$new/entry"
    mv "$new/entry" "$new/share/applications/platelet.desktop"
    cp -R "$new/share/." "$to/share/"
    ! command -v update-desktop-database > /dev/null || update-desktop-database -q "$to/share/applications" || true
    echo "Platelet $version is in $to/bin, and among the programs of your desktop."
    case ":$PATH:" in
        *":$to/bin:"*) ;;
        *) echo "In a terminal it starts with $to/bin/platelet, as that folder isn't in your PATH." ;;
    esac
}

main "$@"
