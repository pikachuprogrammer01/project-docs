#!/bin/bash
set -e

REPO_URL="https://github.com/pikachuprogrammer01/project-docs.git"
SKILL_NAME="project-docs"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
TMP_DIR=$(mktemp -d)

echo "🔧 Installing project-docs skill for Claude Code..."

# 检查 git
if ! command -v git &> /dev/null; then
    echo "❌ Error: git is not installed. Please install git first."
    exit 1
fi

# 克隆仓库（重定向所有输出到 /dev/null）
if ! git clone --depth 1 "$REPO_URL" "$TMP_DIR" > /dev/null 2>&1; then
    echo "❌ Error: Failed to clone repository."
    rm -rf "$TMP_DIR"
    exit 1
fi

# 检查 .skill 文件是否存在
SKILL_FILE="$TMP_DIR/${SKILL_NAME}.skill"
if [ ! -f "$SKILL_FILE" ]; then
    echo "❌ Error: ${SKILL_NAME}.skill not found in repository."
    rm -rf "$TMP_DIR"
    exit 1
fi

# 创建 Claude skills 目录
mkdir -p "$HOME/.claude/skills"

# 如果已存在，备份旧版本
if [ -d "$SKILL_DIR" ]; then
    BACKUP_DIR="$HOME/.claude/skills/.backup-${SKILL_NAME}-$(date +%Y%m%d%H%M%S)"
    echo "⚠️  Existing skill found. Backing up to: $BACKUP_DIR"
    mv "$SKILL_DIR" "$BACKUP_DIR"
fi

# 创建标准 skill 文件夹结构
mkdir -p "$SKILL_DIR"

# 将 .skill 文件内容复制为 SKILL.md
cp "$SKILL_FILE" "$SKILL_DIR/SKILL.md"

# 清理临时目录
rm -rf "$TMP_DIR"

echo "✅ Successfully installed to: $SKILL_DIR"
echo ""
echo "📋 Usage:"
echo "   1. Restart Claude Code or start a new conversation"
echo "   2. Type: /skills  to verify it's loaded"
echo "   3. Or simply ask Claude to help write project documentation"
echo ""
echo "📝 For Claude.ai (Web/Desktop):"
echo "   Import the .skill file directly from the repository"
