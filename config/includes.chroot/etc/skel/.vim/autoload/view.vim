" =====================================================================
"
" Let code looks better
"
" Author: OctHe
" Copyright (C)
"
" =====================================================================

function! view#IndentGuides(plugin_dir)
  if empty(globpath(a:plugin_dir, 'vim-indent-guides/plugin/indent_guides.vim'))
    return
  endif

  let g:indent_guides_enable_on_vim_startup = 1
  let g:indent_guides_guide_size = 1

endfunction

function! view#Rainbow(plugin_dir)

  if empty(globpath(a:plugin_dir, 'rainbow/plugin/rainbow_main.vim'))
    return
  endif

  " This variable must be defined to use rainbow.
  " Set to 0 to enable it later via :RainbowToggle
  let g:rainbow_active = 1

endfunction

function! view#Whichkey(plugin_dir)

  if empty(globpath(a:plugin_dir, 'vim-which-key/plugin/which_key.vim'))
    return
  endif

  let g:which_key_map = {}
  let g:which_key_map.c = {
        \ 'name': '+comment',
        \ }
  let g:which_key_map.d = {
        \ 'name': '+drawit',
        \ 'i': 'start',
        \ 's': 'stop',
        \ }
  let g:which_key_map.f = {
        \ 'name': '+find',
        \ 'b': 'buffer',
        \ 'c': 'color',
        \ 'f': 'file',
        \ 'g': 'Grepper',
        \ 'h': 'history',
        \ 'i': 'git files',
        \ 't': 'tags',
        \ 'w': 'windows',
        \ }
  let g:which_key_map.g = {
        \ 'name': '+git',
        \ 'b': 'blame',
        \ 'd': 'diff',
        \ 's': 'status',
        \ }
  let g:which_key_map.h = {
        \ 'name': '+help',
        \ 'm': 'mapping',
        \ }
  let g:which_key_map.i= {
        \ 'name': '+indent',
        \ }
  let g:which_key_map.p = {
        \ 'name': '+position',
        \ 'r': 'restore cursor position',
        \ 's': 'save cursor position',
        \ }
  let g:which_key_map.t = {
        \ 'name': '+terminal',
        \ 'N': 'new term',
        \ 'n': 'next term',
        \ 'k': 'kill term',
        \ 'p': 'previous term',
        \ 't': 'toggle term',
        \ }
  let g:which_key_map.w = {
        \ 'name': '+writing',
        \ 'g': 'goyo',
        \ 'l': 'limelight',
        \ 'p': 'Pencil',
        \ }
  call which_key#register('<Space>', "g:which_key_map")

  nnoremap <silent> <Leader> :<c-u>WhichKey '<Leader>'<CR>
  vnoremap <silent> <Leader> :<c-u>WhichKeyVisual '<Leader>'<CR>
  nnoremap <silent> <LocalLeader> :<c-u>WhichKey '<LocalLeader>'<CR>
  vnoremap <silent> <LocalLeader> :<c-u>WhichKeyVisual '<LocalLeader>'<CR>

endfunction

function! view#Lightline(plugin_dir)
  if empty(globpath(a:plugin_dir, 'lightline.vim/plugin/lightline.vim'))
    return
  endif

  " Show status line and tab line
  set laststatus=2
  set showtabline=2

  let g:lightline#bufferline#show_number  = 1
  let g:lightline#bufferline#shorten_path = 0
  let g:lightline#bufferline#unnamed      = '[No Name]'

  let g:lightline                  = {}
  let g:lightline.tabline          = {'left': [['buffers']], 'right': [['close']]}
  let g:lightline.component_expand = {'buffers': 'lightline#bufferline#buffers'}
  let g:lightline.component_type   = {'buffers': 'tabsel'}

endfunction

" vim: set sw=2 sts=2 et fdm=marker:
