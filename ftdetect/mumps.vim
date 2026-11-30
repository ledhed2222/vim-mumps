" .m is shared with MATLAB, Octave, Objective-C, Mathematica and Murphi, so a
" file is claimed only when its lines have MUMPS's shape: each one is either a
" label in column 1 or whitespace followed by a command or comment. This runs
" after the built-in detection and overrides it only on a match, which also
" catches %-named routines the built-in reads as MATLAB comments.
" `let g:filetype_m = 'mumps'` claims every .m file instead.

let s:label = '^%\?\w\+\%((\%(%\?\w\+\%(,%\?\w\+\)*\)\?)\)\?'
let s:command = '\c\%(b\|break\|c\|close\|d\|do\|e\|else\|f\|for\|g\|goto'
      \ . '\|h\|halt\|hang\|i\|if\|j\|job\|k\|kill\|l\|lock\|m\|merge\|n\|new'
      \ . '\|o\|open\|q\|quit\|r\|read\|s\|set\|tc\|tcommit\|tro\|trollback'
      \ . '\|ts\|tstart\|u\|use\|v\|view\|w\|write\|x\|xecute\|z\a*\)\%(:\|\s\|$\)'
let s:body = '\%(\s\+\%(\.\s*\)*\%(;.*\|' . s:command . '.*\)\)\=$'

function! s:IsMumps() abort
  let l:code = 0
  for l:line in getline(1, 50)
    if l:line =~# '^\s*$'
      continue
    elseif l:line =~# '^\s\+\%(\.\s*\)*' . s:command
      let l:code = 1
    elseif l:line !~# '^\s\+\%(\.\s*\)*;' && l:line !~# s:label . s:body
      return 0
    endif
  endfor
  return l:code
endfunction

function! s:Detect() abort
  if exists('g:filetype_m')
    if g:filetype_m ==# 'mumps'
      set filetype=mumps
    endif
  elseif s:IsMumps()
    set filetype=mumps
  endif
endfunction

autocmd BufRead,BufNewFile *.m call s:Detect()
