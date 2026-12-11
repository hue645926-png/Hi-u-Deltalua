// HeroSkin_4 / Startup_AutoLogin: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00002_Startup_AutoLogin.ifx.
// CFG: M00002_Startup_AutoLogin.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 2 · 200 instructions · handlers=[[0, 14, 102, 118, 118, 121], [0, 14, 141, 145, 145, 148], [0, 14, 172, 179, 179, 182], [0, 14, 1, 196, 196, 199]]
// ──────────────────────────────────────────────────────────
    var call_2 = "리소스동기화완료표식" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    UnityEngine.GameObject call_3 = UnityEngine.GameObject.Find(call_2); // metadata method 234668
    System.Boolean call_5 = UnityEngine.Object.op_Inequality(call_3, null); // metadata method 234810
    v11 = (call_5 == 0);
    var __condition10 = v11;
    if (__condition10) goto L13;
L11:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L12:
L13:
    System.String call_13 = UnityEngine.SystemInfo.deviceUniqueIdentifier; // metadata method 234945
    v0 = call_13;
    System.Boolean call_16 = System.String.IsNullOrEmpty(v0); // metadata method 186225
    v11 = (call_16 == 0);
    var __condition21 = v11;
    if (__condition21) goto L24;
L22:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L23:
L24:
    System.String call_24 = UnityEngine.SystemInfo.deviceModel; // metadata method 234947
    v1 = call_24;
    v11 = ((v1 == null) == 0);
    var __condition33 = v11;
    if (__condition33) goto L36;
L34:
    v1 = "";
L36:
    v2 = new System.Security.Cryptography.RNGCryptoServiceProvider();
    v3 = "";
    var call_41 = M00005_LoadSavedCredential(v0); // VM call; one return from target VM Ret operand
    v4 = call_41;
    System.Boolean call_44 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    v11 = call_44;
    var __condition47 = v11;
    if (__condition47) goto L81;
L48:
    var call_53 = M00007_LicenseExchange(v4, v0, v1, v2, &v3); // VM call; one return from target VM Ret operand
    v11 = (call_53 == 0);
    var __condition58 = v11;
    if (__condition58) goto L61;
L59:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L60:
L61:
    System.Boolean call_62 = System.String.IsNullOrEmpty(v3); // metadata method 186225
    var __condition63 = call_62;
    if (__condition63) goto L73;
L64:
    System.Int32 call_67 = v3.IndexOf("NETWORK", 5); // metadata method 186187
    var __edge0_0 = ((call_67 < 0) == 0);
    __stack0 = __edge0_0;
    goto L74;   // 74
L73:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L74:
    v11 = __stack0;
    var __condition76 = v11;
    if (__condition76) goto L79;
L77:
    M00028_ClearSavedCredential(); // void from target VM Ret operand
    goto L81;   // 81
L79:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L80:
L81:
    v5 = null;
    var call_84 = M00029_FindKeyFile(&v5); // VM call; one return from target VM Ret operand
    v6 = call_84;
    System.Boolean call_87 = System.String.IsNullOrEmpty(v6); // metadata method 186225
    v11 = call_87;
    var __condition90 = v11;
    if (__condition90) goto L123;
L91:
    var call_96 = M00007_LicenseExchange(v6, v0, v1, v2, &v3); // VM call; one return from target VM Ret operand
    v11 = (call_96 == 0);
    var __condition101 = v11;
    if (__condition101) goto L123;
L102:
    System.Boolean call_103 = System.String.IsNullOrEmpty(v5); // metadata method 186225
    var __condition104 = call_103;
    if (__condition104) goto L110;
L105:
    System.Boolean call_106 = System.IO.File.Exists(v5); // metadata method 195641
    var __edge2_0 = (call_106 == 0);
    __stack0 = __edge2_0;
    goto L111;   // 111
L110:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L111:
    v11 = __stack0;
    var __condition113 = v11;
    if (__condition113) goto L116;
L114:
    System.IO.File.Delete(v5); // metadata: void
L116:
    goto L121;   // 121
    // No incoming state in the current CFG model.
L117:
L118:
    /*pop*/ caughtException_118;
    goto L121;   // 121
    // No incoming state in the current CFG model.
L120:
L121:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L122:
L123:
    var call_123 = M00031_ReadKeyFromClipboard(); // VM call; one return from target VM Ret operand
    v7 = call_123;
    System.Boolean call_126 = System.String.IsNullOrEmpty(v7); // metadata method 186225
    v11 = call_126;
    var __condition129 = v11;
    if (__condition129) goto L160;
L130:
    var call_135 = M00007_LicenseExchange(v7, v0, v1, v2, &v3); // VM call; one return from target VM Ret operand
    v11 = (call_135 == 0);
    var __condition140 = v11;
    if (__condition140) goto L153;
L141:
    Assets.Scripts.UI.ClipboardManager.CopyToClipboard(""); // metadata: void
    goto L148;   // 148
    // No incoming state in the current CFG model.
L144:
L145:
    /*pop*/ caughtException_145;
    goto L148;   // 148
    // No incoming state in the current CFG model.
L147:
L148:
    M00033_ShowMessage("KÍCH HOẠT THÀNH CÔNG", "Đã tự động kích hoạt bản quyền cho thiết bị này.\nLần mở game tiếp theo hệ thống sẽ tự động đăng nhập."); // void from target VM Ret operand
    goto L199;   // 199
    // No incoming state in the current CFG model.
L152:
L153:
    var call_154 = M00035_ExplainAuthError(v3); // VM call; one return from target VM Ret operand
    M00036_BuildLoginGui(call_154, v7, 1200); // void from target VM Ret operand
    goto L199;   // 199
    // No incoming state in the current CFG model.
L159:
L160:
    var call_161 = "인증안내표시완료표식" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v8 = call_161;
    UnityEngine.GameObject call_164 = UnityEngine.GameObject.Find(v8); // metadata method 234668
    System.Boolean call_166 = UnityEngine.Object.op_Equality(call_164, null); // metadata method 234809
    v11 = (call_166 == 0);
    var __condition171 = v11;
    if (__condition171) goto L194;
L172:
    v9 = new UnityEngine.GameObject(v8);
    UnityEngine.Object.DontDestroyOnLoad(v9); // metadata: void
    goto L182;   // 182
    // No incoming state in the current CFG model.
L178:
L179:
    /*pop*/ caughtException_179;
    goto L182;   // 182
    // No incoming state in the current CFG model.
L181:
L182:
    System.Boolean call_183 = System.String.IsNullOrEmpty(v3); // metadata method 186225
    var __condition184 = call_183;
    if (!__condition184) goto L187;
L185:
    var __edge4_0 = "";
    __stack0 = __edge4_0;
    goto L189;   // 189
L187:
    var call_188 = M00035_ExplainAuthError(v3); // VM call; one return from target VM Ret operand
    var __edge5_0 = call_188;
    __stack0 = __edge5_0;
L189:
    v10 = __stack0;
    M00036_BuildLoginGui(v10, "", 1200); // void from target VM Ret operand
L194:
    goto L199;   // 199
    // No incoming state in the current CFG model.
L195:
L196:
    /*pop*/ caughtException_196;
    goto L199;   // 199
    // No incoming state in the current CFG model.
L198:
L199:
return;
    // handler table: [[0, 14, 102, 118, 118, 121], [0, 14, 141, 145, 145, 148], [0, 14, 172, 179, 179, 182], [0, 14, 1, 196, 196, 199]]
