return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp" },

    -- example using `opts` for defining servers
    opts = {
      servers = {
        lua_ls = {}, -- Lua
        pyright = {}, -- Python
        tsserver = {}, -- TypeScript / JavaScript
        html = {}, -- HTML
        cssls = {}, -- CSS
        tailwindcss = {}, -- TailwindCSS
        jsonls = {}, -- JSON
        emmet_language_server = {},
      },
    },
    config = function(_, opts)
      local lspconfig = require("lspconfig")
      for server, config in pairs(opts.servers) do
        -- passing config.capabilities to blink.cmp merges with the capabilities in your
        -- `opts[server].capabilities, if you've defined it
        config.capabilities = require("blink.cmp").get_lsp_capabilities(config.capabilities)
        lspconfig[server].setup(config)
      end
      -- emmet
      lspconfig.emmet_language_server.setup({
        filetypes = { "html", "css", "javascriptreact", "typescriptreact", "vue", "next" },
      })
    end,

    -- -- example calling setup directly for each LSP
    --  config = function()
    --    local capabilities = require('blink.cmp').get_lsp_capabilities()
    --    local lspconfig = require('lspconfig')
    --
    --    lspconfig['lua_ls'].setup({ capabilities = capabilities })
    --  end
  },
  -- -- signature
  -- {
  --   "ray-x/lsp_signature.nvim",
  --   event = "InsertEnter",
  --   opts = {
  --     bind = true,
  --     handler_opts = {
  --       border = "rounded",
  --     },
  --   },
  --   -- or use config
  --   -- config = function(_, opts) require'lsp_signature'.setup({you options}) end
  -- },
}
