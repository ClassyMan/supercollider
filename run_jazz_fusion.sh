#!/bin/bash

# This script attempts to run the jazz fusion track in SuperCollider
# Note: WSL has some limitations with audio and Qt libraries

echo "Attempting to run SuperCollider jazz fusion track..."
echo

# Try to run sclang with the code file
export LD_LIBRARY_PATH=/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu:$LD_LIBRARY_PATH

if command -v sclang &> /dev/null; then
    echo "Found sclang, attempting to execute..."
    sclang jazz_fusion.scd
else
    echo "ERROR: sclang not found. Please ensure SuperCollider is installed."
    exit 1
fi
