---
created: 2026-03-15_22:12
updated: 2026-03-15_22:12
publish: true
---
# Základy R + tidyverse + ggplot2 — cheatsheet

> [!abstract] Obsah
> `vektory` · `datové typy` · `dplyr` · `tidyr` · `ggplot2` · `pipe`
> Rychlý přehled pro práci s daty v R a tidyverse.

---

## 1. Základy R — datové typy a struktury

**Přiřazení a základní typy:**

```r
x     <- 42           # číslo (numeric)
jmeno <- "Adam"       # text (character)
flag  <- TRUE         # logická hodnota (logical)
class(x)              # zjistit typ proměnné
```

**Vektory:**

```r
v <- c(1, 2, 3, 4, 5)   # číselný vektor
s <- c("a", "b", "c")   # textový vektor
v[2]                     # druhý prvek (indexuje se od 1!)
v[v > 3]                 # filtrování vektoru
length(v)                # délka vektoru
```

**Faktory (důležité pro sociální vědy):**

```r
f <- factor(c("muž","žena","muž","žena"))
levels(f)   # úrovně faktoru
table(f)    # četnosti
```

**Datové struktury — přehled:**

| Struktura | Popis |
|---|---|
| **vector** | `c(1,2,3)` — jeden typ, 1D |
| **matrix** | `matrix(1:9, nrow=3)` — 2D, jeden typ |
| **data.frame** | `data.frame(a=1:3, b=c('x','y','z'))` |
| **list** | `list(a=1, b='text', c=TRUE)` — různé typy |
| **tibble** | tidyverse verze data.frame (doporučeno) |

**Práce s data.frame:**

```r
df$sloupec        # přístup ke sloupci
df[1, ]           # první řádek
df[ ,2]           # druhý sloupec
nrow(df); ncol(df)  # počet řádků / sloupců
str(df)           # přehled struktury
summary(df)       # deskriptivní statistiky
head(df, 10)      # prvních 10 řádků
```

---

## 2. Načítání a ukládání dat

| Formát | Funkce |
|---|---|
| **CSV** | `read.csv("soubor.csv")` |
| **CSV (tidyverse)** | `readr::read_csv("soubor.csv")` |
| **Excel** | `readxl::read_excel("soubor.xlsx")` |
| **RDS (R nativní)** | `readRDS("data.rds")` |
| **Uložit CSV** | `write.csv(df, "vystup.csv", row.names=FALSE)` |
| **Uložit RDS** | `saveRDS(df, "data.rds")` |

> [!tip] read_csv() vs read.csv()
> `read_csv()` z balíčku `readr` je rychlejší než základní `read.csv()` a vrací tibble místo data.frame.

---

## 3. Pipe operátor `|>` (nebo `%>%`)

> [!info] Co dělá pipe
> Pipe předává výsledek levé strany jako **první argument** pravé funkce. Kód pak čteme zleva doprava místo zevnitř ven.

```r
# Bez pipe — čteme zevnitř ven:
summary(filter(select(df, vek, pohlavi), vek > 30))

# S pipe — čteme zleva doprava:
df |>
  select(vek, pohlavi) |>
  filter(vek > 30) |>
  summary()
```

> [!note] `|>` vs `%>%`
> `|>` je nativní R pipe (od R 4.1). `%>%` je z balíčku `magrittr` — fungují stejně pro většinu případů.

---

## 4. dplyr — manipulace s daty

**6 základních sloves:**

| Funkce | Co dělá |
|---|---|
| **`filter()`** | filtruje řádky podle podmínky |
| **`select()`** | vybírá sloupce |
| **`mutate()`** | vytváří nebo mění sloupce |
| **`arrange()`** | řadí řádky |
| **`summarise()`** | agreguje data |
| **`group_by()`** | seskupuje pro agregaci |

**Příklady:**

