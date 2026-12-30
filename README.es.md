<div align="center">

# TIRIPS Hanareum Platform

**Agente de IA Local en Rust Puro · Automatización de 4 Suites de Oficina · 94 Herramientas MCP de Ingeniería y 3D**
*Windows · macOS Universal (Apple Silicon e Intel) · Linux — Un Solo Ejecutable sin Python ni Node.js*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-44546A?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-44546A?style=for-the-badge)](./README.en.md)
[![Español](https://img.shields.io/badge/🇪🇸_Español-README.es.md-111111?style=for-the-badge)](./README.es.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-44546A?style=for-the-badge)](./README.ru.md)

[![Sitio Web Oficial](https://img.shields.io/badge/🌐_Sitio_Web_Promocional-Temas_Claro_y_Oscuro-0F623C?style=for-the-badge)](https://tirips-han.github.io/hanareum-ai/)
[![Descargar v0.9.6](https://img.shields.io/badge/📦_Descargar_v0.9.6-Win_·_macOS_·_Linux-111111?style=for-the-badge)](https://github.com/tirips-han/hanareum-ai/releases/latest)

<br/>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./docs/screenshots/es/home_dark.webp">
  <source media="(prefers-color-scheme: light)" srcset="./docs/screenshots/es/home_light.webp">
  <img alt="Panel principal en Español de TIRIPS Hanareum v0.9.6" src="./docs/screenshots/es/home_light.webp" width="100%">
</picture>

<sub>▲ Panel de control en Español: se adapta automáticamente al modo oscuro o claro de GitHub. Explora abajo todas las capturas en tema Claro y Oscuro.</sub>

</div>

---

## 📌 ¿Qué es TIRIPS Hanareum (v0.9.6)?

**TIRIPS Hanareum Platform** es una estación de trabajo ultraligera de **agentes de IA locales** desarrollada en **Rust puro** por **TIRIPS Inc.**

Con un **único archivo ejecutable** (`http://127.0.0.1:1900`), automatiza la creación y edición de documentos reales (**PowerPoint `.pptx`**, **Excel `.xlsx`**, **Word `.docx`** y **HWP/HWPX**), ejecuta **75 modelos LLM locales offline (GGUF)**, controla **94 herramientas MCP** (FreeCAD 1.1, CalculiX FEM, KiCad 10, Blender 3D, LabPlot, VESTA) y permite control remoto seguro desde tu móvil vía **Tailscale, Telegram y WhatsApp**.

> 🔒 **Distribución Oficial de Binarios Cerrados**: Este repositorio público distribuye únicamente los binarios oficiales verificados por SHA-256, documentación multilingüe y el sitio web promocional ([`LICENSE.txt`](./LICENSE.txt)).

---

## 🧠 ¿Por qué TIRIPS Hanareum? — Arquitectura Diseñada para la IA (No Solo un Chat)

La mayoría de herramientas de IA solo añaden un chat sobre programas hechos para humanos, rompiendo plantillas y fallando al controlar aplicaciones. **Hanareum está construido desde cero como un entorno amigable con la IA**: mapas de coordenadas de tablas (`compact_table_map`), edición quirúrgica con `Before→After` Diff y copias automáticas, **94 herramientas Rust MCP tipadas con verificación visual en bucle cerrado (`image_inspect`)**, compresión de contexto del **60–75%** y **6 capas de compuertas anti-alucinación (L0–L5 + G1–G5)**.

- 🌐 **Búsqueda Web con Qwen 2B Local · 4 Navegadores · Gmail desde Telegram**: Donde un modelo local de 2B normal falla ante HTML masivo, el arnés interno en Rust de Hanareum ofrece búsqueda backend sin navegador (`fetch_only`), control nativo de **Chrome, Firefox (BiDi), Edge y Brave** mediante un mapa numerado de 80 elementos, y lectura/envío de **Gmail usando tu sesión iniciada de Chrome controlada por Telegram** (emparejado con código OTP de 6 dígitos y compuerta de aprobación).
- 🛡️ **Seguridad Empresarial de 8 Capas ([`SECURITY.md`](./SECURITY.md))**: Bloqueo de auto-escalada de IA, bóveda cifrada del SO (DPAPI / Keychain / AES-256-GCM), PIN remoto de 6 dígitos, sandbox CSP con Nonce, protección SSRF con DNS fijado y actualizaciones firmadas con **SHA-256 + Ed25519**.

---

## 📄 1. Automatización de Documentos sin Esfuerzo — Estudio 4-Office + Copiloto IA

Crea presentaciones ejecutivas, hojas de cálculo con fórmulas reales, propuestas en Word y formularios oficiales **sin necesidad de instalar MS Office**, alternando entre **tema Claro (Blanco)** y **tema Oscuro (Negro)** con edición en tiempo real asistida por IA.

<table>
  <tr>
    <th width="50%">☀️ PowerPoint Studio — Tema Claro (Editorial Negro)</th>
    <th width="50%">🌙 PowerPoint Studio — Tema Oscuro (Edición en Vivo)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_ppt_light.webp" alt="PowerPoint Tema Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_ppt_dark.webp" alt="PowerPoint Tema Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Excel Pro — Tema Claro (Análisis ROI con Fórmulas)</th>
    <th>🌙 Excel Pro — Tema Oscuro (450+ Funciones y Gráficos)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_excel_light.webp" alt="Excel Pro Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_excel_dark.webp" alt="Excel Pro Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Word Pro — Tema Claro (Propuesta Corporativa)</th>
    <th>🌙 Word Pro — Tema Oscuro (Cinta MS 365)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_word_light.webp" alt="Word Pro Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_word_dark.webp" alt="Word Pro Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Estudio HWPX — Tema Claro</th>
    <th>✨ Copiloto IA Integrado en el Documento</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/hwpx_light.webp" alt="HWPX Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/office/ai_copilot.webp" alt="Copiloto IA de Documentos" width="100%"/></td>
  </tr>
</table>

---

## 🌗 2. Galería de Interfaz en Español — Tema Claro vs Tema Oscuro

<table>
  <tr>
    <th width="50%">☀️ Tema Claro (White / Claro)</th>
    <th width="50%">🌙 Tema Oscuro (Black / Oscuro)</th>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>① Centro de Control Principal (<code>#home</code>) — 94 Herramientas MCP y Modelo Local en 1 Clic</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/es/home_light.webp" alt="Español Inicio Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/es/home_dark.webp" alt="Español Inicio Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>② Chat Multimodal del Orquestador Principal (<code>#chat</code>) — Adjuntos de 64 MB y Steer/Followup</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/es/chat_light.webp" alt="Español Chat Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/es/chat_dark.webp" alt="Español Chat Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>③ Explorador de Archivos y Sesiones (<code>#files</code>) — Arrastrar Carpetas y Sincronización en Vivo</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/es/files_light.webp" alt="Español Archivos Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/es/files_dark.webp" alt="Español Archivos Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>④ Host MCP Externo Universal y Centro de Apps (<code>#mcp</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/es/mcp_light.webp" alt="Español MCP Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/es/mcp_dark.webp" alt="Español MCP Oscuro" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑤ Ajustes · 75 Modelos LLM Locales GGUF y Traductor CPU sin GPU (<code>#settings</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/es/local_llm_light.webp" alt="Español LLM Local Claro" width="100%"/></td>
    <td><img src="./docs/screenshots/es/local_llm_dark.webp" alt="Español LLM Local Oscuro" width="100%"/></td>
  </tr>
</table>

---

## 📊 3. Productividad Comprobada y Renderizado 3D con Blender MCP

- **Reducción de tiempo de 88% a 93%** en creación de informes, hojas de cálculo, presentaciones y modelado CAD.
- **Ahorro de costos de tokens del 80–90%** gracias al enrutamiento en 3 niveles (LLM local offline `$0` → OpenRouter open-weight → Frontier).
- **Prueba real medida con DeepSeek v4.1 Flash**: **11/11 herramientas MCP exitosas en 63,4 s** por **`$0.0302`**.

<table>
  <tr>
    <th width="50%">① Vista Aérea 3D — Complejo Energético + ESS 3MWh</th>
    <th width="50%">② Perspectiva Urbana — Renderizado Blender Cycles GPU</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_01_aerial_hero.jpg" alt="Renderizado Aéreo Blender 3D" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_02_streetview_ess.jpg" alt="Vista Calle Blender 3D" width="100%"/></td>
  </tr>
</table>

---

## 📦 4. Instalación en 60 Segundos

👉 **[Descargar Binarios Oficiales v0.9.6](https://github.com/tirips-han/hanareum-ai/releases/latest)** · **[🌐 Abrir Sitio Web Promocional](https://tirips-han.github.io/hanareum-ai/)**

| Sistema Operativo | Archivo de Descarga | Inicio Rápido |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)** | `TIRIPS-Hanareum-v0.9.6-Windows-x64.zip` | 1. Descomprimir ZIP<br>2. Doble clic en `hanareum.exe`<br>3. Abrir `http://127.0.0.1:1900` |
| **macOS Universal (M1–M4 e Intel)** | `TIRIPS-Hanareum-v0.9.6-macOS-Universal.tar.gz` | 1. Descomprimir `.tar.gz`<br>2. Doble clic en `Start_Hanareum_macOS.command`<br>3. Abrir `http://127.0.0.1:1900` |
| **Linux (Ubuntu 22.04+ / x64)** | `TIRIPS-Hanareum-v0.9.6-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.6-Linux-x64.tar.gz`<br>2. Ejecutar `./start_hanareum.sh`<br>3. Abrir `http://127.0.0.1:1900` |

- **Implementación a Medida e Infraestructura Sistemática de LLM Local**:
  - Construimos sistemas a medida para profesionales y empresas (plantillas corporativas, MCP dedicado y despliegue sistemático de LLM local on-premise con GPU).
  - 👉 **[Solicitar Consulta Dedicada](https://tirips-han.github.io/hanareum-ai/?lang=es#enterprise-inquiry)** · `minho@tiripstec.com` · [`LICENSE.txt`](./LICENSE.txt)
