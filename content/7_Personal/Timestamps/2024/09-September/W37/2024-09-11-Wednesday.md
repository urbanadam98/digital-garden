---
created: 2024-06-14 08:27
updated: 2026-02-24_18:52
váha:
---
---

tags:: [[Daily Notes]]

---
# Today is **Wednesday**

> [!Navigace]
> ```dataviewjs
> /*
>     previous/next note by date for Daily Notes
>     Also works for other files having a `date:` YAML entry.
>     MCH 2021-06-14
> */
> var none = '(none)';
> var p = dv.pages('"' + dv.current().file.folder + '"').where(p => p.file.day).map(p => [p.file.name, p.file.day.toISODate()]).sort(p => p[1]);
> var t = dv.current().file.day ? dv.current().file.day.toISODate() : luxon.DateTime.now().toISODate();
> // Obsidian uses moment.js; Luxon’s format strings differ!
> var format = app['internalPlugins']['plugins']['daily-notes']['instance']['options']['format'] || 'YYYY-MM-DD';
> var current = '(' + moment(t).format(format) + ')';
> var nav = [];
> var today = p.find(p => p[1] == t);
> var next = p.find(p => p[1] > t);
> var prev = undefined;
> p.forEach(function (p, i) {
>     if (p[1] < t) {
>         prev = p;
>     }
> });
> nav.push(prev ? '[[' + prev[0]]' : none);
> //nav.push(today ? today[0] : none);
> nav.push(today ? today[0] : current);
> nav.push(next ? '[[' + next[0]]' : none);
> 
> //dv.list(nav);
> //dv.paragraph(nav.join(" · "));
> dv.paragraph(nav[0] + ' ← ' + nav[1] + ' → ' + nav[2]);
> ```

---
### 📅 Denní otázky
##### 🌜 Včera jsem po práci ...
- 

##### 🙌 Jedna věc, na kterou se teď těším, je...
- 

##### 🚀 Dnes mám v plánu udělat jednu+ věc, a to...
> [!todo] 
> ```todoist
> filter: "today"
> sorting:
>     - date
>     - priority
> ```

##### 👎 Jedna věc, se kterou se dnes potýkám, je...
- 

---
# 📝 Notes
- 

---
### Poznámky vytvořené dnes:
```dataview
List FROM "" WHERE file.cday = this.file.day SORT file.ctime asc
```

### Naposledy upravené poznámky:
```dataview
List FROM "" WHERE file.mday = this.file.day SORT file.mtime asc
```
