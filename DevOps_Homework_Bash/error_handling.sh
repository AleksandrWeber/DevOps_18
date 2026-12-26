#!/bin/bash

if [ -f "$1" ]; then
cp "$1" "$2"
echo "File copied successFully!"
else
echo "Error: Source file does not exist!"
fi

