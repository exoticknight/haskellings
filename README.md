# Haskellings

Haskellings is a Haskell practice project inspired by Rustlings. You learn core language features by fixing small exercises: basics, pattern matching, recursion, higher-order functions, and algebraic data types.

Language versions: [English](README.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

## 1. What You Get

- Ordered exercises under `exercises/`
- A CLI tool (`haskellings`) with `list/run/hint/verify/watch`
- A Windows entry script (`haskellings.ps1`) that forwards to the CLI

## 2. Requirements

Make sure you have:

- GHC
- cabal-install

Quick checks:

```bash
ghc --version
cabal --version
```

## 3. Quick Start

From the project root:

All platforms (recommended primary command):

```bash
cabal --verbose=0 run haskellings -- list
cabal --verbose=0 run haskellings -- watch
```

Windows wrapper (PowerShell):

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 watch
```

macOS / Linux wrapper (bash/zsh):

```bash
chmod +x ./haskellings.sh
./haskellings.sh list
./haskellings.sh watch
```

- `list`: shows all exercises and status (`pending/done`)
- `watch`: tracks the current pending exercise and reruns after file saves

## 4. Commands

Canonical command (all platforms):

```bash
cabal --verbose=0 run haskellings -- <command>
```

Windows wrapper:

```powershell
.\haskellings.ps1 <command>
```

macOS / Linux wrapper:

```bash
./haskellings.sh <command>
```

Available commands:

- `help`
- `list`
- `run <name>`
- `hint <name>`
- `verify`
- `watch`

Examples (Windows):

```powershell
.\haskellings.ps1 list
.\haskellings.ps1 hint variables1
.\haskellings.ps1 run variables1
.\haskellings.ps1 verify
```

Examples (macOS / Linux):

```bash
./haskellings.sh list
./haskellings.sh hint variables1
./haskellings.sh run variables1
./haskellings.sh verify
```

## 5. Recommended Exercise Flow

1. Run `list` and pick a `pending` exercise.
2. Edit the target file under `exercises/...`.
3. Remove the `I AM NOT DONE` marker.
4. Run `run <name>` or `watch`.
5. Repeat until `verify` passes.

## 6. Project Layout

- `exercises/`: exercise files and `manifest.tsv`
- `src/Haskellings/`: CLI logic
- `app/Main.hs`: app entry point
- `test/`: tests
- `haskellings.ps1`: Windows wrapper script
- `haskellings.sh`: macOS/Linux wrapper script

## 7. FAQ

- **Still `pending` after coding?**  
  Make sure `I AM NOT DONE` is removed from the file.

- **`run` or `verify` fails?**  
  Confirm `ghc` and `cabal` are available, then check command output.

- **PowerShell script execution blocked?**  
  Use `cabal --verbose=0 run haskellings -- ...` directly.

## 8. Development

Run tests:

```bash
cabal test
```

## 9. Contributing

This project embraces AI-assisted development. Contributions via AI coding are welcome! Please use the highest-specification models available when contributing.
