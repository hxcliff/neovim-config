-- lualine 每次换配色方案或 'background' 时都会重新执行这个文件
local c = require('vampire').palette()

local function mode(color)
  return {
    a = { fg = c.bg, bg = color, gui = 'bold' },
    b = { fg = c.fg, bg = c.line },
    c = { fg = c.fg, bg = c.sunk }
  }
end

return {
  normal = mode(c.purple),
  insert = mode(c.green),
  visual = mode(c.yellow),
  replace = mode(c.red),
  command = mode(c.pink),
  terminal = mode(c.green),
  inactive = {
    a = { fg = c.comment, bg = c.sunk },
    b = { fg = c.comment, bg = c.sunk },
    c = { fg = c.comment, bg = c.sunk }
  }
}
