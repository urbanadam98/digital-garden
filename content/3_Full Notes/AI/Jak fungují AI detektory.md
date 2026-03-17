---
tags:
  - adult
  - AI
Parent: "[[AI jako další evoluční stupeň psaní]]"
Sibling:
  - "[[Falešná pozitivita AI detektorů]]"
  - "[[Falešná negativita AI detektorů]]"
created: 2025-08-01_11:36
updated: 2026-02-24_18:52
cssclasses:
  - research-note
---
> [!sibling]- Sibling concepts
> ```dataview
> List where Parent = this.Parent AND file.name != this.file.name
> ```
# [[@giray2024]] - Jak fungují AI detektory

## Direct citation:

> [!quote|#ffd400] Highlight
One key method is **statistical analysis**, which examines properties such as **sentence structure and word frequency,** as AI text often exhibits different patterns compared to human writing. Meanwhile, **perplexity measurement** evaluates how predictable the text is for an AI model.  
>
>Generally, AIgenerated content has lower perplexity, making it more predictable than the varied and complex nature of human writing

> [!quote|#ffd400] Highlight
Another approach is **machine learning**, where models are trained on datasets that include both human and AI text, enabling them to identify patterns that indicate the text’s origin. 
>
>Furthermore, some AI models incorporate subtle watermarks in their output that can be detected by specific algorithms, even if they are not visible to the human eye.  
[p. 182](zotero://open-pdf/library/items/39NQITES?page=182&annotation=GYNTBJG6)

# Note:
Detektory AI fungují na dvou principech, respektive metodách. 

První metodou je ==**statistický analýza**==, která se zaměřuje na použitá slova a jejich frekvenci užití, větnou skladbu a vzorce v textu. Tyto proměnné jsou porovnány s lidmi psanými texty. Kromě statistiky se využívá také měření perplexity, to jinými slovy znamená jak je napsaný text souvislý a předvídatelný. Nižší míra perplexity se vyskytuje právě u AI generovaných textů.

Druhou metodou je detekce pomocí ==**strojového učení**==. V tomto ohledu je využíván dataset kombinující lidmi psané texty a AI generované texty, které slouží pro detekci vzorců a určení pravděpodobnosti shody s AI. 

Některé AI nástroje mohou zanechávat pro lidi neviditelnou digitální stopu (v podobě vzorců, volbě slov atp.), což ulehčuje detekci použití AI.[^1]

### Test




[^1]: Test poznámky pod čarou
