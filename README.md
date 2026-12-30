# Humanizer 中文版：中文 AI 写作去痕与自然改写 Skill

[![Validate package](https://github.com/holygeek00/humanizer-zh-cn/actions/workflows/validate.yml/badge.svg)](https://github.com/holygeek00/humanizer-zh-cn/actions/workflows/validate.yml)
[![Sync upstream](https://github.com/holygeek00/humanizer-zh-cn/actions/workflows/sync-upstream.yml/badge.svg)](https://github.com/holygeek00/humanizer-zh-cn/actions/workflows/sync-upstream.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Agent Skill](https://img.shields.io/badge/Agent_Skill-Codex%20%7C%20Claude_Code-blue)](#支持的-agent)

把中文初稿里的套话换成读者需要的信息，保留事实和你的语气。可用于文章、报告、邮件、聊天消息和技术说明。默认只返回终稿，原文写得好就不动。

[改写效果](#改写效果) · [30 秒安装](#30-秒安装) · [使用方法](#使用方法) · [其他安装方式](#其他安装方式) · [33 类模式](#33-类中文-ai-写作模式) · [常见问题](#常见问题)

## 改写效果

**改写前**

> 本次功能升级以用户体验为核心抓手，通过上线订单页自助退款入口，进一步赋能售后服务提质增效。上线后，每天需要人工处理的退款工单从 120 件降到 45 件，充分彰显了团队持续创新的卓越能力。

**改写后**

> 订单页上线自助退款入口后，每天需要人工处理的退款工单从 120 件降到 45 件。

工单数量变了，原文只说了时间先后。改写保留这层关系，没有断言降幅全靠新入口。

| 原稿 | 改写 |
|---|---|
| 很抱歉给你带来不便。我们重复扣款，今天已退回多扣的一笔，可能要三个工作日才到账。 | 对不起，我们多扣了你一笔钱。今天已经退了，可能要三个工作日才到账。 |
| 当然可以！以下是通知：周五停课。希望对你有帮助！ | 周五停课。 |
| 服了。重启两次了，还是黑屏。 | 服了。重启两次了，还是黑屏。 |

## 30 秒安装

```bash
npx skills add holygeek00/humanizer-zh-cn --global
```

安装后新开会话或重新加载 Skills，然后直接说：

```text
用 $humanizer-zh 去掉下面这段中文的 AI 味，保留事实、原意和语气：

[粘贴文本]
```

没有终端也可以打开 [SKILL.md](SKILL.md)，把指令复制到对话里，再贴上待改稿。

## 使用方法

| 想要的结果 | 可以这样说 |
|---|---|
| 只要终稿（默认） | 用 `$humanizer-zh` 改这段话，语气随意一点。 |
| 终稿和修改理由 | 改完后说明最重要的两处改动。 |
| 只要审校意见 | 指出哪些句子像套话，别改文件。 |
| 直接改文件 | 润色 `docs/intro.md` 的正文并写回，告诉我检查了哪些章节。 |

文件模式会先读完当前文件，保留代码、命令、路径、数据、元数据和链接目标。仅提供路径不会触发写回。

### 按自己的语气写

```text
用 $humanizer-zh 按样稿的语气改写，只用待改稿里的事实。

样稿：我晚十分钟到，你们先点，别等我哈。
待改稿：由于大雨，本次活动改在室内举行，开始时间仍为下午四点。
```

> 雨太大了，咱们改在室内，还是下午四点开始哈。

样稿里的迟到和点餐没有带进活动通知。也可以给两三段同类文字，让技能参考你的句长、标点和常用词。

### 黑话里藏了哪些信息

“AI 赋能业务增长”换成“AI 助力业务增长”，读者还是不知道谁用了 AI、做了什么、效果如何。技能会从原文找动作、对象和依据。缺少关键信息时先问，不会替你编出公司、数字或案例。详见[黑话处理示例](SKILL.md#先找回被黑话吃掉的信息)。

## 其他安装方式

选一种即可。独立技能名为 `humanizer-zh`，可与英文版共存。插件模式下请以客户端显示的完整技能名为准。

### Codex

```bash
npx skills add holygeek00/humanizer-zh-cn --global --agent codex
```

也可以从 Codex 插件市场安装。

```bash
codex plugin marketplace add holygeek00/humanizer-zh-cn
codex plugin add humanizer-zh@humanizer-zh-cn
```

### Claude Code

```text
/plugin marketplace add holygeek00/humanizer-zh-cn
/plugin install humanizer-zh@humanizer-zh-cn
```

### GitHub CLI

```bash
gh skill preview holygeek00/humanizer-zh-cn humanizer-zh@main
gh skill install holygeek00/humanizer-zh-cn humanizer-zh@main --agent codex
```

### Cursor 和 pi

```bash
# Cursor
npx skills add holygeek00/humanizer-zh-cn --global --agent cursor

# pi
pi install git:github.com/holygeek00/humanizer-zh-cn
```

### 手动安装和 ZIP

把 [SKILL.md](SKILL.md) 放进客户端技能目录下的 `humanizer-zh/` 文件夹。接受技能压缩包的客户端可用 [GitHub ZIP](https://github.com/holygeek00/humanizer-zh-cn/archive/refs/heads/main.zip)。重新加载技能或新开会话后使用。

## 33 类中文 AI 写作模式

| # | 模式 | 典型表现 |
|---|---|---|
| 1 | 空泛拔高意义 | “开启新篇章”“具有里程碑意义” |
| 2 | 用名气和媒体名单代替信息 | “多家权威媒体广泛关注” |
| 3 | 句尾堆叠“从而、进而、助力” | “从而提升……进一步赋能……” |
| 4 | 宣传稿和广告腔 | “匠心打造”“震撼来袭” |
| 5 | 模糊归因和“据悉” | “有专家表示”“研究表明”却无来源 |
| 6 | “挑战与展望”模板 | “尽管面临挑战，未来仍可期” |
| 7 | 抽象动词吞掉具体动作 | 赋能、聚焦、生态、闭环、抓手 |
| 8 | 回避简单判断句 | “定位于”“作为……载体” |
| 9 | 先否后肯和假想反驳 | “不仅是……更是……” |
| 10 | 强凑三点和排比 | 无论内容都分成三项 |
| 11 | 机械重复句首或轮换称呼 | 每句都用“我们”，或同一对象不断换称呼 |
| 12 | 含糊的关联和范围 | “与……关系密切”却不说什么关系 |
| 13 | 无主句和责任主体消失 | “已完成”“得到有效提升” |
| 14 | 破折号、括号和补充说明过密 | 用标点制造戏剧停顿 |
| 15 | 加粗和重点标记过多 | 每段机械加粗关键词 |
| 16 | “小标题加解释”式清单泛滥 | “体验：……性能：……安全：……” |
| 17 | 标题对仗和口号化 | “洞察趋势：解码未来” |
| 18 | 表情符号装饰结构 | 用 🚀💡✅ 代替层级 |
| 19 | 全角半角与引号混用 | 全角半角混杂、概念滥加引号 |
| 20 | 聊天机器人残留 | “当然可以”“希望对你有帮助” |
| 21 | 知识边界免责声明与猜测补洞 | “公开资料有限，因此她可能……” |
| 22 | 讨好和附和 | “你说得太对了” |
| 23 | 冗余套话 | “值得注意的是”“在此基础之上” |
| 24 | 过度限定 | “在某种程度上可能会产生一定影响” |
| 25 | 万能正能量结尾 | “让我们拭目以待”“再创辉煌” |
| 26 | 四字词和成语连用 | “凝心聚力、锐意进取、攻坚克难” |
| 27 | 权威口吻和“本质论” | “底层逻辑是”“归根结底” |
| 28 | 预告式开场和复述对方已知的信息 | “下面来看结果”或复述对方的问题 |
| 29 | 标题后重复标题 | 标题下一句只复述标题 |
| 30 | 围绕写作或修改过程打转 | 非更新日志反复说新增、优化、调整 |
| 31 | 人造金句和短句连击 | 把次数拆成一串短句，再补一条道理 |
| 32 | 空洞比喻和格言公式 | “数据是灯塔，信任是底色” |
| 33 | 假装坦诚的反问开头 | “说实话？答案可能出乎意料” |

完整说明、误伤保护和改写流程见 [SKILL.md](SKILL.md)。

## 与上游的关系

本项目由 [Siqi Chen 的英文版 Humanizer](https://github.com/blader/humanizer) 衍生，独立维护简体中文规则。英文版现有 26 类模式，中文版沿用原有的 33 个编号，分别处理中文四字词、职场黑话、全半角标点等问题。中文版只使用原稿和用户提供的事实，样稿只用于学习语气。

详见[上游规则映射](LOCALIZATION.md)和[中文改写测试](tests/edits.md)。

## 常见问题

### 这是中文 AI 检测器吗？

不是。它是中文文本改写和审校 Skill，用来处理可观察的写作问题，不判断一段文字究竟由人还是 AI 创作。

### 能降低 AI 检测率或 AIGC 检测率吗？

不承诺。不同检测器的结果不稳定，本项目也不以规避学校、期刊或公司的 AI 使用规定为目标。它解决的是套话、黑话、机械结构和事实漂移。

### 可以处理论文、报告和技术文档吗？

可以审校表达，但会保留术语、数字、引文、代码和真正的不确定性。它不会编造实验结果、参考文献或数据，也不能替代领域审稿。

### ChatGPT、Codex 和 Claude Code 都能用吗？

仓库已验证 Codex 的 Skills CLI 发现和 Claude Code 插件清单。`SKILL.md` 是纯 Markdown，也可以作为指令交给其他支持 Skills 或自定义提示词的 Agent；具体加载方式取决于宿主。

### 支持繁体中文吗？

当前规则和例句主要面向简体中文。繁体文本可以尝试使用，但尚未针对台湾、香港等地区的词汇和语感做系统验证。

## 上游同步

[同步工作流](.github/workflows/sync-upstream.yml) 每周检查 `blader/humanizer` 的 `main`，也支持手动触发。只自动合并通过校验的少量非运行时改动。涉及中文规则、插件、脚本或合并冲突时，在本仓库创建审查 issue，详情见[维护说明](LOCALIZATION.md)。

## 版本记录

- **5.0.2-zh.1** 同步上游 5.0.2 及后续修正。默认只交付终稿，增加只审校模式，保护原话、数字和聊天语气，修复同步工作流，增加 Codex 插件和 GitHub CLI 等安装入口。

[中文版更新记录](CHANGELOG.md) · [上游更新记录](https://github.com/blader/humanizer/blob/main/CHANGELOG.md)

## 许可证与署名

本项目遵循 [MIT License](LICENSE)。原始版权声明 `Copyright (c) 2025 Siqi Chen` 保持不变。任何复制或重要部分的再分发都应附带该版权与许可声明。

- 原项目：https://github.com/blader/humanizer
- 本地化维护：https://github.com/holygeek00/humanizer-zh-cn

## 反馈与贡献

发现误改或漏改，可以[提交 issue](https://github.com/holygeek00/humanizer-zh-cn/issues/new/choose)。请先去掉原文和结果里的隐私信息。
