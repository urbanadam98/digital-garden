---
created: 2025-11-03_13:23
updated: 2026-02-24_18:51
geometry:
  - top=3cm
  - bottom=3cm
  - left=2.5cm
  - right=2.5cm
tags:
  - adult
  - NTK
  - AI
---


## SLIDE 1 - Opening Slide



**Adam:** Good morning everyone, and welcome to today's webinar on AI Essentials for Academia. I'm really excited to have you here with me today.

---

## SLIDE 2 - Title Slide: AI Essentials for Academia

**Adam:** My name is Adam Urban, and I work together with my colleague Eliška Skládalová. Both of us are actively engaged in academia while also working from a librarian's perspective, which gives us a unique vantage point. We've been using AI tools for over a year now, and we're still in regular contact with students and researchers like yourselves. Through this experience, I've realized just how valuable some structured guidance can be when approaching these powerful tools.

Today's webinar is designed specifically for early career researchers, students, and PhD candidates who want to understand how to use AI effectively and responsibly in their academic work. I'm going to share what I've learned through trial and error so that you can avoid some of the pitfalls I encountered along the way.

---

## SLIDE 3 - Learning Goals

**Adam:** Before we dive in, let me outline what I hope you'll take away from this session today. We have three main learning goals.

First, you'll gain a solid understanding of the fundamentals of AI. This means understanding what AI actually is, what it can and cannot do, and what its limitations are when applied to academic work. 

Second, I want you to recognize the importance of what we call AI literacy. This is about developing the ability to critically evaluate the content that AI generates and learning how to use these tools effectively.

And third, we'll navigate the ethical dimensions of AI use together. This includes understanding what responsible AI use looks like, how it relates to academic integrity, and what your institution's policies might require of you. My colleague Eliška will be covering this aspect in more detail in the second part of our webinar.

%%These three pillars work together. You can't use AI effectively without understanding how it works, you can't use it responsibly without being able to critically evaluate it, and you can't maintain your academic integrity without understanding the ethical implications. So everything we cover today builds on itself.%%

---

## SLIDES 4-6 - Interactive Polling Questions

**Adam:** Now, before we continue, I'd like to know a bit more about you, our audience. I have three quick polling questions. These will help me tailor my examples and discussion to your specific context.

*[Display Slide 4]*

First, what is your academic affiliation? Please take a moment to respond in the poll.

*[Pause for responses, acknowledge variety]*

Thank you. Now, the second question...

*[Display Slide 5]*

What level of study are you at? Are you undergraduate students, master's students, PhD candidates, or perhaps postdocs?

*[Pause for responses]*

Excellent, and one more...

*[Display Slide 6]*

What is your research field? I know we have a diverse group here today, and that's actually wonderful because AI tools work quite differently across disciplines, which is something we'll be discussing.

*[Acknowledge responses]*

Thank you for participating in the polls. It's really helpful to see the diversity in this room. As I mentioned, AI's usefulness varies significantly across different fields, so as we go through the material, try to think about how each concept applies specifically to your discipline.

---

## SLIDE 7 - AI and Its Place in Research and Education

**Adam:** Now let's get into the substance of our discussion. We need to talk about AI's place in research and education because there's a lot of hype around these tools, but also some confusion about what they're actually good for.

Let me be clear from the start: AI is a great tool that can genuinely enhance your research productivity and even improve the quality of your output. But like any tool, it's only as good as the person using it, and it's only effective when applied to the right tasks.

So let's break this down. What is AI actually good for in academic contexts?

First, AI serves as a tool for enhancing research efficiency. It can help you process information faster, organize your thoughts, and work through ideas more quickly than you might on your own. Think of it as an amplifier for your existing capabilities.

Second, with specialized tools that we'll mention later, AI can be a great addition to traditional literature reviews. Notice I said "addition to," not "replacement for." Tools like Research Rabbit or Scite can help you map the scholarly landscape, identify connections between papers, and find relevant sources you might have missed.

