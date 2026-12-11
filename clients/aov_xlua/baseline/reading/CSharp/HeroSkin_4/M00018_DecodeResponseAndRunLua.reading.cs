// HeroSkin_4 / DecodeResponseAndRunLua: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00018_DecodeResponseAndRunLua.ifx.
// CFG: M00018_DecodeResponseAndRunLua.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 18 · 463 instructions · handlers=[[0, 14, 197, 216, 216, 219], [0, 14, 231, 235, 235, 238], [0, 14, 295, 303, 303, 306], [2, -1, 281, 295, 295, 325], [0, 14, 238, 327, 327, 330], [2, -1, 358, 364, 364, 373], [2, -1, 354, 375, 375, 382], [2, -1, 404, 410, 410, 419], [2, -1, 400, 421, 421, 428], [0, 14, 446, 450, 450, 453], [2, -1, 219, 434, 434, 454], [2, -1, 35, 454, 454, 461]]
// ──────────────────────────────────────────────────────────
    v26 = default(System.TimeSpan);
    var call_12 = M00019_VerifyAndDecryptResponse(a0, 75, 82, 88, 49, a1, a2, a3, &v0); // VM call; one return from target VM Ret operand
    v1 = call_12;
    var __condition15 = v1;
    if (!__condition15) goto L28;
L16:
    var __condition18 = v0 == 1;
    if (__condition18) goto L26;
L19:
    var __condition21 = v0 == 2;
    if (__condition21) goto L26;
L22:
    var __edge0_0 = (v0 == 3);
    __stack0 = __edge0_0;
    goto L27;   // 27
L26:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L27:
    goto L29;   // 29
L28:
    var __edge2_0 = 0;
    __stack0 = __edge2_0;
L29:
    v25 = __stack0;
    var __condition31 = v25;
    if (__condition31) goto L35;
L32:
    v24 = 0;
    goto L461;   // 461
L35:
    var __condition37 = v0 == 3;
    if (__condition37) goto L45;
L38:
    var __condition40 = v0 == 2;
    if (__condition40) goto L43;
L41:
    var __edge3_0 = 12;
    __stack0 = __edge3_0;
    goto L44;   // 44
L43:
    var __edge4_0 = 16;
    __stack0 = __edge4_0;
L44:
    goto L46;   // 46
L45:
    var __edge5_0 = 20;
    __stack0 = __edge5_0;
L46:
    v2 = __stack0;
    v25 = ((((I4)v1.Length) < v2) == 0);
    var __condition56 = v25;
    if (__condition56) goto L61;
L57:
    v24 = 0;
    __leavePoint = 461; // VM falls through into finally; see cfg.json
L60:
    goto L454;   // 454
L61:
    System.UInt32 call_63 = System.BitConverter.ToUInt32(v1, 0); // metadata method 186592
    v3 = call_63;
    v25 = ((v3 >u 0) == 0);
    var __condition72 = v25;
    if (__condition72) goto L104;
L73:
    System.DateTime call_73 = System.DateTime.UtcNow; // metadata method 187129
    System.TimeSpan call_82 = System.DateTime.op_Subtraction(call_73, new System.DateTime(1970, 1, 1, 0, 0, 0, 1)); // metadata method 187105
    v26 = call_82;
    System.Double call_85 = v26.TotalSeconds; // metadata method 188137
    v4 = ((I8)call_85);
    v25 = ((v4 > (((U8)v3) + ((I8)60))) == 0);
    var __condition99 = v25;
    if (__condition99) goto L104;
L100:
    v24 = 0;
    __leavePoint = 461; // VM falls through into finally; see cfg.json
L103:
    goto L454;   // 454
L104:
    var __condition106 = v0 >= 2;
    if (__condition106) goto L109;
L107:
    var __edge6_0 = 0;
    __stack0 = __edge6_0;
    goto L112;   // 112
