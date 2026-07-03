-- lua/plugins/cmp.lua
return {
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require "cmp"

      opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
        completeopt = "menu,menuone,noselect",
        autocomplete = false, -- stops auto-popup while typing
      })

      opts.preselect = cmp.PreselectMode.None

      -- plain table merge — NvChad's mapping table plus your addition
      opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
        ["<CR>"] = cmp.mapping.confirm {
          behavior = cmp.ConfirmBehavior.Insert,
          select = false,
        },
        ["<C-space>"] = cmp.mapping.complete(),
      })

      return opts
    end,
  },
}
