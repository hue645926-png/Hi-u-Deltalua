// HeroSkin_4 / HexTo64Limbs: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00012_HexTo64Limbs.ifx.
// CFG: M00012_HexTo64Limbs.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 12 · 48 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = new System.Byte[256];
    v1 = 0;
    goto L36;   // 36
L7:
    System.Char call_11 = a0.get_Chars((v1 * 2)); // metadata method 186284
    var call_12 = M00004_HexNibble(call_11); // VM call; one return from target VM Ret operand
    v2 = call_12;
    System.Char call_20 = a0.get_Chars(((v1 * 2) + 1)); // metadata method 186284
    var call_21 = M00004_HexNibble(call_20); // VM call; one return from target VM Ret operand
    v3 = call_21;
    v0[v1] = ((U1)((v2 << 4) | v3));
    v1 = (v1 + 1);
L36:
    v5 = (v1 < 256);
    var __condition41 = v5;
    if (__condition41) goto L7;
L42:
    var call_43 = M00011_BigEndianBytesToLimbs(v0); // VM call; one return from target VM Ret operand
    v4 = call_43;
    goto L46;   // 46
L46:
return v4;
