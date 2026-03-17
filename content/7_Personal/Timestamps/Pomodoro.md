---
tags: []
type:
created: 2023-04-23T14:41
updated: 2025-08-20_18:24
---
---

```dataviewjs
const pages = dv.pages('"Timestamps"');

// Posledních 7 dní (chronologicky)
const groups = dv.array(
  pages.file.lists
    .filter(i => i?.pomodoro == "WORK" && i?.end)
    .groupBy(i => i.end.substring(0, 10))
)
.filter(g => g.key && g.key !== "Unknown Date")
.sort(g => g.key, 'desc')
.slice(0, 7)
.array()
.reverse();

const labels  = groups.map(g => g.key);
const minutes = groups.map(g =>
  g.rows.array().reduce((acc, r) => acc + (r?.duration?.as ? r.duration.as("minutes") : 0), 0)
);

if (typeof window.renderChart === 'function') {
  window.renderChart({
    type: 'line',
    data: {
      labels,
      datasets: [{
        label: 'Total (min)',
        data: minutes,
        borderColor: '#D31D35',                 // barva čáry
        backgroundColor: 'rgba(211, 29, 53, 0.15)',
        tension: 0.3
      }]
    },
    options: {
      plugins: { legend: { display: false } },
      scales: {
        x: {
          ticks:  { color: '#ddd' },            // barva hodnot na ose X
          grid:   { color: '#ddd' },            // mřížka X
          border: { color: '#888' }             // osa X
        },
        y: {
          title:  { display: true, text: 'Minuty', color: '#ddd' },
          ticks:  { color: '#ddd' },            // barva hodnot na ose Y
          grid:   { color: '#eee' },            // mřížka Y
          border: { color: '#888' }             // osa Y
        }
      }
    }
  }, this.container);
} else {
  dv.paragraph("⚠️ Zapněte plugin **Charts** (window.renderChart není k dispozici).");
}

```

```dataviewjs
const pages = dv.pages();
const emoji = "🍅";

// posledních N dní v SESTUPNÉM pořadí (YYYY-MM-DD)
const takeLast = (groups, n = 7) =>
  dv.array(groups)
    .filter(g => g.key !== "Unknown Date")   // volitelné
    .sort(g => g.key, 'desc')                // seřadí sestupně
    .slice(0, n)                             // vezme 7 nejnovějších
    .array();                                // ponechá sestupné pořadí

dv.table(
  ["Date", "Pomodoros", "Total"],
  takeLast(
    pages.file.lists
      .filter((item) => item?.pomodoro == "WORK")
      .groupBy((item) => {
        if (item.end && item.end.length >= 10) {
          return item.end.substring(0, 10);
        } else {
          return "Unknown Date";
        }
      })
  ).map((group) => {
    let sum = 0;
    group.rows.forEach((row) => (sum += row.duration.as("minutes")));
    return [
      group.key,
      group.rows.length > 5
        ? `${emoji}  ${group.rows.length}`
        : `${emoji.repeat(group.rows.length)}`,
      `${sum} min`,
    ];
  })
)

```

```dataviewjs
const TARGET = 900; // cíl za týden v minutách (např. 15× Pomodoro)

const PAGES = dv.pages('"Timestamps"');
const toMin = v => v?.as?.("minutes") ?? (v?.toMillis ? Math.round(v.toMillis()/60000) : (typeof v==='number'? v : (String(v).match(/(\d+)/)?.[1] ?? 0)));
const today = dv.luxon.DateTime.now().endOf('day');
const since  = today.minus({ days: 6 }).startOf('day');

const minutes7 = PAGES
  .flatMap(p => (p.file.lists ?? []).map(li => ({...li, file:p.file})))
  .filter(li => li.pomodoro && dv.date(li.end))
  .filter(li => {
    const d = dv.date(li.end);
    return d && d >= since && d <= today && String(li.pomodoro).toUpperCase() === 'WORK';
  })
  .map(li => toMin(li.duration))
  .reduce((a,b)=>a+ (+b||0), 0);

dv.paragraph(`**Weekly goal:** ${minutes7}/${TARGET} min`);

if (typeof window.renderChart === 'function') {
  window.renderChart({
    type: 'doughnut',
    data: {
      labels: ['Done','Remaining'],
      datasets: [{
        data: [minutes7, Math.max(TARGET - minutes7, 0)],
        backgroundColor: ['#D31D35','rgba(211,29,53,0.15)'],
        borderColor: ['#D31D35','#999']
      }]
    },
    options: {
      plugins: { legend: { display: false } },
      cutout: '70%'
    }
  }, this.container);
}

```

<%*
if (log.mode == "WORK") {
  if (!log.finished) {
    tR = `🟡 Focused ${log.task.name} ${log.duration} / ${log.session} minutes`;
  } else {
    tR = `🍅 Focused ${log.task.name} ${log.duration} minutes`;
  }
} else {
  tR = `☕️ Took a break from ${log.begin.format("HH:mm")} to ${log.end.format(
    "HH:mm"
  )}`;
}
%>

<%*
tR = `- 🍅 (pomodoro:: ${log.mode}) (duration:: ${log.duration}m) (session:: ${log.session}m) (finished:: ${log.finished}) (begin:: ${log.begin.format()}) - (end:: ${log.end.format()}) (note:: ${log.task?.name ?? ''})`;
%>
# Log
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-27 17:56) - (end:: 2023-12-27 18:21)
- 🥤(pomodoro::BREAK) (duration:: 5m) (begin:: 2023-12-27 18:25) - (end:: 2023-12-27 18:30)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-27 18:30) - (end:: 2023-12-27 18:55)
- 🥤(pomodoro::BREAK) (duration:: 5m) (begin:: 2023-12-27 18:58) - (end:: 2023-12-27 19:03)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-27 19:04) - (end:: 2023-12-27 19:29)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 12:36) - (end:: 2023-12-28 13:01)
- 🥤(pomodoro::BREAK) (duration:: 5m) (begin:: 2023-12-28 13:06) - (end:: 2023-12-28 13:11)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 13:15) - (end:: 2023-12-28 13:40)
- 🥤(pomodoro::BREAK) (duration:: 5m) (begin:: 2023-12-28 13:40) - (end:: 2023-12-28 13:45)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 18:29) - (end:: 2023-12-28 18:54)
- 🥤(pomodoro::BREAK) (duration:: 5m) (begin:: 2023-12-28 18:54) - (end:: 2023-12-28 18:59)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 19:00) - (end:: 2023-12-28 19:25)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 20:34) - (end:: 2023-12-28 20:59)
- 🍅(pomodoro::WORK) (duration:: 25m) (begin:: 2023-12-28 21:05) - (end:: 2023-12-28 21:40)
- 🍅 (pomodoro::WORK) (duration:: 25m) (begin:: 2025-06-19 13:31) - (end:: 2025-06-19 13:56)