# Neovim and Neovide

Both editors share this configuration. Start `nvim` or `neovide` from the
directory you want to search. File search and project search include hidden
files but respect ignore files and exclude Git metadata.

| Key | Action |
| --- | --- |
| Ctrl-f / Space f | Find files |
| Ctrl-/ / Space / | Search project contents |
| Space b | Find open buffers |
| Space d | Find diagnostics |
| Space ? | Search Neovim help |
| Space w / Space q | Save / quit |
| gd / gr / K | Definition / references / documentation |
| Space r / Space a | Rename symbol / code action |
| [d / ]d / Space e | Previous / next / current diagnostic |
| Space F | Format manually |

Space is the leader key; pause after pressing it to see available shortcuts.
In terminals that cannot send Ctrl-/, use Space / in normal mode. Neovim
retains its normal, insert and visual modes; this is not a Helix keymap.

Nix, Lua, Python, Rust, C/C++, Go, shell, TOML, JavaScript/TypeScript, CSS,
HTML, JSON, YAML and Markdown have formatters configured to run on save.
For other filetypes, formatting falls back to an attached language server if
it supports formatting. Language servers and formatters are installed by Nix;
project-specific tooling and configuration may still be needed.
