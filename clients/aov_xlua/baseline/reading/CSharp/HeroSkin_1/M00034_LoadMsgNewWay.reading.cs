// HeroSkin_1 / LoadMsgNewWay: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00034_LoadMsgNewWay.ifx.
// CFG: M00034_LoadMsgNewWay.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean Assets.Scripts.GameSystem.WatchController::LoadMsgNewWay(CSProtocol.CSPkg&, System.IO.BinaryReader, System.IO.FileStream)
// VM arguments: Assets.Scripts.GameSystem.WatchController a0, CSProtocol.CSPkg& a1, System.IO.BinaryReader a2, System.IO.FileStream a3
// ──────────────────────────────────────────────────────────
// block 34 · 203 instructions · handlers=[[0, 233, 9, 186, 186, 201]]
// ──────────────────────────────────────────────────────────
    v2 = default(tsf4g_tdr_csharp.TdrError.ErrorType);
    *(a1) = null;
    v0 = new System.Byte[256000];
    var __condition10 = a3;
    if (!__condition10) goto L32;
L11:
    System.Int64 call_12 = a3.Position; // metadata method 195742
    System.Int64 call_14 = a3.Length; // metadata method 195741
    var __condition15 = call_12 >= call_14;
    if (__condition15) goto L32;
L16:
    System.Int32 call_29 = a2.Read(v0, a0.bufferUsedSize, (((I4)v0.Length) - a0.bufferUsedSize)); // metadata method 195885
    a0.bufferUsedSize = (a0.bufferUsedSize + call_29);
L32:
    var __condition35 = a0.bufferUsedSize > 0;
    if (__condition35) goto L52;
L36:
    var __condition39 = a3;
    var __edge0_0 = SGameLog/*static*/;
    var __edge0_1 = "LoadMsgNewWay 未读到任何数据，录像文件可能为空。streamLen={0}";
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    if (__condition39) goto L43;
L40:
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = ((I8)-1);
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    goto L45;   // 45
L43:
    System.Int64 call_44 = a3.Length; // metadata method 195741
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = call_44;
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
L45:
    bq.impl.param_wrapper call_45 = bq.impl.param_wrapper.op_Implicit(__stack2); // metadata method 250002
    System.Boolean call_46 = __stack0.error(__stack1, call_45); // metadata method 249782
    /*pop*/ call_46;
    v3 = 0;
    goto L201;   // 201
    // No incoming state in the current CFG model.
L51:
L52:
    CSProtocol.CSPkg call_53 = CSProtocol.CSPkg.New(); // metadata method 182781
    *(a1) = call_53;
    v1 = 0;
    tsf4g_tdr_csharp.TdrError.ErrorType call_64 = *(a1).unpack(ref v0, a0.bufferUsedSize, ref v1, 0); // metadata method 182778
    v2 = call_64;
    var __condition68 = v2 !=u -2;
    if (__condition68) goto L114;
L69:
    var __condition70 = a3;
    if (!__condition70) goto L114;
L71:
    System.Int64 call_72 = a3.Position; // metadata method 195742
    System.Int64 call_74 = a3.Length; // metadata method 195741
    var __condition75 = call_72 >= call_74;
    if (__condition75) goto L114;
L76:
    var __condition81 = a0.bufferUsedSize >= ((I4)v0.Length);
    if (__condition81) goto L114;
L82:
    System.Int32 call_92 = a2.Read(v0, a0.bufferUsedSize, (((I4)v0.Length) - a0.bufferUsedSize)); // metadata method 195885
    v4 = call_92;
    var __condition96 = v4 <= 0;
    if (__condition96) goto L114;
L97:
    a0.bufferUsedSize = (a0.bufferUsedSize + v4);
    v1 = 0;
    tsf4g_tdr_csharp.TdrError.ErrorType call_112 = *(a1).unpack(ref v0, a0.bufferUsedSize, ref v1, 0); // metadata method 182778
    v2 = call_112;
L114:
    var __condition115 = v2;
    if (__condition115) goto L140;
