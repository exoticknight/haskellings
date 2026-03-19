# Haskellings

Haskellings は Rustlings に着想を得た Haskell 学習プロジェクトです。小さな課題を修正しながら、基本構文・パターンマッチ・再帰・高階関数・代数的データ型を学べます。

言語版: [English](README.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

## 1. 含まれるもの

- 順番に並んだ練習問題（`exercises/`）
- `list/run/hint/verify/watch` を持つ CLI ツール（`haskellings`）
- CLI を呼び出す Windows 用スクリプト（`haskellings.ps1`）

## 2. 必要環境

以下をインストールしてください。

- GHC
- cabal-install

確認コマンド:

```bash
ghc --version
cabal --version
```

## 3. クイックスタート

プロジェクトルートで実行:

全プラットフォーム共通の主コマンド（推奨）:

```bash
cabal --verbose=0 run haskellings -- list
cabal --verbose=0 run haskellings -- watch
```

Windows（PowerShell）ラッパースクリプト:

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 watch
```

macOS / Linux（bash/zsh）ラッパースクリプト:

```bash
chmod +x ./haskellings.sh
./haskellings.sh list
./haskellings.sh watch
```

- `list`: すべての課題と状態（`pending/done`）を表示
- `watch`: 現在の未完了課題を監視し、保存時に自動再実行

## 4. コマンド

全プラットフォーム共通の CLI 呼び出し:

```bash
cabal --verbose=0 run haskellings -- <command>
```

Windows のラッパースクリプト:

```powershell
.\haskellings.ps1 <command>
```

macOS / Linux のラッパースクリプト:

```bash
./haskellings.sh <command>
```

利用可能なコマンド:

- `help`
- `list`
- `run <name>`
- `hint <name>`
- `verify`
- `watch`

例（Windows）:

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 hint variables1
.\haskellings.ps1 run variables1
.\haskellings.ps1 verify
```

例（macOS / Linux）:

```bash
./haskellings.sh list
./haskellings.sh hint variables1
./haskellings.sh run variables1
./haskellings.sh verify
```

## 5. 推奨フロー

1. `list` で `pending` の課題を確認する。
2. `exercises/...` の対象ファイルを編集する。
3. `I AM NOT DONE` マーカーを削除する。
4. `run <name>` または `watch` を実行する。
5. `verify` が通るまで繰り返す。

## 6. 構成

- `exercises/`: 課題ファイルと `manifest.tsv`
- `src/Haskellings/`: CLI ロジック
- `app/Main.hs`: エントリーポイント
- `test/`: テスト
- `haskellings.ps1`: Windows 用ラッパースクリプト
- `haskellings.sh`: macOS/Linux 用ラッパースクリプト

## 7. よくある質問

- **書き終えたのに `pending` のまま？**  
  ファイル内に `I AM NOT DONE` が残っていないか確認してください。

- **`run` / `verify` が失敗する？**  
  `ghc` と `cabal` が使えるか確認し、出力ログを確認してください。

- **PowerShell でスクリプト実行がブロックされる？**  
  `cabal --verbose=0 run haskellings -- ...` を直接使用してください。

## 8. 開発

テスト実行:

```bash
cabal test
```

## 9. 貢献

このプロジェクトはAI支援開発を採用しています。AIコーディングによるコントリビューションを歓迎します！最高スペックのモデルをご使用ください。
