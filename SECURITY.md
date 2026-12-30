# Security Policy & Architecture — TIRIPS Hanareum Platform

> **Official Security Contact:** `minho@tiripstec.com` (주식회사 티립스 · TIRIPS Inc.)  
> **Latest Hardened Release:** `v0.9.6`  
> **Official Ed25519 Release Signing Public Key:** `31e018f823b77a59eb7802fb3557bef8bae7e4a017b23b20faa9477e117132c7`

---

## 1. Reporting a Vulnerability (보안 취약점 제보 안내)

주식회사 티립스(TIRIPS Inc.)는 기업·연구기관·산업단지 환경에서 운용되는 **한아름(TIRIPS Hanareum)** 로컬 AI 에이전트 플랫폼의 보안을 최우선으로 다룹니다.

보안 취약점이나 의심스러운 동작을 발견하신 경우 공개 GitHub Issue에 게시하지 마시고 아래 공식 보안 담당 메일로 제보해 주시기 바랍니다.

- **제보 이메일 (Security Email):** [minho@tiripstec.com](mailto:minho@tiripstec.com)
- **초기 회신 목표:** 영업일 기준 24~48시간 이내 접수 확인 및 패치 일정 안내

If you discover a potential security issue, please report it privately to **[minho@tiripstec.com](mailto:minho@tiripstec.com)** rather than opening a public GitHub issue. We acknowledge valid reports within 24–48 business hours.

---

## 2. Multi-Layer Security Architecture (`v0.9.6+`)

| Layer | Control Mechanism | Protection Guarantee |
| :--- | :--- | :--- |
| **1. Zero AI Self-Escalation & Approval Gate** | Hard-blocked `set_approval_mode("auto")` from AI/MCP tools; mandatory human approval in `Ask` mode for all shell commands, cron schedules, OS hardening, and external AI CLI delegation | Prevents Indirect Prompt Injection inside untrusted emails, web pages, or documents from escalating privileges or executing arbitrary commands |
| **2. OS Encrypted Secret Vault** | Windows Native Win32 DPAPI (`CryptProtectData`), macOS Keychain, Linux Secret Service / AES-256-GCM (`0600` / restricted NTFS DACL) | Zero plaintext API keys, Telegram/WhatsApp tokens, OAuth secrets, or JWT signing keys in `config.toml` or `session_auth.json` |
| **3. Local Session & Remote 6-Digit PIN Gate** | Least-privilege Standard User startup by default; `HttpOnly; SameSite=Strict` session cookies; Bearer token guard on HTTP `/mcp` `tools/call`; mandatory 6-digit PIN lock screen (+ 5-try lockout) on Tailscale (`*.ts.net`) & LAN access | Prevents cross-site CSRF/DNS-rebinding, unauthenticated local process hijacking, and unauthorized remote Tailnet/LAN access |
| **4. 6-Digit One-Time Messenger Pairing** | Mandatory 10-minute 6-digit OTP (`/pair 123456`) displayed only on the local PC screen + mandatory `X-Hub-Signature-256` HMAC webhook verification | Eliminates first-sender bot takeover races on Telegram and WhatsApp |
| **5. Nonce-CSP Sandboxed Document Viewers** | Per-document 128-bit cryptographic CSP Nonce (`script-src 'nonce-...'`) on Office/HWP visual viewers + `Content-Security-Policy: sandbox; connect-src 'none'` & `nosniff` on raw workspace/upload files | Neutralizes Stored XSS inside untrusted `.docx`, `.xlsx`, `.pptx`, `.hwpx`, `.html`, and `.svg` files |
| **6. Single-Lookup IP-Pinned SSRF Guard** | Single-shot DNS resolution pinned directly into `reqwest` (`resolve_to_addrs`) and Headless Chrome (`--host-resolver-rules`) blocking loopback, RFC1918 LAN, cloud metadata (`169.254.169.254`), and Tailscale CGNAT (`100.64.0.0/10`) | Defeats 0-TTL DNS Rebinding TOCTOU and redirect-based internal network scanning |
| **7. Isolated Enterprise Gateway & Reversible PII Shield** | Dedicated `enterprise-gateway` router (zero local PC MCP/shell routes), `tirips_superadmin` admin auth, sliding-window RPM rate limits, remote `https://` enforcement, dashed/compact Korean RRN/Card(Luhn)/Phone/PEM redaction, and SHA-256 hash-chained audit logs | Corporate data sovereignty and tamper-evident compliance without exposing master LLM keys |
| **8. Ed25519 Signed Releases & CycloneDX SBOM** | Fail-closed `SHA256SUMS.txt` + RFC 8032 Ed25519 detached signature (`SHA256SUMS.txt.sig`) verified against embedded public key before binary update + CycloneDX 1.5 SBOM attached to every release | Protects automatic updates against corrupted downloads, tampered mirrors, and cross-tag replay attacks |

---

## 3. Verifying Release Integrity (릴리스 무결성 및 전자서명 검증)

Every official release on `https://github.com/tirips-han/hanareum-ai/releases` includes:
1. `SHA256SUMS.txt` — SHA-256 cryptographic digests of all OS archives and SBOM.
2. `SHA256SUMS.txt.sig` — Hex-encoded 64-byte Ed25519 signature over `TIRIPS-HANAREUM-RELEASE-V1\nv<VERSION>\n<SHA256SUMS.txt>` signed with TIRIPS's private release key (`Public Key: 31e018f823b77a59eb7802fb3557bef8bae7e4a017b23b20faa9477e117132c7`).
3. `SBOM-v<VERSION>.cdx.json` — CycloneDX 1.5 Software Bill of Materials.
