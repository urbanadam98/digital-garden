---
created: 2026-03-13_22:43
updated: 2026-03-16_19:24
icsEventId:
  - google-adam98ur@gmail.com-0nchpp2042v4fo40jk06ai0v6s_20260316T170000Z
dateModified: 2026-03-16T19:24:42.808+01:00
Sibling:
  - "[[R_zaklady_tidyverse_ggplot2_cheatsheet]]"
publish: "true"
---
# R pro SNA — cheatsheet

> [!abstract] Obsah
> `igraph` · `statnet` · `ggraph` · `ERGM`
> Rychlý přehled pro analýzu sociálních sítí v R.

---

## 1. Instalace balíčků

```r
install.packages(c("igraph", "statnet", "ggraph", "tidygraph", "sna"))

library(igraph)
library(statnet)  # načte network, sna, ergm
```

---

## 2. Vytvoření síťového objektu

**Z edge listu (nejčastější):**

```r
edges <- data.frame(from = c("A","B","A"), to = c("B","C","C"))
g <- graph_from_data_frame(edges, directed = TRUE)
```

**Z matice sousednosti:**

```r
mat <- matrix(c(0,1,1,0,0,1,0,0,0), nrow=3)
g <- graph_from_adjacency_matrix(mat)
```

**Přidat atributy uzlů:**

```r
V(g)$role   <- c("funkcionář", "hráč", "agent")
V(g)$weight <- c(3, 1, 2)
```

**Přidat atributy hran:**

```r
E(g)$type   <- c("finanční", "osobní", "finanční")
E(g)$weight <- c(10, 5, 8)
```

---

## 3. Základní metriky sítě

| Metrika | Funkce |
|---|---|
| **Počet uzlů** | `vcount(g)` |
| **Počet hran** | `ecount(g)` |
| **Hustota sítě** | `edge_density(g)` |
| **Průměr sítě** | `diameter(g)` |
| **Průměrná vzdálenost** | `mean_distance(g)` |
| **Tranzitivita (clustering)** | `transitivity(g)` |
| **Reciprocita** | `reciprocity(g)` — jen pro directed |

---

## 4. Centralita uzlů

| Míra centrality | Funkce |
|---|---|
| **Degree centralita** | `degree(g, mode = 'all')` |
| **In-degree** | `degree(g, mode = 'in')` |
| **Out-degree** | `degree(g, mode = 'out')` |
| **Betweenness** | `betweenness(g, normalized = TRUE)` |
| **Closeness** | `closeness(g, normalized = TRUE)` |
| **Eigenvector** | `eigen_centrality(g)$vector` |
| **PageRank** | `page_rank(g)$vector` |

```r
# Přidat centralitu zpět do grafu:
V(g)$between <- betweenness(g, normalized = TRUE)
```

---

## 5. Detekce komunit

| Algoritmus | Funkce |
|---|---|
| **Louvain (doporučeno)** | `cluster_louvain(g)` |
| **Walktrap** | `cluster_walktrap(g)` |
| **Label propagation** | `cluster_label_prop(g)` |
| **Infomap** | `cluster_infomap(g)` |

```r
comm <- cluster_louvain(g)
V(g)$community <- membership(comm)
modularity(comm)  # kvalita rozdělení (0–1)
```

> [!tip] Výběr algoritmu
> Louvain je nejrychlejší pro velké sítě. Walktrap je robustnější pro menší, husté sítě.

---

## 6. Vizualizace (igraph)

```r
plot(g,
  vertex.color = V(g)$community,
  vertex.size  = degree(g) * 2,
  vertex.label = V(g)$name,
  edge.arrow.size = 0.3,
  layout = layout_with_fr(g))  # Fruchterman-Reingold
```

**Layouty:**

| Layout | Funkce |
|---|---|
| **Fruchterman-Reingold** | `layout_with_fr(g)` |
| **Kamada-Kawai** | `layout_with_kk(g)` |
| **Kruh** | `layout_in_circle(g)` |
| **Hierarchický (strom)** | `layout_as_tree(g)` |

---

## 7. Vizualizace (ggraph — publikační kvalita)

```r
library(ggraph); library(tidygraph)

tg <- as_tbl_graph(g)

ggraph(tg, layout = "fr") +
  geom_edge_link(aes(width = weight), alpha = 0.4) +
  geom_node_point(aes(size = centrality_degree(),
                      color = as.factor(community))) +
  geom_node_label(aes(label = name), repel = TRUE) +
  theme_graph()
```

> [!tip] ggraph vs. igraph
> `ggraph` používá syntaxi ggplot2 — snazší úpravy, lepší výsledky pro publikace. Pro rychlý průzkum stačí `plot()` z igraphu.

---

## 8. ERGM (statnet)

**Konverze igraph → network:**

```r
library(intergraph)
net <- asNetwork(g)
```

**Základní ERGM model:**

```r
model <- ergm(net ~ edges + mutual + nodecov("role"))
summary(model)
```

**Nejčastější termy:**

| Term | Popis |
|---|---|
| **edges** | základní hustota (intercept) |
| **mutual** | reciprocita (directed) |
| **triangle** | tranzitivita (pozor: pomalé) |
| **gwesp** | geometricky váž. triády (lepší) |
| **nodecov** | spojitý atribut uzlu |
| **nodefactor** | kategoriální atribut uzlu |
| **nodematch** | homofilie (stejný atribut) |

**Diagnostika a GOF:**

```r
mcmc.diagnostics(model)
gof_result <- gof(model)
plot(gof_result)
```

> [!warning] ERGM a výpočetní náročnost
> `triangle` term je velmi pomalý u větších sítí — preferuj `gwesp` jako jeho geometricky vážený ekvivalent.

---

## 9. Kompletní workflow — rychlý přehled

| Krok | Co dělám | Kód |
|:---:|---|---|
| **1** | Načíst data | `edges <- read.csv("hrany.csv")` |
| **2** | Vytvořit graf | `g <- graph_from_data_frame(edges)` |
| **3** | Zkontrolovat síť | `summary(g); is_connected(g)` |
| **4** | Spočítat metriky | `V(g)$between <- betweenness(g)` |
| **5** | Detekovat komunity | `V(g)$comm <- membership(cluster_louvain(g))` |
| **6** | Vizualizovat | `ggraph(as_tbl_graph(g)) + ...` |
| **7** | ERGM model | `ergm(asNetwork(g) ~ edges + ...)` |

> [!note] Verze
> Cheatsheet pro disertaci — sociologie FAČR
