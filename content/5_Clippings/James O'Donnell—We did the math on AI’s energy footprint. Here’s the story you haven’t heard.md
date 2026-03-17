---
title: We did the math on AI’s energy footprint. Here’s the story you haven’t heard.
source: https://www.technologyreview.com/2025/05/20/1116327/ai-energy-usage-climate-footprint-big-tech/
author:
  - "[[James O'Donnell]]"
published: 2025-05-20
created: 2025-07-14
description: The emissions from individual AI text, image, and video queries seem small—until you add up what the industry isn’t tracking and consider where it’s heading next.
tags:
  - clippings
  - baby
cover:
updated: 2026-03-11_09:52
---
---
**Links**:

**Tags:**

**Status:**

---

>[!seealso] [Link](https://www.technologyreview.com/2025/05/20/1116327/ai-energy-usage-climate-footprint-big-tech/)


# Notes

This isn’t simply the norm of a digital world. It’s unique to AI, and a marked departure from Big Tech’s electricity appetite in the recent past. From 2005 to 2017, the amount of electricity going to data centers remained quite flat thanks to increases in efficiency, despite the construction of armies of new data centers to serve the rise of cloud-based online services, from Facebook to Netflix. In 2017, AI began to change everything. Data centers started getting built with energy-intensive hardware designed for AI, which led them to double their electricity consumption by 2023. The [latest reports](https://eta-publications.lbl.gov/sites/default/files/2024-12/lbnl-2024-united-states-data-center-energy-usage-report.pdf) show that 4.4% of all the energy in the US now goes toward data centers.

According to [new projections](https://www.energy.gov/articles/doe-releases-new-report-evaluating-increase-electricity-demand-data-centers) published by Lawrence Berkeley National Laboratory in December, by 2028 more than half of the electricity going to data centers will be used for AI. At that point, AI alone could consume as much electricity annually as 22% of all US households.

Companies building and deploying AI models are largely quiet when it comes to answering a central question: Just how much energy does interacting with one of these models use? And what sorts of energy sources will power AI’s future?

ChatGPT is now estimated to be the fifth-most visited website in the world, just after Instagram and ahead of X.

a time-consuming and expensive process—it’s estimated that training OpenAI’s GPT-4 took over $100 million and consumed 50 gigawatt-hours of energy, enough to power San Francisco for three days.

As conversations with experts and AI companies made clear, inference, not training, represents an increasing majority of AI’s energy demands and will continue to do so in the near future. It’s now estimated that 80–90% of computing power for AI is used for inference.

At each of these centers, AI models are loaded onto clusters of servers containing special chips called graphics processing units, or GPUs, most notably a particular model made by Nvidia called the H100.

Wired close together with these chips are CPUs (chips that serve up information to the GPUs) and fans to keep everything cool.

They’re then connected online, just waiting for you to ping them with a question.

Factors like which data center in the world processes your request, how much energy it takes to do so, and how carbon-intensive the energy sources used are tend to be knowable only to the companies that run the models.

Without more disclosure from companies, it’s not just that we don’t have good estimates—we have little to go on at all.

So for now, measuring leading open-source models (and adding estimates for all these other pieces) gives us the best picture we have of just how much energy is being used for a single AI query.

However, keep in mind that the ways people use AI today—to write a grocery list or create a surrealist video—are far simpler than the ones we’ll use in the autonomous, agentic future that AI companies are hurling us toward. More on that later.

The smallest model in our Llama cohort, Llama 3.1 8B, has 8 billion parameters

the model required about 57 joules per response, or an estimated 114 joules when accounting for cooling, other computations, and other demands. This is tiny—about what it takes to ride six feet on an e-bike, or run a microwave for one-tenth of a second.

he largest of our text-generation cohort, Llama 3.1 405B, has 50 times more parameters.

On average, this model needed 3,353 joules, or an estimated 6,706 joules total, for each response. That’s enough to carry a person about 400 feet on an e-bike or run the microwave for eight seconds.

The largest model we tested has 405 billion parameters, but others, such as DeepSeek, have gone much further, with over 600 billion parameters. The parameter counts for closed-source models are not publicly disclosed and can only be estimated. GPT-4 is [estimated](https://semianalysis.com/2023/07/10/gpt-4-architecture-infrastructure/) to have over 1 trillion parameters.

Simple prompts, like a request to tell a few jokes, frequently used nine times less energy than more complicated prompts to write creative stories or recipe ideas.

AI models that generate images and videos work with a different architecture, called diffusion. Rather than predicting and generating words, they learn how to transform an image of noise into, let’s say, a photo of an elephant.

The energy required by a given diffusion model doesn’t depend on your prompt

The energy requirement instead depends on the size of the model, the image resolution, and the number of “steps” the diffusion process takes (more steps lead to higher quality but need more energy).

one of the best is CogVideoX, made by a Chinese AI startup called Zhipu AI and researchers from Tsinghua University in Beijing.

The new model uses more than 30 times more energy on each 5-second video: about 3.4 million joules, more than 700 times the energy required to generate a high-quality image. This is equivalent to riding 38 miles on an e-bike, or running a microwave for over an hour.

It’s fair to say that the leading AI video generators, creating dazzling and hyperrealistic videos up to 30 seconds long, will use significantly more energy. As these generators get larger, they’re also adding features that allow you to tweak particular elements of videos and stitch multiple shots together into scenes—all of which add to their energy demands.

Let’s say you’re running a marathon as a charity runner and organizing a fundraiser to support your cause. You ask an AI model 15 questions about the best way to fundraise.

Then you make 10 attempts at an image for your flyer before you get one you are happy with, and three attempts at a five-second video to post on Instagram.

You’d use about 2.9 kilowatt-hours of electricity—enough to ride over 100 miles on an e-bike (or around 10 miles in the average electric vehicle) or run the microwave for over three and a half hours.

We don’t know how many parameters are in OpenAI’s newest models, how many of those parameters are used for different model architectures, or which data centers are used and how OpenAI may distribute requests across all these systems.

[AI Energy Score](https://huggingface.co/AIEnergyScore)

Most electrical grids around the world are still heavily reliant on fossil fuels. So electricity use comes with a climate toll attached.

That means data centers can’t rely on intermittent technologies like wind and solar power, and on average, they tend to use dirtier electricity.

Part of the reason is that data centers currently happen to be clustered in places that have dirtier grids on average, like the coal-heavy grid in the mid-Atlantic region that includes Virginia, West Virginia, and Pennsylvania. They also run constantly, including when cleaner sources may not be available.

[not approved](https://www.theguardian.com/us-news/2025/apr/09/elon-musk-xai-memphis)

his intensity varies widely across regions. The US grid is fragmented, and the mixes of coal, gas, renewables, or nuclear vary widely. California’s grid is far cleaner than West Virginia’s, for example.

Time of day matters too. For instance, data from April 2024 shows that California’s grid can swing from under 70 grams per kilowatt-hour in the afternoon when there’s a lot of solar power available to over 300 grams per kilowatt-hour in the middle of the night.

ChatGPT is now [estimated](https://www.similarweb.com/top-websites/) to be the fifth-most visited website in the world, just after Instagram and ahead of X. In December, OpenAI said that ChatGPT receives 1 billion messages every day, and after the company launched a new image generator in March, it [said](https://x.com/bradlightcap/status/1907810330018726042/?rw_tt_thread%3DTrue) that people were using it to generate 78 million images per day, from Studio Ghibli–style portraits to pictures of themselves as Barbie dolls.

One billion of these every day for a year would mean over 109 gigawatt-hours of electricity, enough to power 10,400 US homes for a year. If we add images and imagine that generating each one requires as much energy as it does with our high-quality image models, it’d mean an additional 35 gigawatt-hours, enough to power another 3,300 homes for a year. This is on top of the energy demands of OpenAI’s other products, like video generators, and that for all the other AI companies and startups.

But here’s the problem: These estimates don’t capture the near future of how we’ll use AI. In that future, we won’t simply ping AI models with a question or two throughout the day, or have them generate a photo. Instead, leading labs are racing us toward a world where AI “agents” perform tasks for us without our supervising their every move. We will speak to models in voice mode, chat with companions for [2 hours a day](https://www.technologyreview.com/2025/03/04/1112768/inside-the-wild-west-of-ai-companionship/), and point our phone cameras at our surroundings in video mode. We will give complex tasks to so-called “reasoning models” that work through tasks logically but have been [found to require](https://www.linkedin.com/posts/sashaluccioniphd_i-asked-qwen3-8b-to-think-it-answered-activity-7323068947182874624-OI6j/) 43 times more energy for simple problems, or “deep research” models that spend hours creating reports for us. We will have AI models that are “personalized” by training on our data and preferences.

Data centers in the US used somewhere around 200 terawatt-hours of electricity in 2024, roughly what it takes to power Thailand for a year. AI-specific servers in these data centers are estimated to have used between 53 and 76 terawatt-hours of electricity. On the high end, this is enough to power more than 7.2 million US homes for a year.

They found that discounts utility companies give to Big Tech can raise the electricity rates paid by consumers. In some cases, if certain data centers fail to attract the promised AI business or need less power than expected, ratepayers could still be on the hook for subsidizing them. A 2024 [report](https://jlarc.virginia.gov/pdfs/reports/Rpt598.pdf) from the Virginia legislature estimated that average residential ratepayers in the state could pay an additional $37.50 every month in data center energy costs.

“It’s not clear to us that the benefits of these data centers outweigh these costs,” says Eliza Martin, a legal fellow at the Environmental and Energy Law Program at Harvard and a coauthor of the research. “Why should we be paying for this infrastructure? Why should we be paying for their power bills?”