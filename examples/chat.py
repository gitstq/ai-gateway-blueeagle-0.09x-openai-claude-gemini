"""
蓝鹰AI网关 (BlueEagle AI Gateway) - Python 调用示例
官方文档: https://ahg.codes

安装依赖: pip install openai
"""

from openai import OpenAI

# ============================================
# 蓝鹰AI网关配置
# ============================================
API_KEY = "YOUR_BLUEEAGLE_API_KEY"  # 替换为你的蓝鹰API Key
BASE_URL = "https://ahg.codes/v1"   # 蓝鹰AI网关统一入口

# 初始化OpenAI客户端 — 仅需更改base_url即可
client = OpenAI(api_key=API_KEY, base_url=BASE_URL)


def chat_gpt4o():
    """调用 GPT-4o 模型"""
    print("=" * 50)
    print("🤖 GPT-4o Response:")
    print("=" * 50)

    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "用中文解释什么是大语言模型，100字以内"}
        ],
        max_tokens=500,
        temperature=0.7,
    )

    print(response.choices[0].message.content)
    print(f"\nTokens: {response.usage.total_tokens}")
    return response


def chat_claude():
    """调用 Claude 3.5 Sonnet 模型"""
    print("=" * 50)
    print("🤖 Claude 3.5 Sonnet Response:")
    print("=" * 50)

    response = client.chat.completions.create(
        model="claude-3.5-sonnet",
        messages=[
            {"role": "user", "content": "What are the key differences between RAG and fine-tuning?"}
        ],
        max_tokens=1000,
    )

    print(response.choices[0].message.content)
    print(f"\nTokens: {response.usage.total_tokens}")
    return response


def chat_gemini():
    """调用 Gemini 2.5 Pro 模型"""
    print("=" * 50)
    print("🤖 Gemini 2.5 Pro Response:")
    print("=" * 50)

    response = client.chat.completions.create(
        model="gemini-2.5-pro",
        messages=[
            {"role": "user", "content": "Explain transformer architecture in 3 bullet points"}
        ],
        max_tokens=500,
    )

    print(response.choices[0].message.content)
    print(f"\nTokens: {response.usage.total_tokens}")
    return response


def stream_chat():
    """流式输出示例"""
    print("=" * 50)
    print("🤖 GPT-4o Streaming Response:")
    print("=" * 50)

    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "写一首关于AI的五言绝句"}
        ],
        stream=True,
    )

    for chunk in stream:
        if chunk.choices[0].delta.content is not None:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print()


def list_models():
    """查看可用模型列表"""
    print("=" * 50)
    print("📋 Available Models:")
    print("=" * 50)

    models = client.models.list()
    for model in models.data:
        print(f"  - {model.id}")


if __name__ == "__main__":
    # 查看可用模型
    list_models()

    # 调用 GPT-4o
    chat_gpt4o()

    # 调用 Claude
    chat_claude()

    # 调用 Gemini
    chat_gemini()

    # 流式输出
    stream_chat()