L109:
    System.UInt32 call_111 = System.BitConverter.ToUInt32(v1, 4); // metadata method 186592
    var __edge7_0 = call_111;
    __stack0 = __edge7_0;
L112:
    v5 = __stack0;
    var __condition115 = v0 == 3;
    if (__condition115) goto L118;
L116:
    var __edge8_0 = 0;
    __stack0 = __edge8_0;
    goto L121;   // 121
L118:
    System.UInt32 call_120 = System.BitConverter.ToUInt32(v1, 8); // metadata method 186592
    var __edge9_0 = call_120;
    __stack0 = __edge9_0;
L121:
    v6 = __stack0;
    var __condition125 = v0 == 3;
    var __edge10_0 = v1;
    __stack0 = __edge10_0;
    if (__condition125) goto L133;
L126:
    var __condition128 = v0 == 2;
    if (__condition128) goto L131;
L129:
    var __edge11_0 = __stack0;
    var __edge11_1 = 4;
    __stack0 = __edge11_0;
    __stack1 = __edge11_1;
    goto L132;   // 132
L131:
    var __edge12_0 = __stack0;
    var __edge12_1 = 8;
    __stack0 = __edge12_0;
    __stack1 = __edge12_1;
L132:
    goto L134;   // 134
L133:
    var __edge13_0 = __stack0;
    var __edge13_1 = 12;
    __stack0 = __edge13_0;
    __stack1 = __edge13_1;
L134:
    System.UInt32 call_134 = System.BitConverter.ToUInt32(__stack0, __stack1); // metadata method 186592
    v7 = call_134;
    var __condition139 = v0 == 3;
    var __edge14_0 = v1;
    __stack0 = __edge14_0;
    if (__condition139) goto L147;
L140:
    var __condition142 = v0 == 2;
    if (__condition142) goto L145;
L143:
    var __edge15_0 = __stack0;
    var __edge15_1 = 8;
    __stack0 = __edge15_0;
    __stack1 = __edge15_1;
    goto L146;   // 146
L145:
    var __edge16_0 = __stack0;
    var __edge16_1 = 12;
    __stack0 = __edge16_0;
    __stack1 = __edge16_1;
L146:
    goto L148;   // 148
L147:
    var __edge17_0 = __stack0;
    var __edge17_1 = 16;
    __stack0 = __edge17_0;
    __stack1 = __edge17_1;
L148:
    System.UInt32 call_148 = System.BitConverter.ToUInt32(__stack0, __stack1); // metadata method 186592
    v8 = call_148;
    v25 = (((((((I8)v2) + ((U8)v5)) + ((U8)v6)) + ((U8)v7)) + ((U8)v8)) == ((I8)((I4)v1.Length)));
    var __condition171 = v25;
    if (__condition171) goto L176;
L172:
    v24 = 0;
    __leavePoint = 461; // VM falls through into finally; see cfg.json
L175:
    goto L454;   // 454
L176:
    v25 = ((v5 >u 0) == 0);
    var __condition183 = v25;
    if (__condition183) goto L193;
L184:
    System.Text.Encoding call_184 = System.Text.Encoding.UTF8; // metadata method 191499
    System.String call_188 = call_184.GetString(v1, v2, v5); // metadata method 191495
    v9 = call_188;
    M00021_StoreLicenseMetadata(v9, a3); // void from target VM Ret operand
L193:
    v10 = null;
    v11 = 0;
    var call_198 = "리소스동기화완료표식" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    v12 = call_198;
    UnityEngine.GameObject call_201 = UnityEngine.GameObject.Find(v12); // metadata method 234668
    System.Boolean call_203 = UnityEngine.Object.op_Equality(call_201, null); // metadata method 234809
    v25 = (call_203 == 0);
    var __condition208 = v25;
    if (__condition208) goto L214;
L209:
    v10 = new UnityEngine.GameObject(v12);
    UnityEngine.Object.DontDestroyOnLoad(v10); // metadata: void
