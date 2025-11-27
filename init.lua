-- bootstrap lazy.nvim, LazyVim and your plugins
if vim.g.vscode then
  require("vsconfig.vsinit")
else
  require("config.lazy")
end
