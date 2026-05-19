return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        biome = {
          -- Important: use nearest biome config as LSP root
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("biome.json", "biome.jsonc")(fname)
          end,
          single_file_support = false,
        },
      },
    },
  },
}
