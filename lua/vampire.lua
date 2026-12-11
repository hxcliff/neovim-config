-- Dracula / Alucard Classic, 颜色取自 https://draculatheme.com/spec, 与 smol 和 Ghostty 的 vampire 主题一致
local M = {}

M.palettes = {
  dark = {
    bg = '#282A36',
    -- 浮动元素
    band = '#343746',
    -- 选区
    line = '#44475A',
    -- 规范里的 Background Dark 和 Darker, 用于侧栏和标签栏
    sunk = '#21222C',
    deep = '#191A21',
    fg = '#F8F8F2',
    comment = '#6272A4',
    red = '#FF5555',
    orange = '#FFB86C',
    yellow = '#F1FA8C',
    green = '#50FA7B',
    cyan = '#8BE9FD',
    purple = '#BD93F9',
    pink = '#FF79C6',
    ansi = {
      '#21222C', '#FF5555', '#50FA7B', '#F1FA8C', '#BD93F9', '#FF79C6', '#8BE9FD', '#F8F8F2',
      '#6272A4', '#FF6E6E', '#69FF94', '#FFFFA5', '#D6ACFF', '#FF92DF', '#A4FFFF', '#FFFFFF',
    },
  },
  light = {
    bg = '#FFFBEB',
    band = '#EFEDDC',
    line = '#CFCFDE',
    -- 用 Background Lighter 和 Light, Alucard 的 Dark 系列做侧栏太重
    sunk = '#ECE9DF',
    deep = '#DEDCCF',
    fg = '#1F1F1F',
    comment = '#6C664B',
    red = '#CB3A2A',
    orange = '#A34D14',
    yellow = '#846E15',
    green = '#14710A',
    cyan = '#036A96',
    purple = '#644AC9',
    pink = '#A3144D',
    ansi = {
      '#FFFBEB', '#CB3A2A', '#14710A', '#846E15', '#644AC9', '#A3144D', '#036A96', '#1F1F1F',
      '#6C664B', '#D74C3D', '#198D0C', '#9E841A', '#7862D0', '#BF185A', '#047FB4', '#2C2B31',
    },
  },
}

--- 当前 'background' 对应的色板
function M.palette()
  if vim.o.background == 'light' then
    return M.palettes.light
  end
  return M.palettes.dark
end

--- 把 color 以 alpha 的不透明度叠在 base 上
function M.blend(color, base, alpha)
  local function channel(hex, at)
    return tonumber(hex:sub(at, at + 1), 16)
  end

  local mixed = {}
  for _, at in ipairs({ 2, 4, 6 }) do
    local value = alpha * channel(color, at) + (1 - alpha) * channel(base, at)
    table.insert(mixed, math.floor(value + 0.5))
  end
  return string.format('#%02X%02X%02X', mixed[1], mixed[2], mixed[3])
end

local function editor(c)
  return {
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.band },
    FloatBorder = { fg = c.band, bg = c.band },
    FloatTitle = { fg = c.bg, bg = c.purple, bold = true },
    FloatFooter = { fg = c.comment, bg = c.band },
    ColorColumn = { bg = c.band },
    Conceal = { fg = c.comment },
    Cursor = { fg = c.bg, bg = c.fg },
    lCursor = { link = 'Cursor' },
    CursorIM = { link = 'Cursor' },
    CursorColumn = { bg = c.band },
    CursorLine = { bg = c.band },
    CursorLineNr = { fg = c.fg, bold = true },
    LineNr = { fg = c.comment },
    Directory = { fg = c.purple },
    EndOfBuffer = { fg = c.line },
    ErrorMsg = { fg = c.red, bold = true },
    WarningMsg = { fg = c.orange },
    ModeMsg = { fg = c.fg, bold = true },
    MoreMsg = { fg = c.green },
    OkMsg = { fg = c.green },
    Question = { fg = c.green },
    WinSeparator = { fg = c.line },
    VertSplit = { link = 'WinSeparator' },
    MsgSeparator = { link = 'WinSeparator' },
    Folded = { fg = c.comment, bg = c.band },
    FoldColumn = { fg = c.comment },
    SignColumn = { fg = c.comment },
    Substitute = { fg = c.bg, bg = c.pink, bold = true },
    Search = { fg = c.bg, bg = c.green },
    IncSearch = { fg = c.bg, bg = c.orange },
    CurSearch = { link = 'IncSearch' },
    MatchParen = { fg = c.pink, bold = true, underline = true },
    NonText = { fg = c.line },
    Whitespace = { fg = c.line },
    SpecialKey = { fg = c.line },
    Pmenu = { fg = c.fg, bg = c.band },
    PmenuSel = { bg = c.line, bold = true },
    PmenuKind = { fg = c.cyan, bg = c.band },
    PmenuKindSel = { fg = c.cyan, bg = c.line },
    PmenuExtra = { fg = c.comment, bg = c.band },
    PmenuExtraSel = { fg = c.comment, bg = c.line },
    PmenuMatch = { fg = c.pink, bg = c.band, bold = true },
    PmenuMatchSel = { fg = c.pink, bg = c.line, bold = true },
    PmenuSbar = { bg = c.band },
    PmenuThumb = { bg = c.line },
    PmenuBorder = { link = 'FloatBorder' },
    QuickFixLine = { bg = c.line, bold = true },
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.orange, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },
    StatusLine = { fg = c.fg, bg = c.sunk },
    StatusLineNC = { fg = c.comment, bg = c.sunk },
    TabLine = { fg = c.comment, bg = c.sunk },
    TabLineFill = { bg = c.deep },
    -- bufferline 的选中指示条取这里的颜色
    TabLineSel = { fg = c.purple, bg = c.bg, bold = true },
    Title = { fg = c.purple, bold = true },
    Visual = { bg = c.line },
    VisualNOS = { link = 'Visual' },
    WildMenu = { bg = c.line },
    WinBar = { fg = c.fg, bold = true },
    WinBarNC = { fg = c.comment },
  }
