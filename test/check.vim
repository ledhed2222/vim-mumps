" Opened on test/sample.m by test/run.sh; exits non-zero on any mismatch.
let s:errs = []

function! s:Eq(what, got, want) abort
  if a:got !=# a:want
    call add(s:errs, a:what . ': got ' . string(a:got) . ', want ' . string(a:want))
  endif
endfunction

call s:Eq('filetype', &filetype, 'mumps')
call s:Eq('commentstring', &commentstring, '; %s')

for [s:pat, s:group] in [
      \ ['^main', 'mumpsLabel'],
      \ [';', 'mumpsComment'],
      \ ['\<set\>', 'mumpsCommand'],
      \ ['\^G', 'mumpsGlobal'],
      \ ['"a"', 'mumpsString'],
      \ ['\<write\>', 'mumpsCommand'],
      \ ['\$HOROLOG', 'mumpsSpecialVar'],
      \ ['1\.5', 'mumpsNumber'],
      \ ['\$piece', 'mumpsIntrinsic'],
      \ ['\$P(', 'mumpsIntrinsic'],
      \ ['\$data', 'mumpsIntrinsic'],
      \ ['\$\$parse', 'mumpsExtrinsic'],
      \ ['\$zdate', 'mumpsIntrinsic'],
      \ ['\<quit\>', 'mumpsCommand'],
      \ ['\<SeT\>', 'mumpsCommand'],
      \ ['\$PiEcE', 'mumpsIntrinsic'],
      \ ['\<WRITE\>', 'mumpsCommand'],
      \ ['\$HoRoLoG', 'mumpsSpecialVar'],
      \ ['\$\$myfunc', 'mumpsExtrinsic'],
      \ ['\$\$other\^ROU', 'mumpsExtrinsic'],
      \ ]
  call cursor(1, 1)
  let s:pos = searchpos(s:pat, 'cW')
  call s:Eq('syntax at ' . s:pat, synIDattr(synID(s:pos[0], s:pos[1], 1), 'name'), s:group)
endfor

" User calls, labels and built-ins must each get their own color.
for [s:a, s:b] in [['mumpsExtrinsic', 'mumpsLabel'], ['mumpsExtrinsic', 'mumpsIntrinsic'], ['mumpsIntrinsic', 'mumpsCommand']]
  let s:ta = synIDattr(synIDtrans(hlID(s:a)), 'name')
  if s:ta ==# synIDattr(synIDtrans(hlID(s:b)), 'name')
    call add(s:errs, s:a . ' and ' . s:b . ' both resolve to ' . s:ta)
  endif
endfor

if empty(s:errs)
  call writefile(['ok'], '/dev/stdout')
  qall!
endif
call writefile(s:errs, '/dev/stderr')
cquit!
