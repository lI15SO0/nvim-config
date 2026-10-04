-- https://github.com/nix-community/nixd
-- Don't forget to install nixfmt

---@type vim.lsp.Config
return {
	cmd = { 'nixd' },
	filetypes = { 'nix' },
	root_markers = { 'flake.nix', '.git' },
}
