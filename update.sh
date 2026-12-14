#!/bin/bash

plugin_dir="$HOME/.config/nvim/lua/plugins"
mappings_dir="$HOME/.config/nvim/lua"
configs_dir="$HOME/.config/nvim/lua/configs"

cp "cmp.lua" "$plugin_dir"
cp "rustaceanvim.lua" "$plugin_dir"
cp "mappings.lua" "$mappings_dir"
cp "options.lua" "$mappings_dir"
cp "lspconfig.lua" "$configs_dir"

found=0
match=""
exts="rc _profile _aliases"
# Check for existing alias
for ext in $exts
do
    file="${HOME}/.$(basename $SHELL)${ext}"
    [ -f "$file" ] && match="$file" || continue 
    grep -q "vi()" "$file" && { found=1 ; break ; }
done

# If no alias found, add it to best match
[ "$found" -eq 0 ] && {
    [ -z "$match" ] && match="${HOME}/.$(basename $SHELL)rc";
    echo "vi(){ if [ -f \"session.vim\" ]; then nvim -S session.vim -c \"edit \$@\"; else nvim \"\$@\"; fi }" >> "$match"
}

source "$match"
