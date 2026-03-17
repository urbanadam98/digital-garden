---
created: 2023-04-23T14:41
updated: 2026-02-24_18:50
tags:
  - NTK
  - adult
index: "[[NTK]]"
---
tags: [[NTK]]

# Úvod
V tomto návodu naleznete přehled několik softwarů, které je vhodné použít pro bibliometrickou analýzu.

Pro komplexnější bibliometrickou analýzu se využívají programy/softwary, které překračují možnosti analýzy ve WoS či Scopus a umožňují odhalení a analýzu složitějších vztahů mezi zkoumanými jednotkami (autoři, články, klíčová slova apod.)

Většina funkcí těchto softwarů pracuje na principu analýzy sítí (network analysis), která je tvořena:
- *uzly* (nodes) - jsou základními jednotkami sítí a lze si je představit jako autory, instituce, nebo jednotlivé články
- *hranami* (edges) - ilustrují vztahy mezi jednotlivými uzly
- *shluky* (clusters) - představují soubor uzlů, mezi nimiž existuje užší vztah.

V rámci bibliometrické analýzy můžeme rozlišit *Analýzu výkonu* a *Mapování vědy*
## Performance Analysis
Analýza výkonu pracuje s metrikami, které spadají do tří kategorií a mají deskriptivní charakter a popisují výkonnost jednotlivých aktérů ve vědě (vědci, instituce, státy)

Metriky související s publikacemi:
Celkový počet publikací, spoluautorství apod.
Metriky související s citacemi:
- celkový či průměrný počet citací
Metriky související s oběma typy:
např. [[Hirschův-Index]]

## Science Mapping
Mapování vědy představuje pokročilejší bibliometrickou analýzu a zabývá se vztahy mezi jednotlivými aktéry ve vědě. Pomocí těchto vztahů jsme schopni odhalit možné proměny v klíčových tématech v časovém horizontu či trendy v daném poli.

Pro mapování vědy se používají metriky jako je například: Citační analýza, analýza výskytu slov (word co-occurence), analýza spoluautorství (co-authorship), analýza vztahů mezi citovanými publikacemi ad. (co-citation)

---

![[Porovnání-bibliometrických-softwarů.png]]

(Moral-Muñoz et al. 2020)
## Návody a doporučená literatura

