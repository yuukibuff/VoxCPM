#!/bin/bash
# 启动 Gradio 网页（不要按 Ctrl+C）
# 用法: bash /workspace/start_web.sh
# 然后在 Desktop 浏览器打开 http://127.0.0.1:8808

export PATH="$HOME/.local/bin:$PATH"
export TOKENIZERS_PARALLELISM=false
cd /workspace

echo "启动中... 看到 Running on local URL 后，在 Desktop 浏览器打开:"
echo "  http://127.0.0.1:8808"
echo "（不要关闭本终端）"

python3 app.py --port 8808 --device cpu
