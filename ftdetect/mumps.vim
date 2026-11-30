" `set`, not `setfiletype`: .m is also MATLAB and Objective-C, which the
" built-in detection would otherwise pick.
autocmd BufRead,BufNewFile *.m set filetype=mumps
