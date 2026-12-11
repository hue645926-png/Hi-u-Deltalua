// HeroSkin_4 / ClearSavedCredential: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00028_ClearSavedCredential.ifx.
// CFG: M00028_ClearSavedCredential.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 28 · 19 instructions · handlers=[[0, 14, 1, 15, 15, 18]]
// ──────────────────────────────────────────────────────────
    var call_2 = "인증자격저장소.기기전용마스터토큰" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    UnityEngine.PlayerPrefs.DeleteKey(call_2); // metadata: void
    UnityEngine.PlayerPrefs.DeleteKey("라이선스상태저장소.표시코드"); // metadata: void
    UnityEngine.PlayerPrefs.DeleteKey("라이선스상태저장소.만료시각"); // metadata: void
    UnityEngine.PlayerPrefs.DeleteKey("라이선스상태저장소.패키지명"); // metadata: void
    UnityEngine.PlayerPrefs.DeleteKey("라이선스상태저장소.활성기능수"); // metadata: void
    UnityEngine.PlayerPrefs.Save(); // metadata: void
    goto L18;   // 18
    // No incoming state in the current CFG model.
L14:
L15:
    /*pop*/ caughtException_15;
    goto L18;   // 18
    // No incoming state in the current CFG model.
L17:
L18:
return;
    // handler table: [[0, 14, 1, 15, 15, 18]]