L116:
    var __condition118 = 0 >= v1;
    if (__condition118) goto L140;
L119:
    var __condition122 = v1 > a0.bufferUsedSize;
    if (__condition122) goto L140;
L123:
    a0.bufferUsedSize = (a0.bufferUsedSize - v1);
    System.Buffer.BlockCopy(v0, v1, v0, 0, a0.bufferUsedSize); // metadata: void
    v3 = 1;
    goto L201;   // 201
    // No incoming state in the current CFG model.
L139:
L140:
    bq.impl.param_wrapper call_143 = bq.impl.param_wrapper.op_Implicit(v2); // metadata method 250000
    var __condition147 = *(a1).stPkgHead;
    var __edge3_0 = SGameLog/*static*/;
    var __edge3_1 = "LoadMsgNewWay unpack 失败 err={0} msgID={1} bufUsed={2} usedSize={3} bufCap={4} streamPos={5}/{6}";
    var __edge3_2 = call_143;
    __stack0 = __edge3_0;
    __stack1 = __edge3_1;
    __stack2 = __edge3_2;
    if (__condition147) goto L150;
L148:
    var __edge4_0 = __stack0;
    var __edge4_1 = __stack1;
    var __edge4_2 = __stack2;
    var __edge4_3 = 0;
    __stack0 = __edge4_0;
    __stack1 = __edge4_1;
    __stack2 = __edge4_2;
    __stack3 = __edge4_3;
    goto L154;   // 154
L150:
    var __edge5_0 = __stack0;
    var __edge5_1 = __stack1;
    var __edge5_2 = __stack2;
    var __edge5_3 = *(a1).stPkgHead.dwMsgID;
    __stack0 = __edge5_0;
    __stack1 = __edge5_1;
    __stack2 = __edge5_2;
    __stack3 = __edge5_3;
L154:
    bq.impl.param_wrapper call_154 = bq.impl.param_wrapper.op_Implicit(__stack3); // metadata method 250001
    bq.impl.param_wrapper call_157 = bq.impl.param_wrapper.op_Implicit(a0.bufferUsedSize); // metadata method 250000
    bq.impl.param_wrapper call_159 = bq.impl.param_wrapper.op_Implicit(v1); // metadata method 250000
    bq.impl.param_wrapper call_163 = bq.impl.param_wrapper.op_Implicit(((I4)v0.Length)); // metadata method 250000
    var __condition165 = a3;
    var __edge6_0 = __stack0;
    var __edge6_1 = __stack1;
    var __edge6_2 = __stack2;
    var __edge6_3 = call_154;
    var __edge6_4 = call_157;
    var __edge6_5 = call_159;
    var __edge6_6 = call_163;
    __stack0 = __edge6_0;
    __stack1 = __edge6_1;
    __stack2 = __edge6_2;
    __stack3 = __edge6_3;
    __stack4 = __edge6_4;
    __stack5 = __edge6_5;
    __stack6 = __edge6_6;
    if (__condition165) goto L169;
L166:
    var __edge7_0 = __stack0;
    var __edge7_1 = __stack1;
    var __edge7_2 = __stack2;
    var __edge7_3 = __stack3;
    var __edge7_4 = __stack4;
    var __edge7_5 = __stack5;
    var __edge7_6 = __stack6;
    var __edge7_7 = ((I8)-1);
    __stack0 = __edge7_0;
    __stack1 = __edge7_1;
    __stack2 = __edge7_2;
    __stack3 = __edge7_3;
    __stack4 = __edge7_4;
    __stack5 = __edge7_5;
    __stack6 = __edge7_6;
    __stack7 = __edge7_7;
    goto L171;   // 171
