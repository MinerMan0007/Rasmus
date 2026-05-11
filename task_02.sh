#!/bin/bash

faili_name="random.txt"

if [ -f "$faili_name" ]; then
    echo "fail olemas!"

    extension=()
    while IFS= read -r line; do
        if [ ! -z "$line" ]; then
            extension+=("$line")
        fi
    done < "$faili_name"
    echo "laiendeid kokku: ${#extension[@]}"
else
    echo "kasurealt argument puudub"
fi