<div align="center">

# 🚀 TIRIPS Hanareum Platform (한아름 AI 실무·공학·기업용 플랫폼)

**Windows 10/11 · macOS Universal (M1~M4 & Intel 통합) · Linux — 순수 Rust 단일 실행 파일 (Python / Node.js / VC++ 설치 불필요)**

[![한국어](https://img.shields.io/badge/🇰🇷_한국어-README.md-0F623C?style=for-the-badge)](./README.md)
[![English](https://img.shields.io/badge/🇺🇸_English-README.en.md-1E3A8A?style=for-the-badge)](./README.en.md)
[![Русский](https://img.shields.io/badge/🇷🇺_Русский-README.ru.md-7C2D12?style=for-the-badge)](./README.ru.md)
[![Latest Release](https://img.shields.io/badge/📦_최신_실행파일_다운로드-v0.8.1-0F623C?style=for-the-badge)](https://github.com/minho-source/hanareum-releases/releases/latest)

</div>

---

## 📌 한아름(Hanareum)이란?

**TIRIPS Hanareum Platform**은 주식회사 티립스(TIRIPS Inc.)가 개발한 **초경량 Rust 기반 올인원 로컬 AI 에이전트 · 오피스 · 공학(CAD/PCB/FEM/과학데이터) · 기업 보안 클라우드 플랫폼**입니다.

복잡한 Python 가상환경, Node.js, Docker 설정 없이 **단일 실행 파일 1개**만 실행하면 브라우저(`http://127.0.0.1:1900`)에서 바로 문서 작업, 3D CAD 설계, PCB 회로 검증, LabPlot 그래프 분석, 웹·메일 자동화, 로컬 Ollama LLM 관리, 기업용 Google SSO 보안 클라우드까지 모두 수행할 수 있습니다.

> 🔒 **배포 정책 안내**: 본 공개 저장소는 **실행 바이너리 배포 및 공식 사용설명서 전용**입니다. 핵심 엔진 소스코드는 지식재산권 보호를 위해 주식회사 티립스 비공개 저장소에서 관리됩니다.

---

## 📦 1. 운영체제별 60초 설치 및 실행 방법 (v0.8.1 무크래시 범용 호환)

👉 **[최신 v0.8.1 실행파일 다운로드 페이지 바로가기](https://github.com/minho-source/hanareum-releases/releases/latest)**

| 운영체제 (OS) | 다운로드 파일명 | 실행 및 접속 방법 |
| :--- | :--- | :--- |
| **Windows 10 / 11 (x64)**<br>*(VC++ 런타임 불필요 · 구버전 Win10 완벽 호환)* | `TIRIPS-Hanareum-v0.8.1-Windows-x64.zip` | 1. **압축을 바탕화면 등 일반 폴더에 완전히 해제**<br>2. `hanareum.exe` 또는 `한아름_시작하기_자동권한.bat` 더블클릭<br>3. 관리자 권한(UAC) 창이 뜨면 **예** 클릭 *(실습실/일반 계정에서 '아니오'를 눌러도 일반 권한으로 자동 실행!)*<br>4. 브라우저(`http://127.0.0.1:1900`)가 자동으로 열립니다 |
| **macOS Universal (M1~M4 & Intel 공용 1개 파일)**<br>*(macOS 10.15 / 11+ 완벽 호환 · Ad-hoc 서명)* | `TIRIPS-Hanareum-v0.8.1-macOS-Universal.tar.gz` | 1. 압축 해제 후 **`Start_Hanareum_macOS.command`** 더블클릭<br>*(또는 터미널에서 `xattr -dr com.apple.quarantine . && chmod +x hanareum && ./hanareum`)*<br>2. 브라우저(`http://127.0.0.1:1900`)가 자동으로 열립니다 |
| **Linux (Ubuntu 22.04+ / Debian / Rocky x64)** | `TIRIPS-Hanareum-v0.8.1-Linux-x64.tar.gz` | 1. `tar -xzf TIRIPS-Hanareum-v0.8.1-Linux-x64.tar.gz`<br>2. `./start_hanareum.sh` (또는 `./hanareum`)<br>3. 브라우저에서 `http://127.0.0.1:1900` 열기 |

> 🛡️ **v0.8.1 튕김·호환성 완벽 방어 설계**
> - **중복 더블클릭 안전**: 이미 켜져 있을 때 아이콘을 2~3번 더 눌러도 튕기지 않고 **기존 브라우저 탭만 깔끔하게 열어줍니다**.
> - **포트 충돌 자동 우회**: `1900` 포트를 다른 프로그램이나 Windows 예약 대역이 사용 중이면 **`1901~1920` 포트로 자동 전환**해 즉시 실행됩니다.
> - **실습실/회사 표준계정 전용 런처**: UAC 팝업 없이 바로 켜고 싶으면 동봉된 **`한아름_일반권한_실행.bat`**을 실행하세요.
> - **크래시 원인 자동 기록**: 예기치 않은 오류 시 창이 0.05초 만에 사라지지 않고 원인을 표시하며 `hanareum-error.log`에 기록합니다.

> 💡 **중요 — 브라우저 창을 닫아도 서버는 안전하게 유지됩니다!**
> 실수로 브라우저 탭을 닫아도 진행 중이던 AI 작업은 멈추지 않고 계속 실행됩니다. 완전히 종료하려면 좌측 하단 **`⏻ 에이전트 서버 종료`** 버튼을 눌러주세요.

> 🍎 **macOS / Windows 권한 팝업이 자주 뜰 때**:
> 한아름 상단/사이드바 **`[설정 → OS 원클릭 권한 상승 센터]`**에서 최초 1회 권한 일괄 설정 버튼을 누르면 macOS 손쉬운 사용·화면 기록 권한과 Windows 방화벽·실행 정책을 한 번에 정리할 수 있습니다.

---

## 🧭 2. 처음 시작하기 — 3가지 AI 두뇌 연결 방식 (택 1 또는 병행)

1. **🏢 TIRIPS 기업용 보안 AI 클라우드 (Google SSO — 추천 B2B)** (`/#enterprise`)
   - 기업 임직원이 **Google 계정(Google Workspace)**으로 로그인만 하면 별도 API 키 발급 없이 **TIRIPS 보안 중앙 서버**를 통해 대형 LLM을 **직접 API 대비 최대 55~75% 저렴한 도매가**로 안전하게 사용합니다.
   - 전송 전 **주민등록번호·사업자등록번호·전화번호·법인카드·API 키·사내 기밀어 자동 마스킹(이중 PII Shield)** + **Zero-Data-Retention(원문 저장·학습 0%)** + **SHA-256 해시체인 감사 로그** 기본 적용.
2. **🔑 OpenRouter / OpenAI / Gemini / Anthropic API 연결** (`/#vault`)
   - API 키를 붙여넣기만 하면 공급자를 자동 판별하고 해당 플랫폼의 전체 실시간 모델 목록을 자동으로 불러옵니다.
3. **🦙 완전 무료 · 오프라인 로컬 LLM (Ollama)** (`/#settings`)
   - GPU 사양별 추천 42종 + **GPU 없는 사무용 PC 전용 CPU 특화 모델 7종**을 한아름 화면에서 딸깍 한 번으로 설치·실행·삭제하고 컨텍스트(`num_ctx`)까지 맞춤 제어할 수 있습니다.

---

## 🧠 3. 초소형 2B~7B LLM도 실패 없이 시키는 황금 워크플로

작은 로컬 모델(2B~8B)이나 무료 모델은 한국어의 모호한 지시에서 JSON 도구 호출(Tool Calling) 오류가 잦습니다. 한아름 **`[원클릭 실무 예시 & 시연 갤러리]` (`/#recipes`)**에 내장된 8대 한·영 이중 샘플 프롬프트를 아래 3단계로 활용해 보세요!

1. **1단계 — 한국어로 조건 작성**: 치수(`mm`), 저장 폴더 절대경로, 출력 파일명(`.FCStd`, `.step`, `.xlsx`, `.lml`, `.pptx`), 합격 기준(`SF ≥ 2.0`, `DRC 0건`, `R² > 0.99`)을 한국어로 또렷하게 정리합니다.
2. **2단계 — 영어로 번역**: 한아름 내장 **제로-GPU 번역 브리지** 또는 브라우저의 **Gemini (`gemini.google.com`) / ChatGPT (`chatgpt.com`) / DeepL**에 넣고 *"AI 에이전트가 STEP 1→2→3으로 바로 실행할 수 있게 영어로 번역해줘"*라고 변환합니다.
3. **3단계 — 한아름에는 영어로 실행**: 번역된 영문 프롬프트를 한아름에 전송하면 2B 초소형 모델도 도구 호출 성공률이 **3배 이상 향상**되며, 최종 보고서와 검증표는 깔끔한 한국어로 받아볼 수 있습니다.

---

## ✨ 4. 핵심 기능 상세 사용 가이드

### ① OpenClaw급 채팅 UX & 대용량 이미지 첨부 (`/#chat`)
- **진행 중 중단 없는 추가 지시 (`Steer` / `Followup`)**: AI가 작업하는 도중에도 입력창이 잠기지 않습니다. 즉시 방향을 바꾸는 `⚡ 즉시 반영(Steer)` 또는 완료 후 자동 이어하기 `📋 이어서 실행(Followup)`을 선택해 연속 지시할 수 있습니다.
- **최대 64 MB 다중 파일 첨부 & 전역 `Ctrl+V` 스크린샷 붙여넣기**: 4K 스크린샷을 복사해 `Ctrl+V`만 누르면 자동 리사이즈 후 썸네일이 첨부되며, 보낸 말풍선 안에서도 클릭 확대 라이트박스로 확인할 수 있습니다.
- **심층 추론 자유 지시 & 연속 자율 검증 모드**: 채팅창 상단 제어바에서 원하는 추론 강도를 텍스트(예: *"3단계 반례 검증 후 수식 검산"*)로 직접 지정하고, **연속 자율 실행** + **완료 전 자가 검증 게이트**를 켤 수 있습니다.
- **실시간 SW · 3D 뷰어 미니패널**: 채팅창 우측에서 실행 중인 **FreeCAD 3D 뷰포트**, **PC 앱 GUI 화면 미러링**, **360° 인터랙티브 `.stl`/`.obj` 뷰어**, **실시간 Chrome/Firefox 브라우저 화면**을 동시에 보며 작업할 수 있습니다.

### ② 순수 Rust 오피스 & 한글 문서 스튜디오 (`/#files`)
- **한글(`.hwp` / `.hwpx`) — 정품 `rhwp Studio` 탑재**: A4 규격 원본 양식 뷰어 + 화이트 편집창 + 기존 양식을 절대 깨지 않는 외과적 수정(`rhwp_inspect` → `rhwp_surgical_edit`).
- **PowerPoint(`.pptx`) · Word(`.docx`) · Excel(`.xlsx`)**: MS Office 설치 없이도 표지·카드·네이티브 표·코드블록·실제 PNG/JPG 차트가 들어간 정품 OOXML 발표자료 및 수식 포함 엑셀 보고서를 즉시 생성·수정합니다.

### ③ 공학 CAD · FEM · PCB · 과학 데이터 84+ 내장 MCP 도구 (`/#mcp`)
- **FreeCAD 1.1**: 헤드리스 Python 3D 모델링(`.FCStd`/`.step`/`.stl`), Live XML-RPC(`:9875`) 실시간 뷰포트 캡처(`freecad_capture_view`), **Gmsh + CalculiX 실제 구조해석(FEM)**, **OrcaSlicer 3D 프린팅 견적**.
- **KiCad 10**: 회로도(`.kicad_sch`) + 2층 PCB(`.kicad_pcb`) BOM 추출, `kicad-cli` ERC/DRC 0에러 검증, 3D STEP 및 보드 렌더링.
- **LabPlot 2.10+/3.x**: CSV 통계·선형회귀(`x_col`/`y_col` 지정) + 공식 Base64 IEEE-754 `f64` 스키마 정품 `.lml` 프로젝트 자동 생성.
- **VESTA & ParaView & Blender**: 결정구조 `.cif` 프리셋 6종, VTK 열·유동 필드 생성, Blender 스튜디오 렌더링.
- **HiDPI 창 캡처 & 시각 검증**: `desktop_list_windows` → `desktop_capture_window` → `image_inspect`로 125~200% 배율에서도 잘림·빈 화면 없는 정확한 캡처 검증.

### ④ 기업 보안 유출 방어(`/#security`) · WhatsApp / Telegram / Tailscale 원격 제어(`/#channels`)
- **💬 WhatsApp 3모드 양방향 연동 (NEW in v0.8.1)**:
  - **1) WhatsApp Web QR (개인용·1분 시작)**: API 키 없이 원클릭으로 전용 크롬을 열어 QR 스캔 → `@web-chrome-operator`가 메시지 확인·답장 자동화.
  - **2) Meta WhatsApp Cloud API (공식 양방향 봇)**: Graph API v21.0 + Webhook 검증 + HMAC-SHA256 서명 검증 + `/help`, `/status`, `/models`, `/model`, `/agents`, `/schedule` 원격 제어 및 매일 아침 자동 브리핑.
  - **3) 로컬 브리지 (WAHA / Evolution API)**: 개인 번호 자동 봇 연동.
- **백신형 기업 보안 센터**: 60초 주기 외부 네트워크 유출 실시간 감시, OS 방화벽·시작프로그램·기밀파일 진단, 로컬 보안 특화 LLM 7종 스토어(`Cisco Foundation-Sec 8B` 등).
- **Tailscale 스마트폰 원격 제어**: 오프라인 QR 코드 스캔만으로 카페·출장지에서도 스마트폰으로 내 PC의 한아름을 안전하게 원격 조작.
- **텔레그램 양방향 봇 & 스케줄 자동 브리핑(`/#automation`)**: 매일 아침 뉴스·지원사업 공고 자동 수집 및 텔레그램/WhatsApp/옵시디언 자동 발송.

---

## 🏢 5. 기업 도입 · 중앙 게이트웨이 단독 실행 (B2B 관리자용)

TIRIPS 기업용 클라우드 중앙 서버를 AWS · GCP · Naver Cloud 또는 사내 GPU 클러스터(vLLM/SGLang)에 직접 구축할 때는 동일한 단일 바이너리로 아래 명령어만 실행하면 됩니다:

```bash
# 중앙 기업용 게이트웨이 모드 실행 (Google SSO + 멀티 테넌트 과금 + 이중 PII 방패 + OpenAI 호환 프록시)
./hanareum enterprise-gateway --host 0.0.0.0 --port 8443
```

- **OpenAI 호환 보안 프록시 엔드포인트**: `POST /api/v1/enterprise/v1/chat/completions` (`Authorization: Bearer <TIRIPS_HS256_JWT>`)
- **Google OAuth 2.0 콜백 URI**: `https://<your-domain>/api/v1/enterprise/auth/google/callback`
- **기업 도입 · 전용 GPU 구축 · 라이선스 문의**: 주식회사 티립스 (TIRIPS Inc.) · `luke4399@gmail.com`

---

## ❓ 6. 자주 묻는 질문 (FAQ)

- **Q. 기본 접속 주소가 무엇인가요?**
  - `http://127.0.0.1:1900` 입니다. 다른 포트가 필요하면 `./hanareum serve --host 127.0.0.1 --port 1910`처럼 지정할 수 있습니다.
- **Q. 설치된 외부 도구(FreeCAD, KiCad, LabPlot, VESTA, Obsidian, n8n 등)는 꼭 직접 설치해야 하나요?**
  - 아니요! 한아름 **`[MCP 허브 / SW 설치 센터]` (`/#mcp`)**에서 Windows(`winget`) · macOS(`brew`) · Linux(`apt`/`flatpak`)에 맞춰 원클릭 설치 및 MCP 자동 연동을 지원합니다.
- **Q. 파일 무결성은 어떻게 확인하나요?**
  - 릴리스에 함께 포함된 `SHA256SUMS.txt`로 다운로드한 압축 파일의 SHA-256 해시를 대조할 수 있습니다.