```r
# filter — jen řádky kde podmínka platí
df |> filter(vek > 25, pohlavi == "muž")

# select — vybrané sloupce (nebo s minus pro vynechání)
df |> select(id, jmeno, klub)
df |> select(-poznamky)

# mutate — nový sloupec
df |> mutate(vek_skupin = ifelse(vek < 30, "mladý", "starší"))

# arrange — seřadit (desc() pro sestupně)
df |> arrange(desc(vek))

# group_by + summarise — agregace
df |>
  group_by(klub) |>
  summarise(
    pocet     = n(),
    prumer_vek = mean(vek, na.rm = TRUE)
  )
```

**Joinování tabulek:**

| Funkce | Popis |
|---|---|
| **`left_join()`** | všechny řádky z levé, shody z pravé |
| **`inner_join()`** | jen řádky se shodou v obou |
| **`full_join()`** | všechny řádky z obou |
| **`anti_join()`** | řádky v levé bez shody v pravé |

```r
left_join(hrace, kluby, by = "klub_id")
```

**Užitečné pomocné funkce v `mutate` / `filter`:**

| Funkce | Popis |
|---|---|
| **`is.na(x)`** | TRUE kde chybí hodnota |
| **`!is.na(x)`** | TRUE kde hodnota existuje |
| **`n()`** | počet řádků (v summarise) |
| **`n_distinct(x)`** | počet unikátních hodnot |
| **`case_when()`** | víceúrovňový ifelse |
| **`str_detect(x, p)`** | hledá vzor v textu (stringr) |
| **`between(x, a, b)`** | TRUE pokud a ≤ x ≤ b |

---

## 5. tidyr — reshaping dat

**Wide ↔ Long formát:**

```r
# Wide → Long (pro ggplot2 obvykle potřebuješ long):
df_long <- df |>
  pivot_longer(cols = c(rok2020, rok2021, rok2022),
               names_to  = "rok",
               values_to = "hodnota")

# Long → Wide:
df_wide <- df_long |>
  pivot_wider(names_from  = "rok",
              values_from = "hodnota")
```

> [!tip] Kdy použít long formát
> ggplot2 i většina tidyverse funkcí pracuje nejlépe s **long** formátem — každý řádek je jedno pozorování.

**Chybějící hodnoty:**

| Funkce | Popis |
|---|---|
| **`drop_na()`** | odstraní řádky s NA |
| **`replace_na()`** | nahradí NA zvolenou hodnotou |
| **`fill()`** | doplní NA hodnotou výše/níže |
| **`complete()`** | doplní chybějící kombinace |

---

## 6. ggplot2 — vizualizace

> [!info] Základní logika (3 povinné části)
> 1. **Data** — `ggplot(data = df, ...)`
> 2. **Estetiky** — `aes(x = vek, y = plat)`
> 3. **Geometrie** — `+ geom_point()`
>
> Vrstvy se přidávají pomocí `+` (ne pipe!)

```r
ggplot(data = df,
       aes(x = vek, y = plat)) +
  geom_point()
```

**Nejpoužívanější geometrie:**

| Geometrie | Popis |
|---|---|
| **`geom_point()`** | bodový graf (scatter plot) |
| **`geom_line()`** | spojnicový graf |
| **`geom_bar()`** | sloupcový graf (počty) |
| **`geom_col()`** | sloupcový graf (hodnoty) |
| **`geom_histogram()`** | histogram |
| **`geom_boxplot()`** | krabicový graf |
| **`geom_density()`** | hustota rozdělení |
| **`geom_text()`** | textové popisky |
| **`geom_label()`** | popisky v rámečku |
| **`geom_smooth()`** | regresní křivka |

**Estetiky (`aes`) — co lze mapovat na data:**

| Estetika | Popis |
|---|---|
| **`x, y`** | souřadnice |
| **`color`** | barva okraje / bodu |
| **`fill`** | barva výplně |
| **`size`** | velikost |
| **`shape`** | tvar bodu |
| **`alpha`** | průhlednost (0–1) |
| **`linetype`** | typ čáry |
| **`label`** | textový popisek |
| **`group`** | seskupení bez vizuální změny |

