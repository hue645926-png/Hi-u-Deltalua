# V16.1 menu visibility repair — complete

User log proved V16 runtime ran (125 frames, Timer) while UI invisible. Root cause: App created CanvasPanel and silently pcalled nonexistent AddToViewport; mock incorrectly allowed it on every widget. New ui/viewport.lua asynchronously loads known WBP_TitleWithLine class, creates UserWidget, attaches root Canvas, fits viewport/DPI, asserts attachment, retains/release owner and remounts across worlds. Ready only after viewport and layout succeed; menu opens first time and launcher stays visible without local pawn. Scheduler has a Timer watchdog for silent LateUpdate. Init failure cleanup and late resource callback guards included.

61/61 tests passed; 272 runtime + 29 viewport + 38 foundation assertions. Strict mock only exposes AddToViewport/IsInViewport on TitleOwner. Production signed loader/UI proof passed with a new synthetic key; key blocked afterwards. No user key used. Phone still untested.

Active stable: menu-872d5b71-539c-4e9b-aa3b-7bde2d8d94ef, NVHMOD V1 - V16.1 FIX MENU. Previous active menu-94f73a44-3b7d-4817-b6f0-5aa623496711 preserved. First upload raced regenerated dist source; validation rejected hash and wrapper restored previous before final reupload. New activation verifies source hash before changing channel. Source 378072 bytes; core 176841; bundle 183985; 317 prototypes; SHA ae173ab91f9a426d2de384643d33c2f93cbf7dd2c01f37a828f9dd4750cc3cb5.

Source project menu/engine_source, runtime build NVHMOD_READABLE_ENGINE_V16_1. Entry still LOGIN_PROGRESS_V17/CHANNEL_V15, no new phone loader required. Reports .state/production/engine-v16-1-{source,native,activation}-report.json. Output files NVHMOD_V1_ENGINE_V16_1_{MENU.lua,READABLE_SOURCE.zip,TEST.zip,FULL_PROJECT_OWNER_ONLY.zip}.
