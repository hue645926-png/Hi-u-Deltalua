// HeroSkin_4 / PercentEncodeNonAsciiUrl: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00017_PercentEncodeNonAsciiUrl.ifx.
// CFG: M00017_PercentEncodeNonAsciiUrl.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 17 · 118 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v6 = (call_2 == 0);
    var __condition7 = v6;
    if (__condition7) goto L11;
L8:
    v5 = a0;
    goto L116;   // 116
L11:
    v0 = 0;
    v1 = 0;
    goto L33;   // 33
L16:
    System.Char call_18 = a0.get_Chars(v1); // metadata method 186284
    v6 = ((call_18 > 127) == 0);
    var __condition25 = v6;
    if (__condition25) goto L29;
L26:
    v0 = 1;
    goto L40;   // 40
L29:
    v1 = (v1 + 1);
L33:
    System.Int32 call_35 = a0.Length; // metadata method 186257
    v6 = (v1 < call_35);
    var __condition39 = v6;
    if (__condition39) goto L16;
L40:
    v6 = v0;
    var __condition43 = v6;
    if (__condition43) goto L47;
L44:
    v5 = a0;
    goto L116;   // 116
L47:
    System.Text.Encoding call_47 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_49 = call_47.GetBytes(a0); // metadata method 191472
    v2 = call_49;
    v3 = new System.Text.StringBuilder((((I4)v2.Length) * 2));
    v1 = 0;
    goto L104;   // 104
L61:
    v4 = v2[v1];
    v6 = ((v4 < 128) == 0);
    var __condition72 = v6;
    if (__condition72) goto L78;
L73:
    System.Text.StringBuilder call_75 = v3.Append(v4); // metadata method 191225
    /*pop*/ call_75;
    goto L100;   // 100
L78:
    System.Text.StringBuilder call_80 = v3.Append(37); // metadata method 191225
    /*pop*/ call_80;
    System.Char call_89 = "0123456789ABCDEF".get_Chars(((v4 >> 4) & 15)); // metadata method 186284
    System.Text.StringBuilder call_90 = v3.Append(call_89); // metadata method 191225
    /*pop*/ call_90;
    System.Char call_97 = "0123456789ABCDEF".get_Chars((v4 & 15)); // metadata method 186284
    System.Text.StringBuilder call_98 = v3.Append(call_97); // metadata method 191225
    /*pop*/ call_98;
L100:
    v1 = (v1 + 1);
L104:
    v6 = (v1 < ((I4)v2.Length));
    var __condition111 = v6;
    if (__condition111) goto L61;
L112:
    System.String call_113 = v3.ToString(); // metadata method 189562
    v5 = call_113;
    goto L116;   // 116
L116:
return v5;
