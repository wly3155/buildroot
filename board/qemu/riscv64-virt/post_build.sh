#!/bin/sh
set -e

TARGET_DIR="$1"

# 从已安装的模块目录自动推导
KVER=$(basename /home/leo/Documents/project/buildroot/module-root/lib/modules/*)

MODULE_SRC="/home/leo/Documents/project/buildroot/module-root/lib/modules/${KVER}"
MODULE_DST="${TARGET_DIR}/lib/modules/${KVER}"

mkdir -p "$MODULE_DST"
cp -a "$MODULE_SRC/"* "$MODULE_DST/"

depmod -a -b "$TARGET_DIR" "$KVER"