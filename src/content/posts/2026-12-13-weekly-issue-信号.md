---
title: Weekly Issue-《信号》
date: "2026-12-13:00:00.000Z"
slug: "Weekly-Issue-Signal"
tags:
  - Weekly
description:
---

## 文章

### 技术

[Did AI rediscover a cryptographic attack NSA had known since 2015?](https://an.dywa.ng/ecc.html)

> I suspect the Recent Discovery is not new, but a rediscovery. There has been speculation that NSA had known of a weakness in ECC since 2015 at the latest, which allowed for expensive but feasible attacks on 256-bit curves. This weakness can no longer be kept secret due to LLMs having demonstrated the ability to reproduce it, which makes the risk of continued public use of 256-bit curves outweigh its surveillance benefits to the agencies.

> If the NSA were informed of a surprise practical elliptic curve attack a few weeks ago, how could they be so sure this attack won't be optimised (as new attacks tend to) to break 384-bit or bigger curves imminently? Why would Chrome drop P-256 certificates only, instead of making CAs move to RSA if PQC is not possible, when it costs the same to switch from P-256 to P-384 vs RSA-3072? My bet is that the Recent Discovery is not a surprise to the NSA. It's something they've known about for years, and they're confident it will not scale to 384-bit curves.

让我想到了国密。

---

[开发者已经不酷了](https://yachen.com/2026/07/18/135/)

> 还有一点，我认为短时间内也不会改变。给自己开发，和给成千上万用户开发，是两件完全不同的事情。自己的话需求怎么样都行。而作为一个产品进行发布的话，一定是要对用户群体的需求进行高度有效的抽象的，这个是目前 AI 很难做到的事情，特别是做减法。
> 我已经看到不止一例因为研发成本大幅降低而逃离平台的例子，我认为，这是一条新的商业路径，也正是今年二月 SaaS 板块暴跌（SaaSpocalypse）背后的逻辑。

这里关于 AI 目前的局限章节，想到了 [What AI Is Bad at? - laike9m's blog](https://laike9m.com/blog/what-ai-is-bad-at,174/) 写到的以及评论区中讨论的"definitive rewards"：

> 说回第三类活动。当输入变得不再有限，人类便逐渐展现出优势。首先，人不依赖真实状态离散化；其次，人可以通过经验和直觉排除掉大量无关信息；最后，可能也是最关键的，人可以在样本极小的情况下，注意到某些"异常"，从而规避掉一些尾部风险。

---

[Our position on Rex and Superlogical · Zellij](https://zellij.dev/news/rex-closed-source/)

不太喜欢这篇 [[Zellij]] 的文章，带有的防御性和立场太强了，他们自己在 FAQ 中写：`How does Zellij compare to tmux or screen? Zellij offers similar capabilities to tmux and screen, but with modern design choices`，早期也是追着 Tmux/Screen 宣传，现在文章中说 `Rex brings some great ideas and refreshing approaches to the table, but is not the architectural break its creators describe`、`This sort of architecture already exists in the ecosystem and has for a while`，说句双标也不为过？更想看到 Zellij 能够从技术角度出发进行对比。

我自己一直是 Tmux 的用户，现在换到 Rex 也不影响我继续使用 Tmux。

---

[How does including a magic prefix to a JSON response work to prevent XSSI attacks?](https://security.stackexchange.com/questions/110539/how-does-including-a-magic-prefix-to-a-json-response-work-to-prevent-xssi-attack)

> XSSI works by trying to evaluate a JSON response as Javascript and the sequence `)]}'` prevents this by reliably producing a syntax error.

```
)]}'
[ ... valid JSON ... ]
```

---

[Welcome to the all new Bluefin](https://docs.projectbluefin.io/blog/welcome-to-the-all-new-bluefin/)

> Today we reach a major milestone, with Dakotaraptor going into Beta. We are focusing our efforts on a [BuildStream](https://buildstream.apache.org/) approach coupled with a [bootc](https://github.com/bootc-dev/bootc) delivery mechanism.   
> - [systemd-boot](https://www.freedesktop.org/software/systemd/man/latest/systemd-boot.html) as the bootloader, with full Secure Boot support with a self-signed key    
> - uutils as the default coreutils implementation. Thanks to Canonical for [sponsoring this work](https://discourse.ubuntu.com/t/carefully-but-purposefully-oxidising-ubuntu/56995)
> - We wanted something more familiar for WSL users trying out Linux, so we offer two options, the first is Brian Ketelsen's `nsl`, which mimics WSL using systemd-nspawn containers. Limactl offers a traditional Ubuntu VM workflow.

[[Bluefin]] 脱离了 [[Fedora]] 上游，构建系统也切换到了 apache/buildstream。我不太喜欢这个改动，Bluefin 自身的东西我确实很多也没有用到，接下来我应该把自己的开发机系统换为直接基于 Fedora 来搞，去除 Bluefin。

---

[What Goes On Behind a GUI](https://internals-for-interns.com/posts/behind-a-gui/)

> Modern graphical environments typically use a component called a compositor to bring these elements together. Rather than drawing directly onto the display, applications render into surfaces that can be combined by the compositor. It arranges these surfaces, applies visual effects and produces the final image that appears on screen.

> There are two approaches to managing graphical content that are commonly referred to as immediate mode and retained mode. In an immediate-mode approach, our application issues drawing instructions whenever graphical output needs to be generated. In a retained-mode approach, we create objects that describe the graphical content and allow the toolkit to manage their rendering.

---

[The State of Production AI in 2026](https://vercel.com/blog/the-state-of-production-ai-in-2026)

> Spend on OpenAI's models grew 21x, and its share increased from 9% to 13%. Google's grew 7.5x, while its share fell from 14% to 8%.

> Comparing the same teams last December and this November, the typical big team (over a billion tokens a month) made about 40% more requests for roughly the same spend. The typical small team (under 10 million) made six times as many requests and spent five times as much.

> We think a company's lasting advantage will increasingly come from the knowledge, evaluations and work history it preserves across them. Each new model or agent can then build on what past and present employees know, and what previous agents have learned. That loop compounds value because better models will run on a growing set of proprietary context and intelligence.

---

### 生活

[Not Today, So Today](https://geekplux.com/posts/not-today-so-today/)

> And the best way to get past that block is to start small. That's something else running taught me: start slow, finish strong.   
> As you can probably tell, this whole essay is me talking myself into doing the hard thing.

---

[2025 年的富士山-河口湖漫游记 | Nova Kwok's Awesome Blog](https://nova.moe/fujisan/)

[[富士山]] [[游记]]，照片拍的太好看了！

---

[2026在日本，我的年度好物分享](https://song.al/2026haowu)

EVERGOODS CIVIC ACCESS POUCH 2L - X-Pac 收纳包和 ARC'TERYX Cronin Pant 裤子看着不错。

---

### 书影播客

《信号》，2016 年的韩剧，豆瓣评分高达 9.2，友邻评分刚好也是 9.2，之前一直没看，最近因为第二季终于开播，于是补补第一季。剧情紧凑，编剧的水平真高，感觉应该先出一本小说，然后再来看剧会很爽。讲述的是两个不同时间线的人，通过一部对讲机产生了联系，并针对陈年旧案进行调查的故事。

赵震雄演的角色很有魅力（讽刺的是，剧中的正义警察，在少年时代犯下抢劫罪和强奸罪，现在已经退圈）。金惠秀作为主角中涉及到两个年龄差距较大的角色，也非常好，相比之下李帝勋的演技就很平淡了，没什么演技可言，永远盯着苦大仇深的脸，皱着眉头。




## 碎碎念

* UndoAge 的广告投放开始了，不知道和之前的小绿瓶相比力度怎么样。
* Cursor 重置了，从 Neon 换到 Grok 4.7 的落差好大。
* MS365 虽然福利缩水了，但是一年 53 块钱，确实太便宜了。
* binpash/try 拿到了 OSDI 26 的 best paper，我不理解。
* 同事休产假回来，感慨 AI 现在多么的强大。我想到的一句话就是：不知有汉，无论魏晋。
* 随着 mem 越来越多，对 mem 的依赖也越来越重。
* gemini ai pro 里面的 opus 5.5 用量，少的太可怜了。
* Cloudflare 发生了什么，怎么传的这么吓人呢？
* 合并了超大的 PR，真是罪过，但我也无力啊。
* Obsidian-onedrive 不错。
* 最近半年，每个月手机流量使用 60G。
* 先救命再治病，救命都救几个小时了。
* AI  时代如何在 Airgap 环境下 debug 的能力好像挺重要的。
* 诶，是 kimi-code 调整了还是 K3.1Pro 调整了，感觉在之前的人贵谨慎用，增加了人狠话不多属性。
* 房东要卖房子，租房这么多年第一次遇到。
* Hashicorp 最新公告居然禁止评论，这也太扯了。Hashicorp, an IBM Company.
* cgroup folder inode number 是 cgroup_id
* 西岸跑步碰到了同在跑步的同事，真巧