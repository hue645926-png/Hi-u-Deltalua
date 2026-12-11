// HeroSkin_4 / IsPreferenceLocked: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00027_IsPreferenceLocked.ifx.
// CFG: M00027_IsPreferenceLocked.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 27 · 24 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    var call_2 = "사용자구성엔진.수동명령우선권." /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_4 = System.String.Concat(call_2, a0); // metadata method 186089
    System.Int32 call_6 = UnityEngine.PlayerPrefs.GetInt(call_4, 0); // metadata method 234389
    var __condition7 = call_6;
    if (!__condition7) goto L19;
L8:
    System.Boolean call_9 = UnityEngine.PlayerPrefs.HasKey(a0); // metadata method 234397
    var __condition10 = call_9;
    if (__condition10) goto L17;
L11:
    var call_12 = "사용자구성엔진.수동명령보관값." /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_14 = System.String.Concat(call_12, a0); // metadata method 186089
    System.Boolean call_15 = UnityEngine.PlayerPrefs.HasKey(call_14); // metadata method 234397
    var __edge0_0 = call_15;
    __stack0 = __edge0_0;
    goto L18;   // 18
L17:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L18:
    goto L20;   // 20
L19:
    var __edge2_0 = 0;
    __stack0 = __edge2_0;
L20:
    v0 = __stack0;
    goto L22;   // 22
L22:
return v0;
