vim.o.termguicolors = true

local function patch(group, opts)
  local cur = vim.api.nvim_get_hl(0, { name = group, link = false })
  vim.api.nvim_set_hl(0, group, vim.tbl_extend("force", cur, opts))
end

local function apply_overrides()
  patch("Normal", { bg = "#181818" })
  vim.api.nvim_set_hl(0, "StatusLine",   { fg = "#d1d1d1", bg = "#292929" })
  vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#898989", bg = "#292929" })
  vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#333333" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("ThemeOverrides", { clear = true }),
  pattern = "habamax",
  callback = apply_overrides,
})

vim.cmd.colorscheme("habamax")
