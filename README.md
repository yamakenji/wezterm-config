# WezTerm 初期設定ガイド（Windows 11）

## 設定ファイルの場所
WezTermの設定ファイルは以下のパスに配置します。

```
%USERPROFILE%\.config\wezterm\wezterm.lua
```

ディレクトリが存在しない場合は作成してください。

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\wezterm"
```

## セットアップ手順

```powershell
# ディレクトリ作成
New-Item -ItemType Directory -Force "$env:USERPROFILE\.config\wezterm"

# ダウンロードしたファイルを配置
Copy-Item wezterm.lua "$env:USERPROFILE\.config\wezterm\wezterm.lua"
```
