# dotfiles

My personal Windows setup.

## Install

Double-click `install.bat`, or open PowerShell in the root folder of this repository and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

`-ExecutionPolicy Bypass` applies only to this run and does not change your system settings. Administrator rights are not needed.

The script:

1. Copies `.claude/CLAUDE.md` to `C:\Users\<USER>\.claude`. If a different version is already there, it is backed up first.
2. Runs `.windows/enable_classic_menu.bat`, which enables the classic context menu on Windows 11 and asks whether to restart Explorer.
3. Installs the `VSCodeColumnSelect` plugin for Sublime Text, which adds VS Code style column selection with `Alt+Shift+Click`.
4. Runs `.git-config/disable_safecrlf.bat`, which sets `core.safecrlf` to `false` in the global Git configuration. This hides the line ending warnings (`LF will be replaced by CRLF`). Git must be installed.
5. Installs every `.vsix` file in `.vscode-extensions` into VS Code. This step is skipped if VS Code is not installed. Included extensions:
   - **Clean Paste**: removes invisible zero-width characters from text pasted with `Ctrl+V`.

It is safe to run the script again, for example after updating the repository.

## Manual step: Claude instructions

`CLAUDE.md` only applies to Claude Code. To use the same rules in your other Claude conversations, add them to your account by hand, since the script cannot do it:

1. Open Claude and go to **Settings > Your Claude > Instructions**.
2. Paste the contents of [`.claude/CLAUDE.md`](.claude/CLAUDE.md) and save.

The instructions are stored in your Claude account, so you only need to repeat this when `CLAUDE.md` changes, not on every new computer.
