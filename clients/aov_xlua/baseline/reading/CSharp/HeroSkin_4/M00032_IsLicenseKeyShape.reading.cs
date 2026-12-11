// HeroSkin_4 / IsLicenseKeyShape: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00032_IsLicenseKeyShape.ifx.
// CFG: M00032_IsLicenseKeyShape.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 32 · 136 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v7 = (call_2 == 0);
    var __condition7 = v7;
    if (__condition7) goto L11;
L8:
    v6 = 0;
    goto L134;   // 134
L11:
    System.Int32 call_12 = a0.Length; // metadata method 186257
    v0 = call_12;
    var __condition16 = v0 < 10;
    if (__condition16) goto L23;
L17:
    var __edge0_0 = ((v0 > 56) == 0);
    __stack0 = __edge0_0;
    goto L24;   // 24
L23:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L24:
    v7 = __stack0;
    var __condition26 = v7;
    if (__condition26) goto L30;
L27:
    v6 = 0;
    goto L134;   // 134
L30:
    v1 = 0;
    v2 = 0;
    goto L85;   // 85
L35:
    System.Char call_37 = a0.get_Chars(v2); // metadata method 186284
    v3 = call_37;
    v7 = ((v3 == 45) == 0);
    var __condition46 = v7;
    if (__condition46) goto L50;
L47:
    v1 = 1;
    goto L81;   // 81
L50:
    var __condition52 = v3 < 48;
    if (__condition52) goto L56;
L53:
    var __condition55 = v3 <= 57;
    if (__condition55) goto L72;
L56:
    var __condition58 = v3 < 65;
    if (__condition58) goto L62;
L59:
    var __condition61 = v3 <= 90;
    if (__condition61) goto L72;
L62:
    var __condition64 = v3 < 97;
    if (__condition64) goto L68;
L65:
    var __condition67 = v3 <= 122;
    if (__condition67) goto L72;
L68:
    var __edge2_0 = (v3 == 95);
    __stack0 = __edge2_0;
    goto L73;   // 73
L72:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L73:
    v4 = __stack0;
    v7 = v4;
    var __condition77 = v7;
    if (__condition77) goto L81;
L78:
    v6 = 0;
    goto L134;   // 134
L81:
    v2 = (v2 + 1);
L85:
    v7 = (v2 < v0);
    var __condition90 = v7;
    if (__condition90) goto L35;
L91:
    v7 = v1;
    var __condition94 = v7;
    if (__condition94) goto L98;
L95:
    v6 = 0;
    goto L134;   // 134
L98:
    System.String call_99 = a0.ToUpperInvariant(); // metadata method 186153
    v5 = call_99;
    System.Boolean call_104 = v5.StartsWith("AOV-", 4); // metadata method 186078
    var __condition105 = call_104;
    if (__condition105) goto L131;
L106:
    System.Boolean call_109 = v5.StartsWith("ACT-", 4); // metadata method 186078
    var __condition110 = call_109;
    if (__condition110) goto L131;
L111:
    System.Boolean call_114 = v5.StartsWith("KEY-", 4); // metadata method 186078
    var __condition115 = call_114;
    if (__condition115) goto L131;
L116:
    System.Boolean call_119 = v5.StartsWith("VIP-", 4); // metadata method 186078
    var __condition120 = call_119;
    if (__condition120) goto L131;
L121:
    System.Boolean call_124 = v5.StartsWith("TEST-", 4); // metadata method 186078
    var __condition125 = call_124;
    if (__condition125) goto L131;
L126:
    System.Boolean call_129 = v5.StartsWith("LMHT-", 4); // metadata method 186078
    var __edge4_0 = call_129;
    __stack0 = __edge4_0;
    goto L132;   // 132
L131:
    var __edge5_0 = 1;
    __stack0 = __edge5_0;
L132:
    v6 = __stack0;
    goto L134;   // 134
L134:
return v6;
