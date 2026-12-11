// HeroSkin_4 / ParseKeyCommand: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00039_ParseKeyCommand.ifx.
// CFG: M00039_ParseKeyCommand.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 39 · 106 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    *(a1) = 0;
    System.Boolean call_5 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v2 = (call_5 == 0);
    var __condition10 = v2;
    if (__condition10) goto L14;
L11:
    v1 = null;
    goto L104;   // 104
L14:
    System.String call_15 = a0.Trim(); // metadata method 186154
    v0 = call_15;
    System.Int32 call_18 = v0.Length; // metadata method 186257
    v2 = ((call_18 == 0) == 0);
    var __condition25 = v2;
    if (__condition25) goto L29;
L26:
    v1 = null;
    goto L104;   // 104
L29:
    System.Boolean call_32 = v0.StartsWith("/key ", 5); // metadata method 186078
    var __condition33 = call_32;
    if (__condition33) goto L41;
L34:
    System.Boolean call_37 = v0.StartsWith("!key ", 5); // metadata method 186078
    var __edge0_0 = (call_37 == 0);
    __stack0 = __edge0_0;
    goto L42;   // 42
L41:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L42:
    v2 = __stack0;
    var __condition44 = v2;
    if (__condition44) goto L54;
L45:
    *(a1) = 1;
    System.String call_50 = v0.Substring(5); // metadata method 186145
    System.String call_51 = call_50.Trim(); // metadata method 186154
    v1 = call_51;
    goto L104;   // 104
L54:
    System.Boolean call_57 = System.String.Equals(v0, "/key", 5); // metadata method 186071
    var __condition58 = call_57;
    if (__condition58) goto L81;
L59:
    System.Boolean call_62 = System.String.Equals(v0, "!key", 5); // metadata method 186071
    var __condition63 = call_62;
    if (__condition63) goto L81;
L64:
    System.Boolean call_67 = System.String.Equals(v0, "/status", 5); // metadata method 186071
    var __condition68 = call_67;
    if (__condition68) goto L81;
L69:
    System.Boolean call_72 = System.String.Equals(v0, "!status", 5); // metadata method 186071
    var __condition73 = call_72;
    if (__condition73) goto L81;
L74:
    System.Boolean call_77 = System.String.Equals(v0, "/checkkey", 5); // metadata method 186071
    var __edge2_0 = (call_77 == 0);
    __stack0 = __edge2_0;
    goto L82;   // 82
L81:
    var __edge3_0 = 0;
    __stack0 = __edge3_0;
L82:
    v2 = __stack0;
    var __condition84 = v2;
    if (__condition84) goto L91;
L85:
    *(a1) = 1;
    v1 = "";
    goto L104;   // 104
L91:
    var call_92 = M00032_IsLicenseKeyShape(v0); // VM call; one return from target VM Ret operand
    v2 = (call_92 == 0);
    var __condition97 = v2;
    if (__condition97) goto L101;
L98:
    v1 = v0;
    goto L104;   // 104
L101:
    v1 = null;
    goto L104;   // 104
L104:
return v1;
