#!/bin/bash

echo "========================================="
echo " DeepSeek V4 Pro + Claude Code 配置工具"
echo "========================================="
echo ""

read -p "请输入你的 DeepSeek API Key: " API_KEY

# 配置全局配置
GLOBAL_CLAUDE_DIR="$HOME/.claude"
GLOBAL_SETTINGS_FILE="$GLOBAL_CLAUDE_DIR/settings.json"
mkdir -p "$GLOBAL_CLAUDE_DIR"

cat > "$GLOBAL_SETTINGS_FILE" << EOF
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.deepseek.com/anthropic",
    "ANTHROPIC_AUTH_TOKEN": "$API_KEY",
    "ANTHROPIC_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "deepseek-v4-flash[1m]",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1",
    "CLAUDE_CODE_EFFORT_LEVEL": "max"
  }
}
EOF

echo "✅ 全局配置已保存到: $GLOBAL_SETTINGS_FILE"

# 配置项目级配置（如果在项目目录中）
if [ -d ".claude" ]; then
  PROJECT_SETTINGS_FILE=".claude/settings.json"
  cat > "$PROJECT_SETTINGS_FILE" << EOF
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.deepseek.com/anthropic",
    "ANTHROPIC_AUTH_TOKEN": "$API_KEY",
    "ANTHROPIC_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "deepseek-v4-pro[1m]",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "deepseek-v4-flash[1m]",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1",
    "CLAUDE_CODE_EFFORT_LEVEL": "max"
  }
}
EOF
  echo "✅ 项目配置已保存到: $PROJECT_SETTINGS_FILE"
fi

echo ""
echo "========================================="
echo "在 Trae IDE 中使用 Claude Code:"
echo "========================================="
echo "1. 在 Trae IDE 中打开 Claude Code"
echo "2. 它会自动读取配置文件"
echo ""
echo "或者在命令行中运行:"
echo "   claude"
echo ""
echo "或者在 Trae IDE 中直接配置自定义模型:"
echo "   查看 trae_config.md 获取详细指南"
echo "========================================="
