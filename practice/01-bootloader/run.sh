#!/bin/sh
set -eu

source_file="${1:-boot.asm}"
if [ ! -f "$source_file" ]; then
    echo "Missing /asm/$source_file. Put the NASM source in the linked asm/ folder." >&2
    exit 1
fi
nasm -f bin -I /asm/ "$source_file" -o /tmp/boot.bin
if [ "$(wc -c < /tmp/boot.bin)" -ne 512 ]; then
    echo "The boot sector must be exactly 512 bytes." >&2
    exit 1
fi
if [ "$(od -An -tx1 -j510 -N2 /tmp/boot.bin | tr -d ' \n')" != 55aa ]; then
    echo "Missing boot signature: bytes 510-511 must be 55 aa." >&2
    exit 1
fi

exec qemu-system-x86_64 \
    -machine pc,accel=tcg -cpu qemu64 -m 32M -smp 1 \
    -drive file=/tmp/boot.bin,format=raw,if=ide \
    -boot order=c,strict=on -display curses \
    -serial none -parallel none -monitor vc -nic none -no-reboot
