---
tags:
  - DailyNote
váha:
spánek:
energie:
updated: 2026-02-25_20:46
Parent: "[[Daily Notes]]"
---
## Today is {{date: dddd}}

```dataviewjs
/*
    previous/next note by date for Daily Notes
    Also works for other files having a `date:` YAML entry.
    MCH 2021-06-14
*/
var none = '(none)';
var p = dv.pages('"' + dv.current().file.folder + '"').where(p => p.file.day).map(p => [p.file.name, p.file.day.toISODate()]).sort(p => p[1]);
var t = dv.current().file.day ? dv.current().file.day.toISODate() : luxon.DateTime.now().toISODate();
// Obsidian uses moment.js; Luxon's format strings differ!
var format = app['internalPlugins']['plugins']['daily-notes']['instance']['options']['format'] || 'YYYY-MM-DD';
var current = '(' + moment(t).format(format) + ')';
var nav = [];
var today = p.find(p => p[1] == t);
var next = p.find(p => p[1] > t);
var prev = undefined;
p.forEach(function (p, i) {
    if (p[1] < t) {
        prev = p;
    }
});
nav.push(prev ? '[[' + prev[0] + ']]' : none);
//nav.push(today ? today[0] : none);
nav.push(today ? today[0] : current);
nav.push(next ? '[[' + next[0] + ']]' : none);

//dv.list(nav);
//dv.paragraph(nav.join(" · "));
dv.paragraph(nav[0] + ' ← ' + nav[1] + ' → ' + nav[2]);
```
---

## 🌅 Ráno

> [!tip] Vyplň v Properties: **spánek** a **energie** (1–5)

### 🎯 **Priorita dne:**
→ Krok 1:
→ Krok 2:
→ Krok 3:

