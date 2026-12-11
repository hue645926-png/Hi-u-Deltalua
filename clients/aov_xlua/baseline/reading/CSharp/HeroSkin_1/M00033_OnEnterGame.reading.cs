// HeroSkin_1 / OnEnterGame: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00033_OnEnterGame.ifx.
// CFG: M00033_OnEnterGame.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLogicWaitEmailLogic::OnEnterGame(Assets.Scripts.UI.CUIEvent)
// VM arguments: Assets.Scripts.GameSystem.CLogicWaitEmailLogic a0, Assets.Scripts.UI.CUIEvent a1
// ──────────────────────────────────────────────────────────
// block 33 · 34 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(24855); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L26;
L4:
    System.Boolean call_21 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(24855, ref v0, ref v1, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
    var __condition22 = call_21;
    if (!__condition22) goto L26;
L23:
    var __condition24 = v0;
    if (!__condition24) goto L26;
L25:
return;
L26:
    bq.impl.param_wrapper call_30 = bq.impl.param_wrapper.op_Implicit(a0.m_complianceScene); // metadata method 250000
    System.Boolean call_31 = SGameLog/*static*/.info("[WaitEmailLogic] [Compliance] EnterGame scene:{0}", call_30); // metadata method 249780
    /*pop*/ call_31;
return;
