" Vim compiler file
" Compiler: Compile with verilator

let current_compiler = "cmake-under-build"

if exists(":CompilerSet") != 2		" older Vim always used :setlocal
  command -nargs=* CompilerSet setlocal <args>
endif

" CompilerSet makeprg=cmake\ --build\ build/\ >/tmp/make.txt\ &&\ ctest\ --test-dir\ build/\ --output-on-failure\ >>/tmp/make.txt
" NOTE: :make is equal to running
" :!{makeprg} [arguments] {shellpipe} {errorfile}
" so the | will be seen as vim seperator for command if not escaped
" it is stated in :help makeprg that '|' must be escaped twice, and we
" are using a giant quote clause, so we only need to escape once
let &l:makeprg = '{ cmake --build build/ && ctest --test-dir build/ --output-on-failure; } 2>&1 \| tee /tmp/make.txt'

" Trace back error
CompilerSet errorformat=
      \%E%f:%l:\ Failure,
      \%C%m,
      \%E%f(%l):\ error:\ in\ \"%o\":\ %m,
      \%f:%l:%c:\ %trror:\ %m,
      \%f:%l:%c:\ %tarning:\ %m,
      \%f:%l:\ %trror:\ %m,
      \%f:%l:\ %tarning:\ %m,
      \%f:%l:\ %m,
      \%-G%.%#
 
