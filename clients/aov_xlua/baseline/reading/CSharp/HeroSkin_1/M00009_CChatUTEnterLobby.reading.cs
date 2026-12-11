// HeroSkin_1 / CChatUTEnterLobby: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00009_CChatUTEnterLobby.ifx.
// CFG: M00009_CChatUTEnterLobby.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLobbySystem::CChatUTEnterLobby()
// VM arguments: Assets.Scripts.GameSystem.CLobbySystem a0
// ──────────────────────────────────────────────────────────
// block 9 · 38 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(21416); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(21416, ref v0, ref v1, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v0;
    if (!__condition11) goto L13;
L12:
return;
L13:
    Assets.Scripts.GameLogic.GameInput call_13 = Singleton<Assets.Scripts.GameLogic.GameInput>.GetInstance(); // metadata method 265051
    call_13.ChangeLobbyMode(); // metadata: void
    Assets.Scripts.GameSystem.IChatController call_15 = Assets.Scripts.GameSystem.UISys.CChatSystem; // metadata method 53252
    call_15.CChatUT_EnterLobby(); // metadata: void
    System.Boolean call_20 = bq.ccs.get_settings_value_bool("ConnectionRate_isuse", 1, 0); // metadata method 249709
    var __condition21 = call_20;
    if (!__condition21) goto L37;
L22:
    Assets.Scripts.GameLogic.TLogReport.TLogReportMgr call_22 = Singleton<Assets.Scripts.GameLogic.TLogReport.TLogReportMgr>.instance; // metadata method 265050
    System.Int64 call_28 = bq.ccs.get_settings_value_integer("ConnectionRate", ((I8)0), 0); // metadata method 249708
    call_22.ReportCustomEvent(9821, ((U4)call_28), 0, 0, "", "", "", ""); // metadata: void
L37:
return;