end

local function syntax(c)
  return {
    Comment = { fg = c.comment, italic = true },
    Constant = { fg = c.orange },
    String = { fg = c.yellow },
    Character = { fg = c.yellow },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { link = 'Number' },
    Identifier = { fg = c.fg },
    Function = { fg = c.green },
    Statement = { fg = c.pink },
    Conditional = { fg = c.pink },
    Repeat = { fg = c.pink },
    Label = { fg = c.pink },
    Operator = { fg = c.pink },
    Keyword = { fg = c.pink },
    Exception = { fg = c.pink },
    PreProc = { fg = c.pink },
    Include = { fg = c.pink },
    Define = { fg = c.pink },
    Macro = { fg = c.pink },
    PreCondit = { fg = c.pink },
    Type = { fg = c.cyan },
    StorageClass = { fg = c.pink },
    Structure = { fg = c.pink },
    Typedef = { fg = c.cyan },
    Special = { fg = c.pink },
    SpecialChar = { fg = c.pink },
    SpecialComment = { fg = c.comment, italic = true },
    Tag = { fg = c.cyan },
    Delimiter = { fg = c.fg },
    Debug = { fg = c.orange },
    Underlined = { fg = c.cyan, underline = true },
    Ignore = { fg = c.comment },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.purple, bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.orange },
    Removed = { fg = c.red },
    diffAdded = { link = 'Added' },
    diffChanged = { link = 'Changed' },
    diffRemoved = { link = 'Removed' },
    diffFile = { fg = c.purple, bold = true },
    diffLine = { fg = c.cyan },
    DiffAdd = { bg = M.blend(c.green, c.bg, 0.15) },
    DiffChange = { bg = M.blend(c.orange, c.bg, 0.12) },
    DiffDelete = { fg = c.red, bg = M.blend(c.red, c.bg, 0.15) },
    DiffText = { bg = M.blend(c.orange, c.bg, 0.3) },
  }
end

