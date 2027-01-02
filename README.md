<div align="center">

# TIRIPS Hanareum Platform (한아름)

**초경량 단일 네이티브 실행파일로 완성하는 로컬 AI 에이전트 · 4대 오피스 오프라인 스튜디오 · 94종 내장 MCP 공학·3D 워크벤치**
*Windows · macOS Universal (M1–M4 / Intel) · Linux x64 · Raspberry Pi (ARM64) — Python · Node.js · Docker 설치 불필요*

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-111111?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-44546A?style=for-the-badge)](./README.en.md)
[![日本語](https://img.shields.io/badge/🇯🇵_日本語-README.ja.md-44546A?style=for-the-badge)](./README.ja.md)
[![Español](https://img.shields.io/badge/🇪🇸_Español-README.es.md-44546A?style=for-the-badge)](./README.es.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-44546A?style=for-the-badge)](./README.ru.md)

[![공식 홍보 사이트](https://img.shields.io/badge/🌐_공식_홍보_웹사이트_바로가기-화이트·블랙_테마_체험-0F623C?style=for-the-badge)](https://tirips-han.github.io/hanareum-ai/)
[![최신 릴리즈 다운로드](https://img.shields.io/badge/📦_v0.9.10_실행파일_다운로드-Win_·_macOS_·_Linux_·_RPi-111111?style=for-the-badge)](https://github.com/tirips-han/hanareum-ai/releases/latest)
[![보안 아키텍처](https://img.shields.io/badge/🛡️_8계층_보안_검증-Ed25519_·_DPAPI_·_SECURITY.md-1D4ED8?style=for-the-badge)](./SECURITY.md)

<br/>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./docs/screenshots/ko/home_dark.webp">
  <source media="(prefers-color-scheme: light)" srcset="./docs/screenshots/ko/home_light.webp">
  <img alt="TIRIPS 한아름 v0.9.10 한국어 메인 대시보드" src="./docs/screenshots/ko/home_light.webp" width="100%">
</picture>

<sub>▲ GitHub 화면 테마(다크/라이트)에 맞춰 한국어 메인 대시보드가 자동 전환됩니다. 아래에서 화이트·블랙 전체 화면을 모두 비교해 보세요.</sub>

</div>

---

## 📌 한눈에 보는 TIRIPS 한아름 (v0.9.10)

**TIRIPS Hanareum Platform(한아름)**은 주식회사 티립스(TIRIPS Inc.)가 자체 고성능 네이티브 아키텍처로 개발한 **초경량·초저메모리 올인원 로컬 AI 에이전트 · 4대 오피스 스튜디오 · 공학(CAD/PCB/FEM/Blender 3D) · 기업 보안 자동화 플랫폼**입니다.

- **🍓 라즈베리파이(Raspberry Pi)에서도 쾌적하게 돌아가는 초경량·저RAM 설계**: 유휴 메모리 점유 **약 35~40 MB**의 초저전력 네이티브 바이너리로 **Windows · macOS (M1–M4 / Intel) · Linux x64 · Raspberry Pi (ARM64)** 전 운영체제에서 Python·Node.js·Docker 없이 3초 압축해제·원클릭으로 즉시 실행됩니다. 2GB/4GB 라즈베리파이에서도 24시간 상시 AI·텔레그램·문서 자동화 허브로 운용할 수 있습니다.
- **📄 100% 오프라인 내장 한/글(`.hwp`/`.hwpx`)·벡터 PDF 엔진 포함**: 외부 인터넷·한컴오피스·MS Office 없이도 다단 학술논문·수식·복잡한 관공서 표 양식을 1픽셀도 깨지 않고 열람·편집·정품 벡터 PDF로 즉시 내보냅니다.
- **🤖 브라우저(`http://127.0.0.1:1900`) 원클릭 통합 워크벤치**: **한/글 · Word · Excel · PowerPoint** 서류 자동화부터 **로컬 오프라인 LLM(75종 GGUF)**, **94종 내장 MCP 도구**, **스마트폰 원격 제어(Tailscale · Telegram · WhatsApp)**까지 단일 실행파일 하나로 완결합니다.

> 🔒 **공식 클로즈드소스 바이너리 배포 저장소**: 본 공개 저장소는 클린 빌드 환경에서 자동 컴파일되고 **SHA-256 + Ed25519 전자서명**으로 무결성이 검증된 공식 실행파일과 다국어 가이드·홍보 사이트만 배포합니다. (상세 라이선스: [`LICENSE.txt`](./LICENSE.txt))

---

## 🧠 왜 TIRIPS 한아름인가? — 단순 편의성을 넘어, ‘AI 친화적 제어 아키텍처’

기존 AI 도구들은 사람용 소프트웨어 위에 챗봇만 덧붙였기 때문에 서식이 깨지거나, 화면 클릭이 어긋나거나, 파일을 만들지 않고 “완료했다”고 환각하는 문제가 반복됩니다. **한아름은 처음부터 AI 에이전트가 외부 소프트웨어와 4대 오피스 문서를 오차 없이 읽고·수정하고·눈으로 검증하도록 설계된 AI 친화적 시스템**입니다.

| 핵심 설계 영역 | 기존 일반 AI 도구 / 웹 챗봇 | **TIRIPS 한아름 (AI-Friendly Architecture)** |
| :--- | :--- | :--- |
| **오피스 서류 제어** | 통째로 덮어쓰기·텍스트 복붙으로 기존 양식·수식 파괴 | **표 좌표 지도(`compact_table_map`) + 외과적 편집 + `Before→After` 1줄 Diff + `dry_run` + 자동 스냅샷 롤백** |
| **외부 SW·3D 제어** | 좌표 추측 클릭 또는 비정형 스크립트 복붙 (실패 빈발) | **94종 정형 내장 MCP + HiDPI 창 캡처 → `image_inspect` 시각 자가검증 폐루프** |
| **환각·오염 차단** | 0회 실행 허위 완료, 빈 차트·`TODO`/`0000` 잔존 | **6계층 런타임 게이트(L0~L5) + G1~G5 문서 검열**이 완료 직전 자동 차단·자가 수리 |
| **장기 작업·소형 LLM** | 스텝 누적 시 컨텍스트 초과, 2B~8B JSON 도구 오류 | **3-케이스 하네스 스코핑 + 슬라이딩 압축(토큰 60~75%↓) + 제로-GPU 번역 브리지(성공률 3배↑)** |
| **경량성·크로스플랫폼** | 2.5~4.8 GB 런타임 + RAM 1.5GB+ (저사양 PC·라즈베리파이 불가) | **단일 초경량 바이너리 · 유휴 RAM ~35~40 MB · Win/macOS/Linux/Raspberry Pi(ARM64) 즉시 구동** |

---

## 🌐 초경량 로컬 2B Qwen 인터넷 검색 · 4대 브라우저 · 텔레그램→Gmail 원격 하네스

일반적인 **2B(20억 파라미터) 초경량 로컬 LLM**은 수만 줄의 웹페이지 HTML/DOM을 읽는 순간 컨텍스트가 폭발하거나 복잡한 JSON 브라우저 도구 호출에 실패해 실시간 웹 검색·브라우저 제어가 사실상 불가능했습니다. **한아름은 모델 크기에 의존하는 대신, 고성능 내장 네이티브 하네스가 무거운 웹 파싱과 브라우저 프로토콜을 대신 처리해 노트북·라즈베리파이·일반 사무용 PC의 2B Qwen 모델로도 실시간 인터넷 검색과 로그인 브라우저 업무를 완수**합니다.

- **① 자체 백엔드 무브라우저 검색 브라우징 (`fetch_only`)**: 브라우저 창을 띄우지 않고도 내장 백엔드 엔진이 검색·본문 추출·광고/스크립트 제거 후 핵심 마크다운만 요약 전달하며, DNS 피닝 SSRF 방어(`net_guard`)로 내부망 접근을 원천 차단합니다.
- **② 4대 브라우저 네이티브 양방향 연동**: **Google Chrome · Mozilla Firefox(WebDriver BiDi) · Microsoft Edge · Brave**를 네이티브 프로토콜로 제어하고, 방대한 웹 DOM을 **상위 80개 번호 매김 클릭/입력 요소 지도**로 초압축 + **제로-GPU 번역·JSON 자동 복구 브리지**로 2B 모델의 조작 정확도를 극대화합니다.
- **③ 로그인된 Chrome Google 계정 연동 · 텔레그램 원격 Gmail 확인 & 발송**: 내 PC의 **Chrome 전용 프로필에 Google(Gmail) 계정을 로그인해 두면** 별도 API 발급이나 비밀번호 노출 없이 세션을 재사용합니다. 초기 화면에 봇 토큰만 넣고 폰에서 메시지를 보내면 자동 팝업 [확인] 1클릭으로 연결되며, 외출 중 텔레그램 지시만으로 메일 조회부터 발송 직전 **외부 전송 승인 게이트** 확인까지 안전하게 수행합니다.

---

## 📄 1. 서류 작업이 이렇게 쉬워집니다 — 4대 오피스 & AI 실시간 편집 스튜디오

한아름의 가장 강력한 실무 강점은 **기존 기업·관공서 서류 양식을 깨뜨리지 않고 AI와 함께 즉시 생성·수정·대량 제작**할 수 있다는 점입니다. MS Office나 한/글이 설치되어 있지 않아도 브라우저 내장 오프라인 스튜디오에서 **화이트 테마와 블랙 테마**를 오가며 모든 서류를 바로 편집하고 벡터 PDF로 내보냅니다.

- **PowerPoint Studio (`.pptx`)**: 표지·KPI 카드·네이티브 표·벡터 도형·다이어그램·커스텀 테마(Executive Black, Corporate Navy, Clean White 등) 발표자료를 1회 지시로 생성 및 실시간 편집.
- **Excel Pro (`.xlsx`, 450+ 함수)**: 수식(`SUM`/`AVERAGE`)·조건부 서식·7종 실시간 ECMA-376 차트를 포함한 견적서·ROI 분석표·장비 BOM을 자동 작성.
- **Word Pro (`.docx`, MS 365 스타일 리본)**: 제안서·추진계획서·기술보고서를 표·콜아웃·자동 페이지 번호까지 갖춘 정품 OOXML 서식으로 완성.
- **한컴오피스 오프라인 편집 & 벡터 PDF (`.hwp` / `.hwpx`)**: 100% 내장 오프라인 엔진으로 다단 학술논문·한컴 수식·관공서 표준 한글 양식을 1픽셀도 깨지 않고 열람·외과적 편집·**1방 대량 회차 생성(`doc_batch_apply`)**·직접 벡터 PDF 내보내기까지 지원.
- **문서 내 AI 편집 도우미 (Live AI Copilot)**: 문서를 열어둔 상태에서 우측 AI 패널에 *"표 2행 수치를 최신화하고 요약 결론 문단을 추가해 줘"*라고 말하면 실시간으로 문서가 수정됩니다.

<table>
  <tr>
    <th width="50%">☀️ PowerPoint Studio — 화이트 테마 (블랙 에디토리얼 제안서)</th>
    <th width="50%">🌙 PowerPoint Studio — 블랙 테마 (실시간 슬라이드 편집)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/ppt_light.webp" alt="PowerPoint 화이트 테마" width="100%"/></td>
    <td><img src="./docs/screenshots/office/ppt_dark.webp" alt="PowerPoint 블랙 테마" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Excel Pro — 화이트 테마 (Corporate Navy ROI 수식표)</th>
    <th>🌙 Excel Pro — 블랙 테마 (450+ 함수·실시간 차트)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/excel_light.webp" alt="Excel Pro 화이트 테마" width="100%"/></td>
    <td><img src="./docs/screenshots/office/excel_dark.webp" alt="Excel Pro 블랙 테마" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ Word Pro — 화이트 테마 (기업 추진 계획서)</th>
    <th>🌙 Word Pro — 블랙 테마 (MS 365 리본 편집)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/word_light.webp" alt="Word Pro 화이트 테마" width="100%"/></td>
    <td><img src="./docs/screenshots/office/word_dark.webp" alt="Word Pro 블랙 테마" width="100%"/></td>
  </tr>
  <tr>
    <th>☀️ 한컴오피스 편집 (`.hwp` / `.hwpx`) — 화이트 테마</th>
    <th>✨ 문서 내 AI 편집 도우미 (실시간 양식 보존 AI 수정)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/office/hwpx_light.webp" alt="한글 HWPX 화이트 테마" width="100%"/></td>
    <td><img src="./docs/screenshots/office/ai_copilot.webp" alt="문서 내 AI 편집 도우미" width="100%"/></td>
  </tr>
</table>

<details>
<summary><b>🎨 다양한 테마의 자동 생성 프레젠테이션 예시 더 보기 (Executive Black Editorial 슬라이드 4선)</b></summary>
<br/>
<table>
  <tr>
    <td width="50%"><img src="./docs/screenshots/slides/slide_01.jpg" alt="표지 슬라이드" width="100%"/></td>
    <td width="50%"><img src="./docs/screenshots/slides/slide_04.jpg" alt="설계 철학 슬라이드" width="100%"/></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/slides/slide_08.jpg" alt="3계층 AI 분배 슬라이드" width="100%"/></td>
    <td><img src="./docs/screenshots/slides/slide_12.jpg" alt="섹션 간지 슬라이드" width="100%"/></td>
  </tr>
</table>
</details>

---

## 🌗 2. 한국어 UI 전체 화면 갤러리 — 화이트 테마 vs 블랙 테마

한아름은 상단 원클릭 토글로 **화이트 테마(Light)**와 **블랙 테마(Dark)**를 즉시 전환하며, 모든 주요 모듈이 일관된 프로페셔널 인터페이스를 제공합니다.

<table>
  <tr>
    <th width="50%">☀️ 화이트 테마 (White / Light)</th>
    <th width="50%">🌙 블랙 테마 (Black / Dark)</th>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>① 종합 관제 홈 대시보드 (<code>#home</code>) — 94종 MCP 상태 · 로컬 AI 원클릭 온보딩</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/home_light.webp" alt="한국어 홈 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/home_dark.webp" alt="한국어 홈 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>② AI 에이전트 멀티모달 채팅 워크벤치 (<code>#chat</code>) — Steer/Followup · 64MB 첨부 · 실시간 3D/화면 뷰어</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/chat_light.webp" alt="한국어 채팅 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/chat_dark.webp" alt="한국어 채팅 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>③ 산출물 파일 탐색기 &amp; 실시간 OS 동기화 (<code>#files</code>) — 폴더째 드래그앤드롭 · 4대 오피스 즉시 열기</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/files_light.webp" alt="한국어 파일 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/files_dark.webp" alt="한국어 파일 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>④ 범용 MCP 허브 &amp; 연동 SW 센터 (<code>#mcp</code>) — 94종 내장 도구 · 29종 SW · 외부 AI 양방향 지시</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/mcp_light.webp" alt="한국어 MCP 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/mcp_dark.webp" alt="한국어 MCP 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑤ 로컬 LLM · 75종 GGUF 매니저 &amp; 제로-GPU 번역 센터 (<code>#settings</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/local_llm_light.webp" alt="한국어 로컬 LLM 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/local_llm_dark.webp" alt="한국어 로컬 LLM 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑥ Tailscale 스마트폰 원격 접속 · 텔레그램 · WhatsApp 멀티 채널 (<code>#channels</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/channels_light.webp" alt="한국어 채널 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/channels_dark.webp" alt="한국어 채널 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑦ 기업 보안 · 외부 유출 감시 &amp; 로컬 보안 특화 LLM 7종 (<code>#security</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/security_light.webp" alt="한국어 보안 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/security_dark.webp" alt="한국어 보안 블랙" width="100%"/></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><b>⑧ 토큰·비용 실시간 애널리틱스 · 감사 로그 · 보안 승인 게이트 (<code>#ops</code>)</b></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/ko/ops_light.webp" alt="한국어 분석 화이트" width="100%"/></td>
    <td><img src="./docs/screenshots/ko/ops_dark.webp" alt="한국어 분석 블랙" width="100%"/></td>
  </tr>
</table>

---

## 📊 3. 실무 효율과 비용 혁신 — 왜 로컬 AI 에이전트인가?

단일 고가 유료 챗봇에 모든 작업을 몰아넣지 않고, **① 사내 로컬 LLM(40% · 무료/보안 100%) → ② OpenRouter 오픈소스 모델(45% · 초저비용 대량 처리) → ③ 최상위 프런티어 모델(15% · 고난도 설계)**의 3계층 지능 분배로 **소요시간 88~93% 단축**과 **월간 토큰 비용 80~90% 절감**을 동시에 달성합니다.

<table>
  <tr>
    <th width="50%">⏱️ 실무 과업별 소요 시간 비교 (-88% ~ -93%)</th>
    <th width="50%">💰 3계층 AI 모델 토큰 단가 비교 (80~90% 절감)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/charts/chart_workflow_time.webp" alt="업무 소요시간 비교 차트" width="100%"/></td>
    <td><img src="./docs/screenshots/charts/chart_token_cost.webp" alt="모델 계층별 비용 비교 차트" width="100%"/></td>
  </tr>
</table>

> ⚡ **실측 벤치마크 (DeepSeek v4.1 Flash 연동 실전 테스트)**:
> 복합 프로젝트 폴더 생성 + 3D 설비 데이터 검증 + **Excel BOM(`.xlsx`) + Word 기술 보고서(`.docx`) + 5장 렌더링 이미지 검증**까지 **11개 MCP 도구 연속 호출을 63.4초 만에 100% 성공** — 실측 총 토큰 비용 **`$0.0302` (약 42원)**!

---

## 🎨 4. 94종 내장 MCP & 오픈소스 Blender 3D 실사 렌더링 연계

한아름은 문서 작업을 넘어 **FreeCAD 1.1(3D CAD + CalculiX FEM)**, **KiCad 10(회로/PCB)**, **Blender 3D(Cycles GPU 실사 렌더링)**, **LabPlot(과학 데이터 분석)**, **VESTA(결정구조)**, **Obsidian**까지 MCP로 통합 제어합니다. 아래는 실제 길거리뷰·위성사진을 기반으로 Blender MCP를 통해 건축물과 3MWh 산업용 ESS 설비를 3D 모델링·실사 렌더링한 산출물 예시입니다.

<table>
  <tr>
    <th width="50%">① 조감도 (Aerial Hero · 복합 건축물 + 3MWh ESS)</th>
    <th width="50%">② 보행자 시점 (Street View · 전면 진입로 &amp; ESS)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_01_aerial_hero.jpg" alt="Blender 3D 조감도" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_02_streetview_ess.jpg" alt="Blender 3D 거리뷰" width="100%"/></td>
  </tr>
  <tr>
    <th>③ ESS 컨테이너·PCS·변압기 정밀 클로즈업</th>
    <th>④ 야간 황혼 투시도 (Twilight · 내부 발광 &amp; LED)</th>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/blender/render_03_ess_closeup.jpg" alt="ESS 클로즈업" width="100%"/></td>
    <td><img src="./docs/screenshots/blender/render_04_sunset_dusk.jpg" alt="야간 투시도" width="100%"/></td>
  </tr>
</table>

---

## 📦 5. 전 운영체제 초경량 3초 설치 — Windows · macOS · Linux · Raspberry Pi

👉 **[공식 최신 v0.9.10 실행파일 다운로드](https://github.com/tirips-han/hanareum-ai/releases/latest)** · **[🌐 공식 홍보 사이트 열기](https://tirips-han.github.io/hanareum-ai/)**

### ⌨️ 터미널 · PowerShell 1줄 자동 설치 (SHA-256 무결성 검증 · 관리자/sudo 불필요)

```powershell
# Windows (PowerShell)
irm https://tirips-han.github.io/hanareum-ai/install.ps1 | iex
```

```bash
# macOS · Linux · Raspberry Pi (Terminal / SSH)
curl -fsSL https://tirips-han.github.io/hanareum-ai/install.sh | sh
```

| 운영체제 (OS) | 다운로드 파일명 | 실행 및 접속 방법 |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)** | `TIRIPS-Hanareum-v0.9.10-Windows-x64.zip` | 1. 3초 압축 해제<br>2. `hanareum.exe` 더블클릭 (0.3초 기동)<br>3. `http://127.0.0.1:1900` 자동 열기 |
| **macOS Universal (M1–M4 · Intel)** | `TIRIPS-Hanareum-v0.9.10-macOS-Universal.tar.gz` | 1. 압축 해제<br>2. `Start_Hanareum_macOS.command` 더블클릭 (또는 `./hanareum`)<br>3. `http://127.0.0.1:1900` 열기 |
| **Linux (Ubuntu / Debian · x64)** | `TIRIPS-Hanareum-v0.9.10-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.10-Linux-x64.tar.gz`<br>2. `./start_hanareum.sh` 실행<br>3. `http://127.0.0.1:1900` 열기 (헤드리스 서버 자동 감지) |
| **🍓 Raspberry Pi / Edge SBC (Linux ARM64)** | `TIRIPS-Hanareum-v0.9.10-Linux-ARM64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.9.10-Linux-ARM64.tar.gz`<br>2. `./start_hanareum.sh --host 0.0.0.0 --port 1900` (Tailscale/LAN 원격)<br>3. 유휴 RAM ~35~40 MB로 24시간 저전력 상시 AI·텔레그램 허브 운용 |

> 💡 **무손실 자동 업데이트 & 8계층 엔터프라이즈 보안 아키텍처 ([`SECURITY.md`](./SECURITY.md))**:
> - 브라우저 탭을 실수로 닫아도 진행 중인 AI 작업은 멈추지 않습니다. 완전 종료는 좌측 하단 **`⏻ 에이전트 서버 종료`**를 눌러주세요.
> - **v0.9.10 최신 업그레이드 & 보안·오프라인 강화**: ① 공식 기상청(KMA)·유럽기상청(ECMWF)·노르웨이 기상청(MET.no)·공식 뉴스 RSS·환율/시세 무키(Zero-Key) 직접 API & 사용자 지정 링크 고정 피드, ② 원격 접속 사용자 지정 비밀번호 + 최대 180일 자동 로그인 유지(Tailscale/LAN 재방문 패스), ③ 화이트라벨 에이전트 페르소나 & 화면 내 `새창 KV 자동정리 ON/OFF` 토글(대화 중 문맥 연속 유지), ④ AI 자가 권한 상승 차단 · OS 암호화 금고(DPAPI / AES-256-GCM) · 100% 오프라인 한/글·PDF 엔진 · **SHA-256 + Ed25519 전자서명 Fail-Closed 자동 업데이트**를 기본 탑재했습니다.

---

## 🏢 6. 기업 도입 · 중앙 보안 클라우드 게이트웨이 & 문의

사내 전 직원이 별도 API 키 없이 **Google SSO 로그인 + 이중 PII 개인정보 자동 마스킹 + Zero-Data-Retention + SHA-256 감사 로그** 환경으로 사용하려면 동일한 단일 바이너리를 중앙 게이트웨이 모드로 실행하세요:

```bash
./hanareum enterprise-gateway --host 0.0.0.0 --port 8443
```

- **개인·기업 맞춤형 시스템 구축 & 사내 로컬 LLM 체계적 도입 별도 문의**:
  - 개인 실무자 맞춤 양식/하네스 세팅, 기업 표준 오피스·CAD·MCP 통합 구축, 폐쇄망·GPU 서버(vLLM/SGLang/Ollama) 및 라즈베리파이 엣지 허브 기반 로컬 AI 인프라 설계 및 임직원 실무 교육은 별도 전담 상담을 진행합니다.
  - 👉 **[웹사이트 맞춤 구축·로컬 LLM 도입 문의 섹션 바로가기](https://tirips-han.github.io/hanareum-ai/#enterprise-inquiry)** · 직접 이메일: `minho@tiripstec.com` (주식회사 티립스 · TIRIPS Inc.)
- **파일 무결성 검증**: 각 릴리즈에 포함된 `SHA256SUMS.txt` 및 `SHA256SUMS.txt.sig`로 실행파일 해시와 전자서명을 검증할 수 있습니다.
- **라이선스**: Copyright © 2026 TIRIPS Inc. All Rights Reserved. ([`LICENSE.txt`](./LICENSE.txt))
