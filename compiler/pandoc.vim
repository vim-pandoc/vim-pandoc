if exists('current_compiler')
  finish
endif

let current_compiler = (exists('g:pandoc#compiler#command') ? g:pandoc#compiler#command : 'pandoc')
let compiler_args = (exists('g:pandoc#compiler#arguments') ? escape(' '.g:pandoc#compiler#arguments, '\ ') : '')

" Messages pandoc writes to stderr, in order:
"   bad.md:2:8: unterminated flow sequence
"   [WARNING] Duplicate link reference '[a]' at bad.md line 4 column 1
"   Error parsing YAML metadata at "bad.md" (line 1, column 1):
"   "bad.md", line 3: message                     (older pandoc)
" Inside :set, '"' must be escaped (it starts a comment) and a ',' that is
" part of a pattern must be written '\\,' (a bare ',' separates patterns).
CompilerSet errorformat=%f:%l:%c:\ %m
CompilerSet errorformat+=[%tARNING]\ %m\ at\ %f\ line\ %l\ column\ %c
CompilerSet errorformat+=%m\ at\ \"%f\"\ (line\ %l\\,\ column\ %c):
CompilerSet errorformat+=\"%f\"\\,\ line\ %l:\ %m
execute 'CompilerSet makeprg='.current_compiler.compiler_args
