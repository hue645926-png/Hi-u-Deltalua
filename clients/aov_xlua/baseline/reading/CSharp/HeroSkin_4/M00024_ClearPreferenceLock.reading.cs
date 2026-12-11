// HeroSkin_4 / ClearPreferenceLock: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00024_ClearPreferenceLock.ifx.
// CFG: M00024_ClearPreferenceLock.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 24 · 12 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    var call_2 = "사용자구성엔진.수동명령우선권." /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_4 = System.String.Concat(call_2, a0); // metadata method 186089
    UnityEngine.PlayerPrefs.DeleteKey(call_4); // metadata: void
    var call_7 = "사용자구성엔진.수동명령보관값." /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_9 = System.String.Concat(call_7, a0); // metadata method 186089
    UnityEngine.PlayerPrefs.DeleteKey(call_9); // metadata: void
return;
