# Neovim

[LazyVim](https://www.lazyvim.org/) をベースにした Neovim 設定。

## 設定ファイルの場所

| OS | パス |
|---|---|
| macOS / Linux | `~/.config/nvim/` |

## セットアップ

```bash
# macOS: 本体と LazyVim が使うツール
brew install neovim ripgrep fd lazygit tree-sitter-cli

# macOS / Linux
ln -s ~/dotfiles/nvim ~/.config/nvim
```

> `~/.config/nvim` が既にある場合は、先に退避しておく。

Neovim を起動すると LazyVim が自動でプラグインをインストールする。

## プラグインの更新

`:Lazy sync` で更新し、変更された `lazy-lock.json` をコミットする。`:Lazy restore` で `lazy-lock.json` のバージョンに戻せる。

## ファイル構成

```
nvim/
├── init.lua                  # エントリポイント
├── lazyvim.json              # LazyVim の有効化 extras
├── lazy-lock.json            # プラグインのバージョン固定
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # lazy.nvim の初期化
│   │   ├── options.lua       # vim オプション
│   │   ├── keymaps.lua       # キーマップ
│   │   └── autocmds.lua      # 自動コマンド
│   └── plugins/
│       ├── colorscheme.lua   # カラースキーム設定
│       ├── neo-tree.lua      # ファイルツリー設定
│       └── snacks.lua        # snacks.nvim 設定
└── stylua.toml               # Lua フォーマッタ設定
```

## カスタマイズ内容

### クリップボード (lua/config/options.lua)

ヤンク・ペーストは常にシステムクリップボードを使う (`clipboard = "unnamedplus"`)。

| 環境 | 方式 |
|---|---|
| ローカル | Neovim が自動検出するツール (macOS は `pbcopy` / `pbpaste`) |
| SSH 接続時 | OSC 52 で手元の端末のクリップボードと連携 |

### カラースキーム (lua/plugins/colorscheme.lua)

[tokyonight.nvim](https://github.com/folke/tokyonight.nvim) の `storm` スタイルを使用。

### ファイルツリー (lua/plugins/neo-tree.lua)

Neo-tree でドットファイル・gitignore 対象ファイルを含むすべてのファイルを表示する。

### ピッカー (lua/plugins/snacks.lua)

snacks.nvim の explorer ピッカーで隠しファイルを常に表示する。

### オプション (lua/config/options.lua)

`conceallevel = 0` に設定し、Markdown などで記号が隠れないようにしている。
