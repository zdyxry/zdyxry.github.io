---
title: Weekly Issue-《出远门》
date: "2026-12-06:00:00.000Z"
slug: "Weekly-Issue-Far-from-Home"
tags:
  - Weekly
description:
---

## 文章

### 技术

[Bob's Company](https://lucumr.pocoo.org/2026/11/28/bob/)

> His niche was never crowded, mainly because it was too small for anyone else to bother, and you needed some special knowledge, motivation to reverse engineer as well as access to the right cars to enter it. Today the models already know most of what took years to figure out. The same tools that Bob thinks are going to replace engineers for him are now also making it possible for Bob's business to be replaced entirely by others. The three remaining engineers know this too, their motivation is pretty low and they might leave.
>
> Bob might end up with a leaner and better company, but he might also end up alone with fewer and fewer customers and no business at all.

感觉这样的市场竞争变得激烈的同时，能做一些脏活累活更能得到预期外的收益。那么，如何找到这样的细分市场呢？

---

[Which Kubernetes is the smallest?](https://www.siderolabs.com/blog/which-kubernetes-is-the-smallest)

> Lots of projects claim to be the "smallest" or "simplest" Kubernetes, but they never provide data to back it up. Let's look at how these distributions compare to Talos Linux. Note that Talos Linux **is not** a Kubernetes distribution, but rather a Linux distribution purpose-built for running upstream Kubernetes.

文中对比了 Kubeadm、Talos、K3s、K0s、Kairos、RKE2、Canonical Kubernetes 的最小化部署之后的资源消耗，综合来看 Talos 资源消耗是最小的，但是大家在选择这种 Distro 的时候，真的对在意这种量级的资源消耗么？运维方式、组件管理方式、安全合规等维度都要更优先考虑。

---

[What to Make of the NSA Advisory](https://words.filippo.io/nsa-advisory/)

> I regret not having enough time to do a full "what should you do" post, maybe in the coming days. In short: get your TLS connections to X25519MLKEM768, get your private PKI to ML-DSA (or RSA 3072/P-384 if you really can't do it), get ready to rotate your WebPKI certificates and update your TLS/ACME stack, update OpenSSH to 10.6 and rotate to ssh-mldsa44-ed25519 keys.

这是本周最重磅的新闻了，很多配套可能都没有做好准备，比如这里的关于 TailScale 的讨论 [Post-quantum key exchange in Tailscale v1.106 | Hacker News](https://news.ycombinator.com/item?id=50750276) 可以看到：

> The limit is also not the standard ethernet/internet MTUs. The IKhfs+psk2 handshake we deployed yesterday needs just shy of 1400b MTU, which is comfortably below all common internet MTUs. Despite that, our analysis suggested that without further engineering, a few percent of our users would not be able to sustain that size of handshake over UDP.   
> Realistically, for a protocol that wants to be a universal drop-in replacement, the limit per packet is 1280b, ideally less to catch more of the long tail. You _can_ construct a protocol using PQC primitives and fit under that limit, but there is no obvious off the shelf choice you can reach for right now to make that happen, you're doing custom protocol and cryptographic engineering.

可以先按照 [202612 抗量子密码体系迁移指南 // Shell's Home](https://blog.shell909090.org/blog/archives/2898/) 提到的"先开交换，认证可以等一等"的方式来调整一下，但是其他的可能也急不来。

---

### 生活

[用错地方的小聪明](https://blog.solazy.me/20261130/)

> 麻烦的是，很多原本缺少灵气、对业务全貌也没什么把握的人，偏偏特别喜欢在关键时候展现自己的「想法」。也许是平时在团队里存在感低，或者隐约觉得自己不够机敏，总想找个机会证明一下，自己也是会动脑子的。可一旦这种人开始灵机一动，大概率就是添乱的开始。因为他们看不到上游为什么这么设计，也算不清下游要为此付出多少代价，只能盯着眼前那一亩三分地做局部改造。他们以为自己在抄近道、在展现主动性，实际上只是在别人好不容易铺平的路上突然挖了个坑，还站在坑边指望路过的人夸他有创意。

---

### 书影播客


《出远门》，作者高嘉程，我对他没有了解，看这本书是因为他作为嘉宾去《正经叭叭》做宣传。他早期担任过《奇葩说》的选角导演，后期作为选手参加过《奇葩大会》，靠着爆火开始做公众号，签约米未（一直没理解米未签约很多辩手/综艺选手的里有是什么），现在作为自媒体工作者。这本书讲述的是他作为一个在西安道北长大的人，如何走到现在的状态，作者很真诚，把自己剥给读者看，我做不到把自己的事情讲述到这种程度。书中关于童年、家庭、亲情、求职的讲述让我拉近了和他的距离。看似为了躲避的离开家乡，最后也不过是出了一趟远门。

## 碎碎念

* AI Plan 的价格太贵，导致现在看其他的 Plan 都觉得可爱起来。
* 朋友圈的画风很不错，两个老板在宣传自家的产品，中间夹着两条： yihong 大哥的影之刃通关感想，一个同事的“喝酒”。很有生活气息了。
* X 上已经没有活人了，反而 ins 上看到朋友的动态很有趣。
* 到家发现显示器坏了一个，距离过保还有1个月的时间，同事说厂家质量没控制好，应该是过保后的1个月再坏就完美了。更新：京东售后换了主板，已经继续使用了。
* 好像碰到了一个 TailScale Exit Node 的 bug。
* 嗯？我的youtube music 的年度歌曲居然是 IVE 的BANGBANG ？嗯？？
* VPN 普及网络知识，AI 普及密码学知识。
* 文具展的消费能力很强
* 体博会的入门展台是李宁和 keep
* 见到了黑影儿 TV 博哥家属，打了声招呼。
* 圣诞节要到了，无论这世界上有没有圣诞老人，能够收到礼物才是最重要的事情
* 最近静息心率持续上升，调整了几天都没恢复，昨晚上海温度太热把电热毯关了，静息心率恢复了🤣