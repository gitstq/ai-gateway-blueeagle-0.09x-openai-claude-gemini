<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

### **全球顶尖大模型统一API网关 — 一站式接入所有主流AI模型**

**Your Unified API Gateway to the World's Best AI Models**

[![BlueEagle](https://img.shields.io/badge/BlueEagle-AI%20Gateway-blue)](https://ahg.codes)
[![0.09x Pricing](https://img.shields.io/badge/Price-0.09x%20Official%20Cost-green)](https://ahg.codes)
[![1:1 Recharge](https://img.shields.io/badge/Recharge-1%3A1%20Ratio-orange)](https://ahg.codes)
[![Native Pool](https://img.shields.io/badge/Pool-100%25%20Native%20Official-success)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/API-OpenAI%20Compatible-9cf)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/Trial-Free%20Credits-yellow)](https://ahg.codes)

**🌐 官方网站：[https://ahg.codes](https://ahg.codes)**

✨ *1:1充值比例 · 0.09x消耗倍率 · 100%原生号池 · 零代码迁移* ✨

</div>

---

## 🇨🇳 中文简介 | Chinese Introduction

蓝鹰AI网关（BlueEagle AI Gateway）是一个面向全球开发者的**高质量AI大模型API中转服务**。我们提供统一的OpenAI兼容接口，让您只需一个API Key即可接入全球顶尖AI模型。

### 🔥 为什么选择蓝鹰？

| 优势 | 说明 |
|------|------|
| 💰 **0.09x 超低消耗** | 仅为官方定价的 **9%**，$1官方额度仅需 ¥0.09 |
| 💳 **1:1 充值比例** | 充1元人民币 = 1美元官方额度，汇率无损耗 |
| 🏆 **100%原生号池** | 无掺假、无共享、无二次中转，全原生官方API |
| 🔄 **智能负载均衡** | 多账号智能调度 + 毫秒级自动故障切换 |
| 🔌 **零代码迁移** | 完全兼容OpenAI接口规范，改一行Base URL即可 |
| 🎁 **免费测试额度** | 注册即送测试额度，体验后再决定 |
| ♾️ **额度永不过期** | 按量计费，用多少付多少，余额永久有效 |

---

## 🇺🇸 English Introduction

BlueEagle AI Gateway is a **premium AI Large Language Model API relay service** for developers worldwide. We provide a unified OpenAI-compatible interface, allowing you to access the world's top AI models with a single API key.

### 🔥 Why BlueEagle?

| Advantage | Description |
|-----------|-------------|
| 💰 **0.09x Ultra-Low Cost** | Only **9%** of official pricing — $1 official credit costs just ¥0.09 |
| 💳 **1:1 Recharge Ratio** | ¥1 CNY = $1 USD official credit, zero exchange rate loss |
| 🏆 **100% Native Official Pool** | No mixing, no sharing, no secondary relay — pure native APIs |
| 🔄 **Smart Load Balancing** | Multi-account intelligent scheduling + millisecond failover |
| 🔌 **Zero-Code Migration** | Fully OpenAI API compatible — change one Base URL and go |
| 🎁 **Free Trial Credits** | Sign up and get free credits to test before committing |
| ♾️ **Credits Never Expire** | Pay-as-you-go, your balance is permanent |

---

## 📋 支持模型列表 | Supported Models

### 🟢 已支持 | Currently Supported

| 模型系列 | 模型列表 | 状态 |
|----------|---------|------|
| **OpenAI GPT** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo, o1, o3-mini | ✅ 已上线 |
| **Anthropic Claude** | Claude 4 Sonnet, Claude 4 Opus, Claude 3.5 Sonnet, Claude 3.5 Haiku, Claude 3 Opus | ✅ 已上线 |
| **Google Gemini** | Gemini 2.5 Pro, Gemini 2.5 Flash, Gemini 2.0 Flash, Gemini 1.5 Pro | ✅ 已上线 |
| **Antigravity** | Antigravity 全系列 | ✅ 已上线 |

### 🟡 即将支持 | Coming Soon

| 模型系列 | 预计上线 |
|----------|---------|
| **DeepSeek** | DeepSeek-V3, DeepSeek-R1 |
| **通义千问** | Qwen-Max, Qwen-Plus |
| **Meta Llama** | Llama 3, Llama 3.1 |
| **Mistral** | Mistral Large, Mixtral |

> 📌 持续更新中，访问 [https://ahg.codes](https://ahg.codes) 获取最新模型列表

---

## 🚀 快速开始 | Quick Start

### 方式一：curl 调用

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_BLUEEAGLE_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "Hello, BlueEagle!"
      }
    ]
  }'
```

### 方式二：Python 调用

```python
from openai import OpenAI

# 初始化客户端 — 仅需更改 base_url
client = OpenAI(
    api_key="YOUR_BLUEEAGLE_API_KEY",
    base_url="https://ahg.codes/v1"
)

# 调用 GPT-4o
response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)

print(response.choices[0].message.content)

# 调用 Claude 3.5 Sonnet — 同一个API Key，同一个接口
claude_response = client.chat.completions.create(
    model="claude-3.5-sonnet",
    messages=[
        {"role": "user", "content": "用中文介绍一下你自己"}
    ]
)

print(claude_response.choices[0].message.content)

# 调用 Gemini 2.5 Pro — 无缝切换
gemini_response = client.chat.completions.create(
    model="gemini-2.5-pro",
    messages=[
        {"role": "user", "content": "Explain quantum computing in simple terms"}
    ]
)

print(gemini_response.choices[0].message.content)
```

### 方式三：Node.js 调用

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_BLUEEAGLE_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

async function main() {
  // 调用 GPT-4o
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: 'Hello, BlueEagle!' }
    ]
  });

  console.log(response.choices[0].message.content);
}

main();
```

> 💡 **提示**：如果你已经在使用 OpenAI SDK，只需将 `base_url` 改为 `https://ahg.codes/v1`，将 `api_key` 替换为蓝鹰的 Key，即可零代码切换！

---

## 💰 充值与计费 | Pricing & Billing

### 计费示例 | Pricing Examples

| 使用场景 | 官方价格 (USD) | 蓝鹰价格 (CNY) | 节省 |
|----------|---------------|----------------|------|
| GPT-4o 1M输入token | $2.50 | ¥0.225 | **91%** |
| GPT-4o 1M输出token | $10.00 | ¥0.90 | **91%** |
| Claude 3.5 Sonnet 1M输入 | $3.00 | ¥0.27 | **91%** |
| Claude 3.5 Sonnet 1M输出 | $15.00 | ¥1.35 | **91%** |
| Gemini 2.5 Pro 1M输入 | $1.25 | ¥0.1125 | **91%** |

### 充值流程 | How to Recharge

1. 📝 注册账号：访问 [https://ahg.codes](https://ahg.codes) 注册
2. 🎁 领取测试额度：注册即送免费额度
3. 💳 充值：支持多种支付方式，1:1比例充值
4. 🔑 获取API Key：在控制台生成你的专属Key
5. 🚀 开始调用：使用上方示例代码立即开始

### 核心计费规则

- ✅ **1:1充值** — 充 ¥1 = $1 官方额度
- ✅ **0.09x消耗** — 仅按官方标价的9%扣费
- ✅ **永久有效** — 余额永不过期，不清零
- ✅ **透明计费** — 实时用量查询，每笔消费清晰可查

---

## ⚔️ 竞品对比 | Competitive Comparison

| 特性 | 蓝鹰AI网关 | 其他中转站 | 官方直连 |
|------|-----------|-----------|---------|
| **充值比例** | **1:1** | 1:0.5~0.8 | — |
| **消耗倍率** | **0.09x** | 0.5x~1.5x | 1x |
| **号池质量** | **100%原生官方** | 掺杂共享号 | 100%原生 |
| **API兼容性** | **OpenAI原格式** | 部分兼容 | 各家不同 |
| **负载均衡** | **多账号智能切换** | 单点故障 | 依赖单账号 |
| **免费测试** | **注册即送** | 部分赠送 | 部分赠送 |
| **模型覆盖** | **GPT+Claude+Gemini+更多** | 部分模型 | 需分别注册 |
| **故障切换** | **毫秒级自动** | 手动切换 | 无 |
| **额度有效期** | **永久有效** | 30天~无限制 | 视平台而定 |

---

## 🏗️ 高可用架构 | High Availability Architecture

```
                    ┌─────────────────────────┐
                    │    蓝鹰AI网关控制台      │
                    │  https://ahg.codes       │
                    └───────────┬─────────────┘
                                │
                    ┌───────────▼─────────────┐
                    │   统一API网关层          │
                    │   OpenAI Compatible API  │
                    │   base_url: ahg.codes/v1 │
                    └───────────┬─────────────┘
                                │
              ┌─────────────────┼─────────────────┐
              │                 │                 │
    ┌─────────▼──────┐ ┌──────▼─────────┐ ┌─────▼──────────┐
    │  GPT-4o/o1/o3   │ │ Claude 4 系列   │ │ Gemini 2.5 系列 │
    │  100% Native     │ │ 100% Native      │ │ 100% Native     │
    │  Multi-Account   │ │ Multi-Account     │ │ Multi-Account   │
    │  Load Balanced   │ │ Load Balanced     │ │ Load Balanced   │
    └─────────────────┘ └────────────────┘ └────────────────┘
```

---

## 📞 联系与支持 | Contact & Support

| 渠道 | 链接 |
|------|------|
| 🌐 **官方网站** | [https://ahg.codes](https://ahg.codes) |
| 📧 **邮箱支持** | support@ahg.codes |
| 💬 **在线客服** | 网站右下角在线客服 |
| 📖 **API文档** | [https://ahg.codes/docs](https://ahg.codes) |

---

## 🗺️ 路线图 | Roadmap

- [x] OpenAI GPT 全系列支持
- [x] Anthropic Claude 全系列支持
- [x] Google Gemini 全系列支持
- [x] Antigravity 系列支持
- [ ] DeepSeek 系列支持
- [ ] 通义千问系列支持
- [ ] Llama 3 系列支持
- [ ] Mistral 系列支持
- [ ] 图像生成 API（DALL-E 3、Midjourney）
- [ ] 语音识别/合成 API（Whisper、TTS）
- [ ] Streaming 优化与速率限制提升

---

## ⚠️ 免责声明 | Disclaimer

本项目仓库为蓝鹰AI网关（BlueEagle AI Gateway）的宣传介绍页面。蓝鹰AI网关仅提供合法合规的API中转服务，所有模型调用均通过官方授权渠道进行。

- 本服务不对用户通过API生成的内容承担任何责任
- 用户应遵守所在地区的法律法规，合理使用AI服务
- 禁止使用本服务从事任何违法违规活动
- 所有模型名称、商标归各自所属公司所有

---

<div align="center">

**🦅 蓝鹰AI网关 — 让AI触手可及**

**BlueEagle AI Gateway — Making AI Accessible to Everyone**

[🌐 访问官网](https://ahg.codes) · [🚀 免费注册](https://ahg.codes) · [📖 API文档](https://ahg.codes/docs)

---

**如果觉得好用，请给个 ⭐ Star！**

**If you find this useful, please give us a ⭐ Star!**

</div>
