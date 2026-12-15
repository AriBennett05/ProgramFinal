#!/bin/bash
# usage: ./run.sh file.asm        (build + run)
#        ./run.sh file.asm debug  (build + open in gdb)
set -e
name="${1%.asm}"
nasm -f elf64 -g -F dwarf "$1" -o "$name.o"
ld "$name.o" -o "$name"
if [ "$2" = "debug" ]; then
  gdb -q -ex "break _start" -ex "run" -ex "layout regs" "./$name"
else
  ./"$name"
fi
