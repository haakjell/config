return {

  {
    "folke/lazydev.nvim",
    ft = "lua",
    cond = not vim.g.vscode,
    opts = {
      library = {
        {
          path = "${3rd}/luv/library",
          words = { "vim%.uv" }
        }
      },
    },
  },

  {
    "mason-org/mason.nvim",
    cond = not vim.g.vscode,
    opts = {
      registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry"
      },
    }
  },

  {
    "mason-org/mason-lspconfig.nvim",
    cond = not vim.g.vscode,
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig"
    },
    opts = {
      -- add servers here later, e.g. "lua_ls", "ts_ls", "biome"
      ensure_installed = {
        "lemminx",
        "lua_ls"
      },
      automatic_enable = true, -- vim.lsp.enable() for every installed server
    },
  },

  -- C# uses Roslyn instead of omnisharp
  {
    "seblyng/roslyn.nvim",
    ft = "cs",
    cond = not vim.g.vscode,
    opts = {}
  },

  {
    "saghen/blink.cmp",
    version = "1.*",
    cond = not vim.g.vscode,
    opts = {
      keymap = {
        preset = "super-tab"
      },
      sources = {
        default = {
          "lsp",
          "path",
          "buffer"
        }
      }
    },
  },

  {
    "neovim/nvim-lspconfig",
    cond = not vim.g.vscode,
    config = function()
      -- the same capabilities apply to every server, including future ones
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(a)
          local o = { buffer = a.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, o)
          vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, vim.tbl_extend("force", o, { desc = "Line diagnostics" }))
          vim.keymap.set("n", "<leader>i", vim.lsp.buf.hover, vim.tbl_extend("force", o, { desc = "Hover info" }))
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o)
        end
      })
    end
  },

}

