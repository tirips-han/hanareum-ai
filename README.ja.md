<div align="center">

# TIRIPS Hanareum Platform (ハナルム)

**超軽量単一ネイティブバイナリで完結するローカルAIエージェント · オフライン4大オフィススタジオ · 94種内蔵エンジニアリング/3D MCPツール**
*Windows · macOS Universal (Apple Silicon & Intel) · Linux x64 · Raspberry Pi (ARM64) — Python・Node.js・Docker 不要*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-44546A?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-44546A?style=for-the-badge)](./README.en.md)
[![日本語](https://img.shields.io/badge/🇯🇵_日本語-README.ja.md-111111?style=for-the-badge)](./README.ja.md)
[![Español](https://img.shields.io/badge/🇪🇸_Español-README.es.md-44546A?style=for-the-badge)](./README.es.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-44546A?style=for-the-badge)](./README.ru.md)

[![公式プロモサイト](https://img.shields.io/badge/🌐_公式紹介サイト-日本語対応-0F623C?style=for-the-badge)](https://tirips-han.github.io/hanareum-ai/?lang=ja)
[![最新版ダウンロード](https://img.shields.io/badge/📦_v0.9.10_ダウンロード-Win_·_macOS_·_Linux_·_RPi-111111?style=for-the-badge)](https://github.com/tirips-han/hanareum-ai/releases/latest)
[![セキュリティ設計](https://img.shields.io/badge/🛡️_8層セキュリティ-Ed25519_·_DPAPI_·_SECURITY.md-1D4ED8?style=for-the-badge)](./SECURITY.md)

<br/>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./docs/screenshots/ja/home_dark.webp">
  <source media="(prefers-color-scheme: light)" srcset="./docs/screenshots/ja/home_light.webp">
  <img alt="TIRIPS Hanareum v0.9.10 日本語ダッシュボード" src="./docs/screenshots/ja/home_light.webp" width="100%">
</picture>

<sub>▲ 日本語ネイティブUI（GitHubライト/ダーク自動切替対応 · 5言語 KO・EN・JA・ES・RU 即時切替）</sub>

</div>

---

## 📌 TIRIPS ハナルム (v0.9.10) とは？

**TIRIPS Hanareum Platform** は、株式会社TIRIPS が独自ネイティブ構造で開発した超軽量・超省メモリの**ローカルAIエージェント & 4大オフィス・エンジニアリングワークベンチ**です。

- **🍓 Raspberry Pi でも24時間軽快な超省RAM設計**：Python・Node.js・Docker 不要、待機メモリ **約35〜40 MB**。**Windows / macOS (Apple Silicon & Intel) / Linux x64 / Raspberry Pi (ARM64)** でワンクリック即起動します。
- **📄 100%オフライン内蔵4大オフィス & ベクターPDFエンジン**：MS Office や Hancom Office なしで **HWP/HWPX（多段・数式対応）・Word (`.docx`)・Excel (`.xlsx`)・PowerPoint (`.pptx`)** を書式崩れゼロで編集・ベクターPDF出力できます。
- **🤖 オールインワン統合ワークベンチ (`http://127.0.0.1:1900`)**：**75種のオフラインGGUFローカルLLM**、**94種の内蔵MCPツール**（FreeCAD 1.1、CalculiX FEM、KiCad 10、Blender 3D、LabPlot、VESTA）、**企業・公共機関向けセキュリティシールド**、**Tailscale / Telegram / WhatsApp** スマホ遠隔制御を1本に統合しています。

> 🔒 **公式クローズドソース・バイナリ配布**：本リポジトリは **SHA-256 + Ed25519 電子署名済み**の公式バイナリと多言語ドキュメントのみを配布します（[`LICENSE.txt`](./LICENSE.txt)）。

---

## 🧠 AI親和的アーキテクチャの差別化

| コア設計領域 | 従来の一般AIツール / チャットボット | **TIRIPS ハナルム (AI-Friendly Architecture)** |
| :--- | :--- | :--- |
| **オフィス文書制御** | 全体を再生成し既存様式・数式が崩壊 | **表座標マップ (`compact_table_map`) + 外科的編集 + 1行 `Before→After` 差分 + 自動ロールバック** |
| **外部SW・3D制御** | 画面座標クリックや脆弱なスクリプト依存 | **94種の定型内蔵MCP + HiDPIウィンドウ取得 → `image_inspect` 視覚クローズドループ検収** |
| **品質・ハルシネーション対策** | 未作成のまま完了報告・空グラフやTODO残存 | **6層ランタイムゲート (L0–L5) + G1–G5 文書監査**で完了前に自動遮断・修復 |
| **小型LLM (2B/4B) & 長期タスク** | コンテキスト超過・JSONツール呼び出し崩壊 | **自動KV/コンテキスト整理 + 2Bガイド付きコマンドバー + ゼロGPU翻訳ブリッジ** |
| **容量・RAM・全OS** | 2.5〜4.8 GB・待機RAM 1.5 GB超 | **単一バイナリ (~39.4 MB) · 待機RAM ~38 MB · Win/macOS/Linux/Raspberry Pi 即起動** |

---

## 🌐 2B Qwen リアルタイムWeb検索 · 4大ブラウザ · Telegram → Gmail 連携

- **① 内蔵ゼロブラウザ検索 (`fetch_only`)**：ブラウザを起動せず広告を除去した本文と出典URLのみをミリ秒単位で抽出（DNS固定SSRF保護付き）。
- **② 4大ブラウザ制御 (Chrome · Firefox · Edge · Brave)**：複雑なWeb画面を **80要素の番号付きインタラクティブマップ**に圧縮し、2Bローカルモデルでも的確にクリック・入力可能。
- **③ ログイン済みChromeのGmailをTelegramから安全操作**：ホーム画面でボットトークンを入力してワンクリック承認するだけで、外出先から受信箱の要約や承認付き返信が可能。

---

## 🖥️ 日本語UI 実稼働画面（ライト・ダーク全8画面）

<table>
  <tr>
    <th width="50%">☀️ ライトモード</th>
    <th width="50%">🌙 ダークモード</th>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>① 統合コントロールダッシュボード (<code>#home</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/home_light.webp" alt="日本語ダッシュボード ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/home_dark.webp" alt="日本語ダッシュボード ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>② マルチモーダルAIチャットワークベンチ (<code>#chat</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/chat_light.webp" alt="日本語チャット ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/chat_dark.webp" alt="日本語チャット ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>③ 成果物エクスプローラー &amp; 4大オフィススタジオ (<code>#files</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/files_light.webp" alt="日本語ファイル ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/files_dark.webp" alt="日本語ファイル ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>④ 汎用MCPハブ &amp; 連携ソフトセンター (<code>#mcp</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/mcp_light.webp" alt="日本語MCP ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/mcp_dark.webp" alt="日本語MCP ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑤ ローカルLLM · 75種GGUF管理 &amp; ゼロGPU翻訳 (<code>#settings</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/local_llm_light.webp" alt="日本語ローカルLLM ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/local_llm_dark.webp" alt="日本語ローカルLLM ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑥ Tailscaleスマホ遠隔操作 · Telegram · WhatsApp (<code>#channels</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/channels_light.webp" alt="日本語チャネル ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/channels_dark.webp" alt="日本語チャネル ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑦ 企業セキュリティ · 外部流出監視 &amp; ローカル保安LLM (<code>#security</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/security_light.webp" alt="日本語セキュリティ ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/security_dark.webp" alt="日本語セキュリティ ダーク" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑧ トークン・コスト分析 &amp; 監査ログ・承認ゲート (<code>#ops</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ja/ops_light.webp" alt="日本語分析 ライト" width="100%"/></td>
    <td><img src="./docs/screenshots/ja/ops_dark.webp" alt="日本語分析 ダーク" width="100%"/></td>
  </tr>
</table>

---

## 📦 マルチOS 3秒インストール

👉 **[公式 v0.9.10 バイナリをダウンロード](https://github.com/tirips-han/hanareum-ai/releases/latest)** · **[🌐 日本語公式紹介サイト](https://tirips-han.github.io/hanareum-ai/?lang=ja)**

### ⌨️ PowerShell・ターミナル 1行自動インストール（SHA-256検証済・管理者/sudo不要）

```powershell
# Windows (PowerShell)
irm https://tirips-han.github.io/hanareum-ai/install.ps1 | iex
```

```bash
# macOS · Linux · Raspberry Pi (Terminal / SSH)
curl -fsSL https://tirips-han.github.io/hanareum-ai/install.sh | sh
```

| OS | パッケージファイル | クイックスタート |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)** | `TIRIPS-Hanareum-v0.9.10-Windows-x64.zip` | 1. ZIP解凍 → 2. `hanareum.exe` をダブルクリック → 3. `http://127.0.0.1:1900` |
| **macOS Universal (M1–M4 / Intel)** | `TIRIPS-Hanareum-v0.9.10-macOS-Universal.tar.gz` | 1. 解凍 → 2. `Start_Hanareum_macOS.command` をダブルクリック |
| **Linux (Ubuntu / Debian · x64)** | `TIRIPS-Hanareum-v0.9.10-Linux-x64.tar.gz` | 1. `tar -xzf ...` → 2. `./start_hanareum.sh` |
| **🍓 Raspberry Pi (Linux ARM64)** | `TIRIPS-Hanareum-v0.9.10-Linux-ARM64.tar.gz` | 1. `tar -xzf ...` → 2. `./start_hanareum.sh --host 0.0.0.0 --port 1900` |

---

## 🏢 カスタム構築・社内ローカルLLM導入のお問い合わせ

- **カスタムワークベンチ・閉域ローカルLLM基盤・社員研修のご相談**：
  - 👉 **[導入相談フォーム (日本語)](https://tirips-han.github.io/hanareum-ai/?lang=ja#enterprise-inquiry)** · メール：`minho@tiripstec.com` (TIRIPS Inc.)
- **ライセンス**：Copyright © 2026 TIRIPS Inc. All Rights Reserved. ([`LICENSE.txt`](./LICENSE.txt))
