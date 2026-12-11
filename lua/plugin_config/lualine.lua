local lualine = require('lualine')

local vampire = require('vampire')

-- 每次重绘都从当前色板取色, 所以切换亮暗后跟着变
local function tint(name, bold)
  return function()
    return { fg = vampire.palette()[name], gui = bold and 'bold' or nil }
  end
end

local conditions = {
  buffer_not_empty = function() return vim.fn.empty(vim.fn.expand('%:t')) ~= 1 end,
  hide_in_width = function() return vim.fn.winwidth(0) > 80 end,
  check_git_workspace = function()
    local filepath = vim.fn.expand('%:p:h')
    local gitdir = vim.fn.finddir('.git', filepath .. ';')
    return gitdir and #gitdir > 0 and #gitdir < #filepath
  end
}

local config = {
  options = {
    component_separators = '',
    section_separators = '',
    theme = 'vampire'
  },
  extensions = { 'neo-tree', 'toggleterm', 'quickfix', 'lazy' },
  sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    lualine_c = {},
    lualine_x = {}
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    lualine_c = {},
    lualine_x = {}
  }
}

local function ins_left(component) table.insert(config.sections.lualine_c, component) end

local function ins_right(component) table.insert(config.sections.lualine_x, component) end

ins_left { function() return '▊' end, color = tint('purple'), padding = { left = 0, right = 1 } }

ins_left {
  function() return '' end,
  color = function()
    local p = vampire.palette()
    local mode_color = {
      n = p.red,
      i = p.green,
      v = p.purple,
      [''] = p.purple,
      V = p.purple,
      c = p.pink,
      no = p.red,
      s = p.orange,
      S = p.orange,
      [''] = p.orange,
      ic = p.yellow,
      R = p.purple,
      Rv = p.purple,
      cv = p.red,
      ce = p.red,
      r = p.cyan,
      rm = p.cyan,
      ['r?'] = p.cyan,
      ['!'] = p.red,
      t = p.red
    }
    return { fg = mode_color[vim.fn.mode()] }
  end,
  padding = { right = 1 }
}

ins_left { 'filesize', cond = conditions.buffer_not_empty }

ins_left {
  'filename',
  cond = conditions.buffer_not_empty,
  color = tint('pink', true)
}

ins_left { 'location' }

ins_left {
  'diagnostics',
  sources = { 'nvim_diagnostic' },
  symbols = { error = ' ', warn = ' ' }
}

ins_left { function() return '%=' end }

ins_right {
  'o:encoding',
  fmt = string.upper,
  cond = conditions.hide_in_width,
  color = tint('green', true)
}

ins_right {
  'fileformat',
  fmt = string.upper,
  icons_enabled = false,
  color = tint('green', true)
}

ins_right { 'branch', icon = '', color = tint('purple', true) }

ins_right {
  'diff',
  symbols = { added = ' ', modified = ' ', removed = ' ' },
  cond = conditions.hide_in_width
}

ins_right { function() return '▊' end, color = tint('purple'), padding = { left = 1 } }

lualine.setup(config)
