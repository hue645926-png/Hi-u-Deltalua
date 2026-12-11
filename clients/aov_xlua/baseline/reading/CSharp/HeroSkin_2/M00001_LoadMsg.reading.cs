// HeroSkin_2 / LoadMsg: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_2/methods/M00001_LoadMsg.ifx.
// CFG: M00001_LoadMsg.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean NucleusDrive.Logic.LGameReplayModule::LoadMsg(CSProtocol.CSPkg&)
// VM arguments: NucleusDrive.Logic.LGameReplayModule a0, CSProtocol.CSPkg& a1
// ──────────────────────────────────────────────────────────
// block 1 · 205 instructions · handlers=[[0, 9, 11, 179, 179, 203]]
// ──────────────────────────────────────────────────────────
    v1 = default(tsf4g_tdr_csharp.TdrError.ErrorType);
    *(a1) = null;
    var __condition8 = a0.nativeConnector;
    if (__condition8) goto L11;
L9:
return 0;
L11:
    var __condition14 = a0.bufferUsedSize > 1024;
    if (__condition14) goto L38;
L15:
    System.Boolean call_17 = a0.nativeConnector.IsEOF(); // metadata method 118780
    var __condition18 = call_17;
    if (__condition18) goto L38;
L19:
    System.IO.BinaryReader call_23 = a0.replayReader; // metadata method 118647
    System.Int32 call_35 = call_23.Read(a0.streamBuffer, a0.bufferUsedSize, (((I4)a0.streamBuffer.Length) - a0.bufferUsedSize)); // metadata method 195885
    a0.bufferUsedSize = (a0.bufferUsedSize + call_35);
L38:
    var __condition41 = a0.bufferUsedSize > 0;
    if (__condition41) goto L46;
L42:
    v2 = 1;
    goto L203;   // 203
    // No incoming state in the current CFG model.
L45:
L46:
    CSProtocol.CSPkg call_47 = CSProtocol.CSPkg.New(); // metadata method 182781
    *(a1) = call_47;
    v0 = 0;
    tsf4g_tdr_csharp.TdrError.ErrorType call_59 = *(a1).unpack(ref a0.streamBuffer, a0.bufferUsedSize, ref v0, 0); // metadata method 182778
    v1 = call_59;
    var __condition63 = v1 !=u -2;
    if (__condition63) goto L125;
L64:
    System.Boolean call_66 = a0.nativeConnector.IsEOF(); // metadata method 118780
    var __condition67 = call_66;
    if (__condition67) goto L125;
L68:
    var __condition73 = ((I4)a0.streamBuffer.Length) >= 256000;
    if (__condition73) goto L89;
L74:
    bq.impl.param_wrapper call_80 = bq.impl.param_wrapper.op_Implicit(((I4)a0.streamBuffer.Length)); // metadata method 250000
    bq.impl.param_wrapper call_82 = bq.impl.param_wrapper.op_Implicit(256000); // metadata method 250000
    System.Boolean call_83 = SGameLog/*static*/.info("[ReplayDiag][LoadMsg] grow streamBuffer {0} -> {1}", call_80, call_82); // metadata method 249787
    /*pop*/ call_83;
    System.Array.Resize<System.Byte>(ref a0.streamBuffer, 256000); // metadata: void
L89:
    System.IO.BinaryReader call_90 = a0.replayReader; // metadata method 118647
    System.Int32 call_102 = call_90.Read(a0.streamBuffer, a0.bufferUsedSize, (((I4)a0.streamBuffer.Length) - a0.bufferUsedSize)); // metadata method 195885
    v3 = call_102;
    var __condition106 = v3 <= 0;
    if (__condition106) goto L125;
L107:
    a0.bufferUsedSize = (a0.bufferUsedSize + v3);
    v0 = 0;
    tsf4g_tdr_csharp.TdrError.ErrorType call_123 = *(a1).unpack(ref a0.streamBuffer, a0.bufferUsedSize, ref v0, 0); // metadata method 182778
    v1 = call_123;
L125:
    var __condition126 = v1;
    if (__condition126) goto L153;
L127:
    var __condition129 = 0 >= v0;
    if (__condition129) goto L153;
L130:
    var __condition133 = v0 > a0.bufferUsedSize;
    if (__condition133) goto L153;
L134:
    a0.bufferUsedSize = (a0.bufferUsedSize - v0);
    System.Buffer.BlockCopy(a0.streamBuffer, v0, a0.streamBuffer, 0, a0.bufferUsedSize); // metadata: void
    v2 = 1;
    goto L203;   // 203
    // No incoming state in the current CFG model.
L152:
L153:
    bq.impl.param_wrapper call_156 = bq.impl.param_wrapper.op_Implicit(v1); // metadata method 250000
    System.Boolean call_157 = SGameLog/*static*/.error("Invalide Replay {0}", call_156); // metadata method 249782
    /*pop*/ call_157;
    NucleusDrive.Logic.LFramework call_160 = a0.framework; // metadata method 118863
    var call_161 = M00002_Helper(call_160); // VM call; one return from target VM Ret operand
    NucleusDrive.Share.NtfOpenTipsProto call_163 = call_161.GetCmd<NucleusDrive.Share.NtfOpenTipsProto>(1); // metadata method 141131
    v4 = call_163;
    var __condition166 = v4;
    if (!__condition166) goto L175;
L167:
    v4.key = "Download_VersionNotMatch";
    NucleusDrive.Logic.LFramework call_171 = a0.framework; // metadata method 118863
    var call_172 = M00002_Helper(call_171); // VM call; one return from target VM Ret operand
    call_172.PushNotify(v4); // metadata: void
L175:
    v2 = 0;
    goto L203;   // 203
    // No incoming state in the current CFG model.
L178:
L179:
    /*pop*/ caughtException_179;
    NucleusDrive.Logic.LFramework call_181 = a0.framework; // metadata method 118863
    var call_182 = M00002_Helper(call_181); // VM call; one return from target VM Ret operand
    NucleusDrive.Share.NtfOpenTipsProto call_184 = call_182.GetCmd<NucleusDrive.Share.NtfOpenTipsProto>(1); // metadata method 141131
    v5 = call_184;
    var __condition187 = v5;
    if (!__condition187) goto L196;
L188:
    v5.key = "Download_VersionNotMatch";
    NucleusDrive.Logic.LFramework call_192 = a0.framework; // metadata method 118863
    var call_193 = M00002_Helper(call_192); // VM call; one return from target VM Ret operand
    call_193.PushNotify(v5); // metadata: void
L196:
    a0.bufferUsedSize = 0;
    v2 = 0;
    goto L203;   // 203
    // No incoming state in the current CFG model.
L202:
L203:
return v2;
    // handler table: [[0, 9, 11, 179, 179, 203]]
