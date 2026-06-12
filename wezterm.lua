-- =============================================================================
-- WezTerm 設定ファイル
-- 対象環境: Windows 11 + WSL2
-- 配置場所: %USERPROFILE%\.config\wezterm\wezterm.lua
-- =============================================================================

local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- =============================================================================
-- 基本
-- =============================================================================

-- 設定ファイルを保存すると自動でリロードされる（デフォルト true だが明示）
config.automatically_reload_config = true

-- =============================================================================
-- 外観
-- =============================================================================

-- カラーテーマ
-- config.color_scheme = "Zenburn"
config.color_scheme = 'Nord (Gogh)'

-- フォント
-- HackGen Console NF（Nerd Fonts 対応版）を優先。
-- Nerd Fonts 版はアイコン・記号が正しく表示されるため、starship / oh-my-posh
-- などのプロンプトカスタマイズを使う場合も安心。
-- ダウンロード: https://github.com/yuru7/HackGen/releases
config.font = wezterm.font_with_fallback({
  "HackGen Console NF",
--  "HackGen Console",
--  "HackGen",
})
config.font_size = 13.0

-- ウィンドウサイズ（初期値）
config.initial_cols = 120
config.initial_rows = 40

-- タブバー
-- use_fancy_tab_bar = false でシンプルなテキストタブバーになる
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.hide_tab_bar_if_only_one_tab = true

-- ウィンドウ装飾
-- "TITLE | RESIZE" でタイトルバーあり・リサイズ可能・余分な余白なし
config.window_decorations = "TITLE | RESIZE"

-- ウィンドウ余白（ピクセル）
config.window_padding = {
  left   = 8,
  right  = 8,
  top    = 6,
  bottom = 6,
}

-- 背景透過
-- 1.0 = 不透明（推奨）。透過したい場合は 0.92〜0.98 あたりで調整。
-- ※ Windows の場合、window_background_opacity < 1.0 のとき
--   win32_system_backdrop を併用すると Acrylic/Mica 効果が使える。
config.window_background_opacity = 0.92
-- config.win32_system_backdrop = "Acrylic"  -- 透過時に有効化する

-- =============================================================================
-- デフォルトシェル
-- =============================================================================

-- デフォルトは PowerShell 7（pwsh.exe）。
-- ※ PowerShell 7 未インストールの場合は "powershell.exe" に変更。
config.default_prog = { "pwsh.exe", "-NoLogo" }

-- 起動時からWSL2を開きたい場合は上記をコメントアウトし、下記を有効化。
-- ディストリビューション名は `wsl -l -v` で確認すること。
-- 例: Ubuntu, Ubuntu-22.04, Ubuntu-24.04 など
-- config.default_domain = "WSL:Ubuntu"

-- =============================================================================
-- 起動メニュー（Ctrl+Shift+O で開く）
-- =============================================================================

-- ※ WSL2 のディストリビューション名を自分の環境に合わせて変更すること。
--   確認コマンド: wsl -l -v
config.launch_menu = {
  {
    label = "PowerShell 7",
    args  = { "pwsh.exe", "-NoLogo" },
  },
  {
    label = 'Ubuntu-26.04 (WSL)',
    args = { "wsl.exe", "-d", "Ubuntu-26.04", "--cd", "~" },
  },
  {
    label = "Command Prompt",
    args  = { "cmd.exe" },
  },
  {
    label = "WSL2 (Ubuntu24.04)",
    args  = { "wsl.exe", "--distribution", "Ubuntu", "--cd", "~" },
  },
  {
    label = "WSL2 (Default)",
    args  = { "wsl.exe", "--cd", "~" },
  },
}

-- =============================================================================
-- キーバインド
-- =============================================================================