Third, tools like DeepL and even chatbots can function as writing tutors for your academic writing. They can help you refine your expression, check your grammar in languages you're less comfortable with, or even suggest alternative ways to phrase complex arguments.

And for those of you who become more experienced with AI, you can even create custom prompts and workflows that function almost like your own research assistant, tailored to your specific needs and research questions.

But now, let's flip the coin and look at what AI is not so good at, because this is equally important. These limitations are crucial, so please pay close attention.

AI still cannot replace traditional search engines. This is really important to understand. Traditional search engines like Google Scholar provide you with a raw index of information from their databases. They point you to actual sources. AI tools, on the other hand, generate outputs based on patterns in their training data, which can lead to inaccuracy. They don't actually "know" what's in the latest journal articles unless that information was in their training data.

AI tools are still imperfect and they hallucinate. We'll talk more about why this happens in a moment.

Now, here's the most important principle of academic work: AI should never replace our critical thinking and intellectual work. It should serve as an addition to it, as a support structure, but the thinking must still come from you. Your dissertation or thesis needs to represent your intellectual contribution, not the AI's pattern matching.

And finally, we as users should always have control over the tool, not the other way around. You're the expert in your field, even if you're still developing that expertise. The AI is simply a tool that follows instructions. You need to remain in the driver's seat.

---

## SLIDE 8 - Large Language Models (LLMs)

**Adam:** Now let's take a look at the technical side of AI. I'm not going to turn this into a computer science lecture, but I want to give you enough understanding of how these tools work that you can use them intelligently.

Most of the AI tools you'll use for academic work are built on something called Large Language Models, or LLMs. You can think of an LLM as the brain of the tool. This brain has been trained on massive datasets containing textual data, images, charts, and all sorts of other information. This training creates what we might call the "knowledge" of the tool, though as we'll discuss, this isn't knowledge in the human sense.

Currently, there are several well-known models that you should be aware of. ChatGPT uses models developed by OpenAI, with GPT-5 being the latest major version. Google has developed Gemini, and Meta has created the Llama models, with Llama 4 being the newest version.

Now, here's something important to understand: these models come in different versions. For example, OpenAI offers both GPT-5 Pro and GPT-5 mini. The Pro version is more powerful and can handle more complex tasks, but it's also more expensive to run. The mini version is faster and more economical but less capable for complex reasoning.

What's also interesting is that different tools can use the same underlying model. Both ChatGPT and Microsoft Copilot, for instance, use GPT language models, but they're packaged differently and optimized for different tasks.


**Adam:** Great question. It matters because when you use specialized academic tools, many of them are built on top of these same models. If you learn to work effectively with ChatGPT, for instance, you're building skills that transfer to other tools. You're learning how to communicate with these language models generally, not just with one specific application.

---

## SLIDE 9 - Conversational and Generative AI

**Adam:** Now, let's talk about what happens when you actually interact with these tools. We as users don't directly access those language models I just mentioned. Instead, we interact with what's called Generative AI, which you can think of as the interface or the body of the tool.

As the name suggests, generative AI generates outputs. But how does it do this? Here's where it gets interesting. These tools work by predicting the next word in a sequence, based on the patterns they learned from their training data and probability estimations. They're working with something called tokens within their dataset.

You can think of it as a bit like autocomplete on your phone, but vastly more sophisticated. When you start typing a message on your phone, it suggests the next word based on common patterns. Generative AI does something similar but at a much more complex level, considering context, grammar, style, and many other factors.

However, this approach has a fundamental limitation. Because these tools are essentially making educated guesses about what comes next, they don't truly understand the context in the way humans do. This is why they can provide misleading information or make factual mistakes. In the AI field, we call these errors "hallucinations" because the AI confidently generates information that seems plausible but is actually incorrect or completely fabricated.

Now, what influences the accuracy of these outputs? Several factors come into play.

