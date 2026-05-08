local M = {}

local defaults = {
  palette = require("algorchalk.palette"),
  groups = {},
  links = {},
}

M.config = vim.deepcopy(defaults)

local function deep_merge(...)
  return vim.tbl_deep_extend("force", ...)
end

local function apply_groups(groups)
  for group, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

local function apply_links(links)
  for from, to in pairs(links) do
    vim.api.nvim_set_hl(0, from, { link = to })
  end
end

local function apply_terminal_colors(palette)
  local t = palette.terminal
  vim.g.terminal_color_0 = t.black
  vim.g.terminal_color_1 = t.red
  vim.g.terminal_color_2 = t.green
  vim.g.terminal_color_3 = t.yellow
  vim.g.terminal_color_4 = t.blue
  vim.g.terminal_color_5 = t.magenta
  vim.g.terminal_color_6 = t.cyan
  vim.g.terminal_color_7 = t.white
  vim.g.terminal_color_8 = t.bright_black
  vim.g.terminal_color_9 = t.bright_red
  vim.g.terminal_color_10 = t.bright_green
  vim.g.terminal_color_11 = t.bright_yellow
  vim.g.terminal_color_12 = t.bright_blue
  vim.g.terminal_color_13 = t.bright_magenta
  vim.g.terminal_color_14 = t.bright_cyan
  vim.g.terminal_color_15 = t.bright_white
end

local function enable_python_fallback(buf)
  if vim.b[buf].algorchalk_python_fallback then
    return
  end

  vim.b[buf].algorchalk_python_fallback = true
  vim.api.nvim_buf_call(buf, function()
    vim.cmd(
      [[syntax match ChalkyVimPythonPunctuation /[(){}\[\],.:;]/ containedin=ALLBUT,pythonString,pythonRawString,pythonComment,String,Comment]]
    )
    vim.cmd(
      [[syntax match ChalkyVimPythonOperator /[-+*\/%<>=!&|^~]\+/ containedin=ALLBUT,pythonString,pythonRawString,pythonComment,String,Comment]]
    )
  end)
end

