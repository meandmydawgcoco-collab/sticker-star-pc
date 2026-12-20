#!/usr/bin/env bash
# Packs the release for Linux or macOS, whichever this runs on (scripts/make-release.ps1 is the one for Windows,
# scripts/build-android.sh the one for Android). NO game files go in.
#   scripts/make-release.sh <version>
# Linux:  dist/Play-Sticker-Star-linux-x86_64.tar.gz and .AppImage
# macOS:  dist/Play-Sticker-Star-macos-<arm64 | x86_64>.zip and .dmg, with MoltenVK inside "Play Sticker Star.app"
# Linux needs a C compiler, pkg-config and the headers of ALSA and udev (libasound2-dev libudev-dev). macOS needs Xcode's
# command line tools. Both need Git and Rust.
set -euo pipefail
version="${1:?the version, like 1.1.0}"
repo="$(cd "$(dirname "$0")/.." && pwd)"
zakuro="$repo/zakuro"
dist="$repo/dist"

# the builder's own folders stay out of the program (panic messages name source files)
export RUSTFLAGS="--remap-path-prefix=$HOME=~ --remap-path-prefix=$repo=."
export MACOSX_DEPLOYMENT_TARGET=11.0
"$repo/scripts/build-zakuro.sh"
binary="${CARGO_TARGET_DIR:-$zakuro/target}/release/zakuro"

work="$(mktemp -d)"
trap 'rm -rf "${work:?}"' EXIT
mkdir -p "$dist"

# what goes beside the program in every package
papers() {
    cp "$repo/README-LINUX-MAC.txt" "$1/README.txt"
    cp "$repo/LICENSE" "$1/LICENSE.txt"
    cp "$repo/zakuro-patch/LICENSE-zakuro.txt" "$repo/recomplauncher.json" "$1/"
}

linux() {
    [ "$(uname -m)" = x86_64 ] || { echo "The Linux package is for x86_64, this is $(uname -m)." >&2; exit 1; }
    local name=Play-Sticker-Star-linux-x86_64
    strip "$binary" -o "$work/zakuro"

    mkdir "$work/$name"
    papers "$work/$name"
    cp "$work/zakuro" "$work/$name/zakuro"
    tar -czf "$dist/$name.tar.gz" -C "$work" --owner=0 --group=0 "$name"

    # the libraries the program needs are the ones every desktop system has, and the sound one has to be the system's own;
    # all but X11's keyboard one: a system without it (libxkbcommon-x11) closed before showing a window, so it comes along,
    # with the two it needs from the same system: this libxkbcommon-x11 crashes next to a newer libxkbcommon
    local tool=https://github.com/AppImage/appimagetool/releases/download/1.9.1/appimagetool-x86_64.AppImage
    local runtime=https://github.com/AppImage/type2-runtime/releases/download/20251108/runtime-x86_64
    curl -fsSL --retry 3 -o "$work/appimagetool" "$tool"
    curl -fsSL --retry 3 -o "$work/runtime" "$runtime"
    echo "ed4ce84f0d9caff66f50bcca6ff6f35aae54ce8135408b3fa33abfc3cb384eb0  $work/appimagetool" | sha256sum -c -
    echo "2fca8b443c92510f1483a883f60061ad09b46b978b2631c807cd873a47ec260d  $work/runtime" | sha256sum -c -
    chmod +x "$work/appimagetool"
    local app="$work/app"
    mkdir -p "$app/usr/bin"
    papers "$app"
    cp "$work/zakuro" "$app/usr/bin/zakuro"
    mkdir -p "$app/usr/lib"
    local lib
    for lib in libxkbcommon-x11.so.0 libxkbcommon.so.0 libxcb-xkb.so.1; do
        cp -L "/usr/lib/x86_64-linux-gnu/$lib" "$app/usr/lib/$lib" || { echo "$lib is missing: apt-get install libxkbcommon-x11-0" >&2; exit 1; }
    done
    # usr/lib is used only on a system without its own libxkbcommon-x11, and then all three together
    cat > "$app/AppRun" <<'APPRUN'
#!/bin/sh
here="$(dirname "$(readlink -f "$0")")"
if ! { /sbin/ldconfig -p 2>/dev/null || ldconfig -p 2>/dev/null; } | grep -q 'libxkbcommon-x11\.so\.0 '; then
    export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}$here/usr/lib"
