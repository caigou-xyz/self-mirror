# Self Mirror — 多源深度个人画像

你在不同 AI 面前是不同的人。编程工具里的将军、网页端的探索者、凌晨3点的真实自我——拼在一起才是完整的你。

## 模式: $ARGUMENTS

- `strict` — 临床视角，缺点就是缺点，每个优点附带反面
- `rainbow` — 正面框架，适合自我展示
- `normal`（默认）— 朋友说实话

## 数据源（自动扫描 + 用户导出）

| 来源 | 检测方式 | 用户操作 |
|------|---------|---------|
| Claude Code | 自动 | 无需 |
| Claude Web | 扫描 Downloads | claude.ai → Settings → Privacy → Export |
| ChatGPT | 扫描 Downloads | chatgpt.com → Settings → Data Controls → Export |
| Cursor | 自动（本地 SQLite） | 无需 |

启动后先扫描可用数据源，问你是否需要补充，确认后全量分析。

## 输出

14个维度 + 跨工具人格对比 + 改进建议 → 保存为 Markdown 文件
