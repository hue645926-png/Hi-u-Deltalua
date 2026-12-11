// HeroSkin_4 / EscapeLuaString: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00034_EscapeLuaString.ifx.
// CFG: M00034_EscapeLuaString.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 34 · 93 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v4 = (call_2 == 0);
    var __condition7 = v4;
    if (__condition7) goto L11;
L8:
    v3 = "";
    goto L91;   // 91
L11:
    System.Int32 call_12 = a0.Length; // metadata method 186257
    v0 = new System.Text.StringBuilder((call_12 + 16));
    v1 = 0;
    goto L80;   // 80
L20:
    System.Char call_22 = a0.get_Chars(v1); // metadata method 186284
    v2 = call_22;
    v4 = ((v2 == 92) == 0);
    var __condition31 = v4;
    if (__condition31) goto L37;
L32:
    System.Text.StringBuilder call_34 = v0.Append("\\\\"); // metadata method 191214
    /*pop*/ call_34;
    goto L76;   // 76
L37:
    v4 = ((v2 == 39) == 0);
    var __condition44 = v4;
    if (__condition44) goto L50;
L45:
    System.Text.StringBuilder call_47 = v0.Append("\\'"); // metadata method 191214
    /*pop*/ call_47;
    goto L76;   // 76
L50:
    v4 = ((v2 == 10) == 0);
    var __condition57 = v4;
    if (__condition57) goto L63;
L58:
    System.Text.StringBuilder call_60 = v0.Append("\\n"); // metadata method 191214
    /*pop*/ call_60;
    goto L76;   // 76
L63:
    v4 = ((v2 == 13) == 0);
    var __condition70 = v4;
    if (__condition70) goto L72;
L71:
    goto L76;   // 76
L72:
    System.Text.StringBuilder call_74 = v0.Append(v2); // metadata method 191225
    /*pop*/ call_74;
L76:
    v1 = (v1 + 1);
L80:
    System.Int32 call_82 = a0.Length; // metadata method 186257
    v4 = (v1 < call_82);
    var __condition86 = v4;
    if (__condition86) goto L20;
L87:
    System.String call_88 = v0.ToString(); // metadata method 189562
    v3 = call_88;
    goto L91;   // 91
L91:
return v3;