config.keys = {

  -- ---------------------------------------------------------------------------
  -- 全般
  -- ---------------------------------------------------------------------------

  -- コマンドパレット（WezTerm デフォルトと同じ。明示的に定義）
  {
    key    = "p",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ActivateCommandPalette,
  },

  -- 起動メニューを開く
  -- ※ Ctrl+Shift+L は Debug Overlay と衝突するため O を使用
  {
    key    = "o",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ShowLauncherArgs({
      flags = "LAUNCH_MENU_ITEMS",
    }),
  },

  -- 設定を手動リロード
  {
    key    = "r",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ReloadConfiguration,
  },

  -- ---------------------------------------------------------------------------
  -- 検索
  -- ---------------------------------------------------------------------------

  -- 検索バーを開く
  -- CurrentSelectionOrEmptyString: 選択中テキストがあればそれを初期値に、
  -- なければ空の状態で検索バーが開く（空文字指定より自然な挙動）
  {
    key    = "f",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.Search("CurrentSelectionOrEmptyString"),
  },

  -- ---------------------------------------------------------------------------
  -- タブ操作
  -- ---------------------------------------------------------------------------

  -- 新しいタブ
  {
    key    = "t",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.SpawnTab("CurrentPaneDomain"),
  },

  -- タブを閉じる（確認あり）
  {
    key    = "w",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.CloseCurrentTab({ confirm = true }),
  },

  -- 左右のタブ移動
  {
    key    = "LeftArrow",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ActivateTabRelative(-1),
  },
  {
    key    = "RightArrow",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ActivateTabRelative(1),
  },

  -- ---------------------------------------------------------------------------
  -- ペイン操作
  -- ---------------------------------------------------------------------------

  -- 左右に分割（SplitHorizontal）
  {
    key    = "d",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
  },

  -- 上下に分割（SplitVertical）
  {
    key    = "e",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
  },

  -- ペイン間移動（Alt+矢印）
  {
    key    = "LeftArrow",
    mods   = "ALT",
    action = wezterm.action.ActivatePaneDirection("Left"),
  },
  {
    key    = "RightArrow",
    mods   = "ALT",
    action = wezterm.action.ActivatePaneDirection("Right"),
  },
  {
    key    = "UpArrow",
    mods   = "ALT",
    action = wezterm.action.ActivatePaneDirection("Up"),
  },
  {
    key    = "DownArrow",
    mods   = "ALT",
    action = wezterm.action.ActivatePaneDirection("Down"),
  },

  -- ペインサイズ変更（Ctrl+Shift+Alt+矢印）
  {
    key    = "LeftArrow",
    mods   = "CTRL|SHIFT|ALT",
    action = wezterm.action.AdjustPaneSize({ "Left", 3 }),
  },
  {
    key    = "RightArrow",
    mods   = "CTRL|SHIFT|ALT",
    action = wezterm.action.AdjustPaneSize({ "Right", 3 }),
  },
  {
    key    = "UpArrow",
    mods   = "CTRL|SHIFT|ALT",
    action = wezterm.action.AdjustPaneSize({ "Up", 3 }),
  },
  {
    key    = "DownArrow",
    mods   = "CTRL|SHIFT|ALT",
    action = wezterm.action.AdjustPaneSize({ "Down", 3 }),
  },

  -- ペインを一時的に最大化（トグル）
  {
    key    = "z",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.TogglePaneZoomState,
  },

  -- Ctrl+Shift+G で「左:WSL / 右:PowerShell」レイアウトを作成
  {
    key  = "g",
    mods = "CTRL|SHIFT",
    action = wezterm.action_callback(function(window, pane)
      -- 現在のペイン（PowerShell）を右に残し、左にWSLを開く
      pane:split({
        direction = "Left",
        size      = 0.5,
        args      = { "wsl.exe", "-d", "Ubuntu-26.04", "--cd", "~" },
      })
    end),
  },

  -- ---------------------------------------------------------------------------
  -- 選択 / コピー支援
  -- ---------------------------------------------------------------------------

  -- Quick Select
  -- URL・ファイルパス・IPアドレスなどをキーボードで素早くコピーできる
  {
    key    = "Space",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.QuickSelect,
  },

  -- コピーモード（vim ライクなキーボード選択）
  {
    key    = "x",
    mods   = "CTRL|SHIFT",
    action = wezterm.action.ActivateCopyMode,
  },

  -- コピー / ペースト
  -- WezTerm のデフォルト（Ctrl+Shift+C / Ctrl+Shift+V）で動作するため
  -- ここでは明示しない。
}

-- =============================================================================
-- スクロール
-- =============================================================================

-- スクロールバッファ行数
config.scrollback_lines = 10000

-- スクロールバー表示
config.enable_scroll_bar = true

-- =============================================================================
-- 選択 / クリップボード
-- =============================================================================

-- ダブルクリック時の単語区切り文字
config.selection_word_boundary = " \t\n{}[]()\"'`,;:@│"

-- 選択しただけで自動コピーしたい場合は mouse_bindings を追加できるが、
-- クリップボードが意図せず上書きされるため、最初は未設定推奨。

-- =============================================================================
-- IME / 日本語対応（Windows では特に重要）
-- =============================================================================

-- IME変換中の文字列を WezTerm 側で描画する（Builtin がデフォルト）
config.ime_preedit_rendering = "Builtin"

-- Windows では IME はプラットフォーム依存だが明示しておく
config.use_ime = true

-- =============================================================================
-- パフォーマンス
-- =============================================================================

config.max_fps      = 60
config.animation_fps = 1  -- アニメーションを最小化して CPU 使用率を抑える

-- =============================================================================

return config
