# UPDATED: V16 readable engine completed as authored rewrite
24 modules, all named ordinary Lua, app/context/entities/projection/catalog/settings/config/patches/resources/scheduler/UI/input/renderer + ESP/aim/homing/weapons/materials/scale/items/skins/camera. 264 runtime mock assertions + 38 engine foundation assertions. Full npm test: 60 passed. Real WASM compiler, real license adapter, packed one-file signed-channel flow passed. No native phone test. This is NOT exact decompilation/original-symbol recovery; README explicitly states rewrite and version-dependent API surfaces.
Source: menu/engine_source/nvhmod. Build: python3 menu/engine_source/build.py. Single upload: menu/engine_source/dist/NVHMOD_MENU_SOURCE.lua (370393 bytes). Native bundle 177991 bytes, SHA df639d09d01a39967b2e04081295893cf7a39b131ff6007465e73f148ec0638a. Core304 prototypes, no embedded Lua chunk; only binary constant is logo.png.
Uploaded to production READY: menu-f1624fbd-fe99-4e17-a227-98a1b0ed3e1c, name NVHMOD V1 - Engine Lua đọc sửa V16. Active stable remains nvhmod-v1-ram-003. No user key authenticated or changed. Uses existing CHANNEL_V15 loader without rebuilding. Report .state/production/engine-v16-source-report.json.
Remaining current task: package new readable-source project, full owner project, plain Lua and V15 test loader; private-material scan and final links. Do not resume failed unluac experiments below as main approach.

--- Historical research below ---
# Engine source recovery — 2026-12-07
User rejected register-lift source as unreadable, wants genuine named engine logic.
Do not call menu/editable/menu.lua high-level engine source or complete original source. It is mechanical valid Lua, tested earlier but not useful enough for requested development.

Created menu/engine_source with authored readable bridge/context/skin_catalog modules, inspect_held_weapon example and 38 assertion tests. Actual API names/table paths come from V11 and previous DFVN context. No VM/blob/core dependency. This is a FOUNDATION ONLY, not a full V11 menu, not an uploadable replacement. README and RECOVERY_STATUS explicitly state missing ESP/AIM/skin apply/restore/UI/main startup. Do not describe it as full restored V11.
Artifacts: /workspace/output/NVHMOD_ENGINE_READABLE_FOUNDATION.zip (11379 bytes), /workspace/output/NVHMOD_ENGINE_CONTEXT.lua.
New modules tested via /workspace/work/entranceflow/lua-5.3.6/src/lua tests/engine_test.lua from menu/engine_source; all Lua syntax checked. No production state/key/version changes this turn.

Research in .state/structured-recovery (PRIVATE, not distributed):
- Standard unluac reading has 10 invalid cross-scope gotos, fixed mechanically by repair.cjs but does NOT prove semantics.
- multireturn.cjs/open-all.cjs fixed some fake open-result tails, vararg forwarding and pack helper. Some source remains wrong, do not ship.
- simplify.cjs / inline-arguments.cjs remove aliases with CFG liveness; original flow node order caused O(n^2), fixed solver loop to forward. Inlining full reading reduced 61k to 40k lines, still has synthetic names.
- Finder-mode unluac is unsuitable: duplicates side-effecting calls and crashes, do not use its output.
- Original main root/0/0/1/25 closes captured slots >=42 at PC397. Unluac loses this block and closures call wrong objects when registers reused. Wrapping title helper section in do/local42..53/end fixes this specific capture bug.
- Other closure closes: original main PC1207 >=171;1214 >=171;1262>=180. About 30 other parent prototypes have JMP close operations, especially UI builder25/76 and ESP draw25/139; must reconstruct scopes correctly, not freeze captures indiscriminately.
- Complete source experiment currently fails native menu fixture: NewLuaLocText/SetText path, Cập nhật chữ thất bại; it is NOT a usable high-level replacement. trace_core.lua captures traceback across coroutine.resume. Do not bypass assertions to claim recovery.
- Existing original 1000-prototype core, V15 stable003, WASM upload/versioning and keys left intact.

Full high-level recovery remains unfinished. Need manual structured reconstruction and per-feature validation. Do not just rename registers or hide old bytecode behind modules and claim genuine engine source.
