---
created: 2026-03-01_20:04
updated: 2026-03-10_13:49
tags:
  - project/active
  - AI
  - course
geometry:
  - bottom=3cm
  - left=2.5cm
  - right=2.5cm
  - top=3cm
Sibling:
  - "[[AI použití jako technologický pokrok]]"
Parent: "[[AI]]"
dpi: "300"
header-includes:
  - \usepackage{float}
  - \usepackage{caption}
  - \DeclareCaptionFormat{blank}{}
  - \captionsetup[figure]{format=blank}
---
# Claude SkillJar

## Introduction to agent skills
### Video 1 - What are skills?
Skill je markdown soubor, který učí dělat LLM model to, co potřebuju, a to bez toho aniž bych musel pokaždé popisovat dané kroky.

Skills si můžu představit jako složky, instrukce, skripty a zdroje, které agent může procházet a aktivovat když je to vhodné nebo když je o to požádán.

Skills by měly být co nejvíce strukturované, obvykle obsahují yaml/frontmatter, kde popíšu název dovednosti a popis.

Pokud skill uložím do *~/.claude/skills*, jedná se o globální dovednosti napříč projekty.

CLAUDE.md je kontextová složka, která se načítá pokaždé, když pracuji s Claudem. Jedná se o obecná pravidla, jako je informace o projektu, mé společnosti, jazyku a stylu.

Skills.md se načítá pouze při zavolání nebo při potřebě pro vykonání určitého úkolu.

Skills je vhodné používat pro specifické znalosti/dovednosti pro konkrétní úkoly.

**Pokud vysvětlujete Claudu stejnou věc opakovaně, možná je to ten správný moment pro vytvoření dovednosti**
\
\
\

### Video 2 - Creating your first skill

---

*name:* název dovednosti (důležité pro její vyvolání)

*description:* popis dovednosti (Claude může aktivovat dovednost i při shodě s naším popisem)

---
Vše, co následuje po frontmatteru, jsou instrukce, které Claude bude následovat.

Claude načítá pouze název a popis, ne celou dovednost a kontext. Pro načtení a spuštění dovednosti Claude žádá povolení.
\pagebreak

### Video 3 - Configuration and multi-file skills

Přidání dalších metadat do frontmatteru může pomoct zpřesnit výsledky a zlepšit jejich kvalitu.
\
```
allowed-tools: Read, Grep, Glob, Bash 
--> jaké nástroje může skill vyvolat a použít
model: sonnet 
--> jaký model má Claude použít pro daný skill
```
\
Při psaní description je důležité myslet a zodpovědět dvě otázky:

![Co a Kdy](Claudef.svg){width=50% fig-pos="H"}

Není nutné a ani žádoucí napsat příliš komplexní skill.md, jelikož při načtení spotřebuje velké množství kontextového okna. Proto je dobré ve složce se skill.md vytvořit podsložky: *references* a *scripts*.

*References* obsahují doplňkové materiály, ze kterých může Claude čerpat, nebo se na ně odkazovat.

*Scripts* obsahují především spustitelné python skripty.



