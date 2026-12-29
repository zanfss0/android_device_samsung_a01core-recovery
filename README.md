# OrangeFox Recovery - Samsung Galaxy A01 Core (SM-A013M)

Orange Fox Recovery Project for Samsung Galaxy A01 Core

**Estado: alpha 3, nao oficial. Abre em um SM-A013M real; as demais funcoes ainda estao em teste.**

- Base: OrangeFox R12.0, branch fox_12.1, 32 bits.
- Kernel e dtb: binarios do TWRP de almondnguyen (base A013GXXU4AVF4 / A013GXXU4AVC6).
  Fonte GPLv2: https://github.com/almondnguyen/android_kernel_samsung_a01core
- dtbo: overlays LTN (America Latina), usados no SM-A013M.
- O ramdisk e mantido abaixo de 16 MB por `enxugar-ramdisk.sh`, chamado pelo proprio
  OrangeFox. A alpha 2 (21,4 MB, outro kernel) travava no logo; a alpha 3 (14,2 MB) abre.
  Nao se sabe qual das duas mudancas resolveu.
- O kernel so aceita ramdisk gzip. O firmware do toque esta embutido no kernel.
- Sem descriptografia: `/data` da ROM stock aparece ilegivel ate ser formatada.

## Compilar
Sincronizar com https://gitlab.com/OrangeFox/sync (`--branch 12.1`), copiar esta pasta
para `device/samsung/a01core` e rodar:

    export ALLOW_MISSING_DEPENDENCIES=true FOX_BUILD_DEVICE=a01core LC_ALL=C
    . build/envsetup.sh
    lunch twrp_a01core-eng && mka recoveryimage

## Creditos
OrangeFox, TeamWin e almondnguyen (kernel source e TWRP do a01core: https://github.com/almondnguyen/twrp_device_samsung_a01core).

## Licencas
Arquivos desta tree: Apache-2.0. Kernel: GPL-2.0. OrangeFox/TWRP: GPL-3.0.
