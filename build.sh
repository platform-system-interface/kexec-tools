#!/bin/sh

set -xe

# We want a static binary and not mess with libraries.
export LDFLAGS=-static

./bootstrap

HOST=riscv64-linux-gnu
HOST=aarch64-linux-gnu
HOST=arm-linux-gnueabi

CC=gcc
CC=$HOST-gcc

./configure --host=$HOST --without-zlib --without-lzma && make && mv build riscv64

# tar -czf ../kexec-bin.tgz aarch64 arm32 riscv64 x86_64
