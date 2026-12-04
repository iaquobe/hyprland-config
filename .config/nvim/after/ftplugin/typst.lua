-- Use Vim's built-in wrapping for gq. tinymist's range formatter ignores
-- selections that don't cover a whole paragraph.
-- A non-zero formatexpr means "use the internal formatter", and being non-empty
-- stops the LSP from setting its own.
vim.opt_local.formatexpr = "1"
vim.opt_local.textwidth = 80
-- Only wrap on gq, not while typing
vim.opt_local.formatoptions:remove({ "t", "c" })
