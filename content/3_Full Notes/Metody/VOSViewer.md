---
tags: []
type: methodology
created: 2023-12-05 10:37
updated: 2026-02-24_18:52
---
---
# Úvod
VOSViewer (VOS = Vizualization of similarities) má dvě základní funkce:

*1. Vytváření map na základě síťových (network) dat*:
-  slouží k tvorbě sítí (map) vědeckých publikací, časopisů, vědců či klíčových slov. V síti jsou jednotlivé objekty propojeny na základě: co-occurence, co-authorship, citation, bibliographic coupling, co-citation.
- Ke konstrukci sítě se využívají citační databáze (Web of Science, Scopus, PubMed ad.) či citační manažery (Zotero, EndNote, Mendeley ad. - formát RIS)

*2. Vizualizace a průzkum těchto dat*
- VOSViewer nabízí 3 možné vizualizace: vizualizace sítě, vizualizace překryvu a vizualizace hustoty.

>[!info] Doporučené materiály:
>Návod k použití softwaru VOSViewer
> https://www.vosviewer.com/documentation/Manual_VOSviewer_1.6.20.pdf
> 
> AIDA publikace: Research Positioning & Trend Identification
> https://pure.tudelft.nl/ws/portalfiles/portal/40154954/AIDA_Booklet_V2.2.pdf

# Instalace
Pro používání VOSViewer je nutné:
1) [nainstalovat](https://www.vosviewer.com/download) verzi kompatibilní s Vaším systémem. VOSViewer je dostupný jak pro Windows, tak pro Mac OS
2) spustit VOSViewer prostřednictvím prohlížeče, v tomto případě není nutná instalace.
V obou případech je ale nutné mít nainstalovanou Java verzi 8 či vyšší.

# Vytvoření mapy
Obecný popis

Mapa (síť) představuje množinu předmětů, které jsou mezi  sebou propojeny linky (odkazy).

Jednotlivé předměty jsou dále řazeny do clusterů (shluků), se společnými či podobnými vlastnostmi a silnější mírou propojení.
## 1. krok
>[!seealso] Ilustrace č. 1
>![[Pasted image 20231208094522.png]]

## 2. krok
>[!info] Ilustrace č. 2
>![[Pasted image 20231208095045.png]]
## 3. krok
>[!info] Ilustrace č. 3
>![[Pasted image 20231208095131.png]]
### Import formát
- **Scopus**
	- .csv
- **Web of Science**
	- .txt
- **Refereční manažery**
	- RIS, RefWork, EndNote, ...

## 4. krok
>[!info] Ilustrace č. 4
> ![[Pasted image 20231208094148.png]]


## [[ Science-mapping]]

### Druh a jednotka analýzy
- [[Science-mapping#|Co-authorship]]
	- Autoři
	- Organizace
	- Státy
- Co-occurence
	 - Všechna klíčová slova
	- Autorova klíčová slova
	- Klíčová slova indexu
- [[Science-mapping#Citační analýza|Citační analýza]]
	- Dokumenty
	- Zdroje
	- Autoři
	- Organizace
	- Státy
- Bibliografické spojování (coupling)
	- Dokumenty
	- Zdroje
	- Autoři
	- Organizace
	- Státy
- Co-Citace
	- Citované reference
	- Citované zdroje
	- Citovaní autoři
	- 

### Tezaurus
>[!info] Ilustrace č. 5
> ![[Pasted image 20231208094148.png]]
## 5. krok

>[!info] Ilustrace č. 6
>![[Pasted image 20231208095201.png]]

## 6. krok
>[!info] Ilustrace č. 7
>![[Pasted image 20231208095322.png]]

# Analýza dat
VOSViewer nabízí 3 možnosti analýzy: 
- Vizualizaci sítě
- Vizualizaci překryvu
- Vizualizaci hustoty
## Vizualizace sítě

>[!info] Ilustrace č. 8
>![[Pasted image 20231208105454.png]]


Předměty jsou v síti defaultně zobrazeny prostřednictvím kruhu a popisu. Jejich velikost je určována váhou daného předmětu -  viz příklad č. 8. Zde vidíme síť klíčových slov z vybraných článků. Čím větší kruh je, tím větší je zastoupení (počet) klíčového slova u článků.
## Vizualizace překryvu
Dvě možností:
- dle citovanosti
- dle roku publikování

Ve všech případech je možné upravit měřítko, tzn., že si lze vybrat pouze dané roky.

>[!info] Ilustrace č. 9
>![[Pasted image 20231208105523.png]]
## Vizualizace hustoty
Změna barvy 
>[!info] Ilustrace č. 10
>![[Pasted image 20231208105541.png]]



# Příkladové studie
https://doi.org/10.1080/0194262X.2021.1991547










## Related Ideas: [[Metodologie]]

---
References:





