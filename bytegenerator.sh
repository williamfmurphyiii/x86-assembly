#!/usr/bin/env bash

nasm -f elf32 x86Program.asm -o shell.o &&
ld -m elf_i386 shell.o -o shell &&

objdump -d shell \
| grep '^[[:space:]]*[0-9a-f]\+:' \
| cut -f2 \
| tr -s ' ' '\n' \
| grep '^[0-9a-f][0-9a-f]$' \
| sed 's/^/\\x/' \
| tr -d '\n'

echo
