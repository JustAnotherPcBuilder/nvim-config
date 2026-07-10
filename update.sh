#!/bin/bash

plugin_dir="$HOME/.config/nvim/lua/plugins"
mappings_dir="$HOME/.config/nvim/lua"
cp "cmp.lua" "$plugin_dir"
cp "mappings.lua" "$mappings_dir"
cp "options.lua" "$mappings_dir"
