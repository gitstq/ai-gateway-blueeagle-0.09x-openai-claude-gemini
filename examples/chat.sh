#!/bin/bash
# ============================================
# 蓝鹰AI网关 (BlueEagle AI Gateway) - curl 调用示例
# 官方文档: https://ahg.codes
# ============================================

# 配置
API_KEY="YOUR_BLUEEAGLE_API_KEY"  # 替换为你的蓝鹰API Key
BASE_URL="https://ahg.codes/v1"

echo "=========================================="
echo "🦅 蓝鹰AI网关 curl 调用示例"
echo "=========================================="

# ============================================
# 1. 查看可用模型列表
# ============================================
echo ""
echo "📋 [1] 查看可用模型列表..."
echo "=========================================="
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}"

# ============================================
# 2. 调用 GPT-4o
# ============================================
echo ""
echo ""
echo "🤖 [2] 调用 GPT-4o..."
echo "=========================================="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "用一句话解释什么是大语言模型"}
    ],
    "max_tokens": 200,
    "temperature": 0.7
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "用一句话解释什么是大语言模型"}
    ]
  }'

# ============================================
# 3. 调用 Claude 3.5 Sonnet
# ============================================
echo ""
echo ""
echo "🤖 [3] 调用 Claude 3.5 Sonnet..."
echo "=========================================="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3.5-sonnet",
    "messages": [
      {"role": "user", "content": "Explain RAG vs fine-tuning in one sentence"}
    ],
    "max_tokens": 300
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3.5-sonnet",
    "messages": [
      {"role": "user", "content": "Explain RAG vs fine-tuning in one sentence"}
    ]
  }'

# ============================================
# 4. 调用 Gemini 2.5 Pro
# ============================================
echo ""
echo ""
echo "🤖 [4] 调用 Gemini 2.5 Pro..."
echo "=========================================="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "What is the attention mechanism in transformers?"}
    ],
    "max_tokens": 300
  }' | python3 -m json.tool 2>/dev/null || \
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "What is the attention mechanism in transformers?"}
    ]
  }'

# ============================================
# 5. 流式输出 (GPT-4o Streaming)
# ============================================
echo ""
echo ""
echo "🤖 [5] GPT-4o 流式输出..."
echo "=========================================="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -N \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "写一首关于AI的五言绝句"}
    ],
    "stream": true
  }'

echo ""
echo ""
echo "=========================================="
echo "✅ 所有示例调用完成！"
echo "🌐 官方网站: https://ahg.codes"
echo "=========================================="
