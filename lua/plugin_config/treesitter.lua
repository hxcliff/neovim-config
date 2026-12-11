local treesitter = require('nvim-treesitter')
local select = require('nvim-treesitter-textobjects.select')

-- main 分支只管安装解析器, 高亮, 缩进和文本对象都要自己打开
-- 已装的会跳过, 缺的在后台下载编译, 需要 tree-sitter-cli 和 C 编译器
treesitter.install({
  'python', 'lua', 'java', 'rust', 'json', 'html', 'css', 'javascript', 'dart', 'yaml', 'toml', 'c_sharp', 'c', 'cpp',
  'markdown', 'markdown_inline', 'kotlin', 'zig',
  -- 注释里的 TODO, NOTE 等
  'comment'
})

-- 有解析器的文件类型用 treesitter 高亮, 有缩进规则的再用它缩进, 折叠由 nvim-ufo 负责
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end

    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if vim.treesitter.query.get(lang, 'indents') then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end
})

local objects = {
  af = { '@function.outer', 'textobjects' },
  ['if'] = { '@function.inner', 'textobjects' },
  ac = { '@class.outer', 'textobjects' },
  ic = { '@class.inner', 'textobjects', 'Select inner part of a class region' },
  as = { '@local.scope', 'locals', 'Select language scope' }
}
for key, object in pairs(objects) do
  vim.keymap.set({ 'x', 'o' }, key, function()
    select.select_textobject(object[1], object[2])
  end, { desc = object[3] })
end
