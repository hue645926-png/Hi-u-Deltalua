// HeroSkin_2 / CacheRecord: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_2/methods/M00003_CacheRecord.ifx.
// CFG: M00003_CacheRecord.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void NucleusDrive.Logic.LGameReplayModule::CacheRecord(CSProtocol.CSPkg)
// VM arguments: NucleusDrive.Logic.LGameReplayModule a0, CSProtocol.CSPkg a1
// ──────────────────────────────────────────────────────────
// block 3 · 210 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v1 = default(tsf4g_tdr_csharp.TdrError.ErrorType);
    NucleusDrive.Logic.LFramework call_4 = a0.framework; // metadata method 118863
    NucleusDrive.Logic.LGameReplayModule call_5 = call_4.lGameReplayModule; // metadata method 118875
    System.Boolean call_6 = call_5.IsGameReplayOpen(); // metadata method 118671
    var __condition7 = call_6;
    if (__condition7) goto L11;
L8:
    a0.ClearRecord(); // metadata: void
return;
L11:
    System.Boolean call_12 = a0.IsReplaying; // metadata method 118639
    var __condition13 = call_12;
    if (!__condition13) goto L15;
L14:
return;
L15:
    var __condition19 = a1.stPkgHead.dwMsgID !=u 1075;
    if (__condition19) goto L26;
L20:
    CSProtocol.SCPKG_MULTGAME_BEGINLOAD call_23 = a1.stPkgData.stMultGameBeginLoad; // metadata method 181372
    a0.BeginRecord(call_23); // metadata: void
    goto L36;   // 36
L26:
    var __condition30 = a1.stPkgHead.dwMsgID !=u 1051;
    if (__condition30) goto L36;
L31:
    CSProtocol.SCPKG_STARTSINGLEGAMERSP call_34 = a1.stPkgData.stStartSingleGameRsp; // metadata method 181357
    a0.BeginRecord(call_34); // metadata: void
L36:
    var __condition40 = a1.stPkgHead;
    var __edge0_0 = SGameLog/*static*/;
    var __edge0_1 = "LGameReplayModule.Recorder::CacheRecord MsgID={0}, IsReplaying={1}";
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    if (__condition40) goto L43;
L41:
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = 0;
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    goto L46;   // 46
L43:
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = a1.stPkgHead.dwMsgID;
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
L46:
    bq.impl.param_wrapper call_46 = bq.impl.param_wrapper.op_Implicit(__stack2); // metadata method 250001
    System.Boolean call_48 = a0.IsReplaying; // metadata method 118639
    bq.impl.param_wrapper call_49 = bq.impl.param_wrapper.op_Implicit(call_48); // metadata method 249991
    System.Boolean call_50 = __stack0.verbose(__stack1, call_46, call_49); // metadata method 249785
    /*pop*/ call_50;
    var __condition54 = a0.recordWriter;
    if (__condition54) goto L58;
L55:
    SGameLog.error_ed("LGameReplayModule.Recorder::CacheRecord:: recordWriter is null"); // metadata: void
return;
L58:
    var __condition62 = a1.stPkgHead.dwMsgID !=u 1006;
    if (__condition62) goto L99;
L63:
    CSProtocol.CSPKG_GAMING_UPERMSG call_65 = a1.stPkgData.stGamingUperMsg; // metadata method 181317
    v2 = call_65.stUperMsg;
    var __condition71 = v2.bNum <= 1;
    if (__condition71) goto L99;
L72:
    bq.impl.param_wrapper call_76 = bq.impl.param_wrapper.op_Implicit(v2.bNum); // metadata method 249997
    bq.impl.param_wrapper call_82 = bq.impl.param_wrapper.op_Implicit(v2.astUperInfo[0].dwCmdSeq); // metadata method 250001
    CSProtocol.CSDT_GAMING_CCSYNCINFO call_88 = v2.astUperInfo[0].stUperDt.stCCInfo; // metadata method 172650
    var __condition89 = call_88;
    var __edge3_0 = SGameLog/*static*/;
    var __edge3_1 = "[SingleReplay-Dedup] bNum={0}→1, frame={1} cmdType={2}";
    var __edge3_2 = call_76;
    var __edge3_3 = call_82;
    __stack0 = __edge3_0;
    __stack1 = __edge3_1;
    __stack2 = __edge3_2;
    __stack3 = __edge3_3;
    if (__condition89) goto L92;
