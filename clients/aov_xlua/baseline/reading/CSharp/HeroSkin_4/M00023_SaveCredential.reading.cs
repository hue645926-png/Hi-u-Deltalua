// HeroSkin_4 / SaveCredential: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00023_SaveCredential.ifx.
// CFG: M00023_SaveCredential.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 23 · 88 instructions · handlers=[[0, 14, 1, 84, 84, 87]]
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    var __condition3 = call_2;
    if (__condition3) goto L9;
L4:
    System.Boolean call_5 = System.String.IsNullOrEmpty(a1); // metadata method 186225
    var __edge0_0 = (call_5 == 0);
    __stack0 = __edge0_0;
    goto L10;   // 10
L9:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L10:
    v4 = __stack0;
    var __condition12 = v4;
    if (__condition12) goto L15;
L13:
    goto L87;   // 87
    // No incoming state in the current CFG model.
L14:
L15:
    var call_16 = M00006_HashUtf8EmptySafe(a1); // VM call; one return from target VM Ret operand
    v0 = call_16;
    System.Text.Encoding call_18 = System.Text.Encoding.UTF8; // metadata method 191499
    System.String call_20 = a0.Trim(); // metadata method 186154
    System.Byte[] call_21 = call_18.GetBytes(call_20); // metadata method 191472
    v1 = call_21;
    v2 = new System.Byte[((I4)v1.Length)];
    v3 = 0;
    goto L50;   // 50
L31:
    v2[v3] = ((U1)(v1[v3] ^ v0[(v3 % ((I4)v0.Length))]));
    v3 = (v3 + 1);
L50:
    v4 = (v3 < ((I4)v1.Length));
    var __condition57 = v4;
    if (__condition57) goto L31;
L58:
    var call_59 = "인증자격저장소.기기전용마스터토큰" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    var call_61 = M00009_BytesToLowerHex(v2); // VM call; one return from target VM Ret operand
    UnityEngine.PlayerPrefs.SetString(call_59, call_61); // metadata: void
    UnityEngine.PlayerPrefs.Save(); // metadata: void
    System.Array.Clear(v0, 0, ((I4)v0.Length)); // metadata: void
    System.Array.Clear(v1, 0, ((I4)v1.Length)); // metadata: void
    System.Array.Clear(v2, 0, ((I4)v2.Length)); // metadata: void
    goto L87;   // 87
    // No incoming state in the current CFG model.
L83:
L84:
    /*pop*/ caughtException_84;
    goto L87;   // 87
    // No incoming state in the current CFG model.
L86:
L87:
return;
    // handler table: [[0, 14, 1, 84, 84, 87]]
