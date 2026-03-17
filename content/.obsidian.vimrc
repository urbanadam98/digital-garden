" ============================================================
" Obsidian VimRC — Doom Emacs emulace
" ============================================================

" Leader Key = Mezerník
unmap <Space>

" ─── Insert mode escape (jk místo jj — méně falešných aktivací) ──────
imap jk <Esc>

" ─── Folding ──────────────────────────────────────────────────────────
" Emulate Original Folding command https://vimhelp.org/fold.txt.html#fold-commands
exmap unfoldall obcommand editor:unfold-all
exmap togglefold obcommand editor:toggle-fold
exmap foldall obcommand editor:fold-all
exmap foldless obcommand editor:fold-less
exmap foldmore obcommand editor:fold-more
nmap zo :togglefold
nmap zc :togglefold
nmap za :togglefold
nmap zm :foldmore
nmap zM :foldall
nmap zr :foldless
nmap zR :unfoldall

" ─── Pohyb řádků (Alt+j/k) ────────────────────────────────────────────
exmap moveUp obcommand editor:swap-line-up
exmap moveDown obcommand editor:swap-line-down
nmap <A-k> :moveUp
nmap <A-j> :moveDown

" ─── Navigace zpět/vpřed (C-o / C-i jako v Doom) ─────────────────────
exmap goBack obcommand app:go-back
exmap goForward obcommand app:go-forward
nmap <C-o> :goBack
" C-i koliduje s italics — goForward bez zkratky (použij SPC wp / SPC wn)

" ─── SPC f — Files ────────────────────────────────────────────────────
exmap quickSwitcher obcommand switcher:open
exmap newFile obcommand file-explorer:new-file
nmap <Space>ff :quickSwitcher
nmap <Space>.  :quickSwitcher
nmap <Space>fn :newFile

" ─── SPC b — Buffers ──────────────────────────────────────────────────
" SPC b b = switch buffer, SPC b d/k = close tab
exmap closeTab obcommand workspace:close
nmap <Space>bb :quickSwitcher
nmap <Space>bd :closeTab
nmap <Space>bk :closeTab

" ─── SPC p — Projects / Vault ─────────────────────────────────────────
exmap openVault obcommand app:open-vault
nmap <Space>pp :openVault

" ─── SPC s / SPC / — Search ───────────────────────────────────────────
exmap globalSearch obcommand global-search:open
exmap localSearch obcommand editor:open-search
nmap <Space>/  :globalSearch
nmap <Space>ss :globalSearch
nmap <Space>sb :localSearch

" ─── SPC o — Open panels ──────────────────────────────────────────────
exmap fileExplorer obcommand file-explorer:open
exmap backlinks obcommand backlink:open
exmap outline obcommand outline:open
exmap graph obcommand graph:open
nmap <Space>oe :fileExplorer
nmap <Space>ob :backlinks
nmap <Space>oo :outline
nmap <Space>og :graph

" ─── SPC : — Command palette (jako M-x v Doom) ────────────────────────
exmap commandPalette obcommand command-palette:open
nmap <Space>: :commandPalette

" ─── SPC w — Window / split management ───────────────────────────────
exmap splitVertical obcommand workspace:split-vertical
exmap splitHorizontal obcommand workspace:split-horizontal
exmap closeWindow obcommand workspace:close
exmap nextTab obcommand workspace:next-tab
exmap prevTab obcommand workspace:previous-tab
nmap <Space>wv :splitVertical
nmap <Space>ws :splitHorizontal
nmap <Space>wd :closeWindow
nmap <Space>wc :closeWindow
nmap <Space>wn :nextTab
nmap <Space>wp :prevTab

" ─── SPC t — Toggle ───────────────────────────────────────────────────
exmap togglePreview obcommand markdown:toggle-preview
exmap toggleSpellCheck obcommand editor:toggle-spellcheck
nmap <Space>tv :togglePreview
nmap <Space>ts :toggleSpellCheck

" ─── g — Go to / Follow link ──────────────────────────────────────────
exmap followLink obcommand editor:follow-link
nmap gs :followLink
nmap gd :followLink

" ─── SPC H — Headings (přesunuto z SPC h, aby nekolidovalo s help) ───
" (vyžaduje plugin Heading Shifter)
exmap headInc obcommand obsidian-heading-shifter:increase-heading-level
exmap headDec obcommand obsidian-heading-shifter:decrease-heading-level
nmap <Space>H+ :headInc
nmap <Space>H- :headDec
