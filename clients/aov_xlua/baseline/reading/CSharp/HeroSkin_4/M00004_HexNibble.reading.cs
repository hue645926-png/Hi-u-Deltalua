// HeroSkin_4 / HexNibble: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00004_HexNibble.ifx.
// CFG: M00004_HexNibble.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 4 · 44 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    var __condition3 = a0 < 48;
    if (__condition3) goto L8;
L4:
    var __edge0_0 = (a0 > 57);
    __stack0 = __edge0_0;
    goto L9;   // 9
L8:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L9:
    v1 = __stack0;
    var __condition11 = v1;
    if (__condition11) goto L17;
L12:
    v0 = (a0 - 48);
    goto L42;   // 42
L17:
    var __condition19 = a0 < 97;
    if (__condition19) goto L24;
L20:
    var __edge2_0 = (a0 > 102);
    __stack0 = __edge2_0;
    goto L25;   // 25
L24:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L25:
    v1 = __stack0;
    var __condition27 = v1;
    if (__condition27) goto L35;
L28:
    v0 = ((a0 - 97) + 10);
    goto L42;   // 42
L35:
    v0 = ((a0 - 65) + 10);
    goto L42;   // 42
L42:
return v0;
