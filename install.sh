#!/bin/bash
# Self Mirror — 一键安装脚本
# 将 skill 和 command 复制到 Claude Code 对应目录

set -e

CLAUDE_DIR="$HOME/.claude"
SKILL_DIR="$CLAUDE_DIR/skills/self-mirror"
CMD_DIR="$CLAUDE_DIR/commands"

# 检查 Claude Code 是否存在
if [ ! -d "$CLAUDE_DIR" ]; then
  echo "❌ 未检测到 Claude Code (~/.claude 不存在)"
  echo "   请先安装 Claude Code: https://claude.ai/code"
  exit 1
fi

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# 创建目录
mkdir -p "$SKILL_DIR"
mkdir -p "$CMD_DIR"

# 复制文件
cp "$SCRIPT_DIR/skills/self-mirror/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$SCRIPT_DIR/commands/self-mirror.md" "$CMD_DIR/self-mirror.md"

echo "✅ Self Mirror 安装成功"
echo ""
echo "使用方式:"
echo "  /self-mirror          — 平衡模式（默认）"
echo "  /self-mirror strict   — 残酷真实模式"
echo "  /self-mirror rainbow  — 正面包装模式"
echo ""
echo "首次运行会扫描你的所有 AI 数据源，问你是否需要补充数据后再分析。"
