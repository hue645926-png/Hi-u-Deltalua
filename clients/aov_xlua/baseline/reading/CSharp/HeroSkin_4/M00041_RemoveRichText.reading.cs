// HeroSkin_4 / RemoveRichText: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00041_RemoveRichText.ifx.
// CFG: M00041_RemoveRichText.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CChatController::RemoveRichText(System.String&)
// VM arguments: Assets.Scripts.GameSystem.CChatController a0, System.String& a1
// ──────────────────────────────────────────────────────────
// block 41 · 101 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_3 = System.String.IsNullOrEmpty(*(a1)); // metadata method 186225
    v4 = (call_3 == 0);
    var __condition8 = v4;
    if (__condition8) goto L10;
L9:
    goto L100;   // 100
L10:
    var call_12 = M00038_HandleKeyCommand(*(a1)); // VM call; one return from target VM Ret operand
    v4 = (call_12 == 0);
    var __condition17 = v4;
    if (__condition17) goto L22;
L18:
    *(a1) = "";
    goto L100;   // 100
L22:
    System.Int32 call_25 = *(a1).IndexOf(60); // metadata method 186170
    var __condition27 = call_25 < 0;
    if (__condition27) goto L35;
L28:
    System.Int32 call_31 = *(a1).IndexOf(62); // metadata method 186170
    var __edge0_0 = (call_31 < 0);
    __stack0 = __edge0_0;
    goto L36;   // 36
L35:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L36:
    v4 = __stack0;
    var __condition38 = v4;
    if (__condition38) goto L100;
L39:
    System.Int32 call_41 = *(a1).Length; // metadata method 186257
    v0 = new System.Text.StringBuilder(call_41);
    v1 = 0;
    v2 = 0;
    goto L88;   // 88
L49:
    System.Char call_52 = *(a1).get_Chars(v2); // metadata method 186284
    v3 = call_52;
    v4 = ((v3 == 60) == 0);
    var __condition61 = v4;
    if (__condition61) goto L65;
L62:
    v1 = 1;
    goto L84;   // 84
L65:
    v4 = ((v3 == 62) == 0);
    var __condition72 = v4;
    if (__condition72) goto L76;
L73:
    v1 = 0;
    goto L84;   // 84
L76:
    v4 = v1;
    var __condition79 = v4;
    if (__condition79) goto L84;
L80:
    System.Text.StringBuilder call_82 = v0.Append(v3); // metadata method 191225
    /*pop*/ call_82;
L84:
    v2 = (v2 + 1);
L88:
    System.Int32 call_91 = *(a1).Length; // metadata method 186257
    v4 = (v2 < call_91);
    var __condition95 = v4;
    if (__condition95) goto L49;
L96:
    System.String call_98 = v0.ToString(); // metadata method 189562
    *(a1) = call_98;
L100:
return;
