// HeroSkin_4 / FindKeyFilePath: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00030_FindKeyFilePath.ifx.
// CFG: M00030_FindKeyFilePath.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 30 · 87 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v6 = (call_2 == 0);
    var __condition7 = v6;
    if (__condition7) goto L11;
L8:
    v5 = null;
    goto L85;   // 85
L11:
    var call_12 = "key.txt" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v0 = call_12;
    var call_16 = "Resources/" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    var call_19 = "/Thanos/" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_21 = System.String.Concat(call_16, "1.64.1", call_19, v0); // metadata method 186091
    System.String call_22 = System.IO.Path.Combine(a0, call_21); // metadata method 196030
    v1 = call_22;
    System.Boolean call_25 = System.IO.File.Exists(v1); // metadata method 195641
    v6 = (call_25 == 0);
    var __condition30 = v6;
    if (__condition30) goto L34;
L31:
    v5 = v1;
    goto L85;   // 85
L34:
    var call_36 = "Resources/Thanos/" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_38 = System.String.Concat(call_36, v0); // metadata method 186089
    System.String call_39 = System.IO.Path.Combine(a0, call_38); // metadata method 196030
    v2 = call_39;
    System.Boolean call_42 = System.IO.File.Exists(v2); // metadata method 195641
    v6 = (call_42 == 0);
    var __condition47 = v6;
    if (__condition47) goto L51;
L48:
    v5 = v2;
    goto L85;   // 85
L51:
    var call_53 = "Thanos/" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_55 = System.String.Concat(call_53, v0); // metadata method 186089
    System.String call_56 = System.IO.Path.Combine(a0, call_55); // metadata method 196030
    v3 = call_56;
    System.Boolean call_59 = System.IO.File.Exists(v3); // metadata method 195641
    v6 = (call_59 == 0);
    var __condition64 = v6;
    if (__condition64) goto L68;
L65:
    v5 = v3;
    goto L85;   // 85
L68:
    System.String call_70 = System.IO.Path.Combine(a0, v0); // metadata method 196030
    v4 = call_70;
    System.Boolean call_73 = System.IO.File.Exists(v4); // metadata method 195641
    v6 = (call_73 == 0);
    var __condition78 = v6;
    if (__condition78) goto L82;
L79:
    v5 = v4;
    goto L85;   // 85
L82:
    v5 = null;
    goto L85;   // 85
L85:
return v5;
