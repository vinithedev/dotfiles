# VSCodeColumnSelect

VS Code style column selection for Sublime Text: put the cursor on one line, `Alt+Shift+Click` on another, and everything in between is selected as a column.

[Português](#português)

## Install

### Package Control

1. Open the Command Palette (`Ctrl+Shift+P`, or `Cmd+Shift+P` on Mac).
2. Run **Package Control: Add Repository** and paste `https://github.com/SEU_USUARIO/VSCodeColumnSelect`
3. Run **Package Control: Install Package** and choose **VSCodeColumnSelect**.

### Git

In Sublime Text, open **Preferences > Browse Packages...**, then run in that folder:

```
git clone https://github.com/SEU_USUARIO/VSCodeColumnSelect.git
```

## Usage

- Click in the same column on another line: one cursor per line.
- Click in a different column: selects the block.

## Changing the shortcut

Some Linux desktops capture `Alt` + click. To use another combination, create `Default.sublime-mousemap` in `Packages/User`:

```json
[
    {
        "button": "button1",
        "modifiers": ["ctrl", "shift"],
        "press_command": "column_click"
    }
]
```

## Known limitation

With word wrap on, the selection can be misaligned on wrapped lines.

---

## Português

Seleção em coluna no estilo do VS Code para o Sublime Text: posicione o cursor em uma linha, use `Alt+Shift+Click` em outra, e tudo entre elas é selecionado em coluna.

### Instalação pelo Package Control

1. Abra a Command Palette (`Ctrl+Shift+P`, ou `Cmd+Shift+P` no Mac).
2. Execute **Package Control: Add Repository** e cole `https://github.com/SEU_USUARIO/VSCodeColumnSelect`
3. Execute **Package Control: Install Package** e escolha **VSCodeColumnSelect**.

### Instalação pelo Git

No Sublime Text, abra **Preferences > Browse Packages...** e rode nessa pasta:

```
git clone https://github.com/SEU_USUARIO/VSCodeColumnSelect.git
```

### Limitação conhecida

Com o word wrap ligado, a seleção pode sair desalinhada em linhas quebradas.

## License

MIT