First, the specific LLM matters. GPT models might perform differently than Gemini models for the same task.

Second, the version of the LLM matters significantly. GPT-5, which was released in 2025, is much more evolved than GPT-4o from 2022. It has been trained on more data, with better training techniques, and has learned from its predecessors' mistakes.

Third, language plays a crucial role. These models work much better in English than in most other languages, simply because there's far more English training data available. If you're working in Czech, for instance, you'll likely notice more limitations.

And finally, your prompt engineering matters. How you ask your question, how you structure your request, and how much context you provide all significantly impact the quality of the response you'll receive. We'll spend considerable time on this aspect later in the webinar.

---

## SLIDE 10 - Are AI Tools Intelligent (or Not)?

**Adam:** This brings us to a fundamental question that people have been debating since these tools emerged: Are AI tools actually intelligent, or not?

Let me share two thought experiments that I think really illuminate this question.

The first is called the Turing Test, developed by Alan Turing back in the 1940s. The idea is simple: a human questioner tries to distinguish between a computer and a human through conversation. If there's no qualitative difference in their responses that the questioner can detect, we might say the computer has passed the test and could be considered intelligent.

Many modern AI tools can pass the Turing Test in certain contexts. They can hold conversations that seem genuinely intelligent. But does that mean they truly are intelligent?

This is where the second thought experiment comes in, and I find this one particularly illuminating for understanding what's really happening inside these AI systems.

It's called the Chinese Room Argument, proposed by philosopher John Searle in the 1980s. Imagine a chatbot sealed in a room. Messages in Chinese are slipped under the door. The chatbot doesn't speak or understand Chinese, but it has a comprehensive Chinese dictionary and grammar book. Using these tools, it can decipher the incoming message, translate it to English, formulate a response, translate that back to Chinese, and send it back out.

From the outside, it appears that someone in the room understands Chinese. The responses are coherent and appropriate. But does the chatbot actually understand Chinese? The answer, according to Searle, is no. The chatbot is simply following instructions mechanically, matching patterns according to rules, without any genuine understanding of meaning.


**Adam:** These tools are blindly following instructions given by their creators and developers. They're matching patterns, predicting likely sequences, but no genuine intellectual work or proper understanding is taking place in the human sense.

Now, I'm not saying these tools aren't useful or even remarkable. They absolutely are. But it's crucial to understand that they're not actually thinking or understanding in the way we do. They're sophisticated pattern-matching systems, and recognizing this helps us use them appropriately and maintain realistic expectations about what they can and cannot do.

---

## SLIDES 11-12 - Constant Evolution

**Adam:** Now, here's what makes working with AI both exciting and somewhat demanding: these tools are constantly evolving. Let me show you a concrete example of how much things have changed in just a couple of years.

In 2023, I asked an AI image generator to create a baroque painting of the National Library of Technology in Prague. The result was, well, let's be generous and call it impressionistic. The tool struggled with the architectural details, the style wasn't particularly baroque, and the overall composition was rather chaotic.

Fast forward to October 2025, just a couple of months ago, and I gave the exact same prompt. The difference is remarkable. The image is far more coherent, the baroque style is much more authentic, and the architectural elements are considerably more accurate.

But here's what's really interesting to me as someone who works with these tools regularly: it's not just the quality of the output that has improved. It's the way the chatbot operates. Even though I gave it simple instructions, the actual prompt that was used behind the scenes was much more sophisticated.

Let me show you what I mean. When I asked for the baroque painting, the chatbot didn't just pass my words directly to the image generation system. Instead, it analyzed my request, identified key elements like "baroque style" and "National Library of Technology in Prague," refined these into more specific visual instructions, and then generated the image based on this enhanced prompt.

You can see the technical details here showing the actual prompt that was constructed. The chatbot essentially acted as a translator between my casual request and the technical requirements of the image generation system.


