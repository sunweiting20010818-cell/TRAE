# Trae IDE DeepSeek V4 Pro 配置指南

## 方法 1: Trae IDE 内置 DeepSeek 预设（推荐）

Trae IDE 已经内置了 DeepSeek 模型预设，这是最简单的配置方式：

1. 打开 Trae IDE
2. 点击顶部的模型选择下拉菜单
3. 选择 "Manage Providers" 或 "Custom Model"
4. 在模型列表中找到并添加 DeepSeek
5. 填入你的 DeepSeek API Key
6. 选择模型: `deepseek-v4-pro`

---

## 方法 2: OpenAI 协议自定义配置

如果需要更灵活的配置，可以使用 OpenAI 协议：

### 配置信息：
- **Provider**: OpenAI
- **Base URL**: `https://api.deepseek.com/v1`
- **API Key**: `<你的 DeepSeek API Key>`
- **Model**: `deepseek-v4-pro`

---

## 方法 3: Anthropic 协议自定义配置

也可以通过 Anthropic 协议配置：

### 配置信息：
- **Provider**: Anthropic
- **Base URL**: `https://api.deepseek.com/anthropic`
- **API Key**: `<你的 DeepSeek API Key>`
- **Model**: `deepseek-v4-pro[1m]`

---

## 获取 DeepSeek API Key

访问 https://platform.deepseek.com/api_keys 获取你的 API Key

---

## 模型选择

- **deepseek-v4-pro**: 主模型，适合复杂任务
- **deepseek-v4-flash**: 快速响应，适合简单任务和子代理