local function enable_python_docstring_fallback(buf)
  if vim.b[buf].algorchalk_python_docstring_fallback then
    return
  end

  vim.b[buf].algorchalk_python_docstring_fallback = true
  vim.api.nvim_buf_call(buf, function()
    vim.cmd([[syntax region ChalkyVimPythonDocString start=+\v^\s*[rRuUfFbB]*("""|''')+ end=+\v("""|''')+ keepend contains=@Spell]])
  end)
end

local function enable_java_doc_fallback(buf)
  if vim.b[buf].algorchalk_java_doc_fallback then
    return
  end

  vim.b[buf].algorchalk_java_doc_fallback = true
  vim.api.nvim_buf_call(buf, function()
    vim.cmd([[syntax match ChalkyVimJavaDocTag /@\h\w*/ containedin=javaDocComment,javaCommentTitle,javaCommentStar]])
    vim.cmd([[syntax match ChalkyVimJavaDocParam /@\%(param\|throws\|exception\|see\)\s\+\zs[#A-Za-z0-9_.$<>?]\+/ containedin=javaDocComment,javaCommentTitle,javaCommentStar]])
  end)
end

local function is_comment_heading_line(line)
  if not line:match('^%s*#') then
    return false
  end

  if line:match('^%s*##') then
    return false
  end

  local body = line:gsub('^%s*#%s?', '')
  if body == '' then
    return false
  end

  if body:match('^[-=~*_#%.:]+$') then
    return true
  end

  if body:match('^[-=~*_#%.:]+%s+.+') or body:match('.+%s+[-=~*_#%.:]+$') then
    return true
  end

  return false
end

local function is_comment_heading_border(line)
  if not line:match('^%s*#') or line:match('^%s*##') then
    return false
  end

  local body = line:gsub('^%s*#%s?', '')
  return body:match('^[-=~*_#%.:]+$') ~= nil
end

local function is_comment_line(line)
  return line:match('^%s*#') ~= nil and line:match('^%s*##') == nil
end

local function enable_comment_heading_fallback(buf)
  local ns = vim.api.nvim_create_namespace('algorchalk-comment-heading')

  local function repaint()
    if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_buf_is_loaded(buf) then
      return
    end

    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local in_heading_block = false
    for i, line in ipairs(lines) do
      if is_comment_heading_border(line) then
        in_heading_block = not in_heading_block
        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, { line_hl_group = 'ChalkyVimCommentHeading' })
      elseif in_heading_block and is_comment_line(line) then
        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, { line_hl_group = 'ChalkyVimCommentHeading' })
      elseif is_comment_heading_line(line) then
        vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 0, { line_hl_group = 'ChalkyVimCommentHeading' })
      end
    end
  end

  repaint()

  if vim.b[buf].algorchalk_comment_heading_fallback then
    return
  end

  vim.b[buf].algorchalk_comment_heading_fallback = true
  vim.api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI', 'BufEnter' }, {
    buffer = buf,
    group = vim.api.nvim_create_augroup('algorchalk-comment-heading-fallback', { clear = false }),
    callback = repaint,
  })
end

local function enable_gdscript_doc_fallback(buf)
  local ns = vim.api.nvim_create_namespace('algorchalk-gdscript-docstring')

  local function repaint()
    if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_buf_is_loaded(buf) then
      return
    end

    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    for i, line in ipairs(lines) do
      local s, e = line:find('^%s*##.*$')
      if s then
        vim.api.nvim_buf_add_highlight(buf, ns, 'DocString', i - 1, s - 1, e)
        local search_from = 1
        while true do
          local bs, be = line:find('%b[]', search_from)
          if not bs then
            break
          end
          vim.api.nvim_buf_add_highlight(buf, ns, 'DocTag', i - 1, bs - 1, be)
          search_from = be + 1
        end
      end
    end
  end

  repaint()

  if vim.b[buf].algorchalk_gdscript_doc_fallback then
    return
  end

  vim.b[buf].algorchalk_gdscript_doc_fallback = true
  vim.api.nvim_create_autocmd({ 'TextChanged', 'TextChangedI', 'BufEnter' }, {
    buffer = buf,
    group = vim.api.nvim_create_augroup('algorchalk-gdscript-doc-fallback', { clear = false }),
    callback = repaint,
  })
end

function M.setup(opts)
  M.config = deep_merge(vim.deepcopy(defaults), opts or {})
end

function M.resolve(opts)
  local config = deep_merge(vim.deepcopy(M.config), opts or {})
  local compiled = require("algorchalk.theme").build(config.palette)

  return {
    palette = config.palette,
    groups = deep_merge(compiled.groups, config.groups or {}),
    links = deep_merge(compiled.links, config.links or {}),
  }
end

function M.load(opts)
  local resolved = M.resolve(opts)

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "algorchalk"

  apply_groups(resolved.groups)
  apply_links(resolved.links)
  apply_terminal_colors(resolved.palette)

  vim.api.nvim_set_hl(0, 'ChalkyVimCommentHeading', { bg = resolved.palette.ui.comment_heading_background })
  vim.api.nvim_set_hl(0, 'ChalkyVimPythonPunctuation', { link = 'Delimiter' })
  vim.api.nvim_set_hl(0, 'ChalkyVimPythonOperator', { link = 'Operator' })
  vim.api.nvim_set_hl(0, 'ChalkyVimPythonDocString', { link = 'DocString' })
  vim.api.nvim_set_hl(0, 'ChalkyVimJavaDocTag', { link = 'DocTag' })
  vim.api.nvim_set_hl(0, 'ChalkyVimJavaDocParam', { link = 'DocParam' })
  local group = vim.api.nvim_create_augroup('algorchalk-fallbacks', { clear = true })
  vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = { 'python', 'java', 'gdscript' },
    callback = function(args)
      if vim.bo[args.buf].filetype == 'python' then
        enable_comment_heading_fallback(args.buf)
        enable_python_fallback(args.buf)
        enable_python_docstring_fallback(args.buf)
      elseif vim.bo[args.buf].filetype == 'java' then
        enable_java_doc_fallback(args.buf)
      elseif vim.bo[args.buf].filetype == 'gdscript' then
        enable_comment_heading_fallback(args.buf)
        enable_gdscript_doc_fallback(args.buf)
      end
    end,
  })

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      local ft = vim.bo[buf].filetype
      if ft == 'python' then
        enable_comment_heading_fallback(buf)
        enable_python_fallback(buf)
        enable_python_docstring_fallback(buf)
      elseif ft == 'java' then
        enable_java_doc_fallback(buf)
      elseif ft == 'gdscript' then
        enable_comment_heading_fallback(buf)
        enable_gdscript_doc_fallback(buf)
      end
    end
  end
end

return M
