if exists('current_compiler')
  finish
endif
let current_compiler = 'nob'

let s:cpo_save = &cpo
set cpo&vim

if filereadable('nob')
  CompilerSet makeprg=./nob
else
  CompilerSet makeprg=make
endif

let &cpo = s:cpo_save
unlet s:cpo_save

" vim: et sts=2 sw=2 ts=8