**Adam:** The point I'm making is this: you should understand the tool before you start using it for serious academic work. These systems are becoming more sophisticated not just in their outputs, but in how they interpret and process your requests. If you don't understand what's happening under the hood, you can't effectively guide the tool or critically evaluate what it produces.

This constant evolution also means that we must continuously educate ourselves if we want to keep up. The AI landscape is changing rapidly. Tools that were cutting-edge six months ago might now be outperformed by newer versions. Techniques that worked well last year might be less effective now, or there might be better approaches available.

This is both exciting and demanding, but it's the reality of working with these technologies in their current stage of development.

---

## SLIDE 13 - Section Title: AI Literacy

**Adam:** Now we're going to transition into discussing AI literacy, which is one of our core learning goals for today.

---

## SLIDE 14 - AI Literacy

**Adam:** So what exactly is AI literacy? Let me start with a formal definition, and then we'll break it down into practical terms.

According to Long and Magerko, AI literacy is "a set of competencies that enables individuals to critically evaluate AI technologies, communicate and collaborate effectively with AI, and use AI as a tool online, at home, and in the workplace."

Now, what does this mean for you as academic users? Here's the challenge: due to the unique nature of AI capabilities, no traditional user manual exists. You can't simply open a handbook and follow step-by-step instructions the way you would with Python or SPSS.

Instead, developing AI literacy means you need to learn several things simultaneously. You should know how to use the AI tool effectively, understanding its interface and capabilities. You need to be able to evaluate the output it produces, determining whether it's accurate, relevant, and appropriate for your purposes. And critically, you must understand the shortcomings and risks associated with these tools so you can use them responsibly.

The learning experience often follows what's called the Dunning-Kruger curve, and I think many of you might recognize yourselves somewhere on this journey. I certainly recognized myself in this pattern.

At point one, when you first start using AI, you might feel like you've discovered this almighty tool that knows everything. You ask it questions and it gives you confident, detailed answers. It's impressive, and you might think, "This is going to solve all my research problems!"

Then you reach point two, where the tool helps you make some predictions or complete some tasks, and you're reinforcing that positive initial impression.

But then comes point three, and this is crucial. You start noticing hallucinations. The AI confidently tells you something that's completely wrong, or it cites sources that don't exist, or it completely misunderstands your field's specific terminology. This is a critical point, and unfortunately, many people abandon AI use here. They feel betrayed by the tool and decide it's not trustworthy at all.

However, if you want to use AI for serious academic work, you push through this disappointment and keep learning. This brings you to point four, where you start using the tool more systematically and analytically. You begin saving prompts that work well, identifying specific tasks where AI excels and tasks where it fails, and developing a more nuanced understanding of its capabilities.

Eventually, if you persist, you reach point five. This is where we can say you're truly AI literate. At this stage, you know how to use the tool effectively for your specific purposes. You understand what's happening under the hood, at least conceptually. You know which tasks are appropriate for AI assistance and which aren't. You can evaluate outputs critically and identify problems. And crucially, you understand how to use AI responsibly and you fully recognize its shortcomings.

The key insight here is that everyone goes through this journey. I've gone through it, and you'll go through it too if you engage seriously with these tools. There are no shortcuts. You have to put in the time, make mistakes, learn from them, and gradually build your competency. But the good news is that once you develop this literacy, it transfers across different AI tools because you understand the underlying principles.

---

## SLIDE 15 - Limits of Artificial Intelligence Capabilities

**Adam:** Now let's talk about something really important: the limits of what AI can actually do. This is where that AI literacy we just discussed becomes practical.

AI capabilities don't form a neat, straight boundary. Instead, they form what researchers call a "jagged frontier." This image illustrates this concept beautifully. Some tasks fall well within AI's capabilities and are performed easily and well. Other tasks, which might seem similar to us, fall outside this frontier and AI struggles with them significantly or fails entirely.

