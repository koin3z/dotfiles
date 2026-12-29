-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.conceallevel = 0

-- ヤンク・ペーストは常にシステムクリップボードを使う
-- (LazyVim のデフォルトでは SSH 接続時に無効になるため明示する)
vim.opt.clipboard = "unnamedplus"

-- SSH 接続時のみ OSC 52 を使い、手元の端末のクリップボードと連携する
-- ローカルでは Neovim が自動検出するツール (macOS なら pbcopy / pbpaste) に任せる
if vim.env.SSH_CONNECTION or vim.env.SSH_TTY then
  local osc52 = require("vim.ui.clipboard.osc52")
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = osc52.copy("+"),
      ["*"] = osc52.copy("*"),
    },
    paste = {
      ["+"] = osc52.paste("+"),
      ["*"] = osc52.paste("*"),
    },
  }
end
