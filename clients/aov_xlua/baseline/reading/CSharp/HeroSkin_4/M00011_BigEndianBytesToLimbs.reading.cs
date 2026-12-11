// HeroSkin_4 / BigEndianBytesToLimbs: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00011_BigEndianBytesToLimbs.ifx.
// CFG: M00011_BigEndianBytesToLimbs.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 11 · 58 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = new System.UInt32[64];
    v1 = 0;
    goto L47;   // 47
L7:
    v2 = (252 - (v1 * 4));
    v0[v1] = ((((a0[v2] << 24) | (a0[(v2 + 1)] << 16)) | (a0[(v2 + 2)] << 8)) | a0[(v2 + 3)]);
    v1 = (v1 + 1);
L47:
    v4 = (v1 < 64);
    var __condition52 = v4;
    if (__condition52) goto L7;
L53:
    v3 = v0;
    goto L56;   // 56
L56:
return v3;
