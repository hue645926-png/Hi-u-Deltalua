// HeroSkin_4 / LimbsToBigEndianBytes: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00014_LimbsToBigEndianBytes.ifx.
// CFG: M00014_LimbsToBigEndianBytes.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 14 · 64 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = new System.Byte[256];
    v1 = 0;
    goto L53;   // 53
L7:
    v2 = (252 - (v1 * 4));
    v3 = a0[v1];
    v0[v2] = ((U1)(v3 >>> 24));
    v0[(v2 + 1)] = ((U1)(v3 >>> 16));
    v0[(v2 + 2)] = ((U1)(v3 >>> 8));
    v0[(v2 + 3)] = ((U1)v3);
    v1 = (v1 + 1);
L53:
    v5 = (v1 < 64);
    var __condition58 = v5;
    if (__condition58) goto L7;
L59:
    v4 = v0;
    goto L62;   // 62
L62:
return v4;
