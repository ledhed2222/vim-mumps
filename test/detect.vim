" Run by test/run.sh; exits non-zero on any mismatch.
let s:errs = []

function! s:Expect(file, want) abort
  execute 'silent edit' a:file
  if &filetype !=# a:want
    call add(s:errs, a:file . (exists('g:filetype_m') ? ' (g:filetype_m=' . g:filetype_m . ')' : '')
          \ . ': got ' . string(&filetype) . ', want ' . string(a:want))
  endif
  bwipeout!
endfunction

call s:Expect('test/detect/routine.m', 'mumps')
call s:Expect('test/detect/percent.m', 'mumps')
call s:Expect('test/detect/upper.m', 'mumps')
call s:Expect('test/detect/matlab.m', 'matlab')
call s:Expect('test/detect/objc.m', 'objc')
let g:filetype_m = 'mumps'
call s:Expect('test/detect/matlab.m', 'mumps')
let g:filetype_m = 'matlab'
call s:Expect('test/detect/routine.m', 'matlab')

if empty(s:errs)
  call writefile(['detect ok'], '/dev/stdout')
  qall!
endif
call writefile(s:errs, '/dev/stderr')
cquit!
