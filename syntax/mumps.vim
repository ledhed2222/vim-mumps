if exists('b:current_syntax')
  finish
endif

syntax case ignore

syntax match  mumpsComment    ";.*$"
syntax region mumpsString     start=/"/ skip=/""/ end=/"/
syntax match  mumpsNumber     "\<\d\+\(\.\d\+\)\?\>"
syntax match  mumpsLabel      "^%\?\a\w*\>"
syntax match  mumpsGlobal     "\^%\?\a\w*"
syntax match  mumpsSpecialVar "\$\a\+\>"
syntax match  mumpsZCommand   "\<z\a*\>"
syntax match  mumpsOperator   "[+\-*/\\#'_?<>=\[\]!&]"

" Intrinsic functions take parentheses; without them the same name is a special
" variable ($D is $DATA( or $DEVICE, $T is $TEXT( or $TEST). Defined after
" mumpsSpecialVar so these win where both match.
syntax match  mumpsIntrinsic  "\$\%(a\|ascii\|c\|char\|d\|data\|e\|extract\|f\|find\|fn\|fnumber\|g\|get\|j\|justify\|l\|length\|na\|name\|n\|next\|o\|order\|p\|piece\|ql\|qlength\|qs\|qsubscript\|q\|query\|r\|random\|re\|reverse\|s\|select\|st\|stack\|t\|text\|tr\|translate\|v\|view\|z\a*\)\ze("
" $$label^routine calls user code, so it reads like a label.
syntax match  mumpsExtrinsic  "\$\$%\?\w\+\%(\^%\?\w\+\)\?"

syntax keyword mumpsCommand
  \ break b close c do d else e for f goto g halt h hang
  \ if i job j kill k lock l merge m new n open o quit q read r
  \ set s tcommit trollback tstart ts use u view v write w xecute x

highlight default link mumpsComment    Comment
highlight default link mumpsString     String
highlight default link mumpsNumber     Number
highlight default link mumpsLabel      Function
highlight default link mumpsGlobal     PreProc
highlight default link mumpsSpecialVar Identifier
highlight default link mumpsZCommand   Statement
highlight default link mumpsOperator   Operator
highlight default link mumpsCommand    Statement
highlight default link mumpsIntrinsic  Special
highlight default link mumpsExtrinsic  Function

let b:current_syntax = 'mumps'
