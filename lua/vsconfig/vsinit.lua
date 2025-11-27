-- 1.基础配置(核心设定)
require("vsconfig.core.options") -- 基础编辑器设定
require("vsconfig.core.keymaps") -- 同意管理快捷键
require("vsconfig.core.autocmds") -- 自动命令

-- 2.插件管理(lazy.nvim)
require("vsconfig.plugins")

-- 3. LSP & 代码补全
require("vsconfig.lsp")

-- 4. 美化界面(UI)
require("vsconfig.ui")

-- 5. 其他增强功能
require("vsconfig.extras")

-- 启动消息
vim.cmd([[echo "🚀 Neovim loading successfully！"]])