For example, chatbots are generally quite strong at textual analysis, recognizing patterns in writing, and generating coherent text. But they're surprisingly weak at certain types of logical reasoning that seem simple to humans.

There's a famous example that illustrates this perfectly. People were asking AI how many R's are in the word "strawberry." The correct answer is three, but many AI models initially struggled with this simple counting task. Yet these same models could write complex essays about agricultural economics or the history of strawberry cultivation.

This demonstrates the jagged nature of these capabilities. The frontier isn't where we intuitively expect it to be.

Now, this concept is directly transferable to academia and academic disciplines. AI can be incredibly helpful and powerful in some disciplines, yet do a rather poor job in others. This variation is influenced mainly by two factors.

First, how well is your discipline represented in the training data? If there's extensive high-quality text about your field available publicly, the AI will perform better. Fields with more online publications, more discussion forums, more textbooks available digitally tend to be better represented.

Second, what specific task are you trying to accomplish? Even within a well-represented field, some tasks align better with AI's capabilities than others.

For instance, if you're in computer science working with Python, AI tools can be remarkably helpful with code generation and debugging because there's massive amounts of Python code in their training data. But if you're working in a specialized subfield of anthropology studying a particular indigenous community, there might be very limited training data about your specific research context, so AI will be less helpful.

Once you understand where these boundaries are for your specific discipline and research tasks, you can use AI in a genuinely productive way. You'll know when to lean on it heavily and when to rely primarily on traditional methods.

This understanding prevents frustration and helps you set realistic expectations about what these tools can contribute to your work.

---

## SLIDE 16 - AI: A Good Servant but a Bad Master (Title Slide)

**Adam:** This brings us to a principle that should guide all of your AI use, both now and in the future. It's captured in this simple phrase: AI is a good servant but a bad master.

---

## SLIDE 17 - AI: A Good Servant but a Bad Master (Visualization)

**Adam:** Let me explain what this means in practice using this visualization.

When you maintain control over AI and use it as a tool to support your work, it can be tremendously valuable. It can help you brainstorm ideas, organize your thoughts, refine your writing, check your reasoning, explore different perspectives, and work more efficiently. In this role, as a servant to your intellectual goals, AI enhances your capabilities.

However, if you let AI take control, if you become overly dependent on it or start treating its outputs as authoritative without critical examination, problems quickly emerge. You might lose your own voice in your writing. You might accept incorrect information without verification. You might let AI's suggestions override your own expert judgment. Your work might become generic and lack the originality and critical thinking that makes academic work valuable.

The distinction is crucial. You should be directing the AI, not the other way around. You decide what questions to ask, what tasks to assign, what outputs to use and what to discard. You evaluate whether the AI's contribution is actually helpful or whether it's leading you astray. You remain the expert, the critical thinker, the scholar. The AI is simply a tool at your disposal.

I actually created this visualization using Claude AI to demonstrate this point. That's a perfect example of appropriate AI use. I had a concept I wanted to visualize. I provided the sketch and instructions, used AI to create the technical implementation with D3.js library, but the intellectual work—the concept, the message, the purpose—all came from me. The AI was a good servant, helping me realize my vision more efficiently than if I'd had to code it all from scratch.

---

## SLIDE 18 - Communicating with Chatbots (Section Title)

**Adam:** Now we're going to get very practical. Let's talk about how you actually communicate with these chatbots effectively. This is where everything we've discussed starts to become actionable.

---

## SLIDE 19 - Prompt Engineering for Academic Work

**Adam:** The skill of designing and refining prompts to achieve optimal and accurate responses is called prompt engineering. This is an absolutely essential skill if you want to work effectively with AI tools.

Here's the fundamental principle: better prompting equals better results. It really is that simple. These tools respond to the instructions you give them, and if your instructions are vague, incomplete, or poorly structured, you'll get vague, incomplete, or poorly structured outputs.

