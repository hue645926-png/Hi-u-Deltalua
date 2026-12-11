// HeroSkin_4 / StoreLicenseMetadata: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00021_StoreLicenseMetadata.ifx.
// CFG: M00021_StoreLicenseMetadata.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 21 · 137 instructions · handlers=[[0, 14, 9, 133, 133, 136]]
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v7 = (call_2 == 0);
    var __condition7 = v7;
    if (__condition7) goto L9;
L8:
    goto L136;   // 136
L9:
    var call_11 = "세션자격토큰" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_13 = System.String.Concat("\"", call_11, "\":"); // metadata method 186090
    v0 = call_13;
    System.Int32 call_18 = a0.IndexOf(v0, 4); // metadata method 186187
    v1 = call_18;
    v7 = (v1 < 0);
    var __condition25 = v7;
    if (__condition25) goto L64;
L26:
    System.Int32 call_30 = v0.Length; // metadata method 186257
    System.Int32 call_32 = a0.IndexOf(34, (v1 + call_30)); // metadata method 186171
    v2 = call_32;
    v7 = (v2 < 0);
    var __condition39 = v7;
    if (__condition39) goto L64;
L40:
    v3 = v2;
    var call_44 = M00022_ReadJsonQuotedString(a0, &v3); // VM call; one return from target VM Ret operand
    v4 = call_44;
    System.Boolean call_47 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    var __condition48 = call_47;
    if (__condition48) goto L57;
L49:
    var call_51 = "MTOK_" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.Boolean call_53 = v4.StartsWith(call_51, 4); // metadata method 186078
    var __edge0_0 = (call_53 == 0);
    __stack0 = __edge0_0;
    goto L58;   // 58
L57:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L58:
    v7 = __stack0;
    var __condition60 = v7;
    if (__condition60) goto L64;
L61:
    M00023_SaveCredential(v4, a1); // void from target VM Ret operand
L64:
    System.Int32 call_67 = a0.IndexOf("\"렌더링파이프라인.전장유닛외형.활성화\":0", 4); // metadata method 186187
    v7 = (call_67 < 0);
    var __condition72 = v7;
    if (__condition72) goto L76;
L73:
    var call_74 = "렌더링파이프라인.전장유닛외형.현재적용값" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    UnityEngine.PlayerPrefs.DeleteKey(call_74); // metadata: void
L76:
    System.Int32 call_79 = a0.IndexOf("\"카메라투영행렬.시야거리배율.활성화\":0", 4); // metadata method 186187
    v7 = (call_79 < 0);
    var __condition84 = v7;
    if (__condition84) goto L88;
L85:
    var call_86 = "카메라투영행렬.시야거리배율.계수" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    M00024_ClearPreferenceLock(call_86); // void from target VM Ret operand
L88:
    System.Int32 call_91 = a0.IndexOf("\"구성매개변수매핑\":", 4); // metadata method 186187
    v5 = call_91;
    v7 = ((v5 < 0) == 0);
    var __condition100 = v7;
    if (__condition100) goto L106;
L101:
    System.Int32 call_104 = a0.IndexOf("\"_prefs\":", 4); // metadata method 186187
    v5 = call_104;
L106:
    v7 = (v5 < 0);
    var __condition111 = v7;
    if (__condition111) goto L130;
L112:
    System.Int32 call_117 = a0.IndexOf(123, (v5 + 3)); // metadata method 186171
    v6 = call_117;
    v7 = (v6 < 0);
    var __condition124 = v7;
    if (__condition124) goto L130;
L125:
    M00025_ApplyPreferenceObject(a0, (v6 + 1)); // void from target VM Ret operand
L130:
    UnityEngine.PlayerPrefs.Save(); // metadata: void
    goto L136;   // 136
    // No incoming state in the current CFG model.
L132:
L133:
    /*pop*/ caughtException_133;
    goto L136;   // 136
    // No incoming state in the current CFG model.
L135:
L136:
return;
    // handler table: [[0, 14, 9, 133, 133, 136]]
