// HeroSkin_4 / DecodeHexXorUtf8: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00003_DecodeHexXorUtf8.ifx.
// CFG: M00003_DecodeHexXorUtf8.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 3 · 132 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    var __condition3 = call_2;
    if (__condition3) goto L11;
L4:
    System.Int32 call_5 = a0.Length; // metadata method 186257
    var __edge0_0 = ((call_5 & 1) == 0);
    __stack0 = __edge0_0;
    goto L12;   // 12
L11:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L12:
    v8 = __stack0;
    var __condition14 = v8;
    if (__condition14) goto L18;
L15:
    v7 = "";
    goto L130;   // 130
L18:
    System.Int32 call_19 = "39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5".Length; // metadata method 186257
    v0 = (call_19 / 2);
    v1 = new System.Byte[v0];
    v2 = 0;
    goto L54;   // 54
L29:
    System.Char call_35 = "39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5".get_Chars((v2 * 2)); // metadata method 186284
    var call_36 = M00004_HexNibble(call_35); // VM call; one return from target VM Ret operand
    System.Char call_45 = "39b7b450cb9faa0987e11d05d45f0a3fcc1580ff07e98de41b3fa396a22730d5".get_Chars(((v2 * 2) + 1)); // metadata method 186284
    var call_46 = M00004_HexNibble(call_45); // VM call; one return from target VM Ret operand
    v1[v2] = ((U1)((call_36 << 4) | call_46));
    v2 = (v2 + 1);
L54:
    v8 = (v2 < v0);
    var __condition59 = v8;
    if (__condition59) goto L29;
L60:
    System.Int32 call_61 = a0.Length; // metadata method 186257
    v3 = (call_61 / 2);
    v4 = new System.Byte[v3];
    v2 = 0;
    goto L105;   // 105
L71:
    System.Char call_75 = a0.get_Chars((v2 * 2)); // metadata method 186284
    var call_76 = M00004_HexNibble(call_75); // VM call; one return from target VM Ret operand
    System.Char call_85 = a0.get_Chars(((v2 * 2) + 1)); // metadata method 186284
    var call_86 = M00004_HexNibble(call_85); // VM call; one return from target VM Ret operand
    v5 = ((U1)((call_76 << 4) | call_86));
    v4[v2] = ((U1)(v5 ^ v1[(v2 % v0)]));
    v2 = (v2 + 1);
L105:
    v8 = (v2 < v3);
    var __condition110 = v8;
    if (__condition110) goto L71;
L111:
    System.Text.Encoding call_111 = System.Text.Encoding.UTF8; // metadata method 191499
    System.String call_113 = call_111.GetString(v4); // metadata method 191494
    v6 = call_113;
    System.Array.Clear(v4, 0, ((I4)v4.Length)); // metadata: void
    System.Array.Clear(v1, 0, ((I4)v1.Length)); // metadata: void
    v7 = v6;
    goto L130;   // 130
L130:
return v7;
