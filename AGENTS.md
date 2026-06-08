# AGENTS.md

## Cursor Cloud specific instructions

### Project shape

Single Python package (`voxcpm`) under `src/voxcpm/`. Optional Gradio apps at repo root: `app.py` (port **8808**) and `lora_ft_webui.py` (port **7860**). No Docker Compose or monorepo services.

### Dependency refresh

After `git pull`, reinstall editable deps:

```bash
pip install -e ".[dev]"
```

`pytest`, `black`, and `flake8` are installed as console scripts under `~/.local/bin`; prefer `python3 -m pytest`, `python3 -m black`, and `python3 -m flake8` if PATH is minimal.

### Lint and test

| Task | Command |
|------|---------|
| Tests | `python3 -m pytest tests/ -v` |
| Format check | `python3 -m black --check src tests scripts` |
| Lint | `python3 -m flake8 src tests` (default 79 cols; `pyproject.toml` sets Black line-length 120) |
| Package build | `pip install build && python3 -m build` |

There is no CI workflow for tests; local `pytest` is the source of truth. Tests mock HF weights and do not require GPU or network.

### Running apps (inference)

- **CLI** (Voice Design): `voxcpm design --text "..." --output out.wav --no-denoiser --device cpu`
- **Web demo**: `python3 app.py --port 8808 --device cpu` → http://localhost:8808
- **LoRA WebUI**: `python3 lora_ft_webui.py` → http://localhost:7860

First real inference downloads **openbmb/VoxCPM2** from Hugging Face (~several GB). Set `HF_TOKEN` for higher rate limits. Use `--local-files-only` or `--model-path` when weights are already cached.

### Runtime notes

- **GPU**: CUDA recommended for training and fast inference; CPU works for dev/tests but VoxCPM2 inference is slow (~minutes on CPU for first run).
- **Denoiser / ASR**: ZipEnhancer and FunASR (SenseVoiceSmall) load on demand; disable denoiser with `--no-denoiser` or `load_denoiser=False` to reduce deps and download size for smoke tests.
- **Long-running processes**: Use tmux for `app.py` and inference jobs; model load + generation can take several minutes on CPU.
- **Gradio**: Model loads on first **Generate** in the UI, not at server startup—HTTP 200 on `/` only means the UI is up.

See `README.md` / `README_zh.md` for full API, fine-tuning, and production (vLLM-Omni) docs.