### 📋 **Úkoly dnes:**
> [!todo]
> ```todoist
> filter: "today"
> groupBy: project
> sorting:
>     - date
>     - priority
> ```
> ```tasks
>not done
>due before tomorrow
>short mode


### 🚧 **Co mě může rozptýlit:**

---

## 🌙 Večer



---

## 📝 Notes


---

### **Poznámky vytvořené dnes:**
```dataview
List FROM "" WHERE file.cday = this.file.day SORT file.ctime asc
```

### **Naposledy upravené poznámky:**
```dataview
List FROM "" WHERE file.mday = this.file.day SORT file.mtime asc
```

---



## Pomodoro

> [!success] Pomodoro
> ```dataviewjs
> // === Jednodenní Pomodoro: souhrn + tabulka + graf ===
> const lists = dv.array(dv.current().file.lists ?? []).array();
>
> // převod trvání na minuty (podpora number / Dataview Duration / "25 min")
> const toMin = v => {
>   if (!v) return 0;
>   if (typeof v === "number") return v;
>   if (typeof v?.as === "function") return Math.round(v.as("minutes"));
>   if (typeof v?.toMillis === "function") return Math.round(v.toMillis()/60000);
>   const m = String(v).match(/(\d+)\s*(m|min|minutes)?/i); return m ? +m[1] : 0;
> };
>
> // robustní parser datumu/času
> const parseDT = (val) => {
>   if (!val) return null;
>   if (val?.toMillis) return val;                               // už Luxon DateTime
>   if (typeof val === "string") {
>     let dt = dv.luxon.DateTime.fromSQL(val);
>     if (!dt?.isValid) dt = dv.luxon.DateTime.fromISO(val, { setZone: true });
>     if (!dt?.isValid) {
>       const m = val.match(/(\d{4}-\d{2}-\d{2})[ T](\d{1,2}):(\d{2})/);
>       if (m) dt = dv.luxon.DateTime.fromFormat(`${m[1]} ${m[2]}:${m[3]}`, "yyyy-MM-dd HH:mm");
>     }
>     return dt?.isValid ? dt : null;
>   }
>   const d = dv.date(val); return d?.isValid ? d : null;
> };
>
> const fTM = (v) => {
>   const d = parseDT(v);
>   return d ? d.toFormat("HH:mm") : "";
> };
>
> // pomocník pro načtení možných názvů polí
> const pick = (obj, keys) => keys.map(k => obj?.[k]).find(v => v !== undefined && v !== null);
>
> let rows = lists
>   .filter(li => li.pomodoro) // inline pole pomodoro:: WORK/BREAK
>   .map(li => {
>     const mode = String(li.pomodoro).toUpperCase();
>     const emoji = mode === "BREAK" ? "🥤" : "🍅";
>     const durMin = toMin(li.duration);
>
>     // časy
>     let begin = parseDT(pick(li, ["begin","start","from","beginAt"]));
>     let end   = parseDT(pick(li, ["end","finish","stop","to","endAt"]));
>
>     if (!begin && end && durMin) begin = end.minus({ minutes: durMin });
>     if (!end && begin && durMin) end   = begin.plus({ minutes: durMin });
>
>     // NOVÉ: poznámka z inline pole (note:: …)
>     const note = (pick(li, ["note"]) ?? "").toString();
>
>     return { mode, emoji, min: durMin, begin, end, note };
>   })
>   .sort((a,b) => (a.begin?.toMillis?.() ?? 0) - (b.begin?.toMillis?.() ?? 0));
>
> // Souhrn dne
> const workMin  = rows.filter(r => r.mode === "WORK").reduce((s,r) => s + r.min, 0);
> const breakMin = rows.filter(r => r.mode === "BREAK").reduce((s,r) => s + r.min, 0);
> dv.paragraph(`**Souhrn dne:** 🍅 WORK ${workMin} min • 🥤 BREAK ${breakMin} min • Celkem ${workMin + breakMin} min`);
>
> // Tabulka dne – přidána "Poznámka"
> dv.table(
>   ["Typ", "Min", "Začátek – Konec", "Poznámka"],
>   rows.map(r => [
>     `${r.emoji} ${r.mode}`,
>     r.min,
>     `${fTM(r.begin)} – ${fTM(r.end)}`,
>     r.note
>   ])
> );
>
> // Graf (hodinová agregace) – beze změn
> const byHour = {};
> rows.forEach(r => {
>   const h = r.begin ? r.begin.toFormat('HH') : '??';
>   byHour[h] ??= { work: 0, brk: 0 };
>   if (r.mode === 'WORK')  byHour[h].work += r.min;
>   if (r.mode === 'BREAK') byHour[h].brk  += r.min;
> });
>
> const hourLabels = Object.keys(byHour).sort();
> const workH = hourLabels.map(h => byHour[h].work);
> const brkH  = hourLabels.map(h => byHour[h].brk);
>
> if (typeof window.renderChart === 'function') {
>   window.renderChart({
>     type: 'bar',
>     data: {
>       labels: hourLabels,
>       datasets: [
>         { label: 'WORK (min)',  data: workH, backgroundColor: 'rgba(211,29,53,0.35)', borderColor: '#D31D35' },
>         { label: 'BREAK (min)', data: brkH,  backgroundColor: 'rgba(47,128,237,0.35)', borderColor: '#2F80ED' }
>       ]
>     },
>     options: {
>       plugins: { legend: { position: 'top' } },
>       scales: {
>         x: { stacked: true, ticks: { color: '#444', autoSkip: true }, grid: { color: '#e6e6e6' }, border: { color: '#888' } },
>         y: { stacked: true, min: 0, max: 60, title: { display: true, text: 'Minuty', color: '#444' }, ticks: { color: '#444' }, grid: { color: '#eee' }, border: { color: '#888' } }
>       }
>     }
>   }, this.container);
> } else {
>   dv.paragraph("⚠️ Pro graf zapněte plugin **Charts** (window.renderChart).");
> }
>
> ```

### Log
