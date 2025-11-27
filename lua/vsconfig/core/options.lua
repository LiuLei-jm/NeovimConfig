local opt = vim.opt

opt.clipboard:append({ "unnamed", "unnamedplus" }) -- 共享系统剪贴板

-- UI 相关
opt.number = true -- 显示行号
opt.relativenumber = true -- 相对行号
opt.termguicolors = true -- 启用 24-bit 颜色
opt.signcolumn = "yes" -- 永久显示符号列

-- 编辑体验
opt.shiftwidth = 4 -- 缩进宽度
opt.tabstop = 4 -- Tab 宽度
opt.expandtab = true -- 转换 Tab 为空格
opt.smartindent = true -- 智能缩进
opt.wrap = false -- 禁止自动换行

-- 搜索配置
opt.ignorecase = true -- 智能大小写忽略
opt.smartcase = true -- 包含大写时启用精确

-- 性能优化
opt.updatetime = 500 -- 降低等待时间
opt.lazyredraw = true -- 减少重绘次数
opt.timeout = true
opt.timeoutlen = 500 -- 按键超时时间
-- opt.ttimeoutlen = 50 -- 终端专用超时

-- 强制使用MSYS2的bash作为shell
vim.o.shell = "C:/msys64/usr/bin/bash.exe"
vim.o.shellcmdflag = "-lic"
vim.o.shellquote = ""
vim.o.shellxquote = ""
vim.o.shellslash = true -- 启用路径分隔符转换

-- 自动保存
-- vim.cmd([[autocmd InsertLeave * silent! write]])
