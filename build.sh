#!/bin/bash

# Build script for Zinf game
# Compiles all C source files with raylib

echo "Compiling Zinf..."

gcc -Wall -g -o bin/Debug/Zinf *.c -I. -L/usr/local/lib -lraylib -lGL -lm -lpthread -ldl -lX11

if [ $? -eq 0 ]; then
    echo "Build successful! Executable: bin/Debug/Zinf"
else
    echo "Build failed!"
    exit 1
fi