### Návod na přehledovou bibliometrickou analýzu 
DONTHU, Naveen, Satish KUMAR, Debmalya MUKHERJEE, Nitesh PANDEY a Weng Marc LIM, 2021. How to conduct a bibliometric analysis: An overview and guidelines. _Journal of Business Research_ [online]. **133**, 285–296. ISSN 0148-2963. Dostupné z: doi:[10.1016/j.jbusres.2021.04.070](https://doi.org/10.1016/j.jbusres.2021.04.070)

### Přehled softwarů pro bibliometrickou analýzu
MORAL-MUÑOZ, J.A., E. HERRERA-VIEDMA, A. SANTISTEBAN-ESPEJO a M.J. COBO, 2020. Software tools for conducting bibliometric analysis in science: An up-to-date review. _Profesional de la Informacion_ [[1|online]].%20ISSN 1386-6710.%20Dostupné%20z: doi:[10.3145/epi.2020.ene.03)

ARRUDA, Humberto, Edison Renato SILVA, Marcus LESSA, Domício Proença JR a Roberto BARTHOLO, 2022. VOSviewer and Bibliometrix. _Journal of the Medical Library Association_ [[3|online]],%20392–395.%20ISSN 1558-9439.%20Dostupné%20z: doi:[10.5195/jmla.2022.1434)

MARKSCHEFFEL, Bernd a Felix SCHRÖTER, 2021. Comparison of two science mapping tools based on software technical evaluation and bibliometric case studies. _COLLNET Journal of Scientometrics and Information Management_ [[2|online]],%20365–396.%20ISSN 0973-7766.%20Dostupné%20z: doi:[10.1080/09737766.2021.1960220)

---
# VOSViewer
Software vytvořený dvojící Van Eck, Waltman, jehož vývoj byl podpořen Univerzitou Leiden. Jedná se o jeden z nejčastěji používaných softwarů pro bibliometrickou analýzu s poměrně jednoduchým rozhraním.

VOSViewer (VOS = Vizualization of similarities) má dvě základní funkce:

*1. Vytváření map na základě síťových (network) dat*:
-  slouží k tvorbě sítí (map) vědeckých publikací, časopisů, vědců či klíčových slov. V síti jsou jednotlivé objekty propojeny na základě: co-occurence, co-authorship, citation, bibliographic coupling, co-citation.
- Ke konstrukci sítě se využívají citační databáze (Web of Science, Scopus, PubMed ad.) či citační manažery (Zotero, EndNote, Mendeley ad. - formát RIS)

*2. Vizualizace a průzkum těchto dat*
- VOSViewer nabízí 3 možné vizualizace: vizualizace sítě, vizualizace překryvu a vizualizace hustoty.

![[Pasted image 20231208105454.png]]
![[Pasted image 20240118125619.png]]
## Návod

![VOSViewer tutorial](https://www.youtube.com/watch?v=9dTWkNRxUtw)


## Návody a doporučená literatura
[VOSViewer návod](https://gorlaeus-library.github.io/VOSviewer/index.html)

[VOSViewer manuál](https://www.vosviewer.com/documentation/Manual_VOSviewer_1.6.8.pdf)

[stránka s návody](https://www.vosviewer.com/getting-started)

VAN ECK, Nees Jan a Ludo WALTMAN, 2014. Visualizing Bibliometric Networks. In: DING, Ying, Ronald ROUSSEAU a Dietmar WOLFRAM, ed. _Measuring Scholarly Impact_ [online]. Cham: Springer International Publishing, s. 285-320 [cit. 2024-01-08]. ISBN 978-3-319-10376-1. Dostupné z: doi:10.1007/978-3-319-10377-8_13

MCALLISTER, James T., Lora LENNERTZ a Zayuris ATENCIO MOJICA, 2022. Mapping A Discipline: A Guide to Using VOSviewer for Bibliometric and Visual Analysis. _Science & Technology Libraries_ [[3|online]],%20319–348.%20ISSN 0194-262X.%20Dostupné%20z: doi:[10.1080/0194262X.2021.1991547)

---
# CiteNetExplorer







## Návody a doporučená literatura
VAN ECK, Nees Jan a WALTMAN, Ludo. CitNetExplorer: A new software tool for analyzing and visualizing citation networks. Online. _Journal of Informetrics_. 2014, roč. 8, č. 4, s. 802-823. ISSN 17511577. Dostupné z: https://doi.org/10.1016/j.joi.2014.07.006.

[VOSViewer + CiteNet návod](https://www.youtube.com/watch?v=3aSKhFeXIU4&t=11s)

[Manual](https://www.citnetexplorer.nl/download/f-y2.pdf)
# Bibliometrix
Webové rozhraní, které běží v programovacím jazyku R. 

Je nutné mít stažené R, není stand-alone, dostupný zdarma

Poskytuje komplexnější analýzu. - jakou?


## Návody a doporučená literatura
ARIA, Massimo a Corrado CUCCURULLO, 2017. bibliometrix: An R-tool for comprehensive science mapping analysis. _Journal of Informetrics_ [[4|online]],%20959–975.%20ISSN 1751-1577.%20Dostupné%20z: doi%20[10.1016/j.joi.2017.08.007)

[návod](https://www.bibliometrix.org/vignettes/Introduction_to_bibliometrix.html)
### Video
https://www.bibliometrix.org/home/index.php/tutorial/package-tutorial-2/video
[video návod](https://www.youtube.com/watch?v=5nXzL2yCkGQ&t=625s)

[video návod](https://www.youtube.com/watch?v=fzOOsu8m5vA) - pravděpodobně nejlepší

---


# SciMAT
= Science Mapping Analysis Tool

Vyvinuto univerzitou v Granadě, dostupný zdarma



## Doporučené články
M.J. Cobo, A.G. López-Herrera, E. Herrera-Viedma and F. Herrera, **SciMAT: A new Science Mapping Analysis Software Tool**. _Journal of the American Society for Information Science and Technology_, 63:8 (2012) 1609-1630 doi: [10.1002/asi.22688](http://dx.doi.org/10.1002/asi.22688).

# CiteSpace
Placená a neplacená verze


## Video návod
![CiteSpace návod](https://www.youtube.com/watch?v=zPZDu0rm9UM)

## Doporučené články
- Chaomei Chen, Rachael Dubin, Meen Chul Kim (2014) _Emerging trends and new developments in regenerative medicine: a scientometric update (2000 - 2014)._ DOI: [10.1517/14712598.2014.920813](https://www.tandfonline.com/doi/full/10.1517/14712598.2014.920813)

- Jianhua Hou, Xiucai Yang & Chaomei Chen (2018) _Emerging trends and new developments in information science: a document co-citation analysis (2009-2016)_. DOI: [10.1007/s11192-018-2695-9](https://link.springer.com/article/10.1007/s11192-018-2695-9)

- SABE, Michel, Toby PILLINGER, Stefan KAISER, Chaomei CHEN, Heidi TAIPALE, Antti TANSKANEN, Jari TIIHONEN, Stefan LEUCHT, Christoph U. CORRELL a Marco SOLMI, 2022. Half a century of research on antipsychotics and schizophrenia: A scientometric study of hotspots, nodes, bursts, and trends. _Neuroscience & Biobehavioral Reviews_ [online]. **136**, 104608. ISSN 0149-7634. Dostupné z: doi:[10.1016/j.neubiorev.2022.104608](https://doi.org/10.1016/j.neubiorev.2022.104608)

- MARKSCHEFFEL, Bernd a Felix SCHRÖTER, 2021. Comparison of two science mapping tools based on software technical evaluation and bibliometric case studies. _COLLNET Journal of Scientometrics and Information Management_ [[2|online]],%20365–396.%20ISSN 0973-7766.%20Dostupné%20z: doi:[10.1080/09737766.2021.1960220)

---
## Related Ideas: 

---
References:





