" Vim compiler file
" Compiler: Compile with verilator

let current_compiler = "cmake"

if exists(":CompilerSet") != 2		" older Vim always used :setlocal
  command -nargs=* CompilerSet setlocal <args>
endif

CompilerSet makeprg=cmake\ --build\ build/\ >/tmp/make.txt

" Trace back error
CompilerSet efm=%f\	(%l\\,%c)\ :\	ERROR\ (%n)\ %m
