#!/usr/bin/env bash
# Builds the Android app (an .apk) from Zakuro with this repo's patch. NO game files go in.
#   scripts/build-android.sh <version> [arm64-v8a | x86_64]        x86_64 is for Android Studio's emulator
# Needs: a JDK (17 or newer), the Android SDK with build-tools and a platform (ANDROID_HOME), the NDK
# (ANDROID_NDK_HOME), cargo-ndk, and Rust's target for the phone:
#   rustup target add aarch64-linux-android && cargo install cargo-ndk
# The .apk is signed with the key ANDROID_KEYSTORE names (its password in ANDROID_KEYSTORE_PASSWORD), or else with a
# throwaway one made here. Phones only update an app to one signed with the same key.
set -euo pipefail
version="${1:?the version, like 1.1.0}"
abi="${2:-arm64-v8a}"
repo="$(cd "$(dirname "$0")/.." && pwd)"
min_sdk=29
target_sdk=34

: "${ANDROID_HOME:?set it to the Android SDK}" "${ANDROID_NDK_HOME:?set it to the Android NDK}"
# on Windows (Git Bash) the tools take Windows paths
path() { if command -v cygpath >/dev/null; then cygpath -m "$1"; else printf '%s' "$1"; fi; }
exe() { if [ -f "$1.exe" ]; then printf '%s' "$1.exe"; else printf '%s' "$1"; fi; }
sdk="$(path "$ANDROID_HOME")"
tools="$(ls -d "$sdk"/build-tools/* | sort -V | tail -1)"
platform="$(ls -d "$sdk"/platforms/android-* | sort -V | tail -1)/android.jar"
repo="$(path "$repo")"

[ -n "${ZAKURO_SOURCE:-}" ] || "$repo/scripts/build-zakuro.sh" --source-only
zakuro="$(path "${ZAKURO_SOURCE:-$repo/zakuro}")"
work="$repo/dist/android-$abi"
rm -rf "$work"
mkdir -p "$work/classes" "$work/package/lib"

# 16 KB pages, which newer phones have. the builder's own folders stay out of the library
home="$(path "$HOME")"
remap="--remap-path-prefix=$home=~ --remap-path-prefix=${home//\//\\}=~ --remap-path-prefix=$zakuro=zakuro"
(
    cd "$zakuro"
    export RUSTFLAGS="$remap -C link-arg=-Wl,-z,max-page-size=16384"
    STICKER_STAR_VERSION="$(tr -d '\r\n' < "$repo/VERSION")" cargo ndk --target "$abi" --platform "$min_sdk" --output-dir "$work/package/lib" build --release --package zakuro-android
)
strip="$(exe "$(ls -d "$(path "$ANDROID_NDK_HOME")"/toolchains/llvm/prebuilt/*/bin | head -1)/llvm-strip")"
"$strip" --strip-unneeded "$work/package/lib/$abi/"*.so

code="$(echo "$version" | awk -F'[.-]' '{ print $1 * 10000 + $2 * 100 + $3 }')"
"$(exe "$tools/aapt2")" compile --dir "$repo/android/res" -o "$work/res.zip"
"$(exe "$tools/aapt2")" link -o "$work/base.apk" -I "$platform" --manifest "$repo/android/AndroidManifest.xml" \
    --min-sdk-version "$min_sdk" --target-sdk-version "$target_sdk" --version-code "$code" --version-name "$version" \
    --java "$work/generated" "$work/res.zip"
javac --release 11 -classpath "$platform" -d "$work/classes" \
    "$work/generated/io/github/stickerstarpc/R.java" "$repo"/android/src/io/github/stickerstarpc/*.java 2>&1 | { grep -v 'bootstrap\|^1 warning' || true; }
java -cp "$tools/lib/d8.jar" com.android.tools.r8.D8 --release --min-api "$min_sdk" --lib "$platform" --output "$work/package" $(find "$work/classes" -name '*.class')

# everything uncompressed, the library gets loaded straight from the .apk
(cd "$work/package" && jar --update --file "$work/base.apk" --no-manifest --no-compress classes.dex lib)
"$(exe "$tools/zipalign")" -f -P 16 4 "$work/base.apk" "$work/aligned.apk"

if [ -n "${ANDROID_KEYSTORE:-}" ]; then
    keystore="$(path "$ANDROID_KEYSTORE")"
    export KEY_PASSWORD="${ANDROID_KEYSTORE_PASSWORD:?the key store needs its password}"
else
    echo "no ANDROID_KEYSTORE: signing with a throwaway key, a phone with another build has to remove that first"
    keystore="$work/throwaway.p12"
    export KEY_PASSWORD=throwaway
    keytool -genkeypair -keystore "$keystore" -storetype PKCS12 -storepass "$KEY_PASSWORD" -alias app -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=sticker-star-pc test build" 2>/dev/null
fi
case "$abi" in arm64-v8a) short=arm64 ;; *) short="$abi" ;; esac
apk="$repo/dist/Play-Sticker-Star-android-$short.apk"
java -jar "$tools/lib/apksigner.jar" sign --ks "$keystore" --ks-pass env:KEY_PASSWORD --out "$apk" "$work/aligned.apk"
java -jar "$tools/lib/apksigner.jar" verify "$apk"
rm -f "$apk.idsig"
echo "Made $apk"
