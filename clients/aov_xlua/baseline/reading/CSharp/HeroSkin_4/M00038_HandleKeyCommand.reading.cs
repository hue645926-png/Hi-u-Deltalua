// HeroSkin_4 / HandleKeyCommand: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00038_HandleKeyCommand.ifx.
// CFG: M00038_HandleKeyCommand.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 38 · 167 instructions · handlers=[[0, 14, 75, 91, 91, 94], [0, 14, 1, 160, 160, 165]]
// ──────────────────────────────────────────────────────────
    var call_3 = M00039_ParseKeyCommand(a0, &v0); // VM call; one return from target VM Ret operand
    v1 = call_3;
    var __condition6 = v0;
    if (__condition6) goto L12;
L7:
    System.Boolean call_8 = System.String.IsNullOrEmpty(v1); // metadata method 186225
    var __edge0_0 = (call_8 == 0);
    __stack0 = __edge0_0;
    goto L13;   // 13
L12:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L13:
    v9 = __stack0;
    var __condition15 = v9;
    if (__condition15) goto L20;
L16:
    v8 = 0;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L19:
L20:
    var __condition21 = v0;
    if (__condition21) goto L30;
L22:
    var call_23 = "리소스동기화완료표식" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    UnityEngine.GameObject call_24 = UnityEngine.GameObject.Find(call_23); // metadata method 234668
    System.Boolean call_26 = UnityEngine.Object.op_Inequality(call_24, null); // metadata method 234810
    var __edge2_0 = (call_26 == 0);
    __stack0 = __edge2_0;
    goto L31;   // 31
L30:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L31:
    v9 = __stack0;
    var __condition33 = v9;
    if (__condition33) goto L38;
L34:
    v8 = 0;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L37:
L38:
    System.Boolean call_39 = System.String.IsNullOrEmpty(v1); // metadata method 186225
    v9 = (call_39 == 0);
    var __condition44 = v9;
    if (__condition44) goto L53;
L45:
    M00036_BuildLoginGui("", "", 0); // void from target VM Ret operand
    v8 = 1;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L52:
L53:
    System.Boolean call_56 = System.String.Equals(v1, "off", 5); // metadata method 186071
    var __condition57 = call_56;
    if (__condition57) goto L70;
L58:
    System.Boolean call_61 = System.String.Equals(v1, "clear", 5); // metadata method 186071
    var __condition62 = call_61;
    if (__condition62) goto L70;
L63:
    System.Boolean call_66 = System.String.Equals(v1, "reset", 5); // metadata method 186071
    var __edge4_0 = (call_66 == 0);
    __stack0 = __edge4_0;
    goto L71;   // 71
L70:
    var __edge5_0 = 0;
    __stack0 = __edge5_0;
L71:
    v9 = __stack0;
    var __condition73 = v9;
    if (__condition73) goto L102;
L74:
    M00028_ClearSavedCredential(); // void from target VM Ret operand
    var call_76 = "리소스동기화완료표식" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    UnityEngine.GameObject call_77 = UnityEngine.GameObject.Find(call_76); // metadata method 234668
    v2 = call_77;
    System.Boolean call_81 = UnityEngine.Object.op_Inequality(v2, null); // metadata method 234810
    v9 = (call_81 == 0);
    var __condition86 = v9;
    if (__condition86) goto L89;
L87:
    UnityEngine.Object.Destroy(v2); // metadata: void
L89:
    goto L94;   // 94
    // No incoming state in the current CFG model.
L90:
L91:
    /*pop*/ caughtException_91;
    goto L94;   // 94
    // No incoming state in the current CFG model.
L93:
L94:
    M00036_BuildLoginGui("Đã xóa bản quyền cũ khỏi thiết bị. Vui lòng dán mã mới để kích hoạt.", "", 0); // void from target VM Ret operand
    v8 = 1;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L101:
L102:
    System.String call_102 = UnityEngine.SystemInfo.deviceUniqueIdentifier; // metadata method 234945
    v3 = call_102;
    System.Boolean call_105 = System.String.IsNullOrEmpty(v3); // metadata method 186225
    v9 = (call_105 == 0);
    var __condition110 = v9;
    if (__condition110) goto L119;
L111:
    M00040_ShowAuthResult(0, "LỖI THIẾT BỊ", "Không thể đọc mã định danh thiết bị."); // void from target VM Ret operand
    v8 = 1;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L118:
L119:
    System.String call_119 = UnityEngine.SystemInfo.deviceModel; // metadata method 234947
    v4 = call_119;
    v9 = ((v4 == null) == 0);
    var __condition128 = v9;
    if (__condition128) goto L131;
L129:
    v4 = "";
L131:
    v5 = new System.Security.Cryptography.RNGCryptoServiceProvider();
    var call_138 = M00007_LicenseExchange(v1, v3, v4, v5, &v6); // VM call; one return from target VM Ret operand
    v7 = call_138;
    v9 = (v7 == 0);
    var __condition145 = v9;
    if (__condition145) goto L151;
L146:
    M00040_ShowAuthResult(1, "KÍCH HOẠT THÀNH CÔNG", "Bản quyền đã được gắn vĩnh viễn cho thiết bị này.\nLần mở game tiếp theo hệ thống sẽ tự động đăng nhập."); // void from target VM Ret operand
    goto L156;   // 156
L151:
    var call_154 = M00035_ExplainAuthError(v6); // VM call; one return from target VM Ret operand
    M00040_ShowAuthResult(0, "XÁC THỰC THẤT BẠI", call_154); // void from target VM Ret operand
L156:
    v8 = 1;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L159:
L160:
    /*pop*/ caughtException_160;
    v8 = 1;
    goto L165;   // 165
    // No incoming state in the current CFG model.
L164:
L165:
return v8;
    // handler table: [[0, 14, 75, 91, 91, 94], [0, 14, 1, 160, 160, 165]]
