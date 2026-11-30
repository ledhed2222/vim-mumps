# vim-mumps

MUMPS (M) support for Vim and Neovim: filetype detection for `*.m`, syntax
highlighting (commands, intrinsic functions like `$PIECE`/`$P`, calls to your
own functions like `$$myfunc`, globals, special variables), and `;` comments for `gc` and friends.

## `.m` files

`.m` is shared with MATLAB, Octave, Objective-C and others, so a file is
detected as MUMPS only when its lines look like MUMPS: each is a label in
column 1 or indented code starting with a command. Anything else is left to
Vim's built-in detection, so MATLAB and Objective-C files keep their own
filetype.

To treat every `.m` file as MUMPS:

```vim
let g:filetype_m = 'mumps'
```

Any other value of `g:filetype_m` is Vim's own setting and turns this
detection off.

## Install

lazy.nvim:

```lua
{ "ledhed2222/vim-mumps" }
```

vim-plug:

```vim
Plug 'ledhed2222/vim-mumps'
```
