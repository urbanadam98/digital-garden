---
updated: 2026-03-12_15:47
tags:
  - emacs
  - org-mode
  - cheatsheet
  - productivity
Status: seedling
created: 2026-03-12_00:00
Parent: "[[Emacs — základní příkazy pro začátečníky]]"
---

# Org-mode — základy a klávesové zkratky

> Org-mode je textový formát i prostředí pro psaní poznámek, správu úkolů a projektů, přímo v Emacsu. Vše je v plain-text `.org` souborech.

---

## Spuštění a základní nastavení

```emacs-lisp
;; Org-mode se aktivuje automaticky pro .org soubory
;; Doporučená základní konfigurace v init.el:

(require 'org)

;; Složka s org soubory (uprav dle sebe)
(setq org-directory "~/SyncThing/org/")

;; Hlavní soubor pro zachycování poznámek
(setq org-default-notes-file "~/SyncThing/org/inbox.org")

;; Klávesová zkratka pro rychlé zachycení
(global-set-key (kbd "C-c c") 'org-capture)
(global-set-key (kbd "C-c a") 'org-agenda)
(global-set-key (kbd "C-c l") 'org-store-link)
```

---

## Struktura dokumentu — nadpisy (Headlines)

```org
* Nadpis 1. úrovně
** Nadpis 2. úrovně
*** Nadpis 3. úrovně
**** a tak dále...
```

### Klávesové zkratky pro nadpisy

| Zkratka               | Akce                                            |
| --------------------- | ----------------------------------------------- |
| `M-RET`               | Nový nadpis stejné úrovně                       |
| `M-S-RET`             | Nový nadpis se stavem TODO                      |
| `TAB`                 | Sbalit / rozbalit aktuální sekci                |
| `S-TAB`               | Sbalit / rozbalit celý dokument                 |
| `M-LEFT` / `M-RIGHT`  | Snížit / zvýšit úroveň nadpisu                  |
| `M-UP` / `M-DOWN`     | Přesunout celou sekci nahoru / dolů             |
| `C-c C-n` / `C-c C-p` | Přejít na další / předchozí nadpis              |
| `C-c C-f` / `C-c C-b` | Přejít na nadpis stejné úrovně (dopředu/dozadu) |
| `C-c C-u`             | Přejít na nadřazený nadpis                      |

---

## TODO — správa úkolů

### Stavy úkolů

```org
* TODO Napsat úvod článku
* DONE Přečíst kapitolu 3
* WAITING Schůzka s vedoucím
* CANCELLED Starý plán
```

Stavy si lze libovolně nastavit:

```emacs-lisp
(setq org-todo-keywords
      '((sequence "TODO" "IN-PROGRESS" "WAITING" "|" "DONE" "CANCELLED")))
```

### Klávesové zkratky pro TODO

| Zkratka | Akce |
|---|---|
| `C-c C-t` | Přepnout stav TODO (rotuje přes všechny stavy) |
| `S-RIGHT` / `S-LEFT` | Přepnout stav TODO (dopředu / dozadu) |
| `C-c C-d` | Nastavit deadline |
| `C-c C-s` | Nastavit scheduled (naplánované datum) |
| `C-c C-w` | Přesunout položku do jiného souboru/nadpisu (refile) |
| `C-c ,` | Nastavit prioritu (A / B / C) |
| `S-UP` / `S-DOWN` | Změnit prioritu |

### Priorita

```org
* [#A] Urgentní úkol
* [#B] Normální úkol
* [#C] Nízká priorita
```

---

## Datum a čas

```org
* TODO Odevzdat práci
  DEADLINE: <2026-03-20 Fri>
  SCHEDULED: <2026-03-15 Sun>
```

| Zkratka | Akce |
|---|---|
| `C-c C-d` | Vložit / upravit DEADLINE |
| `C-c C-s` | Vložit / upravit SCHEDULED |
| `C-c .` | Vložit aktivní časové razítko `<datum>` |
| `C-c !` | Vložit neaktivní časové razítko `[datum]` |
| `S-UP/DOWN` | Ve výběru data: změnit hodnotu |
| `S-LEFT/RIGHT` | Ve výběru data: přejít na jiné pole |

> **Aktivní razítko** (`< >`) se zobrazí v agendě. **Neaktivní** (`[ ]`) slouží jako záznamy, do agendy nevstupuje.

---

## Org Agenda — přehled úkolů a kalendář

Agenda sbírá úkoly a termíny ze všech tvých org souborů na jedno místo.

```emacs-lisp
;; Soubory, které agenda sleduje
(setq org-agenda-files '("~/SyncThing/org/inbox.org"
                          "~/SyncThing/org/projects.org"
                          "~/SyncThing/org/personal.org"))
```

### Spuštění agendy

| Zkratka | Akce |
|---|---|
| `C-c a` | Otevřít menu agendy |
| `C-c a a` | Týdenní agenda (7 dní) |
| `C-c a t` | Všechny TODO |
| `C-c a m` | Filtrovat podle tagů |
| `C-c a s` | Hledat v org souborech |

### Klávesy uvnitř agendy

