# 🪞 Self Mirror

**让 AI 告诉你，你到底是一个什么样的人。**

Self Mirror 是一个 [Claude Code](https://claude.ai/code) Skill，它会分析你在所有 AI 工具中的聊天记录，生成一份深度个人画像。

你在不同 AI 面前是不同的人。编程工具里的将军、网页端的探索者、凌晨3点的真实自我——拼在一起才是完整的你。

## 安装

```bash
git clone https://github.com/caigou-xyz/self-mirror.git
cd self-mirror
./install.sh
```

或者手动复制：
- `skills/self-mirror/SKILL.md` → `~/.claude/skills/self-mirror/SKILL.md`
- `commands/self-mirror.md` → `~/.claude/commands/self-mirror.md`

## 使用

在 Claude Code 中输入：

```
/self-mirror          # 平衡模式 — 像好朋友跟你说实话
/self-mirror strict   # 严格模式 — 第三人称临床视角，不留情面
/self-mirror rainbow  # 彩虹模式 — 正面框架，适合自我展示
```

## 它会做什么

### 1. 自动扫描数据源

| 数据源 | 检测方式 | 需要你做什么 |
|--------|---------|-------------|
| Claude Code | 自动（`~/.claude/history.jsonl`） | 什么都不用做 |
| Claude Web | 扫描 Downloads 目录 | [导出](https://claude.ai) → Settings → Privacy → Export |
| ChatGPT | 扫描 Downloads 目录 | [导出](https://chatgpt.com) → Settings → Data Controls → Export |
| Cursor | 自动（本地 SQLite） | 什么都不用做 |

扫描完成后会告诉你找到了什么、缺什么，**问你是否需要补充数据后再分析**。

更多数据源 = 更立体的画像。单一数据源只能看到一个切面。

### 2. 全量分析

派出多个 Agent 并行分析不同时间段的数据，覆盖 **15个维度**：

- 工作行为、思维方式、情绪指纹、价值排序、恐惧图谱
- 注意力真实分配、压力响应、认知边界、社交模式、进化轨迹
- MBTI 推断、专属标签、一句话总结
- 跨工具人格对比（多数据源时）
- 改进建议（🔴紧急 / 🟡重要 / 🟢成长方向）

### 3. 输出报告

生成 Markdown 文件保存到当前目录，包含完整的分析报告。

## 为什么

> 性格测试问的是"你觉得你是什么样的人"——那是你的自我叙事。
>
> 你在 AI 工具里的行为是你的**真实叙事**。两者之间的差距，就是一个人对自己的误解程度。

你在和 AI 对话时是最卸下防备的状态。你不需要管理任何人的情绪，不需要维护人设。凌晨3点对着 Claude Code 发出的那条消息，可能比任何性格测试都更准确地描述了你是谁。

而且这些数据是**纵向的**。不是一张快照，是一部连续剧。它不只知道你现在是什么样，它知道你是怎么变成现在这样的。

## 隐私

- 所有分析在**本地**完成，数据不会上传到任何地方
- Skill 本身不存储任何数据，只读取已有的本地文件
- 报告保存在你的本地目录
- 如果数据中包含 API Key 等敏感信息，报告中不会引用

## 设计原则

基于 [Prompt 与 Agent 设计规范](https://github.com/caigou-xyz/self-mirror/blob/main/DESIGN.md) 构建：

- **属性定义，不用段落** — Agent 角色用属性列表定义
- **约束边界，放开路径** — 告诉 AI 要什么和不要什么，中间让它自己来
- **高信噪比** — 每个 token 都有信息量
- **显式失败路径** — 数据不足时声明，不硬凑

## License

MIT