L214:
    goto L219;   // 219
    // No incoming state in the current CFG model.
L215:
L216:
    /*pop*/ caughtException_216;
    goto L219;   // 219
    // No incoming state in the current CFG model.
L218:
L219:
    v13 = (v2 + v5);
    v25 = ((v6 >u 0) == 0);
    var __condition230 = v25;
    if (__condition230) goto L330;
L231:
    Assets.LuaAdapter.LuaRoot.GcloudEnableUnloadLua = 0; // metadata: void
    goto L238;   // 238
    // No incoming state in the current CFG model.
L234:
L235:
    /*pop*/ caughtException_235;
    goto L238;   // 238
    // No incoming state in the current CFG model.
L237:
L238:
    XLua.LuaEnv call_238 = Assets.LuaAdapter.LuaRoot.LuaEnv; // metadata method 36150
    v14 = call_238;
    v25 = (v14 == null);
    var __condition245 = v25;
    if (__condition245) goto L325;
L246:
    v15 = new System.Byte[((U)v6)];
    System.Buffer.BlockCopy(v1, v13, v15, 0, v6); // metadata: void
    var call_258 = "kr_g1|" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_262 = System.String.Concat(call_258, a2, "|", a3); // metadata method 186091
    var call_263 = M00015_ComputeHMAC(a1, call_262); // VM call; one return from target VM Ret operand
    System.String call_266 = call_263.Substring(0, 32); // metadata method 186146
    v16 = call_266;
    System.Text.Encoding call_268 = System.Text.Encoding.UTF8; // metadata method 191499
    var call_270 = "_G['리소스실행메모리관문']={t='" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_273 = System.String.Concat(call_270, v16, "'}"); // metadata method 186090
    System.Byte[] call_274 = call_268.GetBytes(call_273); // metadata method 191472
    v17 = call_274;
    System.Text.Encoding call_276 = System.Text.Encoding.UTF8; // metadata method 191499
    var call_278 = "_G['리소스실행메모리관문']=nil" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.Byte[] call_279 = call_276.GetBytes(call_278); // metadata method 191472
    v18 = call_279;
    System.Object[] call_285 = v14.DoString(v17, "@리소스모듈", null); // metadata method 257504
    /*pop*/ call_285;
    System.Object[] call_291 = v14.DoString(v15, "@리소스모듈", null); // metadata method 257504
    /*pop*/ call_291;
    __leavePoint = 325; // VM falls through into finally; see cfg.json
L294:
    goto L295;   // 295
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L295:
    System.Object[] call_299 = v14.DoString(v18, "@리소스모듈", null); // metadata method 257504
    /*pop*/ call_299;
    goto L306;   // 306
    // No incoming state in the current CFG model.
L302:
L303:
    /*pop*/ caughtException_303;
    goto L306;   // 306
    // No incoming state in the current CFG model.
L305:
L306:
    System.Array.Clear(v17, 0, ((I4)v17.Length)); // metadata: void
    System.Array.Clear(v18, 0, ((I4)v18.Length)); // metadata: void
    System.Array.Clear(v15, 0, ((I4)v15.Length)); // metadata: void
__EndFinally(10); // context-dependent rethrow/continuation; see cfg.json
L325:
    goto L330;   // 330
    // No incoming state in the current CFG model.
L326:
L327:
    /*pop*/ caughtException_327;
    goto L330;   // 330
    // No incoming state in the current CFG model.
L329:
L330:
    v19 = (v13 + v6);
    v25 = ((v8 >u 0) == 0);
    var __condition341 = v25;
    if (__condition341) goto L382;
L342:
    v20 = new System.Byte[((U)v8)];
    System.Buffer.BlockCopy(v1, (v19 + v7), v20, 0, v8); // metadata: void
    v21 = new System.IO.MemoryStream(v20, 0);
    IFix.Core.VirtualMachine call_360 = IFix.Core.PatchManager.Load(v21, 0); // metadata method 262637
    /*pop*/ call_360;
    __leavePoint = 373; // VM falls through into finally; see cfg.json
