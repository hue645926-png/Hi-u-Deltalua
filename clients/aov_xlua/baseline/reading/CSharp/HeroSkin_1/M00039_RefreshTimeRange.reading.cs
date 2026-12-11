// HeroSkin_1 / RefreshTimeRange: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00039_RefreshTimeRange.ifx.
// CFG: M00039_RefreshTimeRange.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameLogic.AnniverseraryTitleMgr::RefreshTimeRange()
// VM arguments: Assets.Scripts.GameLogic.AnniverseraryTitleMgr a0
// ──────────────────────────────────────────────────────────
// block 39 · 43 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(24498); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(24498, ref v3, ref v4, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v3;
    if (!__condition11) goto L13;
L12:
return;
L13:
    System.Int32 call_13 = Assets.Scripts.GameSystem.CRoleInfo.GetCurrentUTCTime(); // metadata method 68574
    v0 = ((I8)call_13);
    System.UInt32 call_18 = Utility.DatetimeToTimestamp(a0.m_ullStartTime); // metadata method 756
    v1 = ((U8)call_18);
    System.UInt32 call_23 = Utility.DatetimeToTimestamp(a0.m_ullEndTime); // metadata method 756
    v2 = ((U8)call_23);
    var __condition28 = v1;
    var __edge0_0 = a0;
    __stack0 = __edge0_0;
    if (!__condition28) goto L32;
L29:
    var __condition31 = v1 >=u v0;
    if (__condition31) goto L40;
L32:
    var __condition33 = v2;
    if (!__condition33) goto L38;
L34:
    var __edge1_0 = __stack0;
    var __edge1_1 = (v0 <u v2);
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    goto L41;   // 41
L38:
    var __edge2_0 = __stack0;
    var __edge2_1 = 1;
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    goto L41;   // 41
L40:
    var __edge3_0 = __stack0;
    var __edge3_1 = 0;
    __stack0 = __edge3_0;
    __stack1 = __edge3_1;
L41:
    __stack0.m_bInTimeRange = __stack1;
return;
