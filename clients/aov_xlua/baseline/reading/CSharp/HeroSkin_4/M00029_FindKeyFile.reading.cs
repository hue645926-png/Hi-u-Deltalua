// HeroSkin_4 / FindKeyFile: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00029_FindKeyFile.ifx.
// CFG: M00029_FindKeyFile.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 29 · 66 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    *(a0) = null;
    System.String call_4 = UnityEngine.Application.temporaryCachePath; // metadata method 232224
    var call_5 = M00030_FindKeyFilePath(call_4); // VM call; one return from target VM Ret operand
    v0 = call_5;
    v3 = ((v0 == null) == 0);
    var __condition14 = v3;
    if (__condition14) goto L18;
L15:
    System.String call_15 = UnityEngine.Application.persistentDataPath; // metadata method 232223
    var call_16 = M00030_FindKeyFilePath(call_15); // VM call; one return from target VM Ret operand
    v0 = call_16;
L18:
    v3 = ((v0 == null) == 0);
    var __condition25 = v3;
    if (__condition25) goto L29;
L26:
    v2 = null;
    goto L64;   // 64
L29:
    System.String call_30 = System.IO.File.ReadAllText(v0); // metadata method 195650
    v1 = call_30;
    v3 = ((v1 == null) == 0);
    var __condition39 = v3;
    if (__condition39) goto L43;
L40:
    v2 = null;
    goto L64;   // 64
L43:
    System.String call_44 = v1.Trim(); // metadata method 186154
    v1 = call_44;
    System.Int32 call_47 = v1.Length; // metadata method 186257
    v3 = ((call_47 > 0) == 0);
    var __condition54 = v3;
    if (__condition54) goto L61;
L55:
    *(a0) = v0;
    v2 = v1;
    goto L64;   // 64
L61:
    v2 = null;
    goto L64;   // 64
L64:
return v2;
