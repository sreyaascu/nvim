function ColorMyPencils(color)
	color = color or "rose-pine"
	vim.cmd.colorscheme(color)
end


ColorMyPencils()

-- Keep resting cursor pure white to match smear-cursor.nvim
vim.api.nvim_set_hl(0, "Cursor", { fg = "#000000", bg = "#ffffff" })
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "Cursor", { fg = "#000000", bg = "#ffffff" })
  end,
})
