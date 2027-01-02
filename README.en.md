<div align="center">

# TIRIPS Hanareum Platform

**Ultra-Lightweight Single Native Binary for Local AI Agents, Effortless 4-Office Offline Studio & 94 Built-in Engineering/3D MCP Tools**
*Windows · macOS Universal (Apple Silicon & Intel) · Linux x64 · Raspberry Pi (ARM64) — Zero Python, Node.js, or Docker Required*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-44546A?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-111111?style=for-the-badge)](./README.en.md)
[![日本語](https://img.shields.io/badge/🇯🇵_日本語-README.ja.md-44546A?style=for-the-badge)](./README.ja.md)
[![Español](https://img.shields.io/badge/🇪🇸_Español-README.es.md-44546A?style=for-the-badge)](./README.es.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-44546A?style=for-the-badge)](./README.ru.md)

[![Official Showcase Site](https://img.shields.io/badge/🌐_Interactive_Showcase_Website-Light_&_Dark_Themes-0F623C?style=for-the-badge)](https://tirips-han.github.io/hanareum-ai/?lang=en)
[![Download Latest](https://img.shields.io/badge/📦_Download_v0.9.10-Win_·_macOS_·_Linux_·_RPi-111111?style=for-the-badge)](https://github.com/tirips-han/hanareum-ai/releases/latest)
[![Security Architecture](https://img.shields.io/badge/🛡️_8--Layer_Hardened-Ed25519_·_DPAPI_·_SECURITY.md-1D4ED8?style=for-the-badge)](./SECURITY.md)

<br/>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./docs/screenshots/en/home_dark.webp">
  <source media="(prefers-color-scheme: light)" srcset="./docs/screenshots/en/home_light.webp">
  <img alt="TIRIPS Hanareum v0.9.10 English Dashboard" src="./docs/screenshots/en/home_light.webp" width="100%">
</picture>

<sub>▲ Adaptive English hero dashboard — switches automatically with GitHub Dark/Light mode. Explore the full Light & Dark comparison gallery below.</sub>

</div>

---

## 📌 What is TIRIPS Hanareum (v0.9.10)?

**TIRIPS Hanareum Platform** is an ultra-lightweight, ultra-low-RAM **local AI agent & 4-office engineering workbench** engineered by **TIRIPS Inc.** with a proprietary native architecture.

- **🍓 So Light It Runs Smoothly on a Raspberry Pi**: Uses only **~35–40 MB idle RAM** with zero Python, Node.js, or Docker dependencies — running natively on **Windows**, **macOS (Apple Silicon M1–M4 & Intel)**, **Linux x64**, and **Raspberry Pi (Linux ARM64)** as a 24/7 low-power AI & Telegram hub.
- **📄 100% Offline Built-In 4-Office Studio & Vector PDF Engine**: Open, surgically edit, and export multi-column **HWP/HWPX** (including complex equations & tables), **Word (`.docx`)**, **Excel (`.xlsx`)**, and **PowerPoint (`.pptx`)** directly to vector PDF — with zero MS Office, Hancom Office, or external cloud dependencies.
- **🤖 All-in-One Local Workbench (`http://127.0.0.1:1900`)**: Includes **75 verified offline GGUF local LLMs**, **94 built-in MCP tools** (FreeCAD 1.1, CalculiX FEM, KiCad 10, Blender 3D, LabPlot, VESTA), **Enterprise Security Shield**, and **Tailscale / Telegram / WhatsApp** smartphone control.

> 🔒 **Official Closed-Source Binary Distribution**: This public repository distributes only clean-built, **SHA-256 + Ed25519 signed** official binaries, multilingual guides, and our interactive showcase site ([`LICENSE.txt`](./LICENSE.txt)).

---

## 🧠 Why TIRIPS Hanareum? — Beyond Convenience: An AI-Friendly Architecture

Most AI tools merely bolt a chat box onto human software, leading to broken Office layouts, brittle UI clicks, and hallucinated completions. **Hanareum is engineered from the ground up as an AI-friendly execution substrate** so agents can reliably read, surgically modify, and visually verify real Office files and external engineering systems.

| Core Design Layer | Conventional AI Tools / Web Chatbots | **TIRIPS Hanareum (AI-Friendly Architecture)** |
| :--- | :--- | :--- |
| **Office Document Control** | Regenerates files from scratch or outputs raw text, breaking templates | **Table coordinate maps (`compact_table_map`) + surgical editing + 1-line `Before→After` diffs + `dry_run` + auto-rollback** |
| **External SW & 3D Control** | Fragile screen clicking or ad-hoc scripts prone to path/OS failures | **94 typed built-in MCP tools + HiDPI window capture → `image_inspect` closed-loop visual self-verification** |
| **Quality & Hallucinations** | Claims “Done” with 0 tool calls; leaves blank charts or `TODO`s | **6-layer runtime gates (L0–L5) + G1–G5 document audits** block & self-repair defects before completion |
| **Long Runs & Small LLMs** | Context overflow on long jobs; tiny local LLMs fail JSON tool schemas | **3-case harness scoping + sliding compaction (-60–75% tokens) + Zero-GPU translation bridge (3×+ accuracy for 2B–8B)** |
| **Footprint & Cross-OS** | 2.5–4.8 GB bloated stacks + 1.5 GB+ RAM (unusable on Raspberry Pi) | **Single native binary · ~35–40 MB idle RAM · Runs natively on Windows, macOS, Linux & Raspberry Pi (ARM64)** |

---

## 🌐 Local 2B Qwen Web Search · 4-Browser Engine · Telegram-to-Gmail Harness

Ordinary **2B-parameter local LLMs** immediately collapse on live web tasks — raw HTML floods their tiny context window and complex browser JSON tool calls break down. **Hanareum solves this at the systems layer**: our proprietary internal harness handles heavy web parsing, DOM distillation, and JSON tool coercion so even a lightweight **2B Qwen model** running on a laptop or edge machine can browse the live web and drive authenticated browser workflows.

- **① Built-in Zero-Browser Backend Search (`fetch_only`)**: Searches the live web, strips ads/scripts, and distills clean Markdown in milliseconds without opening a browser window — guarded by DNS-pinned SSRF protection (`net_guard`).
- **② Native 4-Browser Control (Chrome · Firefox · Edge · Brave)**: Drives **Google Chrome, Mozilla Firefox (WebDriver BiDi), Microsoft Edge, and Brave**, compacting sprawling pages into an **80-element numbered interactive map** paired with our **Zero-GPU Translation & JSON Coercion Bridge**.
- **③ Logged-In Chrome Gmail via 1-Click Paired Telegram**: Stay signed in to your Google account in Chrome's dedicated profile — no fragile OAuth setup or exposed passwords. Paste your bot token on the Home screen, tap **[Confirm]** on the automatic approval popup, and ask Telegram from anywhere to summarize unread Gmail threads or send replies protected by an explicit **Outward-Action Approval Gate**.

---

## 📄 1. Effortless Document Automation — Built-in 4-Office Studio + Live AI Copilot

Create executive presentations, formula-backed Excel workbooks, corporate Word reports, and form-preserving HWP/HWPX paperwork — **100% offline without installing MS Office or Hancom Office**. Switch seamlessly between **Light (White)** and **Dark (Black)** studio themes, or open the side **Live AI Document Copilot** to modify tables, charts, and slides in plain language.

- **PowerPoint Studio (`.pptx`)**: Custom theme palettes (Executive Black, Corporate Navy, Clean White), native OOXML tables, vector diagrams, KPI cards, and slide-by-slide live editing.
- **Excel Pro (`.xlsx`, 450+ Functions)**: Real formulas, conditional formatting, and 7 native ECMA-376 OOXML chart types.
- **Word Pro (`.docx`, MS 365 Ribbon)**: Cover pages, executive callouts, structured tables, automatic page numbers, and layout-preserving surgical edits (`office_surgical_edit`).
- **Offline Korean HWP/HWPX Studio & Direct Vector PDF Export**: Built-in offline layout and vector PDF engine handling multi-column academic papers, math equations, and 1-shot 100-doc batch generation (`doc_batch_apply`) with zero layout breakage.

<table>
  <tr>
    <th width="50%">☀️ PowerPoint Studio — Light Theme (Executive Black Deck)</th>
    <th width="50%">🌙 PowerPoint Studio — Dark Theme (Live Slide Editor)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_ppt_light.webp" alt="PowerPoint Studio Light" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_ppt_dark.webp" alt="PowerPoint Studio Dark" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Excel Pro — Light Theme (Corporate Navy ROI Workbook)</th>
    <th>🌙 Excel Pro — Dark Theme (450+ Formulas &amp; Live Charts)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_excel_light.webp" alt="Excel Pro Light" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_excel_dark.webp" alt="Excel Pro Dark" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Word Pro — Light Theme (Enterprise Proposal)</th>
    <th>🌙 Word Pro — Dark Theme (MS 365 Dual Ribbon)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_word_light.webp" alt="Word Pro Light" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_word_dark.webp" alt="Word Pro Dark" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Offline HWP/HWPX Studio — Light Theme</th>
    <th>✨ Built-in Live AI Document Copilot Drawer</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/hwpx_light.webp" alt="HWPX Studio Light" width="100%"/></td>
    <td><img src="./docs/screenshots/office/ai_copilot.webp" alt="Live AI Document Copilot" width="100%"/></td>
  </tr>
</table>

<details>
<summary><b>🎨 Sample Auto-Generated Slides (Executive Black Editorial Theme)</b></summary>
<br/>
<table>
  <tr>
    <td width="50%"><img src="./docs/screenshots/slides/slide_en_01.jpg" alt="Cover Slide" width="100%"/></td>
    <td width="50%"><img src="./docs/screenshots/slides/slide_en_02.jpg" alt="Architecture Slide" width="100%"/></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/slides/slide_en_03.jpg" alt="3-Tier AI Routing Slide" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_ppt_dark.webp" alt="Built-in PowerPoint Studio" width="100%"/></td>
  </tr>
</table>
</details>

---

## 🌗 2. Complete English UI Gallery — White (Light) vs Black (Dark) Themes

Toggle cleanly between **Light (White)** and **Dark (Black)** themes at any time from the top toolbar across all 8 core workspaces.

<table>
  <tr>
    <th width="50%">☀️ White / Light Theme</th>
    <th width="50%">🌙 Black / Dark Theme</th>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>① Control Center Home (<code>#home</code>) — 94 Built-in MCP Tools &amp; 1-Click Local AI Onboarding</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/home_light.webp" alt="English Home Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/home_dark.webp" alt="English Home Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>② Multimodal AI Chat Workbench (<code>#chat</code>) — Non-Blocking Steer/Followup &amp; 64 MB Uploads</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/chat_light.webp" alt="English Chat Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/chat_dark.webp" alt="English Chat Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>③ Artifacts Explorer &amp; Live OS Sync (<code>#files</code>) — Folder Drag &amp; Drop + Instant Office Open</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/files_light.webp" alt="English Files Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/files_dark.webp" alt="English Files Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>④ Universal External MCP Host &amp; SW Hub (<code>#mcp</code>) — 94 Native Tools &amp; 29 Integrated Apps</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/mcp_light.webp" alt="English MCP Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/mcp_dark.webp" alt="English MCP Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑤ Settings · 75 Local GGUF Models &amp; Zero-GPU Translation Bridge (<code>#settings</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/local_llm_light.webp" alt="English Local LLM Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/local_llm_dark.webp" alt="English Local LLM Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑥ Tailscale Smartphone Control · Telegram · WhatsApp Pairing (<code>#channels</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/channels_light.webp" alt="English Channels Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/channels_dark.webp" alt="English Channels Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑦ Enterprise Security · Exfiltration Guard &amp; 7 Local Cyber-Sec LLMs (<code>#security</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/security_light.webp" alt="English Security Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/security_dark.webp" alt="English Security Dark" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑧ Token &amp; Cost Analytics · Audit Logs · Approval Gate (<code>#ops</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/en/ops_light.webp" alt="English Ops Light" width="100%"/></td>
    <td><img src="./docs/screenshots/en/ops_dark.webp" alt="English Ops Dark" width="100%"/></td>
  </tr>
</table>

---

## 📊 3. Real-World Productivity & 3-Tier Intelligence Routing

Instead of sending every routine task to expensive frontier chatbots, Hanareum routes workloads across **Tier 1 Offline Local LLMs (40% · $0 cost, 100% private)**, **Tier 2 OpenRouter Open-Weights (45% · ultra-low cost bulk processing)**, and **Tier 3 Frontier Models (15% · complex architecture)** — cutting workflow duration by **88–93%** and monthly token spend by **80–90%**.

<table>
  <tr>
    <th width="50%">⏱️ Task Completion Benchmark (-88% to -93%)</th>
    <th width="50%">💰 3-Tier Token Cost Structure (80–90% Savings)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/charts/chart_workflow_time_en.webp" alt="Workflow Time Comparison" width="100%"/></td>
    <td><img src="./docs/screenshots/charts/chart_token_cost_en.webp" alt="Token Cost Comparison" width="100%"/></td>
  </tr>
</table>

> ⚡ **Verified Live Run (DeepSeek v4.1 Flash)**:
> Automated an end-to-end project with **11/11 MCP tool calls succeeded in 63.4 seconds** (Excel BOM `.xlsx` + Word engineering brief `.docx` + 5 verified 3D renders) at a measured total cost of **`$0.0302` (~3 cents)**!

---

## 🎨 4. 94 Built-in MCP Tools & Open-Source Blender 3D Photorealistic Rendering

Beyond documents, Hanareum orchestrates **FreeCAD 1.1 + CalculiX FEM**, **KiCad 10 EDA/PCB**, **Blender 3D (Cycles GPU)**, **KDE LabPlot**, and **VESTA** directly via MCP. Below are actual photorealistic Cycles GPU renders generated by converting street-view & satellite imagery into a 3D industrial energy complex equipped with a 3MWh ESS array:

<table>
  <tr>
    <th width="50%">① Aerial Hero View (Complex + 3MWh ESS Array)</th>
    <th width="50%">② Street-Level Architectural Perspective</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_01_aerial_hero.jpg" alt="Blender Aerial Hero" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_02_streetview_ess.jpg" alt="Blender Street View" width="100%"/></td>
  </tr>
  <tr>
    <th>③ ESS Container, PCS &amp; Transformer Close-Up</th>
    <th>④ Twilight Architectural Visualization</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_03_ess_closeup.jpg" alt="ESS Close-Up" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_04_sunset_dusk.jpg" alt="Twilight Visualization" width="100%"/></td>
  </tr>
</table>

---

## 📦 5. 3-Second Multi-OS Installation — Windows · macOS · Linux · Raspberry Pi

👉 **[Download Official v0.9.10 Binaries](https://github.com/tirips-han/hanareum-ai/releases/latest)** · **[🌐 Open Official Showcase Website](https://tirips-han.github.io/hanareum-ai/?lang=en)**

### ⌨️ One-Line Terminal / PowerShell Install (SHA-256 Verified · Zero Admin / sudo)

```powershell
# Windows (PowerShell)
irm https://tirips-han.github.io/hanareum-ai/install.ps1 | iex
```

```bash
# macOS · Linux · Raspberry Pi (Terminal / SSH)
curl -fsSL https://tirips-han.github.io/hanareum-ai/install.sh | sh
```

| Operating System | Archive File | Quick Start |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)** | `TIRIPS-Hanareum-v0.9.10-Windows-x64.zip` | 1. Extract ZIP<br>2. Double-click `hanareum.exe`<br>3. Open `http://127.0.0.1:1900` |
| **macOS Universal (M1–M4 & Intel)** | `TIRIPS-Hanareum-v0.9.10-macOS-Universal.tar.gz` | 1. Extract `.tar.gz`<br>2. Double-click `Start_Hanareum_macOS.command`<br>3. Open `http://127.0.0.1:1900` |
| **Linux (Ubuntu / Debian · x64)** | `TIRIPS-Hanareum-v0.9.10-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.10-Linux-x64.tar.gz`<br>2. Run `./start_hanareum.sh`<br>3. Open `http://127.0.0.1:1900` (auto-detects headless servers) |
| **🍓 Raspberry Pi / Edge SBC (Linux ARM64)** | `TIRIPS-Hanareum-v0.9.10-Linux-ARM64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.10-Linux-ARM64.tar.gz`<br>2. Run `./start_hanareum.sh --host 0.0.0.0 --port 1900` for Tailscale/LAN<br>3. Runs 24/7 at ~35–40 MB idle RAM on Pi 3/4/5 |

> 💡 **v0.9.10 Highlights, 8-Layer Enterprise Security & Ed25519 Signed Auto-Updater ([`SECURITY.md`](./SECURITY.md))**: Closing your browser tab never interrupts running AI jobs (`⏻ Shut Down Agent Server` exits cleanly). `v0.9.10` adds zero-key official Weather/News/FX direct feeds (KMA, ECMWF, MET Norway, NOAA, JMA, RSS & custom URL pinning), 180-day persistent custom-password remote login, white-label agent persona with an on-screen **New-Chat-Only Auto KV Reset (`ON/OFF`)** toggle preserving mid-chat continuity, plus AI self-escalation blocking, OS Encrypted Secret Vault (Windows DPAPI / macOS & Linux AES-256-GCM), 100% offline HWP/PDF sandboxing, DNS-pinned SSRF defense, and Fail-Closed **SHA-256 + Ed25519** release signature verification.

---

## 🏢 6. Enterprise Cloud Gateway & Contact

Deploy the exact same binary as a centralized Google-SSO, Zero-Data-Retention, PII-redacting B2B LLM gateway:

```bash
./hanareum enterprise-gateway --host 0.0.0.0 --port 8443
```

- **Custom Personal/Enterprise Deployment & Systematic On-Premise Local LLM Consulting**:
  - Need a tailored AI workbench matched to your templates/MCP stack or a systematic zero-egress Local LLM infrastructure (GPU cluster + Raspberry Pi edge hubs + staff training)? Contact our dedicated engineering team:
  - 👉 **[Request Custom Build / Local LLM Consultation](https://tirips-han.github.io/hanareum-ai/?lang=en#enterprise-inquiry)** · Direct Email: `minho@tiripstec.com` (TIRIPS Inc.)
- **License**: Copyright © 2026 TIRIPS Inc. All Rights Reserved. ([`LICENSE.txt`](./LICENSE.txt))
