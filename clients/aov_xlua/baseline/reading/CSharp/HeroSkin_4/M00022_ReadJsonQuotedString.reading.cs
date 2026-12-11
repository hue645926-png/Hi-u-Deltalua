// HeroSkin_4 / ReadJsonQuotedString: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00022_ReadJsonQuotedString.ifx.
// CFG: M00022_ReadJsonQuotedString.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 22 · 139 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Int32 call_4 = a0.Length; // metadata method 186257
    var __condition5 = *(a1) >= call_4;
    if (__condition5) goto L13;
L6:
    System.Char call_9 = a0.get_Chars(*(a1)); // metadata method 186284
    var __edge0_0 = (call_9 == 34);
    __stack0 = __edge0_0;
    goto L14;   // 14
L13:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L14:
    v4 = __stack0;
    var __condition16 = v4;
    if (__condition16) goto L20;
L17:
    v3 = "";
    goto L137;   // 137
L20:
    var __dup21 = a1;
    *(__dup21) = (*(__dup21) + 1);
    v0 = new System.Text.StringBuilder();
    goto L125;   // 125
L29:
    var __dup31 = a1;
    var __dup33 = *(__dup31);
    v5 = __dup33;
    *(__dup31) = (__dup33 + 1);
    System.Char call_39 = a0.get_Chars(v5); // metadata method 186284
    v1 = call_39;
    v4 = ((v1 == 34) == 0);
    var __condition48 = v4;
    if (__condition48) goto L50;
L49:
    goto L133;   // 133
L50:
    var __condition52 = v1 !=u 92;
    if (__condition52) goto L61;
L53:
    System.Int32 call_56 = a0.Length; // metadata method 186257
    var __edge2_0 = ((*(a1) < call_56) == 0);
    __stack0 = __edge2_0;
    goto L62;   // 62
L61:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L62:
    v4 = __stack0;
    var __condition64 = v4;
    if (__condition64) goto L121;
L65:
    var __dup67 = a1;
    var __dup69 = *(__dup67);
    v5 = __dup69;
    *(__dup67) = (__dup69 + 1);
    System.Char call_75 = a0.get_Chars(v5); // metadata method 186284
    v2 = call_75;
    v4 = ((v2 == 110) == 0);
    var __condition84 = v4;
    if (__condition84) goto L90;
L85:
    System.Text.StringBuilder call_87 = v0.Append(10); // metadata method 191225
    /*pop*/ call_87;
    goto L120;   // 120
L90:
    v4 = ((v2 == 114) == 0);
    var __condition97 = v4;
    if (__condition97) goto L103;
L98:
    System.Text.StringBuilder call_100 = v0.Append(13); // metadata method 191225
    /*pop*/ call_100;
    goto L120;   // 120
L103:
    v4 = ((v2 == 116) == 0);
    var __condition110 = v4;
    if (__condition110) goto L116;
L111:
    System.Text.StringBuilder call_113 = v0.Append(9); // metadata method 191225
    /*pop*/ call_113;
    goto L120;   // 120
L116:
    System.Text.StringBuilder call_118 = v0.Append(v2); // metadata method 191225
    /*pop*/ call_118;
L120:
    goto L125;   // 125
L121:
    System.Text.StringBuilder call_123 = v0.Append(v1); // metadata method 191225
    /*pop*/ call_123;
L125:
    System.Int32 call_128 = a0.Length; // metadata method 186257
    v4 = (*(a1) < call_128);
    var __condition132 = v4;
    if (__condition132) goto L29;
L133:
    System.String call_134 = v0.ToString(); // metadata method 189562
    v3 = call_134;
    goto L137;   // 137
L137:
return v3;
