// HeroSkin_4 / VerifyAndDecryptResponse: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00019_VerifyAndDecryptResponse.ifx.
// CFG: M00019_VerifyAndDecryptResponse.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 19 · 280 instructions · handlers=[[2, -1, 154, 160, 160, 169], [2, -1, 252, 260, 260, 269], [2, -1, 231, 269, 269, 278]]
// ──────────────────────────────────────────────────────────
    *(a8) = 0;
    var __condition5 = a0;
    if (!__condition5) goto L14;
L6:
    var __edge0_0 = ((((I4)a0.Length) < 57) == 0);
    __stack0 = __edge0_0;
    goto L15;   // 15
L14:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L15:
    v13 = __stack0;
    var __condition17 = v13;
    if (__condition17) goto L21;
L18:
    v12 = null;
    goto L278;   // 278
L21:
    var __condition25 = a0[0] !=u a1;
    if (__condition25) goto L42;
L26:
    var __condition30 = a0[1] !=u a2;
    if (__condition30) goto L42;
L31:
    var __condition35 = a0[2] !=u a3;
    if (__condition35) goto L42;
L36:
    var __edge2_0 = (a0[3] == a4);
    __stack0 = __edge2_0;
    goto L43;   // 43
L42:
    var __edge3_0 = 0;
    __stack0 = __edge3_0;
L43:
    v13 = __stack0;
    var __condition45 = v13;
    if (__condition45) goto L49;
L46:
    v12 = null;
    goto L278;   // 278
L49:
    *(a8) = a0[4];
    System.Int32 call_56 = System.BitConverter.ToInt32(a0, 21); // metadata method 186586
    v0 = call_56;
    var __condition60 = v0 <= 0;
    if (__condition60) goto L75;
L61:
    var __condition64 = (v0 & 15);
    if (__condition64) goto L75;
L65:
    var __edge4_0 = (((25 + v0) + 32) == ((I4)a0.Length));
    __stack0 = __edge4_0;
    goto L76;   // 76
L75:
    var __edge5_0 = 0;
    __stack0 = __edge5_0;
L76:
    v13 = __stack0;
    var __condition78 = v13;
    if (__condition78) goto L82;
L79:
    v12 = null;
    goto L278;   // 278
L82:
    v14 = new System.String[5];
    v14[0] = a5;
    var call_92 = "|KR_E|" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v14[1] = call_92;
    v14[2] = a6;
    v14[3] = "|";
    v14[4] = a7;
    System.String call_107 = System.String.Concat(v14); // metadata method 186092
    var call_108 = M00020_HashUtf8(call_107); // VM call; one return from target VM Ret operand
    v1 = call_108;
    v14 = new System.String[5];
    v14[0] = a5;
    var call_120 = "|KR_M|" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v14[1] = call_120;
    v14[2] = a6;
    v14[3] = "|";
    v14[4] = a7;
    System.String call_135 = System.String.Concat(v14); // metadata method 186092
    var call_136 = M00020_HashUtf8(call_135); // VM call; one return from target VM Ret operand
    v2 = call_136;
    v3 = (25 + v0);
    v4 = new System.Byte[v3];
    System.Buffer.BlockCopy(a0, 0, v4, 0, v3); // metadata: void
    v6 = new System.Security.Cryptography.HMACSHA256(v2);
    System.Byte[] call_156 = v6.ComputeHash(v4); // metadata method 191735
    v5 = call_156;
    __leavePoint = 169; // VM falls through into finally; see cfg.json
L159:
    goto L160;   // 160
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L160:
    v13 = (v6 == null);
    var __condition165 = v13;
    if (__condition165) goto L168;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L166:
    v6.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L168:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L169:
    var __condition170 = v5;
    if (!__condition170) goto L177;
L171:
    var __edge6_0 = (((I4)v5.Length) == 32);
    __stack0 = __edge6_0;
    goto L178;   // 178
L177:
    var __edge7_0 = 0;
    __stack0 = __edge7_0;
L178:
    v13 = __stack0;
    var __condition180 = v13;
    if (__condition180) goto L184;
L181:
    v12 = null;
    goto L278;   // 278
L184:
    v7 = 0;
    v8 = 0;
    goto L205;   // 205
L189:
    v7 = (v7 | (v5[v8] ^ a0[(v3 + v8)]));
    v8 = (v8 + 1);
L205:
    v13 = (v8 < 32);
    var __condition210 = v13;
    if (__condition210) goto L189;
L211:
    v13 = (v7 == 0);
    var __condition216 = v13;
    if (__condition216) goto L220;
L217:
    v12 = null;
    goto L278;   // 278
L220:
    v9 = new System.Byte[16];
    System.Buffer.BlockCopy(a0, 5, v9, 0, 16); // metadata: void
    v10 = new System.Security.Cryptography.RijndaelManaged();
    v10.KeySize = 256; // metadata: void
    v10.BlockSize = 128; // metadata: void
    v10.Mode = 1; // metadata: void
    v10.Padding = 2; // metadata: void
    v10.Key = v1; // metadata: void
    v10.IV = v9; // metadata: void
    System.Security.Cryptography.ICryptoTransform call_250 = v10.CreateDecryptor(); // metadata method 192078
    v11 = call_250;
    System.Byte[] call_256 = v11.TransformFinalBlock(a0, 25, v0); // metadata method 191866
    v12 = call_256;
    __leavePoint = 278; // VM falls through into finally; see cfg.json
L259:
    goto L260;   // 260
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L260:
    v13 = (v11 == null);
    var __condition265 = v13;
    if (__condition265) goto L268;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L266:
    v11.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L268:
__EndFinally(2); // context-dependent rethrow/continuation; see cfg.json
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L269:
    v13 = (v10 == null);
    var __condition274 = v13;
    if (__condition274) goto L277;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L275:
    v10.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L277:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L278:
return v12;
    // handler table: [[2, -1, 154, 160, 160, 169], [2, -1, 252, 260, 260, 269], [2, -1, 231, 269, 269, 278]]
