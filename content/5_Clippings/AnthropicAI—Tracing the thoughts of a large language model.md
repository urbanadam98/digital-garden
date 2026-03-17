---
title: Tracing the thoughts of a large language model
source: https://www.anthropic.com/news/tracing-thoughts-language-model
author:
  - "[[@AnthropicAI]]"
published:
created: 2025-04-02
description: "Anthropic's latest interpretability research: a new microscope to understand Claude's internal mechanisms"
tags:
  - clippings
  - baby
  - AI
updated: 2026-02-24_18:52
---
---
**Links**:

**Tags:** [[Bibliography]]; [[AI a věda]]

**Status:**

---

>[!seealso] [Link](https://www.anthropic.com/news/tracing-thoughts-language-model)


# Notes

They arrive inscrutable to us, the model’s developers. This means that we don’t understand how models do most of the things they do.

Our method sheds light on a part of what happens when Claude responds to these prompts,

These findings aren’t just scientifically interesting—they represent significant progress towards our goal of understanding AI systems and making sure they’re reliable

Transparency into the model’s mechanisms allows us to check whether it’s aligned with human values—and whether it’s worthy of our trust.

How does this multilingual ability work? Is there a separate "French Claude" and "Chinese Claude" running in parallel, responding to requests in their own language? Or is there some cross-lingual core inside?

We investigate this by asking Claude for the "opposite of small" across different languages, and find that the same core features for the concepts of smallness and oppositeness activate, and trigger a concept of largeness, which gets translated out into the language of the question.

This provides additional evidence for a kind of conceptual universality—a shared abstract space where meanings exist and where thinking can happen before being translated into specific languages