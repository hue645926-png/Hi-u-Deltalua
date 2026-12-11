// HeroSkin_1 / Helper: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00017_Helper.ifx.
// CFG: M00017_Helper.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 17 · 30 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_3 = SGameLog/*static*/.info("[CMatchingSystem] MatchingConfirmHolidayBG 资源加载 完成/失败 通用回调"); // metadata method 249773
    /*pop*/ call_3;
    a0.__anonField_0.SetMatchingConfirmTitle(null, 0, 0, 0); // metadata: void
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_13 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v0 = call_13;
    System.Boolean call_17 = UnityEngine.Object.op_Inequality(v0, null); // metadata method 234810
    var __condition18 = call_17;
    if (!__condition18) goto L29;
L19:
    v0.InitHeroCampListInfo(a0.__anonField_1, a0.__anonField_2, ref a0.__anonField_3, a0.__anonField_4); // metadata: void
L29:
return;
