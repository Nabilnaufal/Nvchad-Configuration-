require "nvchad.options"

local M = {}

M.stbufnr = function()
  return vim.api.nvim_win_get_buf(vim.g.statusline_winid or 0)
end

-- add yours here!

local o = vim.o
o.cursorlineopt = "both" -- to enable cursorline!
o.background = "dark"

-- Auto-session needs these options to restore all buffers and their local
-- state (filetype, syntax, folds, etc.) correctly.
vim.opt.sessionoptions = {
  "blank",
  "buffers",
  "curdir",
  "folds",
  "help",
  "tabpages",
  "winsize",
  "winpos",
  "terminal",
  "localoptions",
}

vim.opt.relativenumber = true
vim.opt.list = true
vim.opt.listchars = {
  eol = "↴",
}

vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

vim.o.foldmethod = "expr"
vim.o.foldexpr = "nvim_treesitter#foldexpr()"

_G.wpm_status = function()
  local ok, wpmkita = pcall(require, "mywpm")
  if not ok then
    return "WPM: not ok"
  end

  local wpm = wpmkita.get_wpm()
  if type(wpm) == "number" and wpm > 0 then
    if wpm > 45 then
      return ("󰈸 : %.0f WPM"):format(wpm)
    else
      return ("󰌌 : %.0f WPM"):format(wpm)
    end
  else
    return "󰌌"
  end
end

_G.SetFiletype = function(filetype)
  return (filetype == nil or filetype == "") and "unknown" or filetype
end

_G.file = function()
  local icon = "󰈤"
  local path = vim.api.nvim_buf_get_name(M.stbufnr())
  local name = (path == "" and "Empty") or path:match "([^/\\]+)[/\\]*$"

  if name ~= "Empty" then
    local devicons_present, devicons = pcall(require, "nvim-web-devicons")

    if devicons_present then
      local ft_icon = devicons.get_icon(name)
      icon = (ft_icon ~= nil and ft_icon) or icon
    end
  end

  return " " .. icon .. " " .. name
end

_G.git = function()
  if not vim.b[M.stbufnr()].gitsigns_head or vim.b[M.stbufnr()].gitsigns_git_status then
    return " no repo"
  end

  local git_status = vim.b[M.stbufnr()].gitsigns_status_dict

  local added = (git_status.added and git_status.added ~= 0) and ("  " .. git_status.added) or ""
  local changed = (git_status.changed and git_status.changed ~= 0) and ("  " .. git_status.changed) or ""
  local removed = (git_status.removed and git_status.removed ~= 0) and ("  " .. git_status.removed) or ""
  local branch_name = " " .. git_status.head

  return " " .. branch_name .. added .. changed .. removed .. " "
end

_G.diagnostics_color = function()
  if not rawget(vim, "lsp") then
    return "%#DiagnosticsText#󰞇 %*"
  end

  local err = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.ERROR })
  local warn = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.WARN })
  local info = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.INFO })
  local hints = #vim.diagnostic.get(M.stbufnr(), { severity = vim.diagnostic.severity.HINT })

  local parts = {}
  if err > 0 then
    table.insert(parts, "%#DiagError# " .. err .. " %*")
  end
  if warn > 0 then
    table.insert(parts, "%#DiagWarn# " .. warn .. " %*")
  end
  if info > 0 then
    table.insert(parts, "%#DiagInfo#󰋼 " .. info .. " %*")
  end
  if hints > 0 then
    table.insert(parts, "%#DiagHint#󰛩 " .. hints .. " %*")
  end

  if #parts == 0 then
    return "%#DiagnosticsText#󰞇 %*"
  else
    return table.concat(parts, "")
  end
end

_G.lsp = function()
  if rawget(vim, "lsp") then
    local names = {}
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = M.stbufnr() })) do
      if client.name ~= "GitHub Copilot" then
        table.insert(names, client.name)
      end
    end

    if #names > 0 then
      return (vim.o.columns > 100 and "   LSP ~ " .. table.concat(names, ", ") .. " ") or "   LSP "
    end
  end

  return ""
end

_G.HandleColumnGap = function()
  local col = vim.fn.col "."
  return col > 9 and " " or " "
end

local function use_virtual_document_color(bufnr)
  if not (vim.lsp and vim.lsp.document_color and vim.lsp.document_color.enable) then
    return
  end

  local filter = bufnr and { bufnr = bufnr } or nil

  pcall(vim.lsp.document_color.enable, false, filter)
  pcall(vim.lsp.document_color.enable, true, filter, {
    style = "virtual",
  })
end

vim.schedule(function()
  use_virtual_document_color(nil)
end)

vim.api.nvim_create_autocmd({ "LspAttach", "BufEnter" }, {
  callback = function(args)
    use_virtual_document_color(args.buf)
  end,
})

-- auto-refresh statusline git blame setelah cursor berhenti (sedikit lebih lama dari blame delay 300ms)
local _blame_timer = nil
vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufEnter" }, {
  desc = "Refresh statusline git blame setelah gitsigns async update",
  callback = function()
    if _blame_timer then
      _blame_timer:stop()
      _blame_timer:close()
      _blame_timer = nil
    end
    _blame_timer = vim.uv.new_timer()
    _blame_timer:start(350, 0, vim.schedule_wrap(function()
      if _blame_timer then
        _blame_timer:stop()
        _blame_timer:close()
        _blame_timer = nil
      end
      vim.cmd "redrawstatus"
    end))
  end,
})
