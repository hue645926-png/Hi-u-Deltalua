// HeroSkin_1 / PlayEnterLobbyAnim: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00012_PlayEnterLobbyAnim.ifx.
// CFG: M00012_PlayEnterLobbyAnim.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLobbySystem::PlayEnterLobbyAnim()
// VM arguments: Assets.Scripts.GameSystem.CLobbySystem a0
// ──────────────────────────────────────────────────────────
// block 12 · 101 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(26050); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(26050, ref v1, ref v2, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v1;
    if (!__condition11) goto L13;
L12:
return;
L13:
    System.Boolean call_16 = UnityEngine.Object.op_Equality(a0.m_LobbyForm, null); // metadata method 234809
    var __condition17 = call_16;
    if (__condition17) goto L24;
L18:
    UnityEngine.GameObject call_20 = a0.m_LobbyForm.gameObject; // metadata method 234520
    System.Boolean call_22 = UnityEngine.Object.op_Equality(call_20, null); // metadata method 234809
    var __condition23 = call_22;
    if (!__condition23) goto L32;
L24:
    System.Boolean call_26 = SGameLog/*static*/.info("[ghostban LobbySystem] PlayEnterLobbyAnim m_LobbyForm == null, return"); // metadata method 249773
    /*pop*/ call_26;
    a0.bAlradyPlay = 1;
return;
L32:
    UnityEngine.GameObject call_34 = a0.m_LobbyForm.gameObject; // metadata method 234520
    UnityEngine.GameObject call_36 = Utility.FindChild(call_34, "RefreshUI"); // metadata method 835
    v0 = call_36;
    System.Boolean call_40 = UnityEngine.Object.op_Equality(v0, null); // metadata method 234809
    var __condition41 = call_40;
    if (!__condition41) goto L46;
L42:
    a0.bAlradyPlay = 1;
return;
L46:
    System.Boolean call_47 = a0.IsPlayEnterLobbyAnim(); // metadata method 56597
    a0.SetUI50LobbyAnimGuideLable(); // metadata: void
    var __condition50 = call_47;
    if (__condition50) goto L66;
L51:
    System.Boolean call_53 = UnityEngine.Object.op_Inequality(v0, null); // metadata method 234810
    var __condition54 = call_53;
    if (!__condition54) goto L58;
L55:
    GameObjectExtension.CustomSetActive(v0, 0); // metadata: void
L58:
    a0.bAlradyPlay = 1;
    System.Boolean call_63 = SGameLog/*static*/.info("[ghostban LobbySystem] PlayEnterLobbyAnim PlayEnterLobbyAnim() Go == false"); // metadata method 249773
    /*pop*/ call_63;
return;
L66:
    System.Boolean call_68 = SGameLog/*static*/.info("[ghostban LobbySystem] PlayEnterLobbyAnim PlayEnterLobbyAnim() Success"); // metadata method 249773
    /*pop*/ call_68;
    System.Boolean call_72 = UnityEngine.Object.op_Inequality(v0, null); // metadata method 234810
    var __condition73 = call_72;
    if (!__condition73) goto L77;
L74:
    GameObjectExtension.CustomSetActive(v0, 1); // metadata: void
L77:
    Assets.Scripts.GameLogic.TLogReport.TLogReportMgr call_77 = Singleton<Assets.Scripts.GameLogic.TLogReport.TLogReportMgr>.instance; // metadata method 265050
    call_77.ReportCustomEvent(5250, 0, 0, 0, "", "", "", ""); // metadata: void
    a0.SetEnterLobbyAnimState(1); // metadata: void
    Assets.Scripts.GameSystem.CLobbySystem call_90 = Singleton<Assets.Scripts.GameSystem.CLobbySystem>.GetInstance(); // metadata method 265051
    var __condition92 = call_90.EnterLobbyAnimCoroutine;
    if (__condition92) goto L100;
L93:
    Assets.Scripts.GameSystem.CLobbySystem call_93 = Singleton<Assets.Scripts.GameSystem.CLobbySystem>.GetInstance(); // metadata method 265051
    Assets.Scripts.Framework.GameFramework call_94 = MonoSingleton<Assets.Scripts.Framework.GameFramework>.instance; // metadata method 94424
    System.Collections.IEnumerator call_97 = a0.EnterLobbyAnimFinish(6f); // metadata method 56605
    UnityEngine.Coroutine call_98 = call_94.StartCoroutine(call_97); // metadata method 234695
    call_93.EnterLobbyAnimCoroutine = call_98;
L100:
return;
