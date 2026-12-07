# LOGIN_PROGRESS_V17 — complete

2026-12-07: Login shows signed channel menu version and completed-work progress. Generic Vietnamese loading message only. Progress view releases all input before core initialization, remains visible through runtime.ready, renders 100% briefly, then closes. Failures reset progress and restore login. No time-based progress; no unverified native HTTP progress APIs.

Changed lua/auth_client.lua, lua/native.lua, lua/login_ui.lua. Channel ABI remains CHANNEL_V15; UI marker LOGIN_PROGRESS_V17. Active production menu remains nvhmod-v1-ram-003; candidate readable V16 still not selected. No deployment needed. All 61 tests pass and production HTTPS/native packed fixture passes with synthetic test key blocked afterwards. Not tested on phone.

Build artifacts/login-progress-v17. Download ZIP /workspace/output/NVHMOD_V1_LOGIN_PROGRESS_V17_TEST.zip contains only DFM/BusinessEntrance/EntranceFlow.lua and HUONG_DAN.txt. Updated full source is /workspace/output/NVHMOD_V1_LOGIN_PROGRESS_V17_FULL_SOURCE_OWNER_ONLY.zip. CRC/hash/private-secret scans passed.
