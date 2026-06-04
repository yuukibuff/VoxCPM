#!/bin/bash
# 音色设计：不需要参考音频
# 用法: bash /workspace/run_design.sh

set -e
export PATH="$HOME/.local/bin:$PATH"
cd /workspace

TEXT="你好，欢迎使用 VoxCPM。"
OUT="/workspace/design_out.wav"

echo "输出文件: $OUT"
echo "开始生成..."

voxcpm design \
  --text "$TEXT" \
  --output "$OUT" \
  --no-denoiser \
  --device cpu

echo "完成: $OUT"
