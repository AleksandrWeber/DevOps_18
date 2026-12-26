#!/bin/bash

systems=("Ubuntu" "Debian" "Fedora" "Arch")

echo "First system: ${systems[0]}"
echo "Second system: ${systems[1]}"
echo "All systems: ${systems[@]}"
echo "Number of systems: ${#systems[@]}"

