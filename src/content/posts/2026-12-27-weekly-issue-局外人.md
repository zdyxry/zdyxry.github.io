---
title: Weekly Issue-《局外人》
date: "2026-12-27:00:00.000Z"
slug: "Weekly-Issue-The-Stranger"
tags:
  - Weekly
description:
---

## 文章

### 技术

[关于调整 Claude 访问策略、守护创作者内容与数据权益的说明](https://wav.pub/newsroom/claude-access-policy-update)

> 这也正是声湃难以接受的根本原因：当一家 AI 公司可以无限制地获取中文创作者的音频、文案与平台算力沉淀的结构化数据，用于训练、蒸馏并完善其高度封闭的商业模型，却既因地区限制无法为这些创作者及其核心受众提供发现与流量回馈，又在行业层面大搞「只许自己加速、不许他人研究」的双标封闭时，这种单向的数据流动显然既缺乏合理性，也违背了最起码的商业与生态伦理。

---

[Semantic Versioning is Dead](https://mike.daless.io/posts/2026/12/semantic-versioning-is-dead.html?ref=selfh.st)

> **It's time for you to either invest in your upgrade capabilities or turn your apps off.**   
> If you can't upgrade dependencies quickly, you're going to be out of business quickly. It doesn't make sense to use a versioning scheme that enables slow updates.

我不认同这篇文章的观点，我觉得在 AI 时代遵循 SemVer 的成本更高了，反而更应该将选择权交给用户。如果你无法遵循 SemVer，那早点转投 ZeroVer 或者 CalVer 是好事，对你和你的用户都是好事。

---

[Neon vs Opus: we measured what benchmarks can’t tell you](https://devin.ai/blog/neon-vs-opus)

> Users on Neon were less frustrated, corrected Devin less, and shipped more work: task completion rose 4.8%, and sessions with a merged PR increased 4.4%.      
> Here’s what makes the result interesting: **Neon isn’t writing better code.** More Neon sessions get as far as opening a PR, but once a PR is open, it gets merged at the same rate, and the share of sessions that fail outright is the same for both models.

即使在编码能力还不如 Opus 5.5，但用户的实际使用体验上 Neon 更好，文章中提到 Neon 把用户的请求当做实施边界，而 Opus 将用户请求当做实施起点。

---

[My Shifting Open Source Priorities](https://gregoryszorc.com/blog/2024/03/17/my-shifting-open-source-priorities/)

> **That's a very long-winded way of saying that PyOxidizer and all the projects under its umbrella are effectively in a zombie state.** I'm hesitant to say *dead* because if I suddenly found myself with lots of free time I'd love to brush off the cobwebs and bring the projects back to life. But who am I kidding: they are effectively dead at the moment because with everything happening in my personal life, I don't see where I find the time to resuscitate the project.

> In 2023, I struggled with the idea of letting people down by declaring PyOxidizer *dead*. But when I wake up every morning, walk into the nursery, and cause my daughter to smile and flail her arms and legs with unbridled excitement when she sees me, I'd have it no other way. When it comes to choosing between open source and family, I choose family.

后知后觉，最近有个需求想要去看看 [[PyOxidizer]] 能不能满足，发现作者已经不维护了。

---

[字体排版 / Notes by Cuvii](https://cuvii.dev/notes/zh/typography/)

> 排版的本质是信息传递和注意力分配。层级清晰的页面，读者还没开始阅读，一眼就能分清先看什么、略⁠过⁠什⁠么。   
> 字号、字重和颜色这些样式，以及缩进、位置和间距这些空间关系，主要用来建立层级，其次是塑造页⁠面⁠风⁠格。

写的真好，各种效果对比让我有看懂了的错觉，值得反复阅读，津津有味。

---

[PHP2shell 漫谈](https://lamentxu.top/posts/2026-11-08-php2shell/)

> - 本漏洞的一部分在 2024 年来自 OSTIF 的一次审计中就已经被发现，只不过因为无法证明危害没有被修复。因此，请不要把功劳都放到 AI 上。   
> - 由于本漏洞在负责任披露的流程中被泄露，才导致我们手忙脚乱地在 10.21 当天放出公告。

此处再次点明批评 [[chainguard.dev]]。

---

### 生活

[今年没有青衣十三楼技术文档的离线版](https://archive.is/qLIHA)

> 关于 AI 我有以下暴论，供参考。暴论延伸就是聪明人还是要去为 100 分的创新去努力，知识学习、思维锻炼也因此必不可缺，否则 AI 就要成为人类发展的现实智子。但我感觉目前 AI 主要还是人类知识的向外延伸及跨领域带来的触类旁通。从编程来说，就是个不知疲倦的 80 分落地者，真要颠覆性的思路或者一百分实现它做不到。但大量使用 AI 却让人丧失了这些能力，均值回归到80分。   
> 我的 80 分是说各种能力的高限为 100 分来算的。因为我们普通人等，在大部分方面，能力是低于甚至远低于 80 分的。

**我的 80 分是说各种能力的高限为 100 分来算的。因为我们普通人等，在大部分方面，能力是低于甚至远低于 80 分的。**

---

[大睡理论](https://chiffonwind.com/zh/journal/2026-12-22-the-big-sleep/)

> **大睡理论** 认为, 随着 AI 的进步, 做同一件事情需要花的时间和钱会越来越少。如果这件事情晚点做也一样有价值, 那我完全可以先去大睡一觉, 等更聪明、更便宜的模型出来再做

> 就算下一代 Claude 如期发布了, 我能拿它来训练我自己的模型吗?   
> GPT 7 会发布, 我的烦恼也会解决, 但是我的烦恼乘以 1w 倍的东西, 搞不好已经在他们 Lab 里被解决了    
> **你真的甘心吗?**

「搞不好」，我能用当下的模型解决我日常中遇到的问题，我就知足了，技术平权从来都是很艰难的一条路。我的生活也不是完全数字化的，我用 AI 是为了让我的生活变得更好，而不是想要因为用不上最前沿的 AI 让我的生活变得更焦虑，也许随着 AI 的能力越来越强，我会被替代掉，但我有限的经验告诉我，最好不要因为未来已来而让自己处于持续的不安中。

另外，最近有很多人分享遇到了 GPT 降智，有更多人没有「感觉」到降智，是否也说明对于大多数来说，Luna 就已经能满足 Ta 的需求了。

---

[世界的两半，关于大睡理论](https://innei.in/notes/2026/12/22/two-halves-of-the-world-big-sleep-theory)
  
> 曾经让我兴奋不已的模型发布，可能只会成为一条随手划过的新闻。曾经让我焦虑的智能鸿沟，也可能不再是我所关心的问题。     
> 我们如此迫切地追逐前沿智能，究竟是出于对智能本身的渴望，还是因为身处这个行业，不得不参与这场竞争？    
> 或许我们对前沿智能的依赖，在很大程度上只是当前职业身份的一种延伸。

---

[It’s already too late](https://geohot.github.io//blog/jekyll/update/2026/12/20/its-already-too-late.html)

> The cost of everything digital is going to zero. Intellectual property is over. Asset light IP heavy businesses are cooked, aka what the US economy has rewarded for the last 40 years.

---

[2026年末琐记：昨夜小楼又东风](https://danielz.net/blog/2026-summary/)

> 11月21日凌晨，点开推特满屏的黎曼猜想被攻破。24个小时之后，有人编译成功并且宣称1700万行Lean代码有效。摇摇欲坠的职业生涯前路上再加无数个最后一根稻草。我确实不是旧时代的残党，但新时代也没有承载我的船。

---

[Year of 2026](https://blog.hai-hs.in/posts/2026-12-19-year-of-2026/)

> 我们哪怕搞出来负数启动时间，对整个系统的优化也微乎其微。究其原因，我认为有一些是在产品设计上的。我们的网络设计脱胎于传统的 VM + VPC，对 Sandbox 间的直接通信以及基于 IP 的 ACL 策略有着异乎寻常的执着

> 现在的 AI 能力太强了，强到可以大幅缩短一个离谱的方案变成线上灾难的距离。

> 对于 AI Review 我尤其痛恨，这些人既不负责任 Review 代码，又要你花时间解释他的 Agent 的幻觉，有一段时间我看到 AI 味熏鼻子的 Review 意见就想线下去喷人

> Agent 提效的核心优势就在于它不会不认错，不会给你隐藏一些关键信息，也不会在某个工具效率更高时出于自己的喜好而不使用，或者说是没有 ~~EGO~~ 心之壁，还有着可以装下所有相关信息的上下文。将 Agent 放在跨部门协作难如登天的组织内，断了它的上下文，在没有足够 Context 的环境下其注定了只能空转。

> 今年开始软件行业透着一股所有人的工作都要完蛋的气氛，AI 是不是会被我们带去一个如人间天堂的未来不好说，但是端走我的工作是板上钉钉的事了。如果将自我价值都绑定在「我工作做的很彳亍」，那在有一天被干掉时会过的很痛苦。

本周心之壁 * 2。

---

[有些地方就该 ship 垃圾](https://blog.alterxyz.com/posts/issue-22/)    
[地基错了，越 cook 越是一坨](https://blog.alterxyz.com/posts/issue-23/)   
[Real Goal 比坚持可靠](https://blog.alterxyz.com/posts/issue-24/)    

> 使劲雕花不 ship 是我们产研一直一个问题，ship 的东西不合格，那是另一个问题也是问题。    
> *Make it work, make it right, make it fast.* —— Kent Beck    
> 我们的很多工作方式已经违背了常识。    

> 而且我们现在耦合程度太高了，应该坦诚一点讲，这就是多个产品组成的一套生态，而不是强行把它们说这是一个产品。

> 哪怕事实是我们鼓励这样的事情，但这个东西只是实质鼓励，而不是明文摆在明面上的鼓励。那有多少人能够穿透环境来看到所谓的实质呢？对于一个新人，对于一个团队里的老人来说，恐怕都是不那么容易的，心之壁没那么好消除的。

组织架构吐槽 3 连（其实是 4 连），共勉吧。

---

[Yusen DAI | 戴雨森 on X: "The Unscalable：那些无法被 AI 加速的东西"](https://x.com/yusen/status/2135264449074450534)

> - 一个月见一个人三十次，未必能获得十年间见三十次建立的信任。   
> 最后这个例子尤其有意思。因为人与人之间的信任，很多来自观察对方在不同处境、不同利益关系、不同人生阶段下的行为。我们无法通过短期增加见面的频次和投入时长来提前知道一个人在面临艰难选择或严重利益冲突的时候会如何选择。投入的总时长（Time Spent）和投入所跨越的自然时间（Time Elapsed），是两个不同的变量，这两个时间无法自由替换。

> 有些价值的积累，既需要我们投入时间，也需要时间自己流逝。

---

### 书影播客

《局外人》，一个人如此诚实的面对自己，如此冷漠的对待一切，他不是一个冷血动物，他是真的觉得做不做都不重要，偶尔的情绪波动也很快的恢复平静。很难说对这个故事的感受，是喜欢还是不喜欢，只能知道我不是这样的人。

零度写作，是一种尽量抽离情绪、道德评判和个人腔调的叙事方式，把判断权交给读者。想到了项飙说的，词要小，越小越好，越具体越好。

《切尔诺贝利：一部核灾难启示录》，美剧《切尔诺贝利》已经是 2019 年的事情了，核电厂反应堆爆炸是 40 年前的事情，一边是推卸、欺骗，一边是牺牲自己去救援。谁的错，如果下次发生类似的事情，我们能知道是谁的错么？ 




## 碎碎念

* 看了会 xQc 做游戏录像，真 SlaveCoding
* Cloudflare 2FA 是 7 位数，好像比较少见？
* AI 写了一堆的代码，都是各种实现一个需求，我指出 A 有问题，同事说没问题，最终实现这个需求了。可是明明是 B 代码生效的。
* 之前好像看过这个网站，后面忘记了，这次再记录下： https://rpdc.xiaohongshu.com/#/guide 小红书设计团队。
* 我好像知道为什么 review 代码很难受了，因为那组 patch 感觉像是一年前的 model 生成的。
* 周报发公众号，被投诉删帖了，没啥敏感的啊
* 今天得知一个同事上班单程地铁 10 元。
* AI 至少不会说：这是 AI 写的。
* 同事下班前：年后再见。
* 说许艺馨抗压能力不行的，有一个算一个，真不是个人。
* 马尔福现在这么火，是不是因为他符合美强惨的类型呢？
* 文化宫：House of Culture
* 橘+柚=橙，橘+橙=柑
* 《The War of Art》，中文译名《一生之敌》；《孙子兵法》，英文译名《The Art of War》。