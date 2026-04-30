#!/bin/bash

OUTPUT_FILE="project_context.txt"
> "$OUTPUT_FILE"

# List of extensions we definitely want to KEEP
ALLOWED_EXTENSIONS="py|js|ts|c|cpp|h|java|go|rs|php|html|css|sh|md|txt|json|yaml|yml"

find . -type d \( -name ".git" -o -name "node_modules" -o -name "dist" -o -name "bin" \) -prune -o -type f | while read -r file; do
    
    # Skip by explicit extension (e.g., .exe, .o, .so)
    if [[ "$file" =~ \.(exe|o|so|dll|bin|pyc)$ ]]; then
        continue
    fi

    # Skip if it's a binary file (images, compiled code, etc)
    if [[ $(file -bi "$file") == *"charset=binary"* ]]; then
        continue
    fi

    # Only include if it matches our allowed source code extensions
    if [[ "$file" =~ \.($ALLOWED_EXTENSIONS)$ ]]; then
        echo "--- FILE: $file ---" >> "$OUTPUT_FILE"
        cat "$file" >> "$OUTPUT_FILE"
        echo -e "\n" >> "$OUTPUT_FILE"
    fi
done

echo "Context file generated: $OUTPUT_FILE"