local api = require('api')
-- nushell
api.lsp.enable_with_filetype(
  "nix",
  "LSP_Enable_nixd",
  "nixd"
)
