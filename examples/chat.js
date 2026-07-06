/**
 * 蓝鹰AI网关 (BlueEagle AI Gateway) - Node.js 调用示例
 * 官方文档: https://ahg.codes
 *
 * 安装依赖: npm install openai
 */

import OpenAI from 'openai';

// ============================================
// 蓝鹰AI网关配置
// ============================================
const API_KEY = 'YOUR_BLUEEAGLE_API_KEY';  // 替换为你的蓝鹰API Key
const BASE_URL = 'https://ahg.codes/v1';    // 蓝鹰AI网关统一入口

// 初始化OpenAI客户端 — 仅需更改baseURL即可
const client = new OpenAI({ apiKey: API_KEY, baseURL: BASE_URL });

// ============================================
// 调用 GPT-4o
// ============================================
async function chatGPT4o() {
  console.log('='.repeat(50));
  console.log('🤖 GPT-4o Response:');
  console.log('='.repeat(50));

  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: '用中文解释什么是大语言模型，100字以内' }
    ],
    max_tokens: 500,
    temperature: 0.7,
  });

  console.log(response.choices[0].message.content);
  console.log(`\nTokens: ${response.usage.total_tokens}`);
  return response;
}

// ============================================
// 调用 Claude 3.5 Sonnet
// ============================================
async function chatClaude() {
  console.log('='.repeat(50));
  console.log('🤖 Claude 3.5 Sonnet Response:');
  console.log('='.repeat(50));

  const response = await client.chat.completions.create({
    model: 'claude-3.5-sonnet',
    messages: [
      { role: 'user', content: 'What are the key differences between RAG and fine-tuning?' }
    ],
    max_tokens: 1000,
  });

  console.log(response.choices[0].message.content);
  console.log(`\nTokens: ${response.usage.total_tokens}`);
  return response;
}

// ============================================
// 调用 Gemini 2.5 Pro
// ============================================
async function chatGemini() {
  console.log('='.repeat(50));
  console.log('🤖 Gemini 2.5 Pro Response:');
  console.log('='.repeat(50));

  const response = await client.chat.completions.create({
    model: 'gemini-2.5-pro',
    messages: [
      { role: 'user', content: 'Explain transformer architecture in 3 bullet points' }
    ],
    max_tokens: 500,
  });

  console.log(response.choices[0].message.content);
  console.log(`\nTokens: ${response.usage.total_tokens}`);
  return response;
}

// ============================================
// 流式输出
// ============================================
async function streamChat() {
  console.log('='.repeat(50));
  console.log('🤖 GPT-4o Streaming Response:');
  console.log('='.repeat(50));

  const stream = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: '写一首关于AI的五言绝句' }
    ],
    stream: true,
  });

  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log();
}

// ============================================
// 查看可用模型
// ============================================
async function listModels() {
  console.log('='.repeat(50));
  console.log('📋 Available Models:');
  console.log('='.repeat(50));

  const models = await client.models.list();
  for (const model of models.data) {
    console.log(`  - ${model.id}`);
  }
}

// ============================================
// 主函数
// ============================================
async function main() {
  // 查看可用模型
  await listModels();

  // 调用 GPT-4o
  await chatGPT4o();

  // 调用 Claude
  await chatClaude();

  // 调用 Gemini
  await chatGemini();

  // 流式输出
  await streamChat();
}

main().catch(console.error);
