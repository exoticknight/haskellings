# Haskellings

Haskellings 是一个受 Rustlings 启发的 Haskell 练习项目。你可以通过修复小题目来学习 Haskell 核心特性：基础语法、模式匹配、递归、高阶函数和代数数据类型。

语言版本：[English](README.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

## 1. 项目内容

- 按顺序组织的练习题（`exercises/`）
- 命令行工具（`haskellings`），支持 `list/run/hint/verify/watch`
- Windows 入口脚本（`haskellings.ps1`），用于转发到 CLI

## 2. 环境要求

请确保已安装：

- GHC
- cabal-install

可先检查：

```bash
ghc --version
cabal --version
```

## 3. 快速开始

在项目根目录执行：

所有平台统一主命令（推荐）：

```bash
cabal --verbose=0 run haskellings -- list
cabal --verbose=0 run haskellings -- watch
```

Windows（PowerShell）包装脚本：

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 watch
```

macOS / Linux（bash/zsh）包装脚本：

```bash
chmod +x ./haskellings.sh
./haskellings.sh list
./haskellings.sh watch
```

- `list`：显示所有练习与状态（`pending/done`）
- `watch`：跟踪当前未完成练习，保存文件后自动重试

## 4. 命令说明

所有平台统一 CLI 调用：

```bash
cabal --verbose=0 run haskellings -- <command>
```

Windows 可使用包装脚本：

```powershell
.\haskellings.ps1 <command>
```

macOS / Linux 可使用包装脚本：

```bash
./haskellings.sh <command>
```

可用命令：

- `help`
- `list`
- `run <name>`
- `hint <name>`
- `verify`
- `watch`

示例（Windows）：

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 hint variables1
.\haskellings.ps1 run variables1
.\haskellings.ps1 verify
```

示例（macOS / Linux）：

```bash
./haskellings.sh list
./haskellings.sh hint variables1
./haskellings.sh run variables1
./haskellings.sh verify
```

## 5. 推荐练习流程

1. 执行 `list` 找到 `pending` 题目。
2. 编辑 `exercises/...` 下对应文件。
3. 删除 `I AM NOT DONE` 标记。
4. 执行 `run <name>` 或使用 `watch`。
5. 重复直到 `verify` 通过。

## 6. 项目结构

- `exercises/`：练习文件与 `manifest.tsv`
- `src/Haskellings/`：CLI 逻辑
- `app/Main.hs`：程序入口
- `test/`：测试
- `haskellings.ps1`：Windows 包装脚本
- `haskellings.sh`：macOS/Linux 包装脚本

## 7. 常见问题

- **代码写完仍是 `pending`？**  
  检查文件中是否仍保留 `I AM NOT DONE`。

- **`run` 或 `verify` 失败？**  
  先确认 `ghc` 与 `cabal` 可用，再查看终端报错。

- **PowerShell 无法执行脚本？**  
  直接使用 `cabal --verbose=0 run haskellings -- ...`。

## 8. 开发

运行测试：

```bash
cabal test
```

## 9. 贡献

本项目采用 AI coding 开发模式。欢迎使用 AI coding 进行贡献！请使用最高规格的模型进行贡献。
