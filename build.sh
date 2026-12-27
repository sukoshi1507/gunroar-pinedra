#!/bin/bash
# build.sh WORKDIR - Gunroar (Kenta Cho, 2005) for the MiSTer, shown through the Pinedra GPU.
# WORKDIR has Pinedra Collection's runtime (its own build.sh WORKDIR puts it there) and the
# container image pinedra-arm exists. The Dockerfile here adds the D compiler to it (pinedra-arm-d).
#
# Gunroar: M-HT's version for D 2 and SDL2, github.com/M-HT/gunroar at e963762, with
# gunroar-pinedra.patch (see README.md).
# Out: WORKDIR/gunroar-card/, the files as they go onto the MiSTer's card.
# With COLLECTION=1: WORKDIR/gunroar-mister/, the program alone for Pinedra Collection.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=$(cd "${1:?WORKDIR}" && pwd)
[ -f "$W/runtime/lib/libSDL2-2.0.so.0" ] || { echo "no runtime in $W: run Pinedra Collection's build.sh $W first"; exit 1; }
docker image inspect pinedra-arm-d > /dev/null 2>&1 || docker build -t pinedra-arm-d - < "$HERE/Dockerfile"
rm -rf "$W/gunroar-src" "$W/gunroar-obj" && git init -q "$W/gunroar-src" && mkdir "$W/gunroar-obj"
git -C "$W/gunroar-src" config core.autocrlf false
git -C "$W/gunroar-src" fetch -q --depth 1 https://github.com/M-HT/gunroar.git e96376285c2d733a878ae9d2134a4e5080d3e973
git -C "$W/gunroar-src" checkout -q FETCH_HEAD
git -C "$W/gunroar-src" apply --whitespace=nowarn "$HERE/gunroar-pinedra.patch"

docker run --rm --network none -u "$(id -u):$(id -g)" -v "$W:/w" -w /w/gunroar-src/sources pinedra-arm-d bash -euo pipefail -c '
ARCH="-mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard" O=/w/gunroar-obj
export FLAGS="-O2 -frelease -fdata-sections -ffunction-sections -fno-section-anchors $ARCH -Iimport -Isrc -fversion=BindSDL_Static -fversion=SDL_201 -fversion=SDL_Mixer_202"
find import src -name "*.d" | xargs -P "$(nproc)" -I{} sh -c "arm-linux-gnueabihf-gdc-10 \$FLAGS -c -o $O/\$(echo {} | tr / _).o {}"
arm-linux-gnueabihf-gdc-10 $ARCH -o $O/gunroar $O/*.o -Wl,--gc-sections -static-libphobos -static-libgcc \
    -L/w/runtime/lib -Wl,-rpath-link,/w/runtime/lib -lGLU -lGL -lSDL2_mixer -lSDL2
arm-linux-gnueabihf-strip $O/gunroar
'
# Collection installs the player's assets separately and generates the menu entry.
if [[ ${COLLECTION:-0} == 1 ]]; then
    G="$W/gunroar-mister"
    mkdir "$G"
    cp "$W/gunroar-obj/gunroar" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Gunroar.txt" "$HERE/LICENSES-libraries.txt" "$G/"
    chmod +x "$G/run.sh" "$G/gunroar"
    exit 0
fi
C=$W/gunroar-card G=$W/gunroar-card/pinedra/gunroar
rm -rf "$C"
mkdir -p "$G/data" "$C/pinedra/cores.d" "$C/_Pinedra Collection"
cp "$W/gunroar-obj/gunroar" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Gunroar.txt" "$HERE/LICENSES-libraries.txt" "$G/"
chmod +x "$G/run.sh" "$G/gunroar"
for d in images sounds; do cp -r "$W/gunroar-src/$d" "$G/data/"; done
echo 'p_Gunroar|/media/fat/pinedra/gunroar/run.sh' > "$C/pinedra/cores.d/gunroar.txt"
printf '<mistergamedescription>\n  <rbf>%s</rbf>\n  <setname>p_Gunroar</setname>\n</mistergamedescription>\n' \
    'pinedra/config/Pinedra Collection' > "$C/_Pinedra Collection/Gunroar.mgl"
ls -l "$G"; du -sh "$C"
