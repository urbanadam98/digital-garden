---
created: 2024-06-13_21:12
updated: 2026-02-24_18:51
---

Rozcestník na jednotlivé webináře:

# Shlédnuté:
```dataview
TABLE without ID file.link as "Note Title", file.mday as "Last Modified"
FROM #watched 
SORT file.name asc
```


# Ke shlédnutí:

```dataview
TABLE without ID file.link as "Note Title", file.mday as "Last Modified"
FROM #towatch 
SORT file.name asc
```


# Workshopy
```dataview
TABLE without ID file.link as "Note Title", file.mday as "Last Modified"
FROM #workshop  
SORT file.name asc
```