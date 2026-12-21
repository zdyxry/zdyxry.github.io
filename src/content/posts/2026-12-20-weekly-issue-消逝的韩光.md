---
title: Weekly Issue-《消逝的韩光》
date: "2026-12-20:00:00.000Z"
slug: "Weekly-Issue-TBD"
tags:
  - Weekly
description:
---

## 文章

### 技术

[Some weird things about chips: part 1](https://promontorylabs.com/blog/chips-1/)

> and decompress it, you'll see the following `deviceProperties`:   
> Python docstring for detect\_arch (): uses torch as the authoritative source, which stays correct even when the GPU name / vendor SMI is DESENSITIZED (e.g. a B300 reporting as L20D)   
> But if we look at the *extended* device ID, 0x ==3182==, that matches the B300 SXM6! So, I don't know who's working on this obfuscation, but their heart really isn't in it.   

这篇通过 PCI 信息来获取具体的硬件型号的博客，让我想起遇到过一些特殊设备，两个不同的型号，但是 domain、bus、device 都一模一样，真的是异常痛苦。

---

[Bidirectional streaming Protobuf RPC is now in the browser](https://buf.build/blog/streaming-protobuf-in-the-browser)

> Until now, adding bidi streaming to a ConnectRPC web app usually meant integrating a separate [WebSocket](https://websockets.spec.whatwg.org/) layer. ConnectRPC now handles that layer for you.   
> [gRPC-Web has officially entered maintenance mode](https://github.com/grpc/grpc-web/pull/1484/changes) and never [reached its true promise](https://buf.build/blog/grpc-web-failed-the-web). ConnectRPC has now finished what gRPC-Web started: the full Protobuf RPC model now works seamlessly in the browser.

Grpc-Web 已经进入维护状态了，ConnectRPC 越来越好了。文中的 `Ask your agent who uses ConnectRPC` 就是新时代的 `你可以 Google 一下`。

---

[Scheduled (cron) workflow runs dropped and delayed by hours since 2026-08-26 · community](https://github.com/orgs/community/discussions/207346)

最近因为 github action 可用性越来越差，让 gemini 调研下 Actions 这个商业模式是否是有问题的：

1. 2017 年 Travis CI 占 50% CI 份额，Cricle CI 占 25%，Github Actions 2018 年发布之后，靠着平台集成及免费额度，迅速占领市场；   
2. 2026 年报告显示，Github Actions 日均任务数 1.24 亿/天，是 2025 年的 3 倍；   
3. 2025 年尝试收取控制面费用，因用户反弹而停止；    
4. 最近几年出现很多建立在 Github Actions 之上的 CI 公司：Blacksmith 提供托管 Runner 估值 $10 亿，Depot 提供控制面和 Runner，WarpBuild 提供 Runner；   

总结：从 Github 角度看，Actions 是非常成功的业务，让用户留在了 Github；从 Actions 自身看，持续的靠着免费额度补贴，在 AI 时代越来越吃不消。第三方 Runner 的利润也没有我预想的那么低，比如 Blacksmith 现在走的是自建机房路线，不是公有云二道贩子。

---

[告别采样，拿回打日志的自由](https://archive.is/M3BX6)

> 以一个普通的中型在线服务为例：入口流量 10000 QPS、单次请求沿途埋点 10 处、单条日志按 1 KB=1000 B 计。   
> 这样算下来，就是每秒写入 10 万行日志，对应写入带宽约 100 MB/s，一天产生 8.64 TB 原始数据（86.4 亿条）。如果要留存 30 天，总量就有 259.2 TB（2592 亿条）。若需满足安全审计或合规要求，留存 180 天，规模将达到 1555.2 TB（约 1.56 PB）。   
> 类似 Datadog 这样的商业可观测 SaaS 的账单则更高。按 30 天留存年付公开列表价算，每 GB 写入 0.10 美元叠加每百万条 2.50 美元索引费，2592 亿条日志每月高达 67 万美元（按需价近 100 万美元）；同类 Grafana Cloud Logs 按公开价算每月也要 11.7 万美元。   

> ClickHouse 这类列存分析库往对的方向走了一大步。列存加 Zstd 在日志上通常能做到 5 到 10 倍压缩，自建双副本下 260 TB 落盘约 52 到 104 TB，gp3 块存储每月在 4160 到 8320 美元之间；如果选用 ClickHouse Cloud 全托管可观测服务，GA 正式公开价为每 GB 0.20 美元，对应月账单约 5.2 万美元。

> 只有日志集群全年利用率稳定在 60% 以上、团队大到能摊平专职硬件运维成本，或者业务有必须物理隔离的强合规要求时，下云才能省成本。对绝大多数有明显波峰波谷和突发排障需求的团队，上云靠不同租户错开高峰共用同一批硬件，不用自己单独养一堆冗余机器，综合成本明显更低。

---

[Backblaze Drive Stats for Q3 2026](https://www.backblaze.com/blog/backblaze-drive-stats-for-q3-2026/?ref=selfh.st)

> What's also interesting to note is none of the 0 and 1 failure drive models exceed 14TB; and if you look a little *more* closely, all of them have a relatively low drive count. The 12TB HGST HUH721212ALE600 has ~2600 drives, but every other model has about 1,100 or fewer drives.   
> We deployed 17,320 drives and 16,607 of those are in the 20TB+ cohort, which accounts for 96% of new drives. A year ago, 20TB+ drives were 29.05% of the total capacity of the fleet, a 71.15% increase.   
> We're investing in large capacity drives. Some of that is just about hard drive industry movement and availability; some of it is to create more value from the data center space we already rent; all of it is something we closely monitor in our data centers.

[[Backblaze]] 的新增硬件都已经是大容量硬盘（>= 20TB）了，大容量硬盘当前的观察周期还太短，具体的故障率还需要更长时间观测。

---

[CockroachDB Moves to Private Source Code Development](https://www.cockroachlabs.com/blog/source-code-protection/)

> But we also believe that open source is most effective when applied thoughtfully, and that not every codebase carries the same risk profile. A general-purpose Go library and a proprietary distributed database represent fundamentally different security and IP considerations, and we think it's reasonable to treat them differently.

[[CockroachDB]] 也转向闭源软件了。

---

[Personal Agent，与赛博朋克](https://gaocegege.com/Blog/genai/personal-agent)

> 搜索帮助用户在海量的信息中快速找到所需的内容，提高了信息获取的效率。加上天才的商业模式，Google 成为了互联网的新入口。    
> 到了那个时候，"自制力"可能会成为一个可笑的词。一个普通人的意志力，要对抗的是拥有自己全部行为数据、可以实时实验、无限生成内容的计算系统。这不是一场对等的较量。

Google 广告的商业模式，让用户自己暴露自己的意图，让 Google 越来越了解用户，让用户的注意力可被定价，而且是细粒度的定价。到 Personal Agent 场景，大厂大概率会继续贩卖用户的注意力，如果不想被卖就可能去选择"第三方独立"的 Agent 厂商，他们卖订阅？如果参考搜索引擎/短视频的剧本，这些 Agent 厂商还能活下来么？现在大家提到 Personal Agent 的场景就是订票、日程管理、消息提醒等，看似高频但实际上要么低频要么用户少，而且 Agent 离不开 LLM 的成本，哪怕成本越来越低，也比 SaaS 的成本高太多了。

---

[From 13 minutes to 8 seconds: optimizing our log block worker](https://depot.dev/blog/optimizing-log-block-worker)

> `proto.Unmarshal` builds the whole object tree before we read a single field. We replaced it with a scanner that walks the raw bytes with [`protowire`](https://pkg.go.dev/google.golang.org/protobuf/encoding/protowire) and keeps offsets into them.    
> [parquet-go](https://github.com/parquet-go/parquet-go) leans on reflection, which saves effort when people write the code, but not when agents do. We wrote two small libraries instead: `parquetfooter` reads and writes only the footer fields we need, and `parquetappend` joins the parallel-encoded row groups into one block by copying them byte for byte. Footer decoding is **4× faster** and encoding **13× faster**.

> With agents we can build more software than ever, but I like to keep asking how to build *better* software. For our [registry garbage collector](https://depot.dev/blog/tla-verification), that meant formal verification.

这个优化中，AI 出了多少力。

---

[我是如何用"人在回路"与 AI 搓出全国铁路实时推演地图的](https://anduin.aiursoft.com/post/2026/12/08/man-in-the-loop-vs-vibe-coding-raillive)

> 我站在站台上等车。距离时刻表上的到站时间还有差不多 **3 分钟** 的时候，我顺着轨道往远处看，**肉眼已经清晰地看到了动车组的车头大灯正在拐进站前咽喉区**；但我低头看了一眼手机上的 RailLive——地图上那趟车居然还显示在距离车站 **7 到 8 公里** 开外的地方狂飙！   
> - **时刻表里的"早点缓冲"（Schedule Padding）**：我连坐了几趟车，发现中国铁路发车几乎全部卡秒准点，但**到站极少卡点，往往会比票面到站时间提前 1 到 2 分钟抵达**。票面上写着停站 3 分钟，列车实际上在站台上停了 4 分多钟。    
> - 而在真实铁路工程里，我国高铁正线与到发线衔接普遍采用 **18 号道岔，侧向通过限速正是 80 km/h**；普速铁路大量采用 **12 号道岔，侧向限速只有 45 km/h**。列车必须在进站信号机和咽喉道岔前就把速度压到道岔限速以下，再低速滑过整个咽喉区和几百米长的站台。

这个太有趣了，我盯着地图看了好久。谢尔顿狂喜。

---

[三级等保：一座所有人都没有恶意，却共同搭起来的合规戏台](https://anduin.aiursoft.com/post/2026/08/11/3-level)

> 我愣了一下。然后他说："等保是给自来水厂设计的。"   
> 所以这其实是一个几乎无解的矛盾：**越接近真正安全的问题，越难标准化、越难量化、越难监管；而越容易标准化、量化、监管的东西，就越容易被 KPI 化、采购化、表演化。**

> 我竟然提不出一个真正好的解决方案   
> 甚至你设计一个非常先进的新指标，厂商三个月以后就能给你做出一个《零信任三级等保一体机》。插电。五十万。绿灯。支持国密。支持 AI。支持大屏。专家来了可以一键生成 Word 报告。然后一切重新开始。想到这里我甚至有点绝望。

腹黑点想，我感觉可能是因为大家都不想标准化，如果标准化了，就让很多厂商没得赚了。

---

### 生活

[IKEA effect](https://en.wikipedia.org/wiki/IKEA_effect)

> 宜家效应是一种认知偏差，指消费者会过分高估自己参与组装的产品的价值。这个名称源于瑞典家具制造商和零售商宜家，该公司销售的许多家具都需要自行组装。    
> 2011 年的一项研究发现，受试者愿意为自己组装的家具支付比同等预组装家具高出 63%的价格。

有趣，这个效应在 AI 时代感觉也可以生效？

---

[谷歌10年](https://blog.yiyu.me/2026/12/12/10years-at-google/)

> 他的理论是这样的："我每天都为谷歌和世界做我认为正确的事情，然后我等着被开除：如果我没有被开除，说明我为所有人都做了正确的事情；如果我被开除，说明公司和我的价值观并不一致，我也应该离开——所以无论结果如何，我都赢了。"
> 我用同样的态度来对待我的工作。10 年过去了，谷歌还没有开除我，希望这也能在一定程度上说明，我为自己、为谷歌、为这个世界做了一些正确的事情。

---

[友情维护](https://frostming.com/posts/2026/friendship/)

> 我说的"维护"是指那些不属于这两种情况的朋友，是否有定期寒暄闲聊的必要？如果有必要，聊些什么呢？公共新闻是一种，但这里面又很容易碰到政治、立场这种容易话不投机的话题；要么是有共同兴趣爱好，如果幸运的话，可以转变为第一类朋友。

我觉得是需要维护的，想到没理想编辑部中的主播聊到的一个观点，现在的人都是原子化的，你会和特定的人聊特定的事情，我和几个朋友的聊天，有点像社媒中的评论区，有些互相分享播客，有些互相分享猫，有些会去吃好吃的饭。这些朋友可能之后很少会见到，当我做一些事情的时候，我想到了对方，我就会当下和对方说。偶尔能产生一下联系，不强求回复，就互相分享一下，也会让我感到开心。

---

### 书影播客

《深入理解Kubernetes网络系统原理》，图书馆新书上架，翻了翻。类似的书有很多了，不说书的内容怎么样，这本书居然没有任何的推荐序与推荐语，感觉现在非常少见了。

《消逝的韩光-华丽韩剧背后的血汗与悲鸣》，李韩光，韩剧《独酌男女》的助理导演，在 2016 年因为职场压力自杀，这本书是李韩光的弟弟编写，主要讲述的是各个的遭遇，一个典型的韩剧制作流程，所需工种，以及当前的制作环境。韩剧的制作通常是要边拍边播，剧组的工作人员每天的平均工作时间在 18h ，而且韩剧流行边拍边播，压力非常大，而且很多工作人员都是外包人员，部分工种还是师徒制，没有保障可言。在另一部韩剧《浪漫的体质》中可以看到一些相关的场景，推荐。

韩剧的边拍边播模式比较出名，他们可以通过早期试拍降低投入成本，而且可以随着收视率来进行预算的调整、广告的追加、剧情节奏的调整等，在边拍边播的场景下，他们也能保证剧中的季节和现实同步，让观众增加代入感。在 Netflix 大规模投资韩剧之后，拍摄模式已经转变为完整制作后再播出。但真的有改变么？ Netflix 爆火剧《苦尽柑来遇见你》在 2025 年还爆出剧组压榨群演。国内情况会好一些么？可以参考米未导演 的 [vlog](https://space.bilibili.com/400763362/upload/video)，后半夜开始的录制，好不到哪去。

李韩光：对于人类来说，‘共情’的能力既是不幸的原因，也是幸福的源泉。


## 碎碎念


* 体感温度 2 度，出门跑步需要一点勇气啊
* 大多数人都用自己做到了什么或者成就了什么来描述、定义自己，是否可以用放弃什么来定义自己？
* 又发现一个人有想赚马斯克广告费的迹象。
* 2026 年 12 月 15 日，是否可以宣告 Terraform Cloud 已经死了？
* 想了半天 ermt 是什么缩写：newermt, newer,mt
* 更新小香薯，个头不大，看着不噎，实际差点噎死：高山红薯>榴莲红薯>小香薯>>烟薯。
* 催收会抽佣应收款的 40%。
* 日本年度汉字：嵐。Grok 给我的年度汉字是：韧。
* 同事去海南过夏天了。
* 一个确定性的事情，给出一个模糊的结论，真的让人很难受。
* Gemini 也太擅长夸夸夸了。
* 同事的 bot 失控了，自己给其他同事发消息
* 最近一些同事去北京出差，大家又聊到了北京，大多都不太喜欢北京，很难说是单一的事情/原因，但是一堆的事情综合起来，最后得到的不喜欢北京的感受。
* 穿上秋裤了。