L169:
    System.Int64 call_170 = a3.Position; // metadata method 195742
    var __edge8_0 = __stack0;
    var __edge8_1 = __stack1;
    var __edge8_2 = __stack2;
    var __edge8_3 = __stack3;
    var __edge8_4 = __stack4;
    var __edge8_5 = __stack5;
    var __edge8_6 = __stack6;
    var __edge8_7 = call_170;
    __stack0 = __edge8_0;
    __stack1 = __edge8_1;
    __stack2 = __edge8_2;
    __stack3 = __edge8_3;
    __stack4 = __edge8_4;
    __stack5 = __edge8_5;
    __stack6 = __edge8_6;
    __stack7 = __edge8_7;
L171:
    bq.impl.param_wrapper call_171 = bq.impl.param_wrapper.op_Implicit(__stack7); // metadata method 250002
    var __condition173 = a3;
    var __edge9_0 = __stack0;
    var __edge9_1 = __stack1;
    var __edge9_2 = __stack2;
    var __edge9_3 = __stack3;
    var __edge9_4 = __stack4;
    var __edge9_5 = __stack5;
    var __edge9_6 = __stack6;
    var __edge9_7 = call_171;
    __stack0 = __edge9_0;
    __stack1 = __edge9_1;
    __stack2 = __edge9_2;
    __stack3 = __edge9_3;
    __stack4 = __edge9_4;
    __stack5 = __edge9_5;
    __stack6 = __edge9_6;
    __stack7 = __edge9_7;
    if (__condition173) goto L177;
L174:
    var __edge10_0 = __stack0;
    var __edge10_1 = __stack1;
    var __edge10_2 = __stack2;
    var __edge10_3 = __stack3;
    var __edge10_4 = __stack4;
    var __edge10_5 = __stack5;
    var __edge10_6 = __stack6;
    var __edge10_7 = __stack7;
    var __edge10_8 = ((I8)-1);
    __stack0 = __edge10_0;
    __stack1 = __edge10_1;
    __stack2 = __edge10_2;
    __stack3 = __edge10_3;
    __stack4 = __edge10_4;
    __stack5 = __edge10_5;
    __stack6 = __edge10_6;
    __stack7 = __edge10_7;
    __stack8 = __edge10_8;
    goto L179;   // 179
L177:
    System.Int64 call_178 = a3.Length; // metadata method 195741
    var __edge11_0 = __stack0;
    var __edge11_1 = __stack1;
    var __edge11_2 = __stack2;
    var __edge11_3 = __stack3;
    var __edge11_4 = __stack4;
    var __edge11_5 = __stack5;
    var __edge11_6 = __stack6;
    var __edge11_7 = __stack7;
    var __edge11_8 = call_178;
    __stack0 = __edge11_0;
    __stack1 = __edge11_1;
    __stack2 = __edge11_2;
    __stack3 = __edge11_3;
    __stack4 = __edge11_4;
    __stack5 = __edge11_5;
    __stack6 = __edge11_6;
    __stack7 = __edge11_7;
    __stack8 = __edge11_8;
L179:
    bq.impl.param_wrapper call_179 = bq.impl.param_wrapper.op_Implicit(__stack8); // metadata method 250002
    System.Boolean call_180 = __stack0.error(__stack1, __stack2, __stack3, __stack4, __stack5, __stack6, __stack7, call_179); // metadata method 249824
    /*pop*/ call_180;
    v3 = 0;
    goto L201;   // 201
    // No incoming state in the current CFG model.
L185:
L186:
    v5 = caughtException_186;
    System.String call_190 = v5.Message; // metadata method 189096
    bq.impl.param_wrapper call_191 = bq.impl.param_wrapper.op_Implicit(call_190); // metadata method 249992
    System.String call_193 = v5.StackTrace; // metadata method 189101
    bq.impl.param_wrapper call_194 = bq.impl.param_wrapper.op_Implicit(call_193); // metadata method 249992
    System.Boolean call_195 = SGameLog/*static*/.error("LoadMsgNewWay 解析 abs/abc 异常: {0}\n{1}", call_191, call_194); // metadata method 249789
    /*pop*/ call_195;
    v3 = 0;
    goto L201;   // 201
    // No incoming state in the current CFG model.
L200:
L201:
return v3;
    // handler table: [[0, 233, 9, 186, 186, 201]]