There's an old saying in computer science: "garbage in, garbage out." This applies perfectly to AI. If you give the AI garbage prompts, you'll get garbage results. But if you give it well-crafted, clear, detailed prompts, you'll get significantly better outputs.

Interestingly, working on your prompt engineering actually enhances your own writing skills. It forces you to be clear, concise, and precise in how you express what you want. You have to think about your requirements explicitly, break down complex tasks into steps, and communicate your expectations effectively. These are all valuable skills that transfer to your academic writing more generally.

More specific we are, the less generic answer we get.

---

## SLIDE 20 - Prompting Frameworks

**Adam:** Now, you might be thinking, "That's great, but how do I actually create good prompts?" This is where prompting frameworks come in.

A prompting framework is essentially a set of steps or a template for creating instructions. Think of it as a recipe for writing effective prompts. Just as a recipe guides you through cooking a dish, a framework guides you through creating a prompt that will get you the results you need.

Why use frameworks? They give you much more control over the output. Instead of hoping the AI understands what you want, you're explicitly structuring your request to cover all the important elements. They also help with reproducibility. If you find a prompt structure that works well for a particular type of task, you can reuse and adapt it.

Here's the definition from the Learn Prompting resource, which is excellent by the way: "A prompt, typically a text, is the input you provide when interfacing with an AI model. The prompt serves as a set of instructions the model uses to predict the desired response."

The key word there is "instructions." You're instructing the AI, and frameworks help you give complete, clear instructions.

Now, I should mention that there are many different frameworks out there. Some are very simple with just three or four elements, others are more complex. I encourage you to explore different frameworks, see which ones work for your purposes, and ideally refine them to create your own personal framework that matches your specific needs and working style.

For learning more about this, I highly recommend the Learn Prompting website, which has comprehensive guides on different techniques and frameworks.

---

## SLIDE 21 - CREATE Framework

**Adam:** Let me show you one specific framework that works particularly well for academic purposes. It's called the CREATE framework, developed by someone named Birss.

CREATE is an acronym, and each letter represents a different element you should include in your prompt. Let me walk through what each component means, and I'll use the example shown here about drafting a conference abstract.

C stands for Character. This is where you define who the AI should act as. For academic work, you might say, "You are an experienced researcher with expertise in organizational theory, specializing in institutional analysis." You're giving the AI a role and a perspective.

Why does this matter? Because AI models actually perform differently depending on what role you assign them. If you tell them to act as an expert, they'll draw on more sophisticated patterns in their training data. It's like the difference between asking a question to a fellow PhD student versus asking your supervisor. You'd frame things differently and expect different levels of response.

R stands for Request. This is your actual task. "Your task is to assist in drafting a conference abstract that highlights the theoretical contributions and preliminary findings of a research project focused on institutional isomorphism in nonprofit organizations."

Notice how specific this is. It's not just "write an abstract." It specifies what the abstract should highlight and gives context about the research focus.

E stands for Examples. This is where you provide sample structure or format. In this case, we're showing the AI what an abstract typically includes: an introduction, research questions, methods, findings, and contributions. You're teaching the AI the genre conventions.

A stands for Adjustments. This is where you specify style, length, tone, and other refinements. "Make the abstract concise, 300 words, avoiding jargon but maintaining academic rigor. Ensure smooth transitions between sections and include a compelling closing statement linking the findings to broader debates."

These details matter tremendously. They prevent the AI from going off in unwanted directions and ensure the output matches your needs.

T stands for Type of output. Be explicit about format. "The output should be a 300-word abstract, written in paragraph form, suitable for submission to an academic conference focusing on organizational studies."

And finally, E stands for Extras. This is where you add any additional requirements or optional elements. "Add an optional sentence at the end suggesting potential future directions for research. Highlight any interdisciplinary relevance to disciplines such as sociology or management studies."

 For complex academic tasks, like drafting abstracts, developing research proposals, analyzing theoretical frameworks, or generating literature review outlines, using a framework like CREATE will dramatically improve your results. The extra minute or two you spend crafting a structured prompt will save you much more time in revision and refinement of the output.

