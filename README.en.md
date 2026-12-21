<div align="center">

# 🚀 TIRIPS Hanareum Platform

**Ultra-Lightweight Pure-Rust AI Office, Engineering (CAD/PCB/FEM/LabPlot) & Enterprise Cloud Platform**
*Windows 10/11 · macOS Universal (Apple Silicon & Intel) · Linux — Single Native Binary (Zero Python / Node.js / VC++ Required)*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-0F623C?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-1E3A8A?style=for-the-badge)](./README.en.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-7C2D12?style=for-the-badge)](./README.ru.md)
[![Download Latest](https://img.shields.io/badge/📦_Download_Binaries-v0.8.1-0F623C?style=for-the-badge)](https://github.com/minho-source/hanareum-releases/releases/latest)

</div>

---

## 📌 Overview

**TIRIPS Hanareum Platform** is an all-in-one local desktop AI agent and enterprise AI platform built in **pure Rust** by **TIRIPS Inc.**

With a **single portable executable** (zero Python, Node.js, or Docker dependencies), users can launch a modern local web studio at `http://127.0.0.1:1900` to automate Office documents (PowerPoint, Word, Excel, Korean HWP/HWPX), 3D CAD/FEM engineering (FreeCAD, CalculiX, OrcaSlicer), electronics (KiCad 10), scientific data analysis (KDE LabPlot 2.10+/3.x, VESTA, ParaView), live browser automation, local Ollama LLMs, and Google-SSO corporate AI cloud access.

> 🔒 **Closed-Source Binary Distribution**: This public repository provides **official prebuilt binaries and multilingual user documentation only**. Source code is privately maintained by TIRIPS Inc.

---

## 📦 1. 60-Second Installation & Launch (v0.8.1 Universal Zero-Crash Edition)

👉 **[Download Official v0.8.1 Binaries](https://github.com/minho-source/hanareum-releases/releases/latest)**

| Operating System | Archive File | Quick Start |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)**<br>*(Static CRT · Zero VCRUNTIME140.dll · Legacy Win10 Safe)* | `TIRIPS-Hanareum-v0.8.1-Windows-x64.zip` | 1. **Extract ZIP to a normal folder (e.g., Desktop)**<br>2. Double-click `hanareum.exe` (or `한아름_시작하기_자동권한.bat`)<br>3. Click **Yes** on the UAC prompt *(or click No on restricted lab PCs to auto-fallback smoothly to Standard User mode)*<br>4. Your browser automatically opens `http://127.0.0.1:1900` |
| **macOS Universal (Apple Silicon M1–M4 + Intel)**<br>*(macOS 10.15 / 11+ · Ad-Hoc Signed)* | `TIRIPS-Hanareum-v0.8.1-macOS-Universal.tar.gz` | 1. Extract `.tar.gz` and double-click **`Start_Hanareum_macOS.command`**<br>*(or Terminal: `xattr -dr com.apple.quarantine . && chmod +x hanareum && ./hanareum`)*<br>2. Browser opens automatically at `http://127.0.0.1:1900` |
| **Linux (Ubuntu 22.04+ / Debian / RHEL x64)** | `TIRIPS-Hanareum-v0.8.1-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.8.1-Linux-x64.tar.gz`<br>2. `./start_hanareum.sh` (or `./hanareum`)<br>3. Open `http://127.0.0.1:1900` |

> 🛡️ **v0.8.1 Zero-Crash Launch Highlights**:
> - **Duplicate Double-Click Safe**: Double-clicking `hanareum.exe` again while already running smoothly opens your existing browser tab instead of crashing on port conflict.
> - **Automatic Port Fallback**: If port `1900` is occupied by SSDP/Hyper-V/another app, Hanareum automatically shifts to `1901–1920` and opens the active URL.
> - **Crash Diagnostics & UI Recovery**: Writes `hanareum-error.log` + pauses interactive console on fatal startup errors, auto-backs up corrupted `config.toml`, and wraps the UI in a 1-click React `ErrorBoundary`.

> 💡 **Background Safety**: Closing your browser tab does **NOT** kill running AI tasks. To cleanly stop the local agent server, click **`⏻ Stop Agent Server`** at the bottom-left of the sidebar.

> 🛡️ **1-Click OS Permission Setup**: Visit **`Settings → OS Permission Elevation Center`** inside Hanareum to configure macOS Accessibility/Screen Recording permissions or Windows execution/firewall rules in one click.

---

## 🧭 2. Connecting Your AI Brain (3 Flexible Options)

1. **🏢 TIRIPS Enterprise Cloud (Google SSO — B2B Managed LLM)** (`/#enterprise`)
   - Sign in with your corporate **Google Workspace** account (`OAuth 2.0 + PKCE S256`) to access 6 wholesale security large-LLM tiers at **40–75% lower cost** than direct retail APIs — with **zero API keys stored on client PCs**.
   - Includes **double-layer reversible PII/Secret redaction** (masks national IDs, corporate IDs, phones, credit cards, `sk-`/`ghp_`/`AKIA` keys, and custom confidential project codenames before leaving the PC), **Zero-Data-Retention**, and a **SHA-256 hash-chained audit ledger**.
2. **🔑 Direct Cloud API Vault** (`/#vault`)
   - Paste an **OpenRouter, OpenAI, Google Gemini, or Anthropic** API key to auto-detect the provider and fetch the complete live model catalog automatically.
3. **🦙 100% Offline Local LLM (Ollama)** (`/#settings`)
   - Built-in 42-model prioritized store + **7 CPU-only ultra-lightweight models** for laptops without GPUs, with 1-click Ollama install/pull/delete and safe context-window (`num_ctx`) controls.

---

## 🧠 3. Golden Workflow for Tiny 2B–7B Local & Free LLMs

Small local models (2B–8B) achieve dramatically higher JSON tool-calling accuracy when given structured, step-locked English prompts. Visit **`One-Click Examples & 2B Prompt Library` (`/#recipes`)** to use 8 built-in bilingual engineering/office templates:

1. **Step 1 — Draft Requirements in Your Native Language**: Specify exact dimensions (`mm`), absolute folder paths, filenames, and pass/fail gates (`SF >= 2.0`, `DRC 0 errors`, `R² > 0.99`).
2. **Step 2 — Translate to English**: Use Hanareum's built-in **Zero-GPU Translation Bridge**, or paste into **Gemini (`gemini.google.com`) / ChatGPT (`chatgpt.com`) / DeepL** and ask to convert into atomic `STEP 1 → 2 → 3` English tool instructions.
3. **Step 3 — Execute in English inside Hanareum**: Click **`🚀 Run in English`** (or paste the translated English prompt). Even 2B models execute multi-step CAD, PCB, LabPlot, and Office workflows cleanly and deliver the final verified report in your language.

---

## ✨ 4. Complete Feature Guide

### ① OpenClaw-Class Live Chat & 64 MB Multimodal Attachments (`/#chat`)
- **Non-Blocking Mid-Run Follow-Ups (`Steer` & `Followup`)**: Keep typing while an agent is working — inject instant course corrections (`Steer`) at the next step or queue sequential tasks (`Followup`) without cancelling completed progress.
- **64 MB Multi-File Upload & Global `Ctrl+V` Screenshot Paste**: Automatic client-side `<canvas>` resizing for 4K screenshots, inline thumbnails inside user chat bubbles with lightbox zoom, and automatic text-only fallback if a non-vision model is active.
- **Continuous Autonomous Mode & Deep Reasoning Directives**: Enter free-text reasoning instructions, toggle automatic multi-round continuation, and enable the mandatory pre-finish self-verification gate.
- **Docked Live Software & 3D Viewport Monitor**: Watch **FreeCAD Live 3D RPC (`:9875`)**, live PC GUI window mirroring, interactive **360° `.stl`/`.obj` 3D preview**, and live Chrome/Firefox browser screens directly inside the chat workspace.

### ② Pure-Rust Office & Korean Document Studio (`/#files`)
- **PowerPoint (`.pptx`)**: Zero-Office styled deck generator supporting Cover slides, visual cards, native OOXML tables (`<a:tbl>`), dark-slate code blocks, embedded PNG/JPEG charts, and blank-slide prevention guardrails.
- **Word (`.docx`) · Excel (`.xlsx`) · Korean HWP/HWPX (`rhwp Studio`)**: Form-preserving surgical editing (`office_surgical_edit`, `rhwp_surgical_edit`) that keeps original corporate templates, logos, tables, and Excel formulas intact.

### ③ 84+ Native Engineering, Science & Desktop MCP Tools (`/#mcp`)
- **FreeCAD 1.1 & CalculiX FEM**: Headless parametric CAD (`.FCStd`/`.step`/`.stl`), Live viewport capture (`freecad_capture_view`), real Gmsh/CalculiX FEA solving, and OrcaSlicer 3D-printing cost/time estimation.
- **KiCad 10 EDA/PCB**: Real netlisted schematics & 2-layer PCBs, `kicad-cli` ERC/DRC 0-error verification, 3D STEP export, and board rendering.
- **KDE LabPlot 2.10+/3.x**: Pure-Rust descriptive statistics + OLS linear regression (`x_col`/`y_col`) + authentic Gzip `LabPlotXML` (`.lml`) generator with Base64 IEEE-754 `f64` columns and live `<xyCurve>` plots.
- **VESTA · ParaView · Blender · Obsidian · Zotero**: Built-in crystal structure presets, VTK field exports, studio rendering, and automated Markdown lab notebooks.
- **HiDPI Window Capture & Verification**: `desktop_list_windows` → `desktop_capture_window` (Windows Per-Monitor DPI v2 `PrintWindow`) → `image_inspect` (blank/crop detector) + binary-safe `fs_copy_file` / `fs_move_file` / `fs_stat`.

### ④ Enterprise Security Shield (`/#security`) & WhatsApp / Telegram / Tailscale Remote Control (`/#channels`)
- **💬 WhatsApp 3-Mode Integration (NEW in v0.8.1)**: Connect via **1-click WhatsApp Web QR login** (zero API key), **Official Meta WhatsApp Business Cloud API v21.0** (two-way webhook with HMAC-SHA256 verification, `/models`/`/agents`/`/schedule` remote control & morning briefings), or a self-hosted **WAHA / Evolution API** bridge.
- **Real-Time Exfiltration Guard**: 60-second egress monitor, OS firewall/startup/secret scanner, and 7 local cybersecurity LLM presets (`Cisco Foundation-Sec 8B`, `Llama Guard 3`, etc.).
- **Tailscale Smartphone Access**: 3-step setup with offline SVG QR code to control your desktop Hanareum workspace securely from any phone over Tailscale HTTPS (`:8447`).
- **Multi-Browser Automation (`/#browser`)**: Supports Google Chrome (CDP), lightweight Mozilla Firefox (W3C WebDriver BiDi), Edge, and Brave with mandatory verbatim source URL links.

---

## 🏢 5. Self-Hosting TIRIPS Enterprise Cloud Gateway (B2B Deployment)

Organizations or TIRIPS operators can run the exact same binary as a centralized multi-tenant cloud gateway behind HTTPS (Caddy/Nginx):

```bash
./hanareum enterprise-gateway --host 0.0.0.0 --port 8443
```

- **OpenAI-Compatible JWT Proxy**: `POST /api/v1/enterprise/v1/chat/completions` (`Authorization: Bearer <TIRIPS_JWT>`)
- **Google OAuth 2.0 Redirect URI**: `https://<your-domain>/api/v1/enterprise/auth/google/callback`
- **Enterprise Licensing & Dedicated GPU Deployment**: TIRIPS Inc. — `luke4399@gmail.com`

---

## ❓ 6. Troubleshooting & Integrity Check

- **Custom Port**: Default port is **`1900`**. Override via `./hanareum serve --host 127.0.0.1 --port 1910`.
- **SHA-256 Verification**: Verify downloaded binaries against `SHA256SUMS.txt` attached to every release.
- **macOS Gatekeeper Notice**: Run `xattr -dr com.apple.quarantine .` inside the extracted directory before running `./hanareum`.
