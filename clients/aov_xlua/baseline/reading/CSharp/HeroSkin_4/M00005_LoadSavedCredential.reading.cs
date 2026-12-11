// HeroSkin_4 / LoadSavedCredential: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00005_LoadSavedCredential.ifx.
// CFG: M00005_LoadSavedCredential.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 5 · 150 instructions · handlers=[[0, 14, 1, 143, 143, 148]]
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v9 = (call_2 == 0);
    var __condition7 = v9;
    if (__condition7) goto L12;
L8:
    v8 = null;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L11:
L12:
    var call_13 = "인증자격저장소.기기전용마스터토큰" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v0 = call_13;
    System.Boolean call_16 = UnityEngine.PlayerPrefs.HasKey(v0); // metadata method 234397
    v9 = call_16;
    var __condition19 = v9;
    if (__condition19) goto L24;
L20:
    v8 = null;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L23:
L24:
    System.String call_26 = UnityEngine.PlayerPrefs.GetString(v0, ""); // metadata method 234395
    v1 = call_26;
    System.Boolean call_29 = System.String.IsNullOrEmpty(v1); // metadata method 186225
    var __condition30 = call_29;
    if (__condition30) goto L38;
L31:
    System.Int32 call_32 = v1.Length; // metadata method 186257
    var __edge0_0 = ((call_32 & 1) == 0);
    __stack0 = __edge0_0;
    goto L39;   // 39
L38:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L39:
    v9 = __stack0;
    var __condition41 = v9;
    if (__condition41) goto L46;
L42:
    v8 = null;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L45:
L46:
    var call_47 = M00006_HashUtf8EmptySafe(a0); // VM call; one return from target VM Ret operand
    v2 = call_47;
    System.Int32 call_50 = v1.Length; // metadata method 186257
    v3 = (call_50 / 2);
    v4 = new System.Byte[v3];
    v5 = 0;
    goto L96;   // 96
L60:
    System.Char call_64 = v1.get_Chars((v5 * 2)); // metadata method 186284
    var call_65 = M00004_HexNibble(call_64); // VM call; one return from target VM Ret operand
    System.Char call_74 = v1.get_Chars(((v5 * 2) + 1)); // metadata method 186284
    var call_75 = M00004_HexNibble(call_74); // VM call; one return from target VM Ret operand
    v6 = ((U1)((call_65 << 4) | call_75));
    v4[v5] = ((U1)(v6 ^ v2[(v5 % ((I4)v2.Length))]));
    v5 = (v5 + 1);
L96:
    v9 = (v5 < v3);
    var __condition101 = v9;
    if (__condition101) goto L60;
L102:
    System.Text.Encoding call_102 = System.Text.Encoding.UTF8; // metadata method 191499
    System.String call_104 = call_102.GetString(v4); // metadata method 191494
    System.String call_105 = call_104.Trim(); // metadata method 186154
    v7 = call_105;
    System.Array.Clear(v2, 0, ((I4)v2.Length)); // metadata: void
    System.Array.Clear(v4, 0, ((I4)v4.Length)); // metadata: void
    System.Int32 call_120 = v7.Length; // metadata method 186257
    var __condition122 = call_120 <= 10;
    if (__condition122) goto L131;
L123:
    var call_125 = "MTOK_" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.Boolean call_127 = v7.StartsWith(call_125, 4); // metadata method 186078
    var __edge2_0 = (call_127 == 0);
    __stack0 = __edge2_0;
    goto L132;   // 132
L131:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L132:
    v9 = __stack0;
    var __condition134 = v9;
    if (__condition134) goto L139;
L135:
    v8 = v7;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L138:
L139:
    v8 = null;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L142:
L143:
    /*pop*/ caughtException_143;
    v8 = null;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L147:
L148:
return v8;
    // handler table: [[0, 14, 1, 143, 143, 148]]
