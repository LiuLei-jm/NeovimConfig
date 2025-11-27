local map = vim.keymap.set
vim.g.mapleader = " " -- 空格键作为Leader键

-- 延迟加载 + 缓存 vscode 模块，防止在关闭文件时被 GC 释放
local function VS()
  if not _G.vscode then
    _G.vscode = require("vscode")
  end
  return _G.vscode
end

map({ "i" }, "jj", "<esc>", { desc = "Escape", silent = true })
-------------------------------------------------------------------
-- 文件操作
-------------------------------------------------------------------
map("n", "<leader>w", function()
  VS().action("workbench.action.files.save")
end, { silent = true, desc = "保存当前文件" })

map("n", "<leader>q", function()
  -- 先聚焦编辑区再关闭标签页，防止焦点在侧边栏时报错
  VS().call("workbench.action.focusActiveEditorGroup")
  VS().call("workbench.action.closeActiveEditor")
end, { silent = true, desc = "关闭当前编辑器" })

-------------------------------------------------------------------
-- 资源管理器与编辑器切换
-------------------------------------------------------------------
map("n", "<leader>e", function()
  -- 使用 VSCodeNotify 强制在主线程执行命令，绕过无编辑器上下文的限制
  vim.fn.VSCodeNotify("workbench.view.explorer")

  -- 延迟调用以确保面板加载完成
  vim.defer_fn(function()
    -- 尝试聚焦资源管理器文件树
    vim.fn.VSCodeNotify("workbench.files.action.focusFilesExplorer")
  end, 200)
end, { silent = true, desc = "在编辑区与资源管理器之间切换" })
-------------------------------------------------------------------
-- 文件切换（<leader>h / <leader>l）
-------------------------------------------------------------------
map("n", "<leader>h", function()
  VS().action("workbench.action.previousEditor")
end, { silent = true, desc = "切换到上一个文件" })

map("n", "<leader>l", function()
  VS().action("workbench.action.nextEditor")
end, { silent = true, desc = "切换到下一个文件" })

-------------------------------------------------------------------
-- 多光标（添加下一个匹配项）
-------------------------------------------------------------------
map({ "n", "x", "i" }, "<leader>d", function()
  local vs = VS()
  vs.with_insert(function()
    vs.action("editor.action.addSelectionToNextFindMatch")
  end)
end, { silent = true, desc = "多光标添加下一个匹配项" })

-------------------------------------------------------------------
-- 折叠控制
-------------------------------------------------------------------
map("n", "zm", function()
  VS().action("editor.foldAll")
end, { silent = true })
map("n", "zr", function()
  VS().action("editor.unfoldAll")
end, { silent = true })
map("n", "zo", function()
  VS().action("editor.unfold")
end, { silent = true })
map("n", "zc", function()
  VS().action("editor.fold")
end, { silent = true })

-------------------------------------------------------------------
-- 全局搜索
-------------------------------------------------------------------
-- 跨文件搜索映射
map("n", "?", function()
  vim.fn.VSCodeNotify("workbench.action.findInFiles", {
    query = vim.fn.expand("<cword>"),
  })
end, { silent = true, desc = "获取当前光标下的单词" })

map("v", "?", function()
  vim.cmd("normal! y") -- 复制选中内容
  vim.fn.VSCodeNotify("workbench.action.findInFiles", {
    query = vim.fn.getreg('"'),
  })
end, { silent = true, desc = "获取无名寄存器内容" })
