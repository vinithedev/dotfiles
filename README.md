# dotfiles

My personal Windows setup.

## Install

Open PowerShell in the root folder of this repository and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

`-ExecutionPolicy Bypass` applies only to this run and does not change your system settings. Administrator rights are not needed.

The script:

1. Copies `.claude/CLAUDE.md` to `C:\Users\<USER>\.claude`. If a different version is already there, it is backed up first.
2. Runs `.windows/enable_classic_menu.bat`, which enables the classic context menu on Windows 11 and asks whether to restart Explorer.
3. Installs the `VSCodeColumnSelect` plugin for Sublime Text, which adds VS Code style column selection with `Alt+Shift+Click`.

It is safe to run the script again, for example after updating the repository.
