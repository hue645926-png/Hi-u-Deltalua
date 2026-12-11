// HeroSkin_2 / Resume: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_2/methods/M00004_Resume.ifx.
// CFG: M00004_Resume.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean NucleusDrive.Logic.LAGE.MoveBulletDurationContext::Resume(NucleusDrive.Logic.LAGE.Action, PoolObjHandle`1<NucleusDrive.Logic.LActorRoot>)
// VM arguments: NucleusDrive.Logic.LAGE.MoveBulletDurationContext a0, NucleusDrive.Logic.LAGE.Action a1, PoolObjHandle<NucleusDrive.Logic.LActorRoot> a2
// ──────────────────────────────────────────────────────────
// block 4 · 274 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v1 = default(VInt3);
    v2 = default(VInt3);
    v3 = default(VInt);
    v4 = default(VInt3);
    var call_11 = PoolObjHandle<NucleusDrive.Logic.LActorRoot>.op_Implicit(a0.moveActor); // external return type unresolved
    var __condition12 = call_11;
    if (!__condition12) goto L16;
L13:
    var __condition15 = a0.skillContext;
    if (__condition15) goto L29;
L16:
    NucleusDrive.Logic.SnakeTrack.Trace(13942848); // metadata: void
    a0.stopCondtion = 1;
    a0.stopLerpCondtion = 1;
    a0.destActorObjId = 0;
return 0;
L29:
    a0.bIsDynDataDirty = 1;
    a0.lastTime = 0;
    a0.UpdateVelocity(); // metadata: void
    a0.lerpDirection = zero/*static*/;
    a0.stopCondtion = 0;
    a0.stopLerpCondtion = 0;
    a0.bArrived = 0;
    a0.readyToStop = 0;
    a0.destActorObjId = 0;
    System.Boolean call_57 = a0.tarActor.HasValue; // metadata method 265201
    var __condition58 = call_57;
    if (!__condition58) goto L67;
L59:
    NucleusDrive.Logic.LActorRoot call_61 = a0.tarActor.handle; // metadata method 265208
    var __dup62 = call_61;
    __dup62.SyncActorModelPosition = (__dup62.SyncActorModelPosition - 1);
L67:
    a0.tarActor = a2;
    var call_72 = PoolObjHandle<NucleusDrive.Logic.LActorRoot>.op_Implicit(a0.tarActor); // external return type unresolved
    var __condition73 = call_72;
    if (__condition73) goto L76;
L74:
return 0;
L76:
    NucleusDrive.Logic.LActorRoot call_78 = a0.tarActor.handle; // metadata method 265208
    var __dup79 = call_78;
    __dup79.SyncActorModelPosition = (__dup79.SyncActorModelPosition + 1);
    System.UInt32 call_87 = a2._handleObj.ObjID; // metadata method 109022
    a0.destActorObjId = call_87;
    var __condition91 = a0.MoveType;
    if (__condition91) goto L147;
L92:
    NucleusDrive.Logic.LActorRoot call_95 = a0.tarActor.handle; // metadata method 265208
    VInt3 call_96 = call_95.location; // metadata method 109031
    a0.destPosition = call_96;
    NucleusDrive.Logic.LActorRoot call_100 = a0.tarActor.handle; // metadata method 265208
    v0 = call_100.CharInfo;
    var __condition104 = v0;
    if (!__condition104) goto L137;
L105:
    a0.hitHeight = v0.iBulletHeight;
    NucleusDrive.Logic.LActorRoot call_111 = a0.moveActor.handle; // metadata method 265208
    VInt3 call_112 = call_111.location; // metadata method 109031
    VInt3 call_115 = VInt3.op_Subtraction(call_112, a0.destPosition); // metadata method 94481
    v1 = call_115;
    &v1.y = 0;
    VInt3 call_122 = v1.NormalizeTo(1000); // metadata method 94511
    v1 = call_122;
    VInt3 call_134 = IntMath.Divide(v1, ((I8)&v0.iCollisionSize.x), ((I8)1000)); // metadata method 94373
    VInt3 call_135 = VInt3.op_Addition(a0.destPosition, call_134); // metadata method 94483
    a0.destPosition = call_135;