L90:
    var __edge4_0 = __stack0;
    var __edge4_1 = __stack1;
    var __edge4_2 = __stack2;
    var __edge4_3 = __stack3;
    var __edge4_4 = "CS";
    __stack0 = __edge4_0;
    __stack1 = __edge4_1;
    __stack2 = __edge4_2;
    __stack3 = __edge4_3;
    __stack4 = __edge4_4;
    goto L93;   // 93
L92:
    var __edge5_0 = __stack0;
    var __edge5_1 = __stack1;
    var __edge5_2 = __stack2;
    var __edge5_3 = __stack3;
    var __edge5_4 = "CC";
    __stack0 = __edge5_0;
    __stack1 = __edge5_1;
    __stack2 = __edge5_2;
    __stack3 = __edge5_3;
    __stack4 = __edge5_4;
L93:
    bq.impl.param_wrapper call_93 = bq.impl.param_wrapper.op_Implicit(__stack4); // metadata method 249992
    System.Boolean call_94 = __stack0.debug(__stack1, __stack2, __stack3, call_93); // metadata method 249793
    /*pop*/ call_94;
    v2.bNum = 1;
L99:
    v0 = 0;
    tsf4g_tdr_csharp.TdrError.ErrorType call_110 = a1.pack(ref a0.streamBuffer, ((I4)a0.streamBuffer.Length), ref v0, 0); // metadata method 182776
    v1 = call_110;
    var __condition114 = v1 !=u -1;
    if (__condition114) goto L168;
L115:
    v3 = ((I4)a0.streamBuffer.Length);
    System.Array.Resize<System.Byte>(ref a0.streamBuffer, 256000); // metadata: void
    tsf4g_tdr_csharp.TdrError.ErrorType call_133 = a1.pack(ref a0.streamBuffer, ((I4)a0.streamBuffer.Length), ref v0, 0); // metadata method 182776
    v1 = call_133;
    var __condition139 = a1.stPkgHead;
    var __edge6_0 = SGameLog/*static*/;
    var __edge6_1 = "[SizeProbe] 大包扩容 msgID={0} seq={1} cap {2}->{3} realSize={4} ret={5}";
    __stack0 = __edge6_0;
    __stack1 = __edge6_1;
    if (__condition139) goto L142;
L140:
    var __edge7_0 = __stack0;
    var __edge7_1 = __stack1;
    var __edge7_2 = 0;
    __stack0 = __edge7_0;
    __stack1 = __edge7_1;
    __stack2 = __edge7_2;
    goto L145;   // 145
L142:
    var __edge8_0 = __stack0;
    var __edge8_1 = __stack1;
    var __edge8_2 = a1.stPkgHead.dwMsgID;
    __stack0 = __edge8_0;
    __stack1 = __edge8_1;
    __stack2 = __edge8_2;
L145:
    bq.impl.param_wrapper call_145 = bq.impl.param_wrapper.op_Implicit(__stack2); // metadata method 250001
    var __condition148 = a1.stPkgHead;
    var __edge9_0 = __stack0;
    var __edge9_1 = __stack1;
    var __edge9_2 = call_145;
    __stack0 = __edge9_0;
    __stack1 = __edge9_1;
    __stack2 = __edge9_2;
    if (__condition148) goto L151;
L149:
    var __edge10_0 = __stack0;
    var __edge10_1 = __stack1;
    var __edge10_2 = __stack2;
    var __edge10_3 = 0;
    __stack0 = __edge10_0;
    __stack1 = __edge10_1;
    __stack2 = __edge10_2;
    __stack3 = __edge10_3;
    goto L154;   // 154
L151:
    var __edge11_0 = __stack0;
    var __edge11_1 = __stack1;
    var __edge11_2 = __stack2;
    var __edge11_3 = a1.stPkgHead.dwSvrPkgSeq;
    __stack0 = __edge11_0;
    __stack1 = __edge11_1;
    __stack2 = __edge11_2;
    __stack3 = __edge11_3;
