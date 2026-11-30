# vim-mumps

[![CI](https://github.com/ledhed2222/vim-mumps/actions/workflows/ci.yaml/badge.svg)](https://github.com/ledhed2222/vim-mumps/actions/workflows/ci.yaml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

[MUMPS](https://en.wikipedia.org/wiki/MUMPS) (also known as M) support for
[Vim](https://www.vim.org) and [Neovim](https://neovim.io): filetype
detection, syntax highlighting and comments, for the language behind
[VistA](https://en.wikipedia.org/wiki/VistA), [YottaDB](https://yottadb.com)
and [GT.M](https://sourceforge.net/projects/fis-gtm/).

```mumps
bitcount(input,bits) ; count the set bits in input
 new counter set counter=0
 for  quit:'input  set:input#2 counter=counter+1 set input=input\2
 write $$format(counter),!,$piece(^LOG(1),"^",2),$HOROLOG
 quit counter
```

## Why use this

- **Vim and Neovim ship nothing for MUMPS.** Neither has a MUMPS syntax
  file, and there's no [tree-sitter](https://tree-sitter.github.io) parser for
  it, so without a plugin a routine is plain text.
- **It doesn't steal your MATLAB files.** `.m` is shared with MATLAB, Octave
  and Objective-C. A file becomes MUMPS only when it actually looks like
  MUMPS; everything else keeps the filetype Vim would have given it.
- **It knows the language's quirks.** `$D(` is the `$DATA` function while `$D`
  is the `$DEVICE` variable. `%`-named routines aren't mistaken for MATLAB
  comments. Commands and functions match in any case, `SET` or `s` or `SeT`,
  just as the standard allows.
- **One plugin for both editors.** Plain Vim script, no dependencies, no
  setup call.
- **Tested.** CI checks detection and highlighting in Vim and Neovim on every
  change.

## Features

- **Filetype detection** for `.m` routines, by content (see
  [`.m` files](#m-files)).
- **Syntax highlighting**, each in its own color:
  - commands, abbreviated or not: `set`/`s`, `quit`/`q`, `zhalt`
  - intrinsic functions: `$PIECE`/`$P`, `$ORDER`/`$O`, `$Z…`
  - calls to your own code: `$$format`, `$$parse^ROUTINE`
  - labels, globals (`^LOG`), special variables (`$HOROLOG`), strings,
    numbers, operators and `;` comments
- **Comments**: sets `commentstring` to `; %s`, so Neovim's built-in `gc`,
  [vim-commentary](https://github.com/tpope/vim-commentary) and
  [Comment.nvim](https://github.com/numToStr/Comment.nvim) toggle comments
  correctly.

## Installation

Use your favorite plugin manager.

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{ "ledhed2222/vim-mumps" }
```

Neovim's built-in `vim.pack` (0.12+):

```lua
vim.pack.add({ "https://github.com/ledhed2222/vim-mumps" })
```

[vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'ledhed2222/vim-mumps'
```

[Vundle](https://github.com/VundleVim/Vundle.vim):

```vim
Plugin 'ledhed2222/vim-mumps'
```

[Pathogen](https://github.com/tpope/vim-pathogen):

```sh
git clone https://github.com/ledhed2222/vim-mumps ~/.vim/bundle/vim-mumps
```

Vim's native packages (`:help packages`):

```sh
git clone https://github.com/ledhed2222/vim-mumps ~/.vim/pack/plugins/start/vim-mumps
```

For Neovim's native packages, clone into
`~/.local/share/nvim/site/pack/plugins/start/` instead.

## `.m` files

A `.m` file is detected as MUMPS when its lines have MUMPS's shape: each one
is a label in column 1, or indented code that starts with a command or a `;`
comment. Anything else is left to Vim's built-in detection, so MATLAB and
Objective-C files keep their own filetype.

To treat every `.m` file as MUMPS:

```vim
let g:filetype_m = 'mumps'
```

`g:filetype_m` is Vim's own setting. Any other value of it (`'matlab'`, say)
turns this plugin's detection off and lets Vim decide.

## Customizing colors

Every group links to a standard one, so it follows your color scheme. Relink
any of them in your config:

| Group             | Matches                                  | Default link |
| ----------------- | ---------------------------------------- | ------------ |
| `mumpsCommand`    | `set`, `s`, `quit`, `write`              | `Statement`  |
| `mumpsZCommand`   | `zhalt`, other `z…` commands             | `Statement`  |
| `mumpsIntrinsic`  | `$PIECE(`, `$P(`, `$Z…(`                 | `Special`    |
| `mumpsExtrinsic`  | `$$format`, `$$parse^ROUTINE`            | `Type`       |
| `mumpsLabel`      | labels in column 1                       | `Function`   |
| `mumpsGlobal`     | `^LOG`, `^%ZOSF`                         | `PreProc`    |
| `mumpsSpecialVar` | `$HOROLOG`, `$TEST`, `$ZCMDLINE`         | `Identifier` |
| `mumpsString`     | `"text"`                                 | `String`     |
| `mumpsNumber`     | `42`, `1.5`                              | `Number`     |
| `mumpsOperator`   | `+`, `_`, `'`, `#`, `?`                  | `Operator`   |
| `mumpsComment`    | `; comment`                              | `Comment`    |

```vim
highlight link mumpsExtrinsic Function
```

## Development

The tests run headless in both editors:

```sh
test/run.sh vim
test/run.sh nvim
```

## License

[MIT](LICENSE)
