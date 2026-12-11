// HeroSkin_4 / BuildRequestForm: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00008_BuildRequestForm.ifx.
// CFG: M00008_BuildRequestForm.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 8 · 251 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v10 = default(System.TimeSpan);
    v0 = new System.Byte[32];
    a4.GetBytes(v0); // metadata: void
    var call_11 = M00009_BytesToLowerHex(v0); // VM call; one return from target VM Ret operand
    *(a5) = call_11;
    var call_15 = M00010_WrapExchangeKeyRSA(v0, a4); // VM call; one return from target VM Ret operand
    v1 = call_15;
    System.Array.Clear(v0, 0, ((I4)v0.Length)); // metadata: void
    System.DateTime call_23 = System.DateTime.UtcNow; // metadata method 187129
    System.TimeSpan call_32 = System.DateTime.op_Subtraction(call_23, new System.DateTime(1970, 1, 1, 0, 0, 0, 1)); // metadata method 187105
    v10 = call_32;
    System.Double call_35 = v10.TotalSeconds; // metadata method 188137
    v2 = ((I8)call_35);
    System.String call_39 = v2.ToString(); // metadata method 187575
    v3 = call_39;
    System.String call_41 = UnityEngine.SystemInfo.graphicsDeviceName; // metadata method 234951
    v4 = call_41;
    v11 = ((v4 == null) == 0);
    var __condition50 = v11;
    if (__condition50) goto L53;
L51:
    v4 = "";
L53:
    System.String call_53 = UnityEngine.SystemInfo.operatingSystem; // metadata method 234940
    v5 = call_53;
    v11 = ((v5 == null) == 0);
    var __condition62 = v11;
    if (__condition62) goto L65;
L63:
    v5 = "";
L65:
    System.Int32 call_65 = UnityEngine.Screen.width; // metadata method 232769
    v12 = call_65;
    System.String call_68 = v12.ToString(); // metadata method 187540
    System.Int32 call_70 = UnityEngine.Screen.height; // metadata method 232770
    v12 = call_70;
    System.String call_73 = v12.ToString(); // metadata method 187540
    System.String call_74 = System.String.Concat(call_68, "x", call_73); // metadata method 186090
    v6 = call_74;
    v13 = new System.String[7];
    v13[0] = a0;
    v13[1] = "|";
    v13[2] = a1;
    v13[3] = "|ios|1.64.1|";
    v13[4] = a3;
    v13[5] = "|";
    v13[6] = v3;
    System.String call_108 = System.String.Concat(v13); // metadata method 186092
    v7 = call_108;
    var call_113 = M00015_ComputeHMAC(*(a5), v7); // VM call; one return from target VM Ret operand
    v8 = call_113;
    v13 = new System.String[26];
    var call_121 = "protocol_version=3&runtime_script_flag=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[0] = call_121;
    v13[1] = "1";
    var call_130 = "&authorization_credential=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[2] = call_130;
    System.String call_135 = System.Uri.EscapeDataString(a0); // metadata method 227635
    v13[3] = call_135;
    var call_140 = "&hardware_identifier=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[4] = call_140;
    System.String call_145 = System.Uri.EscapeDataString(a1); // metadata method 227635
    v13[5] = call_145;
    var call_150 = "&device_architecture=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[6] = call_150;
    System.String call_155 = System.Uri.EscapeDataString(a2); // metadata method 227635
    v13[7] = call_155;
    var call_160 = "&graphics_adapter=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[8] = call_160;
    System.String call_165 = System.Uri.EscapeDataString(v4); // metadata method 227635
    v13[9] = call_165;
    var call_170 = "&operating_platform=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[10] = call_170;
    System.String call_175 = System.Uri.EscapeDataString(v5); // metadata method 227635
    v13[11] = call_175;
    var call_180 = "&viewport_resolution=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[12] = call_180;
    System.String call_185 = System.Uri.EscapeDataString(v6); // metadata method 227635
    v13[13] = call_185;
    var call_190 = "&target_environment=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[14] = call_190;
    System.String call_195 = System.Uri.EscapeDataString("ios"); // metadata method 227635
    v13[15] = call_195;
    var call_200 = "&client_revision=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[16] = call_200;
    System.String call_205 = System.Uri.EscapeDataString("1.64.1"); // metadata method 227635
    v13[17] = call_205;
    var call_210 = "&cryptographic_nonce=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[18] = call_210;
    System.String call_215 = System.Uri.EscapeDataString(a3); // metadata method 227635
    v13[19] = call_215;
    var call_220 = "&epoch_timestamp=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[20] = call_220;
    System.String call_225 = System.Uri.EscapeDataString(v3); // metadata method 227635
    v13[21] = call_225;
    var call_230 = "&ephemeral_exchange_key=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[22] = call_230;
    v13[23] = v1;
    var call_239 = "&integrity_signature=" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v13[24] = call_239;
    v13[25] = v8;
    System.String call_246 = System.String.Concat(v13); // metadata method 186092
    v9 = call_246;
    goto L249;   // 249
L249:
return v9;
