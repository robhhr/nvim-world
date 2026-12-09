vim.g.format_on_save = false

local function toggle_format_on_save()
  vim.g.format_on_save = not vim.g.format_on_save
  if vim.g.format_on_save then
    print("format: enabled")
  else
    print("format: disabled")
  end
end

vim.keymap.set("n", "<leader>fm", toggle_format_on_save, { desc = "Toggle format on save" })

-- format-on-save is handled by conform's built-in `format_on_save`
