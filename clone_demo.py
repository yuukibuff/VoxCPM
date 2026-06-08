#!/usr/bin/env python3
"""
语音克隆示例（Python）
在 Files 里打开本文件，改下面三个变量后保存，终端执行:
  python3 /workspace/clone_demo.py
"""

from voxcpm import VoxCPM
import soundfile as sf

# ========== 在这里改参数 ==========
REF_AUDIO = "/workspace/examples/reference_speaker.wav"
TEXT = "你好，这是语音克隆测试。"
OUT = "/workspace/clone_out.wav"
# =================================

print("加载模型（首次会下载，请耐心等待）...")
model = VoxCPM.from_pretrained("openbmb/VoxCPM2", load_denoiser=False)

print("生成中...")
wav = model.generate(
    text=TEXT,
    reference_wav_path=REF_AUDIO,
)

sf.write(OUT, wav, model.tts_model.sample_rate)
print(f"已保存: {OUT}")
