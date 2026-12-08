" vint: -ProhibitAutocmdWithNoGroup
autocmd BufNewFile,BufRead,BufFilePost *.pandoc,*.pdk,*.pd,*.pdc set filetype=pandoc

" The options are checked when the autocommand runs, so that they can be set
" after this file is sourced.
function! s:SetPandocMarkdown() abort
    if get(g:, 'pandoc#filetypes#pandoc_markdown', 1) == 1
                \ && get(g:, 'filetype_md', 'pandoc') ==# 'pandoc'
        setlocal filetype=pandoc
    endif
endfunction

" Newer Vim reads g:filetype_md when a markdown file is read, see
" plugin/pandoc.vim, but not when a buffer is renamed.
if has('patch-9.1.0276')
    autocmd BufFilePost *.{md,markdown,mdown,mkd,mkdn} call s:SetPandocMarkdown()
else
    autocmd BufNewFile,BufRead,BufFilePost *.{md,markdown,mdown,mkd,mkdn}
                \ call s:SetPandocMarkdown()
endif

" vim: set fdm=marker et ts=4 sw=4 sts=4 :