local function treesitter(c)
  local headings = { c.purple, c.pink, c.cyan, c.green, c.orange, c.yellow }
  local groups = {
    ['@variable'] = { fg = c.fg },
    ['@variable.builtin'] = { fg = c.purple, italic = true },
    ['@variable.parameter'] = { fg = c.fg },
    ['@variable.parameter.builtin'] = { fg = c.purple, italic = true },
    ['@variable.member'] = { fg = c.fg },
    ['@constant'] = { fg = c.orange },
    ['@constant.builtin'] = { fg = c.orange },
    ['@constant.macro'] = { fg = c.orange },
    ['@module'] = { fg = c.fg },
    ['@module.builtin'] = { fg = c.cyan },
    ['@label'] = { fg = c.cyan, italic = true },
    ['@string'] = { fg = c.yellow },
    ['@string.documentation'] = { fg = c.comment, italic = true },
    ['@string.regexp'] = { fg = c.cyan },
    ['@string.escape'] = { fg = c.pink },
    ['@string.special'] = { fg = c.pink },
    ['@string.special.symbol'] = { fg = c.orange },
    ['@string.special.path'] = { fg = c.yellow },
    ['@string.special.url'] = { fg = c.cyan, underline = true },
    ['@character'] = { fg = c.yellow },
    ['@character.special'] = { fg = c.pink },
    ['@boolean'] = { fg = c.orange },
    ['@number'] = { fg = c.orange },
    ['@number.float'] = { fg = c.orange },
    ['@type'] = { fg = c.cyan },
    ['@type.builtin'] = { fg = c.cyan },
    ['@type.definition'] = { fg = c.cyan },
    ['@attribute'] = { fg = c.comment },
    ['@attribute.builtin'] = { fg = c.comment },
    ['@property'] = { fg = c.fg },
    ['@function'] = { fg = c.green },
    ['@function.builtin'] = { fg = c.cyan },
    ['@function.call'] = { fg = c.green },
    ['@function.macro'] = { fg = c.green },
    ['@function.method'] = { fg = c.green },
    ['@function.method.call'] = { fg = c.green },
    ['@constructor'] = { fg = c.cyan },
    ['@operator'] = { fg = c.pink },
    ['@keyword'] = { fg = c.pink },
    ['@punctuation.delimiter'] = { fg = c.fg },
    ['@punctuation.bracket'] = { fg = c.fg },
    ['@punctuation.special'] = { fg = c.pink },
    ['@comment'] = { link = 'Comment' },
    ['@comment.documentation'] = { link = 'Comment' },
    ['@comment.error'] = { fg = c.bg, bg = c.red, bold = true },
    ['@comment.warning'] = { fg = c.bg, bg = c.orange, bold = true },
    ['@comment.todo'] = { fg = c.bg, bg = c.purple, bold = true },
    ['@comment.note'] = { fg = c.bg, bg = c.cyan, bold = true },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.underline'] = { underline = true },
    ['@markup.heading'] = { fg = c.purple, bold = true },
    ['@markup.quote'] = { fg = c.comment, italic = true },
    ['@markup.math'] = { fg = c.cyan },
    ['@markup.link'] = { fg = c.cyan },
    ['@markup.link.label'] = { fg = c.cyan },
    ['@markup.link.url'] = { fg = c.cyan, underline = true },
    ['@markup.raw'] = { fg = c.green },
    ['@markup.raw.block'] = { fg = c.fg },
    ['@markup.list'] = { fg = c.pink },
    ['@markup.list.checked'] = { fg = c.green },
    ['@markup.list.unchecked'] = { fg = c.comment },
    ['@diff.plus'] = { link = 'Added' },
    ['@diff.minus'] = { link = 'Removed' },
    ['@diff.delta'] = { link = 'Changed' },
    ['@tag'] = { fg = c.cyan },
    ['@tag.builtin'] = { fg = c.cyan },
    ['@tag.attribute'] = { fg = c.cyan, italic = true },
    ['@tag.delimiter'] = { fg = c.fg },
    ['@error'] = { fg = c.red },
  }

  for level, color in ipairs(headings) do
    groups['@markup.heading.' .. level] = { fg = color, bold = true }
    groups['@markup.heading.' .. level .. '.markdown'] = { fg = color, bold = true }
    groups['RenderMarkdownH' .. level .. 'Bg'] = { bg = M.blend(color, c.bg, 0.15) }
  end
  return groups
end

