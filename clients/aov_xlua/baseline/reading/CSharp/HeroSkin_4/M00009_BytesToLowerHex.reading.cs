// HeroSkin_4 / BytesToLowerHex: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00009_BytesToLowerHex.ifx.
// CFG: M00009_BytesToLowerHex.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 9 · 11 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.String call_2 = System.BitConverter.ToString(a0); // metadata method 186600
    System.String call_5 = call_2.Replace("-", ""); // metadata method 186125
    System.String call_6 = call_5.ToLowerInvariant(); // metadata method 186150
    v0 = call_6;
    goto L9;   // 9
L9:
return v0;