And here's the thing: as you practice with frameworks, it becomes second nature. You'll start automatically thinking about character, examples, and adjustments without having to consciously reference the acronym. It becomes part of your working process.

---

## SLIDES 22-23 - Interactive Polling Questions

**Adam:** Before we continue, let's pause for two more quick questions to understand your experience with AI.

*[Display Slide 22]*

How have you used AI in your research so far? Please share in the poll.

*[Pause for responses, acknowledge variety]*

Thank you. It's interesting to see the range of applications. Some of you are already using it extensively, others are just beginning to explore it.

*[Display Slide 23]*

And one more question: How often do you use some kind of AI tool?

*[Pause for responses]*

This is really helpful information. I can see that usage varies quite a bit among you, which is exactly why I wanted to cover both fundamental concepts and more advanced techniques today.

---

## SLIDE 24 - AI for Academic Purposes

**Adam:** Now let's talk about the practical applications of AI specifically for academic purposes. But before we dive into specific tools and uses, I want to emphasize something absolutely critical.

Artificial intelligence is a tool, and you are ultimately responsible for anything you produce using it. This cannot be overstated. If you submit work that contains AI-generated errors, you're responsible for those errors. If you use AI in ways that violate your institution's policies, you're responsible for those violations. The AI isn't accountable, you are.

With that fundamental principle established, let's explore what AI can actually help you with in your academic work.

First, grammar and style checking. Tools like Writefull and DeepL are excellent for this purpose. They can help you refine your writing, especially if you're writing in a language that's not your native tongue. DeepL, in particular, has become remarkably good at capturing nuance in translations and can help you express complex ideas more clearly.

Second, text analysis. Tools like ChatGPT and NotebookLM can help you analyze and synthesize large amounts of text. If you have a stack of interview transcripts or a collection of documents that you need to make sense of, these tools can help you identify patterns, themes, and connections that might take you much longer to find manually.

Third, mapping and literature searching. This is where specialized tools like Scite and Research Rabbit become valuable. These tools can help you visualize how different papers relate to each other, identify key citations, and discover relevant literature you might have missed. They're not replacements for traditional database searches, but they're excellent complements.

And fourth, brainstorming. Sometimes you're stuck and need to think through ideas from different angles. Chatbots can be useful sounding boards for this. You can test out ideas, ask for alternative perspectives, or use them to challenge your assumptions.

Now, there are excellent resources if you want to learn more about specific tools. We've included references here to articles about AI tools for research and tools to support writing. There's also a particularly good piece by Mollick from 2024 titled "15 Times to Use AI, and 5 Not to," which provides very practical guidance about appropriate and inappropriate uses.

The key is to be strategic. Don't use AI for everything, but do use it where it genuinely adds value to your work. And always, always verify and critically evaluate what the AI produces.

---

## SLIDE 25 - Academic Writing in the Era of AI

**Adam:** Now we need to have a frank conversation about academic writing in this era of AI availability. The landscape is changing, and we need to acknowledge that reality.

Research by Kwan and others has shown that junior researchers like yourselves are generally more open to using AI than more established scholars. This makes sense. You're digital natives who grew up with rapidly evolving technology. You're more willing to experiment with new tools.

But here's what's important to understand: the change in academic writing practices is gradual but inevitable. AI tools are not going away. They're going to become more sophisticated, more integrated into research workflows, and more common in academic contexts.

This means that policy adaptation is needed at various levels. Your institution needs to develop clear guidelines. Journals need to establish expectations about AI use. Funding agencies need to think about what's acceptable in grant applications. And you, as individual researchers, need to develop your own ethical framework for AI use that aligns with academic integrity.