local function lsp(c)
  local groups = {
    -- 留空, 让 treesitter 更细的高亮 (self, TODO 等) 不被 LSP 盖住
    ['@lsp.type.variable'] = {},
    ['@lsp.type.comment'] = {},
    ['@lsp.type.selfKeyword'] = { fg = c.purple, italic = true },
    ['@lsp.type.selfTypeKeyword'] = { fg = c.cyan },
    ['@lsp.type.typeParameter'] = { fg = c.cyan, italic = true },
    ['@lsp.type.builtinType'] = { fg = c.cyan },
    ['@lsp.type.macro'] = { fg = c.green },
    ['@lsp.type.lifetime'] = { link = '@label' },
    ['@lsp.type.enumMember'] = { fg = c.orange },
    ['@lsp.type.unresolvedReference'] = { sp = c.red, undercurl = true },
    ['@lsp.typemod.function.defaultLibrary'] = { fg = c.cyan },
    ['@lsp.mod.deprecated'] = { strikethrough = true },
    LspReferenceText = { bg = c.line },
    LspReferenceRead = { bg = c.line },
    LspReferenceWrite = { bg = c.line, underline = true },
    LspInlayHint = { fg = c.comment, bg = M.blend(c.comment, c.bg, 0.1), italic = true },
    LspCodeLens = { fg = c.comment },
    LspSignatureActiveParameter = { fg = c.orange, bold = true },
    LspInfoBorder = { link = 'FloatBorder' },
    DiagnosticDeprecated = { sp = c.red, strikethrough = true },
  }

  local severities = { Error = c.red, Warn = c.orange, Info = c.cyan, Hint = c.purple, Ok = c.green }
  for name, color in pairs(severities) do
    groups['Diagnostic' .. name] = { fg = color }
    groups['DiagnosticUnderline' .. name] = { sp = color, undercurl = true }
    groups['DiagnosticVirtualText' .. name] = { fg = color, bg = M.blend(color, c.bg, 0.1) }
  end
  return groups
end

