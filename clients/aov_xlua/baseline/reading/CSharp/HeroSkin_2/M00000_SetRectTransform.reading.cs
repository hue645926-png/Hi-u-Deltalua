// HeroSkin_2 / SetRectTransform: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_2/methods/M00000_SetRectTransform.ifx.
// CFG: M00000_SetRectTransform.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Text2::SetRectTransform()
// VM arguments: Text2 a0
// ──────────────────────────────────────────────────────────
// block 0 · 52 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_4 = UnityEngine.Object.op_Equality(a0.textRect, null); // metadata method 234809
    var __condition5 = call_4;
    if (!__condition5) goto L10;
L6:
    UnityEngine.RectTransform call_8 = a0.GetComponent<UnityEngine.RectTransform>(); // metadata method 234523
    a0.textRect = call_8;
L10:
    System.String call_16 = System.String.Format(" SetRectTransform : {0} | {1}", (object)0, (object)1); // metadata method 186094
    System.Boolean call_20 = UnityEngine.Object.op_Equality(a0.parentTextRect, null); // metadata method 234809
    bq.impl.param_wrapper call_21 = bq.impl.param_wrapper.op_Implicit(call_20); // metadata method 249991
    UnityEngine.Transform call_23 = a0.transform; // metadata method 234519
    UnityEngine.Transform call_24 = call_23.parent; // metadata method 235170
    System.Boolean call_26 = UnityEngine.Object.op_Inequality(call_24, null); // metadata method 234810
    bq.impl.param_wrapper call_27 = bq.impl.param_wrapper.op_Implicit(call_26); // metadata method 249991
    System.Boolean call_28 = SGameLog/*static*/.info(call_16, call_21, call_27); // metadata method 249787
    /*pop*/ call_28;
    System.Boolean call_33 = UnityEngine.Object.op_Equality(a0.parentTextRect, null); // metadata method 234809
    var __condition34 = call_33;
    if (!__condition34) goto L47;
L35:
    UnityEngine.Transform call_36 = a0.transform; // metadata method 234519
    UnityEngine.Transform call_37 = call_36.parent; // metadata method 235170
    System.Boolean call_39 = UnityEngine.Object.op_Inequality(call_37, null); // metadata method 234810
    var __condition40 = call_39;
    if (!__condition40) goto L47;
L41:
    UnityEngine.Transform call_43 = a0.transform; // metadata method 234519
    UnityEngine.Transform call_44 = call_43.parent; // metadata method 235170
    UnityEngine.RectTransform call_45 = call_44.GetComponent<UnityEngine.RectTransform>(); // metadata method 234523
    a0.parentTextRect = call_45;
L47:
    System.Boolean call_49 = SGameLog/*static*/.info(" SetRectTransform end"); // metadata method 249773
    /*pop*/ call_49;
return;
