#!/bin/bash

plugin_dir="$HOME/.config/nvim/lua/plugins"
mappings_dir="$HOME/.config/nvim/lua"
cp "cmp.lua" "$plugin_dir"
cp "mappings.lua" "$mappings_dir"
cp "options.lua" "$mappings_dir"

found=0
match=""
# Check for existing alias
for ext in "rc _profile _aliases"
do
    file="${HOME}/.$(basename $SHELL)${ext}"
    [ -f "$file" ] && match="$file" || continue 
    grep -q "vi()" "$file" && { found=1 ; break ; }
done

# If no alias found, add it to best match
[ "$found" -eq 0 ] && {
    [ -z "$match" ] && match="${HOME}/.$(basename $SHELL)rc";
    echo "vi(){ [ -f \"session.vim\" ] && nvim -S session.vim -c \"edit \$@\" || nvim \"\$@\" }" >> "$match"
    echo "" >> "$match"
}
