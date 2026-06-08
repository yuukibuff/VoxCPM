#!/bin/bash
# 语音克隆：用参考音频生成新句子
# 用法: bash /workspace/run_clone.sh
# 修改下面 REF_AUDIO、TEXT、OUT 即可

set -e
export PATH="$HOME/.local/bin:$PATH"
cd /workspace

REF_AUDIO="/workspace/examples/reference_speaker.wav"
TEXT="你好，这是语音克隆测试。"
OUT="/workspace/clone_out.wav"

echo "参考音频: $REF_AUDIO"
echo "输出文件: $OUT"
echo "开始生成（首次会下载模型，请耐心等待）..."

voxcpm clone \
  --text "$TEXT" \
  --reference-audio "$REF_AUDIO" \
  --output "$OUT" \
  --no-denoiser \
  --device cpu

echo "完成: $OUT"
