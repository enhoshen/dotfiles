" Vim compiler file
" Compiler: Compile with verilator

let current_compiler = "cmake"

if exists(":CompilerSet") != 2		" older Vim always used :setlocal
  command -nargs=* CompilerSet setlocal <args>
endif

" CompilerSet makeprg=cmake\ --build\ build/\ >/tmp/make.txt
let &l:makeprg = '{ cmake --build build/} 2>&1 \| tee /tmp/make.txt'

" Trace back error
CompilerSet errorformat&
CompilerSet errorformat+=
      \%f:%l:%c:\ %trror:\ %m,
      \%f:%l:%c:\ %tarning:\ %m,
      \%f:%l:%c:\ %tnote:\ %m,
      \%f:%l:%c:\ %m,
      \%f:%l:\ %trror:\ %m,
      \%f:%l:\ %tarning:\ %m,
      \%f:%l:\ %tnote:\ %m,
      \%f:%l:\ %m,
      \%D%*\\a[%*\\d]:\ Entering\ directory\ %*[`']%f',
      \%X%*\\a[%*\\d]:\ Leaving\ directory\ %*[`']%f',
      \%D%*\\a:\ Entering\ directory\ %*[`']%f',
      \%X%*\\a:\ Leaving\ directory\ %*[`']%f',
      \%-G%.%#
