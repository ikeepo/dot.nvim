return {
  {
    "L3MON4D3/LuaSnip",
    version = "v2.4", 
    build = "make install_jsregexp",
    config = function()
      -- 这里才是放加载代码的最佳位置
      require("luasnip.loaders.from_lua").load({
        paths = { "~/.config/nvim/LuaSnip/" } 
      })
      
      -- 如果你还想开启按 Tab 键触发（可选）
      -- vim.keymap.set({"i", "s"}, "<Tab>", function()
      --   if require("luasnip").expand_or_jumpable() then
      --     require("luasnip").expand_or_jump()
      --   end
      -- end, {silent = true})
    end,
  },
}

