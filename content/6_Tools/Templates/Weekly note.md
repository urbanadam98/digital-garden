---
tags:
  - DailyNote/week
updated: 2026-03-05_22:13
Parent: "[[Daily Notes]]"
---

## Týden {{date:WW}} — {{date:YYYY}}

```dataviewjs
// Navigace: předchozí / aktuální / další týdenní nota
var none = '(none)';
var folder = dv.current().file.folder;
var p = dv.pages('"' + folder + '"')
  .where(p => p.file.name.includes('Week'))
  .map(p => [p.file.name, p.file.name])
  .sort(p => p[0]);
var current = dv.current().file.name;
var idx = p.findIndex(p => p[0] === current);
var prev = idx > 0 ? p[idx - 1] : null;
var next = idx >= 0 && idx < p.length - 1 ? p[idx + 1] : null;
dv.paragraph(
  (prev ? '[[' + prev[0] + ']]' : none) + ' ← ' +
  current + ' → ' +
  (next ? '[[' + next[0] + ']]' : none)
);
```

---

## 🎯 Priority týdne

→
→
→

---

## 📋 Weekly Review

*(Spusť `/weekly-review` pro automatické vyplnění)*

---

## 📅 Denní noty

![[{{Monday:YYYY-MM-DD}}]] ![[{{Tuesday:YYYY-MM-DD}}]] ![[{{Wednesday:YYYY-MM-DD}}]] ![[{{Thursday:YYYY-MM-DD}}]] ![[{{Friday:YYYY-MM-DD}}]] ![[{{Saturday:YYYY-MM-DD}}]] ![[{{Sunday:YYYY-MM-DD}}]]

---

## 🌙 Reflexe

### 🚀 Tento týden jsem stihl...
-

### 🌜 V rámci práce a disertace jsem...
-

### 🙌 Jedna věc, která mě potěšila...
-

### 👎 Co nešlo podle plánu...
-

---

## 📝 Notes

<% tp.file.cursor() %>

---

### Poznámky vytvořené tento týden:
```dataview
List FROM "" WHERE file.cday >= date("{{Monday:YYYY-MM-DD}}") AND file.cday <= date("{{Sunday:YYYY-MM-DD}}") SORT file.ctime asc
```

### Naposledy upravené poznámky:
```dataview
List FROM "" WHERE file.mday >= date("{{Monday:YYYY-MM-DD}}") AND file.mday <= date("{{Sunday:YYYY-MM-DD}}") SORT file.mtime asc
```
