# ton

A lightweight, modal terminal text editor written in C99, based on [kilo](https://github.com/antirez/kilo).

## Features

- **Zero external dependencies** — built with the C standard library and POSIX terminal I/O (`termios`, `ioctl`).
- **Modal editing** — Normal, Insert, and Visual modes.
- **Visual selection & yank/paste** — select text in Visual mode, yank it, and paste it in Normal mode.
- **Incremental search** — live search with `Ctrl-F` and match navigation using arrow keys.
- **Unsaved-changes guard** — prompts before quitting with unsaved modifications.

## Building & Installing

Requires `gcc` (or any C99-compatible compiler) and `make` on a POSIX/Linux system.

```sh
# Build the binary
make

# Install to ~/.local/bin/ton (override with PREFIX=/your/path)
make install

# Uninstall
make uninstall

# Remove build artifacts
make clean
```

## Usage

```sh
# Open an existing file or create a new one
./ton <filename>

# Start with an empty buffer
./ton
```

## Keybindings

### Global

| Key | Action |
| --- | --- |
| `Ctrl-S` | Save file (prompts for a filename if unnamed) |
| `Ctrl-Q` | Quit (press multiple times if there are unsaved changes) |
| `Ctrl-F` | Find text (arrow keys navigate matches, `Enter` confirms, `Esc` cancels) |
| Arrow keys | Move cursor |
| `Page Up` / `Page Down` | Scroll up / down by one screen |
| `Home` / `End` | Move to start / end of line |

### Normal Mode (default)

| Key | Action |
| --- | --- |
| `i` | Enter **Insert** mode |
| `v` | Enter **Visual** mode |
| `x` | Delete character at cursor |
| `p` | Paste yanked text |

### Insert Mode

| Key | Action |
| --- | --- |
| `Esc` | Return to **Normal** mode |
| `Backspace` / `Ctrl-H` / `Del` | Delete character |
| `Enter` | Insert newline |
| `Tab` | Insert tab |

### Visual Mode

| Key | Action |
| --- | --- |
| `y` | Yank (copy) selection and return to **Normal** mode |
| `v` / `Esc` | Cancel selection and return to **Normal** mode |
