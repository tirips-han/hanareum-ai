<div align="center">

# TIRIPS Hanareum Platform (Ханарым)

**Локальный ИИ-агент на чистом Rust · Автоматизация 4 офисных форматов · 94 встроенных MCP-инструмента для САПР и 3D**
*Windows · macOS Universal (Apple Silicon и Intel) · Linux — один исполняемый файл без Python и Node.js*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-44546A?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-44546A?style=for-the-badge)](./README.en.md)
[![Español](https://img.shields.io/badge/🇪🇸_Español-README.es.md-44546A?style=for-the-badge)](./README.es.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-111111?style=for-the-badge)](./README.ru.md)

[![Официальный сайт](https://img.shields.io/badge/🌐_Официальный_промо--сайт-Светлая_и_Тёмная_темы-0F623C?style=for-the-badge)](https://tirips-han.github.io/hanareum-ai/)
[![Скачать v0.9.6](https://img.shields.io/badge/📦_Скачать_v0.9.6-Win_·_macOS_·_Linux-111111?style=for-the-badge)](https://github.com/tirips-han/hanareum-ai/releases/latest)

<br/>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./docs/screenshots/ru/home_dark.webp">
  <source media="(prefers-color-scheme: light)" srcset="./docs/screenshots/ru/home_light.webp">
  <img alt="Главная панель TIRIPS Hanareum v0.9.6 на русском языке" src="./docs/screenshots/ru/home_light.webp" width="100%">
</picture>

<sub>▲ Русскоязычный интерфейс автоматически подстраивается под светлую или тёмную тему GitHub. Ниже — полная галерея обеих тем.</sub>

</div>

---

## 📌 Что такое TIRIPS Hanareum (v0.9.6)?

**TIRIPS Hanareum Platform** — сверхлёгкий **локальный ИИ-агент и офисно-инженерная студия на чистом Rust** от компании **TIRIPS Inc.**

Запустите **один портативный файл** (`http://127.0.0.1:1900`), чтобы без установки MS Office, Python или Docker создавать и редактировать **PowerPoint (`.pptx`), Excel (`.xlsx`), Word (`.docx`) и HWPX**, запускать **75 локальных офлайн-моделей GGUF**, управлять **94 встроенными MCP-инструментами** (FreeCAD 1.1, CalculiX FEM, KiCad 10, Blender 3D, LabPlot, VESTA) и контролировать рабочий ПК со смартфона через **Tailscale, Telegram и WhatsApp**.

> 🔒 **Официальный репозиторий закрытых бинарных релизов**: здесь публикуются только проверенные по SHA-256 исполняемые файлы, многоязычные руководства и промо-сайт без исходного кода ([`LICENSE.txt`](./LICENSE.txt)).

---

## 🧠 Почему TIRIPS Hanareum? — ИИ-дружественная архитектура управления

Обычные ИИ-инструменты лишь прикрепляют чат поверх программ для людей, ломая корпоративные шаблоны и срывая клики. **Hanareum изначально спроектирован как среда, максимально удобная для точной работы ИИ-агента**: карты координат таблиц (`compact_table_map`), точечное редактирование с однострочным `Before→After` Diff и автооткатом, **94 типизированных Rust MCP-инструмента с визуальной самопроверкой (`image_inspect`)**, сжатие контекста на **60–75%** и **6 уровней защиты от галлюцинаций (L0–L5 + G1–G5)**.

- 🌐 **Веб-поиск на локальной модели Qwen 2B · 4 браузера · Gmail через Telegram**: Обычные 2B-модели не справляются с огромным HTML и JSON-вызовами браузера, но внутренний Rust-харнесс Hanareum обеспечивает серверный поиск без браузера (`fetch_only`), нативное управление **Chrome, Firefox (BiDi), Edge и Brave** (сжатие DOM до 80 нумерованных элементов) и проверку/отправку **Gmail через авторизованный профиль Chrome по команде из Telegram** (с 6-значным OTP-спариванием и шлюзом подтверждения).
- 🛡️ **8-уровневая корпоративная защита ([`SECURITY.md`](./SECURITY.md))**: Блокировка самоповышения прав ИИ, системное криптохранилище (DPAPI / Keychain / AES-256-GCM), 6-значный удалённый PIN, Nonce-CSP песочница, защита от SSRF с привязкой DNS и проверка обновлений по **SHA-256 + Ed25519**.

---

## 📄 1. Лёгкая автоматизация документов — 4 офисных редактора + ИИ-помощник

Создавайте презентации, финансовые таблицы с формулами, корпоративные отчёты Word и официальные бланки с полным сохранением верстки. Переключайте **светлую** и **тёмную** темы в 1 клик и редактируйте открытый документ напрямую через боковую панель **ИИ-помощника**.

<table>
  <tr>
    <th width="50%">☀️ PowerPoint Studio — Светлая тема (Чёрный редакционный стиль)</th>
    <th width="50%">🌙 PowerPoint Studio — Тёмная тема (Редактирование слайдов)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_ppt_light.webp" alt="PowerPoint Светлая тема" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_ppt_dark.webp" alt="PowerPoint Тёмная тема" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Excel Pro — Светлая тема (Таблица ROI с формулами)</th>
    <th>🌙 Excel Pro — Тёмная тема (450+ функций и графики)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_excel_light.webp" alt="Excel Pro Светлая тема" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_excel_dark.webp" alt="Excel Pro Тёмная тема" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Word Pro — Светлая тема (Корпоративное предложение)</th>
    <th>🌙 Word Pro — Тёмная тема (Лента MS 365)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/en_word_light.webp" alt="Word Pro Светлая тема" width="100%"/></td>
    <td><img src="./docs/screenshots/office/en_word_dark.webp" alt="Word Pro Тёмная тема" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Редактор HWPX — Светлая тема</th>
    <th>✨ Встроенный ИИ-помощник редактирования документа</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/hwpx_light.webp" alt="HWPX Светлая тема" width="100%"/></td>
    <td><img src="./docs/screenshots/office/ai_copilot.webp" alt="ИИ-помощник документа" width="100%"/></td>
  </tr>
</table>

---

## 🌗 2. Галерея русскоязычного интерфейса — Светлая и Тёмная темы

<table>
  <tr>
    <th width="50%">☀️ Светлая тема (White / Светлая)</th>
    <th width="50%">🌙 Тёмная тема (Black / Тёмная)</th>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>① Центр управления (<code>#home</code>) — 94 MCP-инструмента и локальный ИИ в 1 клик</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ru/home_light.webp" alt="Русский Главная Светлая" width="100%"/></td>
    <td><img src="./docs/screenshots/ru/home_dark.webp" alt="Русский Главная Тёмная" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>② Мультимодальный чат Главного оркестратора (<code>#chat</code>) — Вложения до 64 МБ и Steer/Followup</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ru/chat_light.webp" alt="Русский Чат Светлая" width="100%"/></td>
    <td><img src="./docs/screenshots/ru/chat_dark.webp" alt="Русский Чат Тёмная" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>③ Проводник файлов и сессий (<code>#files</code>) — Загрузка папок и синхронизация с ОС</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ru/files_light.webp" alt="Русский Файлы Светлая" width="100%"/></td>
    <td><img src="./docs/screenshots/ru/files_dark.webp" alt="Русский Файлы Тёмная" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>④ Универсальный внешний MCP-хост и центр ПО (<code>#mcp</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ru/mcp_light.webp" alt="Русский MCP Светлая" width="100%"/></td>
    <td><img src="./docs/screenshots/ru/mcp_dark.webp" alt="Русский MCP Тёмная" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑤ Настройки · 75 локальных моделей GGUF и CPU-переводчик без GPU (<code>#settings</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ru/local_llm_light.webp" alt="Русский Лок. LLM Светлая" width="100%"/></td>
    <td><img src="./docs/screenshots/ru/local_llm_dark.webp" alt="Русский Лок. LLM Тёмная" width="100%"/></td>
  </tr>
</table>

---

## 📊 3. Измеримая эффективность и 3D-рендеринг Blender MCP

- **Сокращение рабочего времени на 88–93%** при подготовке документов, таблиц, презентаций и 3D-моделей.
- **Экономия бюджета на токены 80–90%** за счёт трёхуровневой маршрутизации (локальная LLM `$0` → OpenRouter → Frontier).
- **Реальный замер на DeepSeek v4.1 Flash**: **11/11 вызовов MCP за 63,4 сек** при общей стоимости **`$0.0302`**.

<table>
  <tr>
    <th width="50%">① Вид с воздуха — Энергетический комплекс + ESS 3МВт·ч</th>
    <th width="50%">② Уличная перспектива — Фотореалистичный рендер Cycles GPU</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_01_aerial_hero.jpg" alt="Blender 3D Вид с воздуха" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_02_streetview_ess.jpg" alt="Blender 3D Уличный вид" width="100%"/></td>
  </tr>
</table>

---

## 📦 4. Установка и запуск за 60 секунд

👉 **[Скачать официальные бинарники v0.9.6](https://github.com/tirips-han/hanareum-ai/releases/latest)** · **[🌐 Открыть официальный промо-сайт](https://tirips-han.github.io/hanareum-ai/)**

| Операционная система | Архив для скачивания | Запуск и подключение |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)** | `TIRIPS-Hanareum-v0.9.6-Windows-x64.zip` | 1. Распакуйте ZIP<br>2. Запустите `hanareum.exe`<br>3. Откройте `http://127.0.0.1:1900` |
| **macOS Universal (M1–M4 и Intel)** | `TIRIPS-Hanareum-v0.9.6-macOS-Universal.tar.gz` | 1. Распакуйте архив<br>2. Запустите `Start_Hanareum_macOS.command`<br>3. Откройте `http://127.0.0.1:1900` |
| **Linux (Ubuntu 22.04+ / x64)** | `TIRIPS-Hanareum-v0.9.6-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.6-Linux-x64.tar.gz`<br>2. Выполните `./start_hanareum.sh`<br>3. Откройте `http://127.0.0.1:1900` |

- **Индивидуальная настройка и системное построение локальных LLM для бизнеса**:
  - Принимаем отдельные заявки на адаптацию под шаблоны и процессы специалистов/компаний, а также системное развёртывание локальных LLM на корпоративных GPU-серверах (vLLM/SGLang/Ollama).
  - 👉 **[Оставить заявку на внедрение](https://tirips-han.github.io/hanareum-ai/?lang=ru#enterprise-inquiry)** · `minho@tiripstec.com` · [`LICENSE.txt`](./LICENSE.txt)