L137:
    var __dup140 = &&a0.destPosition.y;
    *(__dup140) = (*(__dup140) + a0.hitHeight);
    goto L212;   // 212
L147:
    var __condition150 = a0.MoveType !=u 1;
    if (__condition150) goto L212;
L151:
    NucleusDrive.Logic.LActorRoot call_154 = a0.tarActor.handle; // metadata method 265208
    VInt3 call_155 = call_154.location; // metadata method 109031
    a0.targetPosition = call_155;
    var __condition159 = a0.bReachDestStop;
    if (!__condition159) goto L165;
L160:
    a0.destPosition = a0.targetPosition;
    goto L212;   // 212
L165:
    NucleusDrive.Logic.LActorRoot call_169 = a0.moveActor.handle; // metadata method 265208
    VInt3 call_170 = call_169.location; // metadata method 109031
    VInt3 call_171 = VInt3.op_Subtraction(a0.targetPosition, call_170); // metadata method 94481
    v2 = call_171;
    &v2.y = 0;
    VInt3 call_178 = v2.NormalizeTo(1000); // metadata method 94511
    v2 = call_178;
    NucleusDrive.Logic.LActorRoot call_183 = a0.moveActor.handle; // metadata method 265208
    VInt3 call_184 = call_183.location; // metadata method 109031
    VInt3 call_193 = VInt3.op_Multiply(v2, ((a0.length * a0.velocity) / 1000)); // metadata method 94484
    VInt3 call_194 = VInt3.op_Addition(call_184, call_193); // metadata method 94483
    a0.destPosition = call_194;
    NucleusDrive.Logic.LBattleLogic call_197 = a0.battleLogic; // metadata method 112984
    var call_198 = M00005_Helper(call_197); // VM call; one return from target VM Ret operand
    System.Boolean call_202 = call_198.GetGroundY(a0.destPosition, ref v3); // metadata method 109920
    var __condition203 = call_202;
    if (!__condition203) goto L212;
L204:
    &a0.destPosition.y = (v3.i + a0.groundOffset);
L212:
    var __condition214 = a0.bAdjustSpeed;
    if (!__condition214) goto L256;
L215:
    NucleusDrive.Logic.LActorRoot call_219 = a0.moveActor.handle; // metadata method 265208
    VInt3 call_220 = call_219.location; // metadata method 109031
    VInt3 call_221 = VInt3.op_Subtraction(a0.destPosition, call_220); // metadata method 94481
    v4 = call_221;
    v5 = (a0.length - 100);
    var __condition230 = v5 <= 0;
    if (__condition230) goto L233;
L231:
    var __edge0_0 = v5;
    __stack0 = __edge0_0;
    goto L235;   // 235
L233:
    var __edge1_0 = a0.length;
    __stack0 = __edge1_0;
L235:
    v5 = __stack0;
    var __condition238 = a0.bIgnoreHeight;
    if (__condition238) goto L242;
L239:
    System.Int32 call_240 = v4.magnitude; // metadata method 94517
    var __edge2_0 = call_240;
    __stack0 = __edge2_0;
    goto L244;   // 244
L242:
    System.Int32 call_243 = v4.magnitude2D; // metadata method 94518
    var __edge3_0 = call_243;
    __stack0 = __edge3_0;
L244:
    v6 = __stack0;
    System.Int64 call_253 = IntMath.Divide((((I8)v6) * ((I8)1000)), ((I8)v5)); // metadata method 94371
    a0.velocity = ((I4)call_253);
L256:
    var __condition259 = a0.gravity >= 0;
    if (__condition259) goto L266;
L260:
    var __condition262 = a0.gravityControler;
    if (!__condition262) goto L266;
L263:
    a0.gravityControler.Reset(); // metadata: void
L266:
    var __condition268 = a0.xControler;
    if (!__condition268) goto L272;
L269:
    a0.xControler.Reset(); // metadata: void
L272:
return 1;