> [!important] `aes()` uvnitř vs. vně
> - **Uvnitř `aes()`** → mapuje na sloupec dat: `aes(color = klub)`
> - **Vně `aes()`** → pevná hodnota pro vše: `color = "steelblue"`

**Faceting — malá násobení:**

```r
+ facet_wrap(~ pohlavi)          # jeden faktor
+ facet_grid(pohlavi ~ klub)     # dva faktory (řádky ~ sloupce)
```

**Osy, popisky, témata:**

```r
+ labs(title    = "Nadpis",
       subtitle = "Podtitulek",
       x        = "Osa X",
       y        = "Osa Y",
       caption  = "Zdroj: vlastní výzkum",
       color    = "Klub")

+ scale_x_continuous(limits = c(0, 100), breaks = seq(0, 100, 20))
+ scale_color_manual(values = c("FC Zbrojovka" = "#1D9E75"))
```

**Témata:**

| Téma | Popis |
|---|---|
| **`theme_minimal()`** | čisté, bez šedého pozadí |
| **`theme_classic()`** | klasické osové čáry |
| **`theme_bw()`** | černobílé, vhodné pro tisk |
| **`theme_void()`** | bez os — pro sítě |

```r
# Úpravy uvnitř theme():
+ theme(legend.position = "bottom",
        axis.text.x     = element_text(angle = 45, hjust = 1),
        plot.title      = element_text(size = 14, face = "bold"))
```

**Uložení grafu:**

```r
ggsave("graf.pdf", width = 18, height = 12, units = "cm")
ggsave("graf.png", dpi = 300)  # vysoké rozlišení pro publikaci
```

---

## 7. Kompletní příklad — od dat po graf

```r
library(tidyverse)

# 1. Načíst a prohlédnout
df <- read_csv("hrace.csv")
glimpse(df)

# 2. Vyčistit a připravit
df_clean <- df |>
  filter(!is.na(vek), klub != "neznámý") |>
  mutate(
    vek_skupina = case_when(
      vek < 25 ~ "junior",
      vek < 32 ~ "senior",
      TRUE     ~ "veteran"
    )
  )

# 3. Agregovat
prehled <- df_clean |>
  group_by(klub, vek_skupina) |>
  summarise(pocet = n(), .groups = "drop")

# 4. Vizualizovat
ggplot(prehled, aes(x = klub, y = pocet, fill = vek_skupina)) +
  geom_col(position = "dodge") +
  labs(title = "Hráči podle klubu a věkové skupiny",
       x = NULL, y = "Počet hráčů", fill = "Věková skupina") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# 5. Uložit
ggsave("hrace_kluby.pdf", width = 20, height = 12, units = "cm")
```

---

## 8. Balíčky — kdy použít co

| Balíček | Použij pro | Klíčové funkce |
|---|---|---|
| **dplyr** | manipulace s daty | `filter`, `mutate`, `group_by`, `summarise`, `join` |
| **tidyr** | reshaping, čištění | `pivot_longer`, `pivot_wider`, `drop_na` |
| **ggplot2** | vizualizace | `ggplot`, `geom_*`, `aes`, `theme`, `ggsave` |
| **readr** | načítání dat | `read_csv`, `write_csv` |
| **readxl** | Excel soubory | `read_excel` |
| **stringr** | práce s textem | `str_detect`, `str_replace`, `str_extract` |
| **forcats** | práce s faktory | `fct_relevel`, `fct_reorder`, `fct_lump` |
| **lubridate** | práce s daty/časy | `ymd`, `dmy`, `year`, `month`, `interval` |
| **purrr** | funkcionální iterace | `map`, `map_df`, `walk` |
| **janitor** | čištění dat | `clean_names`, `tabyl`, `remove_empty` |

> [!note] Navazující cheatsheet
> Pro analýzu sociálních sítí (SNA) viz [[R_SNA_cheatsheet]].
