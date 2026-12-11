// HeroSkin_4 / ReadKeyFromClipboard: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00031_ReadKeyFromClipboard.ifx.
// CFG: M00031_ReadKeyFromClipboard.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 31 · 60 instructions · handlers=[[0, 14, 1, 53, 53, 58]]
// ──────────────────────────────────────────────────────────
    System.String call_1 = Assets.Scripts.UI.ClipboardManager.GetTextFromClipboard(); // metadata method 42462
    v0 = call_1;
    System.Boolean call_4 = System.String.IsNullOrEmpty(v0); // metadata method 186225
    v3 = (call_4 == 0);
    var __condition9 = v3;
    if (__condition9) goto L14;
L10:
    v2 = null;
    goto L58;   // 58
    // No incoming state in the current CFG model.
L13:
L14:
    System.String call_15 = v0.Trim(); // metadata method 186154
    v1 = call_15;
    System.Boolean call_20 = v1.StartsWith("/key ", 5); // metadata method 186078
    var __condition21 = call_20;
    if (__condition21) goto L29;
L22:
    System.Boolean call_25 = v1.StartsWith("!key ", 5); // metadata method 186078
    var __edge0_0 = (call_25 == 0);
    __stack0 = __edge0_0;
    goto L30;   // 30
L29:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L30:
    v3 = __stack0;
    var __condition32 = v3;
    if (__condition32) goto L38;
L33:
    System.String call_35 = v1.Substring(5); // metadata method 186145
    System.String call_36 = call_35.Trim(); // metadata method 186154
    v1 = call_36;
L38:
    var call_39 = M00032_IsLicenseKeyShape(v1); // VM call; one return from target VM Ret operand
    v3 = (call_39 == 0);
    var __condition44 = v3;
    if (__condition44) goto L49;
L45:
    v2 = v1;
    goto L58;   // 58
    // No incoming state in the current CFG model.
L48:
L49:
    v2 = null;
    goto L58;   // 58
    // No incoming state in the current CFG model.
L52:
L53:
    /*pop*/ caughtException_53;
    v2 = null;
    goto L58;   // 58
    // No incoming state in the current CFG model.
L57:
L58:
return v2;
    // handler table: [[0, 14, 1, 53, 53, 58]]