L154:
    bq.impl.param_wrapper call_154 = bq.impl.param_wrapper.op_Implicit(__stack3); // metadata method 250001
    bq.impl.param_wrapper call_156 = bq.impl.param_wrapper.op_Implicit(v3); // metadata method 250000
    bq.impl.param_wrapper call_161 = bq.impl.param_wrapper.op_Implicit(((I4)a0.streamBuffer.Length)); // metadata method 250000
    bq.impl.param_wrapper call_163 = bq.impl.param_wrapper.op_Implicit(v0); // metadata method 250000
    bq.impl.param_wrapper call_165 = bq.impl.param_wrapper.op_Implicit(v1); // metadata method 250000
    System.Boolean call_166 = __stack0.info(__stack1, __stack2, call_154, call_156, call_161, call_163, call_165); // metadata method 249815
    /*pop*/ call_166;
L168:
    var __condition169 = v1;
    if (__condition169) goto L178;
L170:
    a0.recordWriter.Write(a0.streamBuffer, 0, v0); // metadata: void
return;
L178:
    bq.impl.param_wrapper call_181 = bq.impl.param_wrapper.op_Implicit(v1); // metadata method 250000
    var __condition184 = a1.stPkgHead;
    var __edge12_0 = SGameLog/*static*/;
    var __edge12_1 = "LGameReplayModule.Recorder::CacheRecord record msg failed! ret={0} msgID={1} seq={2} bufCap={3} usedSize={4}";
    var __edge12_2 = call_181;
    __stack0 = __edge12_0;
    __stack1 = __edge12_1;
    __stack2 = __edge12_2;
    if (__condition184) goto L187;
L185:
    var __edge13_0 = __stack0;
    var __edge13_1 = __stack1;
    var __edge13_2 = __stack2;
    var __edge13_3 = 0;
    __stack0 = __edge13_0;
    __stack1 = __edge13_1;
    __stack2 = __edge13_2;
    __stack3 = __edge13_3;
    goto L190;   // 190
L187:
    var __edge14_0 = __stack0;
    var __edge14_1 = __stack1;
    var __edge14_2 = __stack2;
    var __edge14_3 = a1.stPkgHead.dwMsgID;
    __stack0 = __edge14_0;
    __stack1 = __edge14_1;
    __stack2 = __edge14_2;
    __stack3 = __edge14_3;
L190:
    bq.impl.param_wrapper call_190 = bq.impl.param_wrapper.op_Implicit(__stack3); // metadata method 250001
    var __condition193 = a1.stPkgHead;
    var __edge15_0 = __stack0;
    var __edge15_1 = __stack1;
    var __edge15_2 = __stack2;
    var __edge15_3 = call_190;
    __stack0 = __edge15_0;
    __stack1 = __edge15_1;
    __stack2 = __edge15_2;
    __stack3 = __edge15_3;
    if (__condition193) goto L196;
L194:
    var __edge16_0 = __stack0;
    var __edge16_1 = __stack1;
    var __edge16_2 = __stack2;
    var __edge16_3 = __stack3;
    var __edge16_4 = 0;
    __stack0 = __edge16_0;
    __stack1 = __edge16_1;
    __stack2 = __edge16_2;
    __stack3 = __edge16_3;
    __stack4 = __edge16_4;
    goto L199;   // 199
L196:
    var __edge17_0 = __stack0;
    var __edge17_1 = __stack1;
    var __edge17_2 = __stack2;
    var __edge17_3 = __stack3;
    var __edge17_4 = a1.stPkgHead.dwSvrPkgSeq;
    __stack0 = __edge17_0;
    __stack1 = __edge17_1;
    __stack2 = __edge17_2;
    __stack3 = __edge17_3;
    __stack4 = __edge17_4;
L199:
    bq.impl.param_wrapper call_199 = bq.impl.param_wrapper.op_Implicit(__stack4); // metadata method 250001
    bq.impl.param_wrapper call_204 = bq.impl.param_wrapper.op_Implicit(((I4)a0.streamBuffer.Length)); // metadata method 250000
    bq.impl.param_wrapper call_206 = bq.impl.param_wrapper.op_Implicit(v0); // metadata method 250000
    System.Boolean call_207 = __stack0.error(__stack1, __stack2, __stack3, call_199, call_204, call_206); // metadata method 249810
    /*pop*/ call_207;
return;
