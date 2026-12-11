// HeroSkin_1 / CheckSkillButtonHide_SkillRepalace: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00028_CheckSkillButtonHide_SkillRepalace.ifx.
// CFG: M00028_CheckSkillButtonHide_SkillRepalace.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.FightForm::CheckSkillButtonHide_SkillRepalace(PoolObjHandle`1<Kyrios.Actor.ActorLinker>)
// VM arguments: Assets.Scripts.GameSystem.FightForm a0, PoolObjHandle<Kyrios.Actor.ActorLinker> a1
// ──────────────────────────────────────────────────────────
// block 28 · 62 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.GameLogic.BattleLogic call_1 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.GetInstance(); // metadata method 265051
    var __dup2 = call_1;
    var __condition3 = __dup2;
    var __edge0_0 = __dup2;
    __stack0 = __edge0_0;
    if (__condition3) goto L7;
L4:
    /*pop*/ __stack0;
    var __edge1_0 = null;
    __stack0 = __edge1_0;
    goto L8;   // 8
L7:
    Assets.Scripts.GameLogic.SLevelContext call_7 = __stack0.GetCurLvelContext(); // metadata method 76715
    var __edge2_0 = call_7;
    __stack0 = __edge2_0;
L8:
    v0 = __stack0;
    var __condition10 = v0;
    if (!__condition10) goto L15;
L11:
    var __condition14 = v0.SeasonSurfingSwitch == 1;
    if (__condition14) goto L16;
L15:
return;
L16:
    System.Boolean call_17 = a1.HasValue; // metadata method 265201
    var __condition18 = call_17;
    if (!__condition18) goto L23;
L19:
    Kyrios.Actor.ActorLinker call_20 = a1.handle; // metadata method 265208
    var __condition22 = call_20.SkillControl;
    if (__condition22) goto L24;
L23:
return;
L24:
    Kyrios.Actor.ActorLinker call_25 = a1.handle; // metadata method 265208
    Assets.Scripts.GameLogic.SkillSlot call_28 = call_25.SkillControl.GetSkillSlot(12); // metadata method 79982
    v1 = call_28;
    var __condition31 = v1;
    if (__condition31) goto L33;
L32:
return;
L33:
    var call_34 = M00027_Helper(a0); // VM call; one return from target VM Ret operand
    var __condition35 = call_34;
    if (__condition35) goto L38;
L36:
    var __edge3_0 = null;
    __stack0 = __edge3_0;
    goto L42;   // 42
L38:
    var call_39 = M00027_Helper(a0); // VM call; one return from target VM Ret operand
    Assets.Scripts.GameSystem.SkillButton call_41 = call_39.GetButton(12); // metadata method 64845
    var __edge4_0 = call_41;
    __stack0 = __edge4_0;
L42:
    v2 = __stack0;
    var __condition44 = v2;
    if (!__condition44) goto L48;
L45:
    var __edge5_0 = v2.bDeactiveFlag;
    __stack0 = __edge5_0;
    goto L49;   // 49
L48:
    var __edge6_0 = 0;
    __stack0 = __edge6_0;
L49:
    v3 = __stack0;
    System.Boolean call_51 = v1.IsHide; // metadata method 77904
    var __condition52 = call_51;
    if (__condition52) goto L56;
L53:
    var __condition54 = v3;
    if (__condition54) goto L56;
L55:
return;
L56:
    a0.OnSkillSlotStatusChange(12, 0, 0); // metadata: void
return;
