-- local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
-- if not vim.loop.fs_stat(lazypath) then
--   vim.fn.system({
--     "git",
--     "clone",
--     "--filter=blob:none",
--     "https://github.com/folke/lazy.nvim.git",
--     "--branch=stable", -- latest stable release
--     lazypath,
--   })
-- end
-- vim.opt.rtp:prepend(lazypath)

-- 然后，调用 require('lazy').setup() 并传入一个包含插件配置的表格
-- require('lazy').setup({
  -- 在这里列出您的插件

  -- 示例 1: 只指定插件的 GitHub 仓库名 (owner/repo)
  -- 'nvim-treesitter/nvim-treesitter',

  -- 示例 2: 指定完整的 URL (如果需要)
  -- 'https://github.com/h-hg/fcitx.nvim.git', -- 您之前提到的插件

-- })
-- 您也可以将插件配置放在单独的文件中，然后在这里 require 它们
-- require('plugins') -- 假设 plugins.lua 文件中返回一个插件列表
