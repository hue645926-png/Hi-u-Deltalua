// HeroSkin_1 / ClearAllData: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00001_ClearAllData.ifx.
// CFG: M00001_ClearAllData.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.UI.EventPatchManager::ClearAllData(System.Boolean)
// VM arguments: Assets.Scripts.UI.EventPatchManager a0, System.Boolean a1
// ──────────────────────────────────────────────────────────
// block 1 · 51 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(23426); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L28;
L4:
    System.Boolean call_23 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(23426, ref v0, ref v1, a0, "b", ((U)&a1), null, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142904
    var __condition24 = call_23;
    if (!__condition24) goto L28;
L25:
    var __condition26 = v0;
    if (!__condition26) goto L28;
L27:
return;
L28:
    bq.impl.param_wrapper call_31 = bq.impl.param_wrapper.op_Implicit(a1); // metadata method 249991
    System.Int32 call_34 = a0.m_BattleToLobbyTipMessageBoxEventList.Count; // metadata method 264873
    bq.impl.param_wrapper call_35 = bq.impl.param_wrapper.op_Implicit(call_34); // metadata method 250000
    System.Boolean call_36 = SGameLog/*static*/.info("[PaiLianTrace] ClearAllData isLogout={0} BattleListCount(before)={1}", call_31, call_35); // metadata method 249787
    /*pop*/ call_36;
    var __condition39 = a1;
    if (!__condition39) goto L46;
L40:
    a0.HasRsp = 0;
    a0.m_PriorityConfigItemMap.Clear(); // metadata: void
L46:
    Assets.Scripts.GameSystem.CLobbySystem call_46 = Singleton<Assets.Scripts.GameSystem.CLobbySystem>.instance; // metadata method 265050
    call_46.ResetOpenTipsData(); // metadata: void
    a0.ResetState(); // metadata: void
return;
