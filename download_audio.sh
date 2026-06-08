#!/bin/bash
# 从网址下载你的参考音频（不用 Files 上传按钮）
#
# 用法：
#   1. 在 Files 里打开本文件
#   2. 把下面 AUDIO_URL 改成你的音频直链
#   3. 保存后终端执行: bash /workspace/download_audio.sh
#   4. 再执行: bash /workspace/run_clone.sh

set -e
cd /workspace

# ========== 只改这一行：你的 wav/mp3 直链 ==========
AUDIO_URL="在这里粘贴或手打你的音频下载链接"
# ==================================================

OUT="/workspace/my_reference.wav"

if [ "$AUDIO_URL" = "在这里粘贴或手打你的音频下载链接" ]; then
  echo "请先在 Files 里打开 download_audio.sh，把 AUDIO_URL 改成真实链接后保存。"
  exit 1
fi

echo "正在下载到 $OUT ..."
curl -fsSL -o "$OUT" "$AUDIO_URL"

echo "下载完成:"
ls -lh "$OUT"
echo ""
echo "下一步：打开 run_clone.sh，把 REF_AUDIO 改成:"
echo "  REF_AUDIO=\"/workspace/my_reference.wav\""
echo "然后执行: bash /workspace/run_clone.sh"
