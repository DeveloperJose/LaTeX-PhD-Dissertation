#!/bin/bash

# Compress all PNGs with optipng (lossless, high compression)

for file in figures/*.png; do

    if [[ -f "$file" ]]; then

        echo "Optimizing $file"

        optipng -o7 "$file"

    fi

done

echo "Image optimization complete"
