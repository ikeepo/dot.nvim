-- 如何设置python定义跳转
-- 1. 安装pyright language server: npm install -g pyright
-- 2. 确保安装nvim-lspconfig
-- 3. 配置python: 
--       local lspconfig = require('lspconfig')
--       lspconfig.pyright.setup{

return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp" },

    -- example using `opts` for defining servers
    opts = {
      servers = {
        lua_ls = {},      -- Lua
        pyright = {},     -- Python
        tsserver = {},    -- TypeScript / JavaScript
        html = {},        -- HTML
        cssls = {},       -- CSS
        tailwindcss = {}, -- TailwindCSS
        jsonls = {},      -- JSON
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
      -- python
      lspconfig.pyright.setup({
        on_attach = function(client, bufnr)
          -- 绑定常用快捷键，例如跳转、查看提示
          local buf_map = function(mode, lhs, rhs, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, lhs, rhs, opts)
          end

          buf_map("n", "gd", vim.lsp.buf.definition)
          buf_map("n", "K", vim.lsp.buf.hover)
          buf_map("n", "gi", vim.lsp.buf.implementation)
          buf_map("n", "<leader>rn", vim.lsp.buf.rename)
          buf_map("n", "<leader>ca", vim.lsp.buf.code_action)
        end,

        flags = {
          debounce_text_changes = 150,
        },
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
