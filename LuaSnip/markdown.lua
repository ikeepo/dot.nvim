local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep -- 需要增加这一行,让相同输入跟随

return {
  -- 之前的 hi 和 foo 示例
  s({ trig = "hi" }, { t("Hello, world!") }),
  s({ trig = "foo" }, { t("Another snippet.") }),

  -- 你的下拉菜单代码
  s(
    { trig = "ddmenu" }, 
    {
      -- 此时输入的是一个字符串
      t("<select onchange=\"this.style.backgroundColor = (this.value == '"),
      -- 1表示跳转序号，插入这段代码后，光标跳转到这里
      i(1, "answer"), 
      t("' ? 'transparent' : '#ffcccc');\" style=\"border: none; border-bottom: 2px solid gray; font-weight: bold; padding: 2px; cursor: pointer;\">"),
      -- 此时输入的是一个数组，每个元素都是一行
      t({ "", '  <option value="">???</option>', '  <option value="' }),
      -- 跟随1
      rep(1),
      t({ '">' }),
      rep(1),
      t({ "</option>", '  <option value="' }),
      i(2, "undefined"),
      t({ '">' }),
      rep(2),
      t({ "</option>", "</select>" }),
    }
  ),
}