We're in a transition period right now, which can feel uncertain. Different institutions have different policies, some very strict, others more permissive. Some journals explicitly allow AI use with disclosure, others prohibit it entirely. This is why AI literacy and understanding AI ethics are so crucial right now. You need to be informed and thoughtful about how you use these tools because the rules are still being written.

---

## SLIDE 26 - Academic Writing in the Era of AI (Continued)

**Adam:** Let me give you some very practical guidance about academic writing with AI.

First and foremost, always adhere to your institutional or publisher guidelines. Before you use AI for any assignment, paper, or thesis chapter, check what the rules are. Different contexts have different expectations, and you need to know what applies to your situation.

Second, be aware of what I call the "AI copycat problem." AI tends to try to sneak in words it considers to be academic-sounding. Research has identified certain telltale words that appear much more frequently in AI-generated text than in human writing. Words like "delve," "underscore," "meticulous," "intricate," and others have become almost signatures of AI writing.

Why does this matter? Because if you're using AI assistance, you need to edit these patterns out. Your writing should sound like you, not like an AI trying to sound academic. More importantly, if you submit text that's full of these characteristic AI phrases, readers including your professors and reviewers can often tell, even without using detection software.

This connects to my next point: avoid copy-pasting AI output directly into your work. Even if it seems perfect, even if it's exactly what you wanted to say, rewrite it in your own words. This isn't just about avoiding detection. It's about genuine learning and maintaining your intellectual integrity. If you're just copying AI outputs, you're not engaging with the ideas deeply enough.

Now, you might be wondering about AI detectors. Can't instructors just use those to check for AI use? The truth is that current AI detectors are not reliable yet. They produce many false positives, flagging human-written text as AI-generated, and false negatives, missing actual AI-generated content. So while some institutions use them, they're not a definitive solution.

Finally, I want to mention something called the Matthew Effect, which Petiska discussed in 2023. This is the observation that AI tools tend to benefit those who are already strong writers more than those who struggle with writing. If you already write well, AI can help you write even better. But if you're a weaker writer, relying too heavily on AI might actually prevent you from developing the skills you need.

The practical implication is this: use AI as a learning tool, not a replacement for learning. Use it to see how ideas can be expressed differently, to check your grammar, to explore alternative structures. But don't use it as a substitute for actually learning to write well yourself.

---

**Adam:** That brings us to the end of the first major section of our webinar. We've covered a lot of ground in these first 26 slides. We've talked about what AI is and isn't, how it works, the importance of AI literacy, the limitations you need to understand, and how to communicate effectively with these tools.

In the next section, my colleague Eliška will be focusing more specifically on AI ethics, academic integrity, and institutional policies. She'll talk about what constitutes appropriate use versus misconduct, and how to navigate the sometimes confusing landscape of rules and expectations.

But before we move on, let's take a brief five-minute break. When we return, we'll open up for some questions about what we've covered so far, and then Eliška will continue with the ethics discussion.



---

## Notes for Presenter:

**Timing Guidance:**
- Slides 1-7: Approximately 10 minutes (introduction and context)
- Slides 8-12: Approximately 10 minutes (technical foundations)
- Slides 13-17: Approximately 10 minutes (AI literacy and limitations)
- Slides 18-21: Approximately 12-15 minutes (prompt engineering - crucial section)
- Slides 22-26: Approximately 8-10 minutes (practical applications and writing)

**Interactive Elements:**
- Engage with poll results genuinely, acknowledge the diversity in the room
- Encourage questions during transitions between major sections
- Consider having 1-2 prepared examples from your own experience to share if time permits

**Emphasis Points:**
- The "good servant, bad master" principle should be reinforced throughout
- Hallucinations and limitations need strong emphasis
- Prompt engineering deserves extra time if audience seems engaged
- Academic integrity is non-negotiable

**Transition to Slide 27+:**
After the break, Eliška should take the lead on ethics, academic integrity, and institutional policies, maintaining the conversational and educational tone established in this first section.
