---
created: 2023-10-06T19:10
updated: 2025-08-01_11:52
cssclasses:
  - research-note
type: "{{itemType}}"
author: "{{authors}}"
year: '{{date|format("YYYY")}}'
title: "{{title}}"
publication: "{{publicationTitle}}"
citekey: "{{citekey}}"
DOI: "{{DOI}}"
url: "{{url}}"
tags: []
Parent: "[[Bibliography]]"
Sibling:
Status:
---



---
> [!Cite|#a28ae5]- 
> {{bibliography}}
[online]({{uri}}) [local]({{desktopURI}}) {%- for attachment in attachments | filterby("path", "endswith", ".pdf") %} [pdf](file://{{attachment.path | replace(" ", "%20")}})

>[!Abstract]- 
>{%- if abstractNote %} 
{{abstractNote}} {%- endif -%}
{%- endfor %}

>[!seealso]- **Link:**
[[@{{citekey}}]]


Related:: {% for relation in relations -%} {%- if relation.citekey -%} [[@{{relation.citekey}}]]{% endif -%} {%- endfor%}

---
# Self Notes
{% persist "notes" %}

{% endpersist %}

---
# Reading notes

{% macro calloutHeader(color) -%}

{%- if color == "#ffd400" -%}
Important Information
{%- endif -%}

{%- if color == "#ff6666" -%}
Opposing Argument or Weakness
{%- endif -%}

{%- if color == "#5fb236" -%}
Methodology, Research Question, Conclusion
{%- endif -%}

{%- if color == "#2ea8e5" -%}
Important to my Argument
{%- endif -%}

{%- if color == "#a28ae5" -%}
Further examination/ need to define
{%- endif -%}

{%- endmacro -%}

{% persist "annotations" %}

{%-
    set zoteroColors = {
	    "#2ea8e5": "blue",
        "#5fb236": "green",
        "#a28ae5": "purple",
        "#ff6666": "red",
        "#ffd400": "yellow",
        "#f19837": "orange",
        "#aaaaaa": "grey",
        "#e56eee": "magenta"
    }
-%}

{%-
   set colorHeading = {
		"blue": "ℹ Background information, Prerequisites",
		"green": "❓ Assumptions, Questions, Goals, Problems",
		"purple": "📊 Main findings, Results, Conclusions",
		"red": "🧪Experimental details or Methods",
		"yellow": "⭐ Interesting point, Facts, Relevant for my research",
		"orange": "⚠️ Disagree with author/ Limitations",
		"grey": "📅 Vocabulary, Names, Dates, Definitions",
		"magenta": "📄 Important references"
   }
-%}

{%- macro calloutHeader(type) -%}
    {%- switch type -%}
        {%- case "highlight" -%}
        Highlight
        {%- case "image" -%}
        Image
        {%- default -%}
        Note
    {%- endswitch -%}
{%- endmacro %}

{%- set newAnnot = [] -%}
{%- set newAnnotations = [] -%}
{%- set annotations = annotations | filterby("date", "dateafter", lastImportDate) %}

{% if annotations.length > 0 %}

*Imported: {{importDate | format("YYYY-MM-DD HH:mm")}}*

{%- for annot in annotations -%}

    {%- if annot.color in zoteroColors -%}
        {%- set customColor = zoteroColors[annot.color] -%}
    {%- elif annot.colorCategory|lower in colorHeading -%}
    	{%- set customColor = annot.colorCategory|lower -%}
    {%- else -%}
	    {%- set customColor = "other" -%}
    {%- endif -%}

    {%- set newAnnotations = (newAnnotations.push({"annotation": annot, "customColor": customColor}), newAnnotations) -%}

{%- endfor -%}

{%- for color, heading in colorHeading -%}
{%- for entry in newAnnotations | filterby ("customColor", "startswith", color) -%}
{%- set annot = entry.annotation -%}

{%- if entry and loop.first %}
# {{colorHeading[color]}}
{%- endif %}

> [!quote{% if annot.color%}|{{annot.color}}{% endif %}] {{calloutHeader(annot.type)}} 
{%- if annot.annotatedText %}
{{annot.annotatedText|nl2br}}  {% if annot.hashTags %}{{annot.hashTags}}{% endif -%}
{%- endif %}
[p. {{annot.pageLabel}}](zotero://open-pdf/library/items/{{annot.attachment.itemKey}}?page={{annot.pageLabel}}&annotation={{annot.id}})

{%- if annot.imageRelativePath %}
> ![[{{annot.imageRelativePath}}]]
{%- endif %}

{%- if annot.ocrText %}
> {{annot.ocrText}}
{%- endif %}

{%- if annot.comment %}
> - **{{annot.comment|nl2br}}**
{%- endif -%}

{%- endfor -%}
{%- endfor -%}
{% endif %}
{% endpersist %}

---


