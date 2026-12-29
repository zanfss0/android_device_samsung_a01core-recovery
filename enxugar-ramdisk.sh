#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
# Chamado pelo OrangeFox (FOX_LOCAL_CALLBACK_SCRIPT): $1 = ramdisk, $2 = etapa.
# Reduz o ramdisk, que no SM-A013M deve ficar abaixo de 16 MB comprimido.
[ "$2" = "--first-call" ] || exit 0
RD="$1"
[ -n "$RD" ] && [ -f "$RD/system/bin/recovery" ] || { echo "enxugar-ramdisk: ramdisk invalido: '$RD'"; exit 1; }

# Bibliotecas que nenhum binario do ramdisk usa
for l in libandroidicu libicui18n libicuuc libssh libncurses libclang_rt.ubsan_standalone-arm-android; do
    rm -f "$RD/system/lib/$l.so"
done
# Restos da compilacao
rm -f "$RD"/ramdisk-files.txt "$RD"/ramdisk-files.sha256sum "$RD"/*-timestamp "$RD"/system/bin/*-timestamp

# Dados de depuracao
OBJCOPY=$(ls "${ANDROID_BUILD_TOP:-$PWD}"/prebuilts/clang/host/linux-x86/*/bin/llvm-objcopy 2>/dev/null | tail -1)
[ -x "$OBJCOPY" ] || { echo "enxugar-ramdisk: llvm-objcopy nao encontrado, sigo sem ele"; exit 0; }
find "$RD/system/bin" "$RD/system/lib" "$RD/sbin" -type f | while read -r f; do
    if [ "$(head -c4 "$f" | tr -d '\0')" = $'\x7fELF' ] && grep -q gnu_debugdata "$f"; then
        "$OBJCOPY" --remove-section=.gnu_debugdata "$f"
    fi
done
echo "enxugar-ramdisk: concluido"