L363:
    goto L364;   // 364
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L364:
    v25 = (v21 == null);
    var __condition369 = v25;
    if (__condition369) goto L372;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L370:
    v21.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L372:
__EndFinally(6); // context-dependent rethrow/continuation; see cfg.json
L373:
    __leavePoint = 382; // VM falls through into finally; see cfg.json
L374:
    goto L375;   // 375
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L375:
    System.Array.Clear(v20, 0, ((I4)v20.Length)); // metadata: void
__EndFinally(10); // context-dependent rethrow/continuation; see cfg.json
L382:
    v25 = ((v7 >u 0) == 0);
    var __condition389 = v25;
    if (__condition389) goto L428;
L390:
    v22 = new System.Byte[((U)v7)];
    System.Buffer.BlockCopy(v1, v19, v22, 0, v7); // metadata: void
    v23 = new System.IO.MemoryStream(v22, 0);
    IFix.Core.VirtualMachine call_406 = IFix.Core.PatchManager.Load(v23, 0); // metadata method 262637
    /*pop*/ call_406;
    __leavePoint = 419; // VM falls through into finally; see cfg.json
L409:
    goto L410;   // 410
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L410:
    v25 = (v23 == null);
    var __condition415 = v25;
    if (__condition415) goto L418;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L416:
    v23.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L418:
__EndFinally(8); // context-dependent rethrow/continuation; see cfg.json
L419:
    __leavePoint = 428; // VM falls through into finally; see cfg.json
L420:
    goto L421;   // 421
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L421:
    System.Array.Clear(v22, 0, ((I4)v22.Length)); // metadata: void
__EndFinally(10); // context-dependent rethrow/continuation; see cfg.json
L428:
    v11 = 1;
    v24 = 1;
    __leavePoint = 461; // VM falls through into finally; see cfg.json
L433:
    goto L434;   // 434
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L434:
    var __condition435 = v11;
    if (__condition435) goto L442;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L436:
    System.Boolean call_438 = UnityEngine.Object.op_Inequality(v10, null); // metadata method 234810
    var __edge18_0 = __stack0;
    var __edge18_1 = (call_438 == 0);
    __stack0 = __edge18_0;
    __stack1 = __edge18_1;
    goto L443;   // 443
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L442:
    var __edge19_0 = __stack0;
    var __edge19_1 = 1;
    __stack0 = __edge19_0;
    __stack1 = __edge19_1;
    // EH-context-dependent stack entry: heights=[1, 2]; see cfg.json
L443:
    v25 = __stack1;
    var __condition445 = v25;
    if (__condition445) goto L453;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L446:
    UnityEngine.Object.Destroy(v10); // metadata: void
    goto L453;   // 453
    // No incoming state in the current CFG model.
L449:
L450:
    /*pop*/ caughtException_450;
    goto L453;   // 453
    // No incoming state in the current CFG model.
L452:
L453:
__EndFinally(11); // context-dependent rethrow/continuation; see cfg.json
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L454:
    System.Array.Clear(v1, 0, ((I4)v1.Length)); // metadata: void
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L461:
return v24;
    // handler table: [[0, 14, 197, 216, 216, 219], [0, 14, 231, 235, 235, 238], [0, 14, 295, 303, 303, 306], [2, -1, 281, 295, 295, 325], [0, 14, 238, 327, 327, 330], [2, -1, 358, 364, 364, 373], [2, -1, 354, 375, 375, 382], [2, -1, 404, 410, 410, 419], [2, -1, 400, 421, 421, 428], [0, 14, 446, 450, 450, 453], [2, -1, 219, 434, 434, 454], [2, -1, 35, 454, 454, 461]]
