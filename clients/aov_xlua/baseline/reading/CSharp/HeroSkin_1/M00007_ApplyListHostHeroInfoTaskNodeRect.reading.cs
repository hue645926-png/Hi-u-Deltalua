// HeroSkin_1 / ApplyListHostHeroInfoTaskNodeRect: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00007_ApplyListHostHeroInfoTaskNodeRect.ifx.
// CFG: M00007_ApplyListHostHeroInfoTaskNodeRect.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.HeroSelectBanPickWindow::ApplyListHostHeroInfoTaskNodeRect(System.Boolean)
// VM arguments: Assets.Scripts.GameSystem.HeroSelectBanPickWindow a0, System.Boolean a1
// ──────────────────────────────────────────────────────────
// block 7 · 62 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(26104); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L28;
L4:
    System.Boolean call_23 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(26104, ref v1, ref v2, a0, "b", ((U)&a1), null, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142904
    var __condition24 = call_23;
    if (!__condition24) goto L28;
L25:
    var __condition26 = v1;
    if (!__condition26) goto L28;
L27:
return;
L28:
    System.Boolean call_31 = UnityEngine.Object.op_Equality(a0.ListHostHeroInfo, null); // metadata method 234809
    var __condition32 = call_31;
    if (!__condition32) goto L34;
L33:
return;
L34:
    var __condition35 = a1;
    if (__condition35) goto L38;
L36:
    var __edge0_0 = "NoTask";
    __stack0 = __edge0_0;
    goto L39;   // 39
L38:
    var __edge1_0 = "WithTask";
    __stack0 = __edge1_0;
L39:
    v0 = __stack0;
    Assets.Scripts.UI.CUIRectTransformStatus.StatusData call_43 = a0.listRectTransformStatus.CurrentStatus; // metadata method 43211
    System.Boolean call_45 = System.String.op_Equality(v0, call_43.key); // metadata method 186072
    var __condition46 = call_45;
    if (!__condition46) goto L48;
L47:
return;
L48:
    a0.listRectTransformStatus.SetStatus(v0, 0); // metadata: void
    System.Boolean call_56 = UnityEngine.Object.op_Inequality(a0.HeroListScript, null); // metadata method 234810
    var __condition57 = call_56;
    if (!__condition57) goto L61;
L58:
    a0.HeroListScript.ResetScrollAreaSize(); // metadata: void
L61:
return;
