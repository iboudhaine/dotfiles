require("iboud.set")
require("iboud.remap")
require("iboud.lazy")

-- -- Transparent background
-- -- Note:
-- --   - Make sure this block runs after lazy loads, since it is the one setting
-- --     the colorscheme
-- --   - Make sure to make the terminal transparent as well, by lowering its
-- --     opacity
--
-- -- Save the original colors
-- local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
-- local float = vim.api.nvim_get_hl(0, { name = "NormalFloat" })
-- local pmenu = vim.api.nvim_get_hl(0, { name = "Pmenu" })
--
-- -- Remove background of the both active and inactive windows
-- vim.api.nvim_set_hl(0, "Normal", { fg = normal.fg, bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalNC", { fg = normal.fg, bg = "none" })
--
-- -- Give the status line and completion menu a solid background to stay readable
-- vim.api.nvim_set_hl(0, "StatusLine", {
-- 	bg = normal.bg,
-- 	fg = normal.fg,
-- 	reverse = false,
-- })
-- vim.api.nvim_set_hl(0, "Pmenu", {
-- 	bg = pmenu.bg or float.bg or normal.bg,
-- 	fg = pmenu.fg or normal.fg,
-- })