| Zkratka | Akce |
|---|---|
| `t` | Přepnout stav TODO |
| `d` | Nastavit deadline |
| `s` | Nastavit scheduled |
| `r` | Obnovit (refresh) agendu |
| `q` | Zavřít agendu |
| `RET` | Otevřít danou položku |
| `f` / `b` | Dopředu / dozadu v čase |
| `.` | Přejít na dnešek |

---

## Org Capture — rychlé zachycení myšlenek

Capture umožňuje zapsat poznámku nebo úkol bez přerušení práce.

```emacs-lisp
;; Šablony pro capture
(setq org-capture-templates
      '(("t" "TODO" entry (file "~/SyncThing/org/inbox.org")
         "* TODO %?\n  SCHEDULED: %t\n")
        ("n" "Poznámka" entry (file "~/SyncThing/org/inbox.org")
         "* %?\n  :PROPERTIES:\n  :CREATED: %U\n  :END:\n")
        ("j" "Deník" entry (file+datetree "~/SyncThing/org/journal.org")
         "* %U\n%?\n")))
```

| Zkratka | Akce |
|---|---|
| `C-c c` | Otevřít capture menu |
| `C-c c t` | Zachytit TODO (dle šablony výše) |
| `C-c C-c` | Uložit a zavřít capture |
| `C-c C-k` | Zrušit capture |

---

## Tagy

```org
* Přečíst článek o SNA     :research:reading:
* Koupit groceries         :personal:
```

| Zkratka | Akce |
|---|---|
| `C-c C-c` | Přidat / upravit tagy (na nadpisu) |
| `C-c a m` | Filtrovat agendu podle tagu |

---

## Vlastnosti (Properties) a drawer

```org
* Projekt Doktorát
  :PROPERTIES:
  :CATEGORY: PhD
  :EFFORT:   2h
  :END:
```

| Zkratka | Akce |
|---|---|
| `C-c C-x p` | Nastavit vlastnost (property) |
| `C-c C-x e` | Nastavit odhadovaný čas (effort) |

---

## Checklisty (checklists)

```org
* TODO Připravit prezentaci
  - [ ] Osnova
  - [x] Úvod hotový
  - [ ] Závěr
```

| Zkratka   | Akce                                        |
| --------- | ------------------------------------------- |
| `C-c C-c` | Přepnout checkbox (zaškrtnout / odškrtnout) |
| `M-S-RET` | Nová položka checklistu                     |

---

## Refile — přesun položek

Refile = přesunout nadpis (a vše pod ním) na jiné místo v jakémkoli org souboru.

```emacs-lisp
;; Cíle pro refile (všechny agenda soubory, 3 úrovně hluboko)
(setq org-refile-targets '((org-agenda-files :maxlevel . 3)))
```

| Zkratka | Akce |
|---|---|
| `C-c C-w` | Refile aktuální položku |
| `C-u C-c C-w` | Přejít na cíl refilu |

---

## Org Babel — spouštění kódu v org souborech

Org může obsahovat bloky kódu, které lze přímo spouštět.

```org
#+BEGIN_SRC python
print("Hello from org-mode!")
#+END_SRC
```

| Zkratka | Akce |
|---|---|
| `C-c C-c` | Spustit kódový blok (na kurzoru) |
| `C-c '` | Otevřít blok v dedicated bufferu pro editaci |

---

## Exporty

Org dokumenty lze exportovat do mnoha formátů.

| Zkratka | Akce |
|---|---|
| `C-c C-e` | Otevřít export menu |
| `C-c C-e h h` | Export do HTML souboru |
| `C-c C-e l p` | Export do PDF přes LaTeX |
| `C-c C-e t t` | Export do plain textu |
| `C-c C-e m m` | Export do Markdown |

> Pro PDF export je třeba mít nainstalovaný LaTeX (např. `texlive`).

---

## Doporučená struktura souborů pro začátek

```
~/SyncThing/org/
├── inbox.org        ← sem jde vše (capture)
├── projects.org     ← aktivní projekty
├── personal.org     ← osobní věci
├── journal.org      ← deník (datetree)
└── reference.org    ← trvalé poznámky
```

Filozofie GTD v org-mode:
1. Vše zachytit do `inbox.org` přes capture (`C-c c`)
2. Pravidelně zpracovat inbox — refile do správných souborů (`C-c C-w`)
3. Plánovat přes agendu (`C-c a a`)

---

## Doporučené zdroje

- **Vestavěná nápověda:** `C-h i m org RET` (kompletní Org manuál)
- **Org-mode Getting Started:** https://orgmode.org/quickstart.html
- **Org-mode Reference Card:** https://orgmode.org/orgcard.pdf
- **System Crafters — Emacs From Scratch** (YouTube série)
- **Pracovní vzor — Doom Emacs:** má org-mode předkonfigurovaný s evil keybindings

---

## Rychlý přehled — nejdůležitější zkratky

| Zkratka | Akce |
|---|---|
| `C-c c` | Capture — rychle zachytit myšlenku / úkol |
| `C-c a a` | Agenda — přehled týdne |
| `C-c C-t` | Změnit stav TODO |
| `C-c C-d` | Nastavit deadline |
| `C-c C-s` | Naplánovat (scheduled) |
| `C-c C-w` | Refile — přesunout položku |
| `TAB` | Sbalit / rozbalit sekci |
| `M-RET` | Nový nadpis |
| `M-LEFT/RIGHT` | Změnit úroveň nadpisu |
