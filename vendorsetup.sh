#
# SPDX-License-Identifier: Apache-2.0
#
# Opcoes do OrangeFox para o SM-A013M
if [ "$1" = "a01core" ] || [ "$FOX_BUILD_DEVICE" = "a01core" ]; then
    export FOX_BUILD_DEVICE=a01core
    export ALLOW_MISSING_DEPENDENCIES=true
    export LC_ALL=C
    export FOX_TARGET_DEVICES="a01core,a01coreub"
    export TARGET_DEVICE_ALT="a01coreub"
    export FOX_SAMSUNG_DEVICE=1
    # FOX_USE_SAMSUNG_SPECIAL fica desligado: ele escreve depois do rodape AVB e o invalida
    export FOX_BUILD_TYPE=Unofficial
    export OF_MAINTAINER="A01Core-BR"
    export FOX_RECOVERY_INSTALL_PARTITION=/dev/block/platform/bootdevice/by-name/recovery
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    # O kernel so aceita ramdisk gzip: nao ativar LZMA nem LZ4
    # O ramdisk precisa ficar menor que 16 MB (TWRP que funciona: 15,2 MB)
    export FOX_DRASTIC_SIZE_REDUCTION=1
    # Impede o UPX, que comprimiria ate o init
    export FOX_COMPRESS_EXECUTABLES=nenhum
    export FOX_LOCAL_CALLBACK_SCRIPT="$PWD/device/samsung/a01core/enxugar-ramdisk.sh"
    # Horario de Brasilia (UTC-3, sem horario de verao); o padrao do OrangeFox e o da Europa Central
    export OF_DEFAULT_TIMEZONE="BRT3"
    # 720x1480 equivale a 1080x2220
    export OF_SCREEN_H=2220
    export OF_ALLOW_DISABLE_NAVBAR=0
fi