fi
exec "$here/usr/bin/zakuro" "$@"
APPRUN
    chmod +x "$app/AppRun"
    cp "$repo/packaging/sticker-star-pc.desktop" "$app/"
    cp "$zakuro/packaging/zakuro.png" "$app/sticker-star-pc.png"
    APPIMAGE_EXTRACT_AND_RUN=1 ARCH=x86_64 "$work/appimagetool" --no-appstream --runtime-file "$work/runtime" "$app" "$dist/$name.AppImage"
    echo "Made dist/$name.tar.gz and dist/$name.AppImage"
}

macos() {
    local name
    name="Play-Sticker-Star-macos-$(uname -m)"
    local moltenvk=https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.2/MoltenVK-macos.tar
    curl -fsSL --retry 3 -o "$work/moltenvk.tar" "$moltenvk"
    echo "f95765a6229cb7b915990a2890ce12ebe36a730b021545d3d52ae69ce4c4024e  $work/moltenvk.tar" | shasum -a 256 -c -
    tar xf "$work/moltenvk.tar" -C "$work" MoltenVK/LICENSE MoltenVK/MoltenVK/dynamic/dylib/macOS/libMoltenVK.dylib

    # what the zip and the dmg hold
    local out="$work/out"
    local contents="$out/Play Sticker Star.app/Contents"
    mkdir -p "$contents/MacOS" "$contents/Resources" "$contents/Frameworks"
    papers "$out"
    cp "$binary" "$contents/MacOS/zakuro"
    strip -x "$contents/MacOS/zakuro"
    cp "$work/MoltenVK/MoltenVK/dynamic/dylib/macOS/libMoltenVK.dylib" "$contents/Frameworks/"
    cp "$work/MoltenVK/LICENSE" "$contents/Resources/MoltenVK-LICENSE"
    cp "$zakuro/packaging/Info.plist" "$contents/Info.plist"
    /usr/libexec/PlistBuddy \
        -c "Set :CFBundleName Play Sticker Star" \
        -c "Set :CFBundleDisplayName Play Sticker Star" \
        -c "Set :CFBundleIdentifier io.github.stickerstarpc" \
        -c "Set :CFBundleShortVersionString $version" \
        -c "Set :CFBundleVersion $version" \
        "$contents/Info.plist"

    # the icon at every size macOS asks for, each with its double
    local icon="$zakuro/packaging/zakuro.png"
    local icons="$work/zakuro.iconset"
    mkdir "$icons"
    for size in 16 32 128 256; do
        sips -z "$size" "$size" "$icon" --out "$icons/icon_${size}x${size}.png" >/dev/null
        sips -z "$((size * 2))" "$((size * 2))" "$icon" --out "$icons/icon_${size}x${size}@2x.png" >/dev/null
    done
    cp "$icon" "$icons/icon_512x512.png"
    iconutil -c icns "$icons" -o "$contents/Resources/zakuro.icns"

    # signed for nobody: without any signature Apple silicon doesn't run it at all
    codesign --force --deep --sign - "$out/Play Sticker Star.app"
    codesign --verify --deep --strict "$out/Play Sticker Star.app"
    ditto -c -k "$out" "$dist/$name.zip"
    # dragging the app onto this puts it with the other programs
    ln -s /Applications "$out/Applications"
    # "Resource busy" comes and goes on build machines
    for try in 1 2 3 4 5; do
        if hdiutil create -volname "Play Sticker Star" -srcfolder "$out" -format UDZO -ov "$dist/$name.dmg"; then break; fi
        [ "$try" -lt 5 ] || exit 1
        sleep 5
    done
    echo "Made dist/$name.zip and dist/$name.dmg"
}

case "$(uname -s)" in
    Linux) linux ;;
    Darwin) macos ;;
    *) echo "On Windows run scripts\\make-release.ps1 instead." >&2; exit 1 ;;
esac