local function plugins(c)
  local groups = {
    TelescopeNormal = { link = 'NormalFloat' },
    TelescopeBorder = { link = 'FloatBorder' },
    TelescopeTitle = { link = 'FloatTitle' },
    TelescopeSelection = { bg = c.line, bold = true },
    TelescopeSelectionCaret = { fg = c.pink, bg = c.line },
    TelescopeMatching = { fg = c.pink, bold = true },
    TelescopePromptPrefix = { fg = c.pink },
    TelescopePromptTitle = { fg = c.bg, bg = c.pink, bold = true },
    TelescopeResultsTitle = { fg = c.bg, bg = c.purple, bold = true },
    TelescopePreviewTitle = { fg = c.bg, bg = c.green, bold = true },

    NeoTreeNormal = { fg = c.fg, bg = c.sunk },
    NeoTreeNormalNC = { fg = c.fg, bg = c.sunk },
    NeoTreeEndOfBuffer = { fg = c.sunk, bg = c.sunk },
    NeoTreeWinSeparator = { fg = c.bg, bg = c.sunk },
    NeoTreeStatusLineNC = { fg = c.sunk, bg = c.sunk },
    NeoTreeRootName = { fg = c.pink, bold = true },
    NeoTreeDirectoryName = { fg = c.purple },
    NeoTreeDirectoryIcon = { fg = c.purple },
    NeoTreeFileName = { fg = c.fg },
    NeoTreeCursorLine = { bg = c.line, bold = true },
    NeoTreeFileNameOpened = { fg = c.green, bold = true },
    NeoTreeSymbolicLinkTarget = { fg = c.cyan },
    NeoTreeExpander = { fg = c.comment },
    NeoTreeIndentMarker = { fg = c.line },
    NeoTreeDimText = { fg = c.comment },
    NeoTreeMessage = { fg = c.comment, italic = true },
    NeoTreeFadeText1 = { fg = c.comment },
    NeoTreeFadeText2 = { fg = c.line },
    NeoTreeDotfile = { fg = c.comment },
    NeoTreeFilterTerm = { fg = c.pink, bold = true },
    NeoTreeModified = { fg = c.orange },
    NeoTreeGitAdded = { fg = c.green },
    NeoTreeGitStaged = { fg = c.green },
    NeoTreeGitModified = { fg = c.orange },
    NeoTreeGitUnstaged = { fg = c.orange },
    NeoTreeGitRenamed = { fg = c.purple },
    NeoTreeGitDeleted = { fg = c.red },
    NeoTreeGitConflict = { fg = c.red, bold = true, italic = true },
    NeoTreeGitUntracked = { fg = c.cyan, italic = true },
    NeoTreeGitIgnored = { fg = c.comment },
    NeoTreeFloatBorder = { link = 'FloatBorder' },
    NeoTreeFloatTitle = { link = 'FloatTitle' },
    NeoTreeTitleBar = { link = 'FloatTitle' },
    NeoTreeTabActive = { fg = c.fg, bg = c.sunk, bold = true },
    NeoTreeTabInactive = { fg = c.comment, bg = c.deep },
    NeoTreeTabSeparatorActive = { fg = c.sunk, bg = c.sunk },
    NeoTreeTabSeparatorInactive = { fg = c.deep, bg = c.deep },

    BlinkCmpLabelMatch = { fg = c.pink, bold = true },
    BlinkCmpLabelDeprecated = { fg = c.comment, strikethrough = true },

    IblIndent = { fg = c.line },
    IblScope = { fg = c.comment },
    -- lua/plugin_config/blankline.lua 用到的缩进层级, 吸血鬼配色没有蓝色, Blue 和 Cyan 换成青和粉
    RainbowRed = { fg = M.blend(c.red, c.bg, 0.6) },
    RainbowYellow = { fg = M.blend(c.yellow, c.bg, 0.6) },
    RainbowBlue = { fg = M.blend(c.cyan, c.bg, 0.6) },
    RainbowOrange = { fg = M.blend(c.orange, c.bg, 0.6) },
    RainbowGreen = { fg = M.blend(c.green, c.bg, 0.6) },
    RainbowViolet = { fg = M.blend(c.purple, c.bg, 0.6) },
    RainbowCyan = { fg = M.blend(c.pink, c.bg, 0.6) },

    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.orange },
    GitSignsDelete = { fg = c.red },
    GitSignsCurrentLineBlame = { fg = c.comment, italic = true },
    GitSignsAddInline = { bg = M.blend(c.green, c.bg, 0.3) },
    GitSignsChangeInline = { bg = M.blend(c.orange, c.bg, 0.3) },
    GitSignsDeleteInline = { bg = M.blend(c.red, c.bg, 0.3) },

    FidgetTitle = { fg = c.purple, bold = true },
    FidgetTask = { fg = c.comment },

    TreesitterContext = { bg = c.band },
    TreesitterContextLineNumber = { fg = c.comment, bg = c.band },
    TreesitterContextBottom = { sp = c.line, underline = true },

    UfoFoldedFg = { fg = c.fg },
    UfoFoldedBg = { bg = c.band },
    UfoFoldedEllipsis = { fg = c.comment },

    RenderMarkdownCode = { bg = c.band },
    RenderMarkdownCodeInline = { fg = c.green, bg = c.band },
    RenderMarkdownBullet = { fg = c.pink },
    RenderMarkdownTableHead = { fg = c.purple },
    RenderMarkdownTableRow = { fg = c.comment },

    MasonHeader = { fg = c.bg, bg = c.purple, bold = true },
    MasonHeaderSecondary = { fg = c.bg, bg = c.cyan, bold = true },
    MasonHighlight = { fg = c.green },
    MasonHighlightBlock = { fg = c.bg, bg = c.green },
    MasonHighlightBlockBold = { fg = c.bg, bg = c.green, bold = true },
    MasonHighlightSecondary = { fg = c.purple },
    MasonHighlightBlockSecondary = { fg = c.bg, bg = c.purple },
    MasonHighlightBlockBoldSecondary = { fg = c.bg, bg = c.purple, bold = true },
    MasonMuted = { fg = c.comment },
    MasonMutedBlock = { fg = c.fg, bg = c.line },
    MasonMutedBlockBold = { fg = c.fg, bg = c.line, bold = true },
    MasonHeading = { bold = true },

    CratesNvimPopupPillText = { fg = c.fg, bg = c.line },
    CratesNvimPopupPillBorder = { fg = c.line },
  }

  local kinds = {
    Text = c.fg,
    Method = c.green,
    Function = c.green,
    Constructor = c.cyan,
    Field = c.fg,
    Variable = c.fg,
    Class = c.cyan,
    Interface = c.cyan,
    Module = c.cyan,
    Property = c.fg,
    Unit = c.orange,
    Value = c.orange,
    Enum = c.cyan,
    Keyword = c.pink,
    Snippet = c.purple,
    Color = c.pink,
    File = c.fg,
    Reference = c.cyan,
    Folder = c.purple,
    EnumMember = c.orange,
    Constant = c.orange,
    Struct = c.cyan,
    Event = c.pink,
    Operator = c.pink,
    TypeParameter = c.cyan,
  }
  for kind, color in pairs(kinds) do
    groups['BlinkCmpKind' .. kind] = { fg = color }
  end
  return groups
end

function M.load()
  vim.cmd('highlight clear')
  vim.g.colors_name = 'vampire'

  local c = M.palette()
  for _, make in ipairs({ editor, syntax, treesitter, lsp, plugins }) do
    for name, spec in pairs(make(c)) do
      vim.api.nvim_set_hl(0, name, spec)
    end
  end

  for index, color in ipairs(c.ansi) do
    vim.g['terminal_color_' .. (index - 1)] = color
  end
end

return M
