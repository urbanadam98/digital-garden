---
updated: 2026-03-12_15:47
tags:
  - emacs
  - learning
  - cheatsheet
Status: seedling
created: 2026-03-10_23:05
---

# Emacs — základní příkazy pro začátečníky

## Notace klávesových zkratek

| Zkratka | Význam |
|---|---|
| `C-x` | Ctrl + x |
| `M-x` | Alt + x (nebo Esc, pak x) |
| `C-x C-s` | Ctrl+x, pak Ctrl+s |
| `RET` | Enter |
| `SPC` | Mezerník |

---

## Spuštění a ukončení

| Zkratka | Akce |
|---|---|
| `C-x C-c` | Ukončit Emacs |
| `C-g` | Zrušit právě prováděný příkaz (escape!) |
| `C-z` | Pozastavit Emacs (návrat do terminálu) |

> **Tip:** `C-g` je tvůj nejlepší přítel — pokud se ztratíš, mačkej ho.

---

## Soubory a buffery

| Zkratka   | Akce                                 |
| --------- | ------------------------------------ |
| `C-x C-f` | Otevřít soubor (find file)           |
| `C-x C-s` | Uložit soubor                        |
| `C-x C-w` | Uložit jako (write file)             |
| `C-x C-v` | Otevřít jiný soubor místo aktuálního |
| `C-x k`   | Zavřít buffer                        |
| `C-x b`   | Přepnout na jiný buffer              |
| `C-x C-b` | Seznam všech otevřených bufferů      |

---

## Pohyb v textu

| Zkratka | Akce |
|---|---|
| `C-f` / `C-b` | Dopředu / dozadu o znak |
| `M-f` / `M-b` | Dopředu / dozadu o slovo |
| `C-n` / `C-p` | Další / předchozí řádek |
| `C-a` / `C-e` | Začátek / konec řádku |
| `M-<` / `M->` | Začátek / konec dokumentu |
| `C-v` / `M-v` | Stránka dolů / nahoru |
| `C-l` | Vycentrovat zobrazení na kurzor |
| `M-g g` | Přejít na řádek číslo N |

---

## Editace textu

| Zkratka | Akce |
|---|---|
| `C-d` | Smazat znak vpravo od kurzoru |
| `DEL` | Smazat znak vlevo (Backspace) |
| `M-d` | Smazat slovo dopředu |
| `C-k` | Smazat zbytek řádku (kill line) |
| `C-y` | Vložit (yank = paste) |
| `M-y` | Procházet historii schránky po `C-y` |
| `C-/` nebo `C-_` | Zpět (undo) |
| `C-x u` | Zpět (alternativa) |

---

## Výběr, kopírování, vyjmutí

| Zkratka | Akce |
|---|---|
| `C-SPC` | Začít výběr (set mark) |
| `C-w` | Vyjmout výběr (cut) |
| `M-w` | Kopírovat výběr |
| `C-y` | Vložit |
| `C-x h` | Vybrat celý buffer |

---

## Hledání a nahrazování

| Zkratka | Akce |
|---|---|
| `C-s` | Hledat dopředu (incremental search) |
| `C-r` | Hledat dozadu |
| `M-%` | Nahradit (query replace) |
| `M-x replace-string` | Nahradit všechny výskyty |

> Při hledání (`C-s`): dalším `C-s` přejdeš na další výskyt, `RET` ukončí hledání, `C-g` hledání zruší.

---

## Okna (windows) a rámy (frames)

| Zkratka | Akce |
|---|---|
| `C-x 2` | Rozdělit okno horizontálně |
| `C-x 3` | Rozdělit okno vertikálně |
| `C-x 1` | Zavřít ostatní okna (nechat jen aktuální) |
| `C-x 0` | Zavřít aktuální okno |
| `C-x o` | Přepnout do jiného okna |
| `C-x 5 2` | Nový rám (frame = nové okno OS) |

---

## Nápověda

| Zkratka | Akce |
|---|---|
| `C-h ?` | Seznam všech nápověd |
| `C-h k` | Co dělá tato klávesa? |
| `C-h f` | Nápověda k funkci |
| `C-h v` | Nápověda k proměnné |
| `C-h t` | Interaktivní tutoriál přímo v Emacs |
| `C-h i` | Info manuál |

> **Doporučení:** Projdi si `C-h t` — je to nejlepší způsob, jak se naučit základy přímo v Emacsu.

---

## Příkazy přes M-x

Cokoli jde udělat klávesovou zkratkou, lze zavolat i přes `M-x název-funkce`. Příklady:

| Příkaz | Popis |
|---|---|
| `M-x find-file` | Otevřít soubor |
| `M-x save-buffer` | Uložit buffer |
| `M-x shell` | Otevřít shell v Emacsu |
| `M-x eshell` | Emacs shell (čistě v Elispu) |
| `M-x dired` | Správce souborů |
| `M-x magit` | Git rozhraní (pokud je nainstalován Magit) |
| `M-x package-install` | Instalace balíčků |

---

## Doporučená první nastavení (`~/.emacs` nebo `~/.emacs.d/init.el`)

```emacs-lisp
;; Zobrazit čísla řádků
(global-display-line-numbers-mode t)

;; Zakázat úvodní obrazovku
(setq inhibit-startup-message t)

;; Zvýraznění závorek
(show-paren-mode t)

;; Automatické doplňování závorek
(electric-pair-mode t)

;; Nepsat záložní soubory (~) do aktuálního adresáře
(setq backup-directory-alist '(("." . "~/.emacs.d/backups")))
```

---

## Doporučené zdroje pro učení

- **Vestavěný tutoriál:** `C-h t`
- **GNU Emacs Manual:** https://www.gnu.org/software/emacs/manual/
- **Mastering Emacs** (kniha): https://www.masteringemacs.org/
- **Practical Emacs Tutorial:** https://ergoemacs.org/emacs/emacs.html
- **Doom Emacs** nebo **Spacemacs** — předkonfigurované distribuce pro začátečníky

---

## Mentální model: jak Emacs funguje

- Emacs pracuje s **buffery** (obsah v paměti), ne přímo se soubory
- Každý buffer může být svázán se souborem, nebo ne (napr. `*scratch*`, `*Messages*`)
- **Kill ring** = schránka s historií — Emacs si pamatuje více věcí
- **Modes** = chování editoru se mění podle typu souboru (Python mode, Org mode…)
- **Major mode** = jeden na buffer (určuje hlavní chování)
- **Minor modes** = doplňkové funkce, jich může být víc najednou
