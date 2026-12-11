// HeroSkin_1 / JoinRoom: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00036_JoinRoom.ifx.
// CFG: M00036_JoinRoom.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean Assets.Scripts.GameSystem.VoiceSys::JoinRoom(System.String)
// VM arguments: Assets.Scripts.GameSystem.VoiceSys a0, System.String a1
// ──────────────────────────────────────────────────────────
// block 36 · 21 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.GameSystem.VoiceRoom call_3 = a0.FindVoiceRoom(a1); // metadata method 74130
    v0 = call_3;
    var __condition6 = v0;
    if (__condition6) goto L15;
L7:
    bq.impl.param_wrapper call_10 = bq.impl.param_wrapper.op_Implicit(a1); // metadata method 249992
    System.Boolean call_11 = SGameLog/*static*/.info("[VoiceSys] JoinRoom failed, room:{0} is null", call_10); // metadata method 249780
    /*pop*/ call_11;
return 0;
L15:
    System.Int32 call_17 = v0.EnterRoomInternal(a1); // metadata method 73893
return (call_17 == 0);
