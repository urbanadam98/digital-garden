---
tags:
  - Dashboard
updated: 2026-02-25_23:15
created: 2026-02-25
Sibling:
  - "[[Sleep & Energy Chart]]"
---

# 😴 ⚡ ⚖️ Spánek, Energie & Váha — graf

```dataviewjs
const pages = dv.pages('"7_Personal/Timestamps"')
  .where(p => p.file.day && (p.spánek || p.energie || p.váha))
  .sort(p => p.file.day)
  .slice(-60);

const labels = pages.map(p => p.file.day.toFormat("MM-dd")).array();
const sleep  = pages.map(p => p.spánek  ? parseFloat(p.spánek)  : null).array();
const energy = pages.map(p => p.energie ? parseFloat(p.energie) : null).array();
const weight = pages.map(p => p.váha    ? parseFloat(p.váha)    : null).array();

if (labels.length === 0) {
  dv.paragraph("⚠️ Žádná data — vyplň **spánek**, **energie** a **váha** v Properties denních not.");
} else if (typeof window.renderChart !== "function") {
  dv.paragraph("⚠️ Zapni plugin **Charts**.");
} else {
  window.renderChart({
    type: "line",
    data: {
      labels,
      datasets: [
        {
          label: "😴 Spánek (h)",
          data: sleep,
          borderColor: "#7c3aed",
          backgroundColor: "rgba(124,58,237,0.08)",
          tension: 0.3,
          fill: true,
          spanGaps: true,
          pointRadius: 3,
          yAxisID: "y"
        },
        {
          label: "⚡ Energie /10",
          data: energy,
          borderColor: "#f59e0b",
          backgroundColor: "rgba(245,158,11,0.08)",
          tension: 0.3,
          fill: true,
          spanGaps: true,
          pointRadius: 3,
          yAxisID: "y"
        },
        {
          label: "⚖️ Váha (kg)",
          data: weight,
          borderColor: "#10b981",
          backgroundColor: "rgba(16,185,129,0.08)",
          tension: 0.3,
          fill: false,
          spanGaps: true,
          pointRadius: 3,
          yAxisID: "y1"
        }
      ]
    },
    options: {
      plugins: { legend: { position: "top" } },
      scales: {
        y: {
          min: 0,
          max: 10,
          ticks: { stepSize: 1 },
          title: { display: true, text: "Spánek / Energie" },
          position: "left"
        },
        y1: {
          ticks: { stepSize: 0.5 },
          title: { display: true, text: "Váha (kg)" },
          position: "right",
          grid: { drawOnChartArea: false }
        },
        x: {
          ticks: { maxTicksLimit: 20, maxRotation: 45 }
        }
      }
    }
  }, this.container);
}
```

---

## Posledních 7 dní

```dataviewjs
const pages = dv.pages('"7_Personal/Timestamps"')
  .where(p => p.file.day && (p.spánek || p.energie))
  .sort(p => p.file.day)
  .slice(-7);

if (pages.length === 0) {
  dv.paragraph("Žádná data za posledních 7 dní.");
} else {
  dv.table(
    ["Datum", "Den", "😴 Spánek (h)", "⚡ Energie /10", "⚖️ Váha (kg)"],
    pages.map(p => [
      p.file.link,
      p.file.day.toFormat("EEEE"),
      p.spánek  ?? "–",
      p.energie ?? "–",
      p.váha    ?? "–"
    ]).array()
  );

  const avgSpanek  = pages.where(p => p.spánek).map(p => parseFloat(p.spánek)).array();
  const avgEnergie = pages.where(p => p.energie).map(p => parseFloat(p.energie)).array();
  const avgVaha    = pages.where(p => p.váha).map(p => parseFloat(p.váha)).array();
  const meanS = avgSpanek.length  ? (avgSpanek.reduce((a,b)=>a+b,0)  / avgSpanek.length).toFixed(1)  : "–";
  const meanE = avgEnergie.length ? (avgEnergie.reduce((a,b)=>a+b,0) / avgEnergie.length).toFixed(1) : "–";
  const meanV = avgVaha.length    ? (avgVaha.reduce((a,b)=>a+b,0)    / avgVaha.length).toFixed(1)    : "–";
  dv.paragraph(`**Průměr týdne:** 😴 ${meanS} h  •  ⚡ ${meanE} /10  •  ⚖️ ${meanV} kg`);
}
```
