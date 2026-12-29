# Ghostty

## 設定ファイルの場所

| OS | パス |
|---|---|
| macOS / Linux | `~/.config/ghostty/config.ghostty` |
| macOS (優先) | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |

> macOS では `Application Support` 側が優先される。初回起動時にひな形が自動生成されるため、`~/.config` 側で管理する場合は退避しておく。

## セットアップ

```bash
# macOS / Linux
mkdir -p ~/.config/ghostty
ln -sf ~/dotfiles/ghostty/config.ghostty ~/.config/ghostty/config.ghostty

# macOS のみ: 自動生成されたひな形を退避 (設定を書いている場合は先に内容を移す)
mv ~/Library/Application\ Support/com.mitchellh.ghostty/config.ghostty{,.bak}
```

起動中の Ghostty に反映するには `Cmd + Shift + ,` (Linux は `Ctrl + Shift + ,`) を押す。

## カスタマイズ内容

| 設定 | 値 | 説明 |
|---|---|---|
| `theme` | `TokyoNight Storm` | カラーテーマ (Neovim と統一) |
| `font-size` | `14` | フォントサイズ |
| `background-opacity` | `0.65` | ウィンドウ背景の不透明度 (65%) |
| `background-blur` | `0` | 背景ぼかしなし |
| `copy-on-select` | `clipboard` | マウスで選択した時点でシステムのクリップボードにコピー |
| `shell-integration-features` | `ssh-env,ssh-terminfo` | SSH 先に terminfo を自動導入し、失敗時は `xterm-256color` を使用 |
