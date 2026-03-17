---
created: 2026-03-16_22:00
updated: 2026-03-16_22:00
tags:
  - cheatsheet
  - vim
  - obsidian
---

# Obsidian Vim — Doom Emacs Cheatsheet

Test exportu z *Doom emacs* do **Markdownu**.

> Konfigurace v `.obsidian.vimrc`. Leader key = `Space`.
> Notace: `SPC` = mezerník, `C-x` = Ctrl+x.

---

## Insert mode

| Zkratka | Akce                          |
| ------- | ----------------------------- |
| `jk`    | Opustit insert mode (= `Esc`) |

---

## Navigace

| Zkratka     | Akce                                     |
| ----------- | ---------------------------------------- |
| `C-o`       | Zpět (navigate back)                     |
| `gs` / `gd` | Otevřít odkaz pod kurzorem (follow link) |

---

## Folding (skládání sekcí)

| Zkratka | Akce |
|---|---|
| `Tab` | Toggle fold (rekurzivně) |
| `SPC zm` | Sbalit vše |
| `SPC zr` | Rozbalit vše |

---


## Pohyb řádků

| Zkratka | Akce |
|---|---|
| `Alt+j` | Přesunout řádek dolů |
| `Alt+k` | Přesunout řádek nahoru |

---

## SPC f — Files

| Zkratka | Akce |
|---|---|
| `SPC ff` / `SPC .` | Quick Switcher (hledej soubor) |
| `SPC fn` | Nový soubor |

---

## SPC b — Buffers / Tabs

| Zkratka | Akce |
|---|---|
| `SPC bb` | Přepnout buffer (Quick Switcher) |
| `SPC bd` / `SPC bk` | Zavřít aktuální tab |

---

## SPC p — Projects

| Zkratka | Akce |
|---|---|
| `SPC pp` | Přepnout vault |

---

## SPC s / SPC / — Search

| Zkratka | Akce |
|---|---|
| `SPC /` / `SPC ss` | Globální hledání ve vaultu |
| `SPC sb` | Hledání v aktuálním souboru |

---

## SPC o — Open panels

| Zkratka | Akce |
|---|---|
| `SPC oe` | File Explorer |
| `SPC ob` | Backlinks |
| `SPC oo` | Outline (osnova) |
| `SPC og` | Graph view |

---

## SPC w — Window / Splits

| Zkratka | Akce |
|---|---|
| `SPC wv` | Rozdělit vertikálně |
| `SPC ws` | Rozdělit horizontálně |
| `SPC wd` / `SPC wc` | Zavřít panel |
| `SPC wn` | Další tab |
| `SPC wp` | Předchozí tab |

---

## SPC t — Toggle

| Zkratka | Akce |
|---|---|
| `SPC tv` | Přepnout preview / editing mode |
| `SPC ts` | Přepnout kontrolu pravopisu |

---

## SPC H — Headings

> Vyžaduje plugin **Heading Shifter**

| Zkratka | Akce |
|---|---|
| `SPC H+` | Zvýšit úroveň nadpisu (H1 → H2) |
| `SPC H-` | Snížit úroveň nadpisu (H2 → H1) |

---

## SPC : — Command palette

| Zkratka | Akce |
|---|---|
| `SPC :` | Otevřít Command Palette (jako `M-x` v Doom) |
