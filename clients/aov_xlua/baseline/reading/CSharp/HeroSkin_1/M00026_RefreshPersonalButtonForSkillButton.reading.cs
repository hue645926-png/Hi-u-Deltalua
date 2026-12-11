// HeroSkin_1 / RefreshPersonalButtonForSkillButton: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00026_RefreshPersonalButtonForSkillButton.ifx.
// CFG: M00026_RefreshPersonalButtonForSkillButton.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.PersonalButton::RefreshPersonalButtonForSkillButton(System.Boolean)
// VM arguments: Assets.Scripts.GameSystem.PersonalButton a0, System.Boolean a1
// ──────────────────────────────────────────────────────────
// block 26 · 146 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_3 = a0.m_refFightForm.GetSkillBtnFormScript(); // metadata method 65697
    v0 = call_3;
    System.Boolean call_7 = UnityEngine.Object.op_Equality(null, v0); // metadata method 234809
    var __condition8 = call_7;
    if (!__condition8) goto L14;
L9:
    System.Boolean call_11 = SGameLog/*static*/.error("PresonalButton::RefreshPersonalButtonForSkillButton:: Failed, _formSkillBtnScript is null"); // metadata method 249775
    /*pop*/ call_11;
return;
L14:
    var call_16 = M00027_Helper(a0.m_refFightForm); // VM call; one return from target VM Ret operand
    var __dup17 = call_16;
    Assets.Scripts.GameSystem.SkillButton call_19 = __dup17.GetButton(0); // metadata method 64845
    v1 = call_19;
    a0.RefreshPersonalButtonForSkillButton(v1, a1); // metadata: void
    var __condition26 = a1;
    var __edge0_0 = __dup17;
    __stack0 = __edge0_0;
    if (!__condition26) goto L30;
L27:
    v1.PreloadPersonalButton(1); // metadata: void
L30:
    var __dup30 = __stack0;
    Assets.Scripts.GameSystem.AttackButton call_33 = __dup30.GetAttackButton(v0, 8); // metadata method 64847
    v2 = call_33;
    a0.RefreshPersonalButtonForSkillButton(v2, a1); // metadata: void
    var __dup39 = __dup30;
    Assets.Scripts.GameSystem.AttackButton call_42 = __dup39.GetAttackButton(v0, 15); // metadata method 64847
    v3 = call_42;
    a0.RefreshPersonalButtonForSkillButton(v3, a1); // metadata: void
    var __dup48 = __dup39;
    Assets.Scripts.GameSystem.AttackButton call_51 = __dup48.GetAttackButton(v0, 16); // metadata method 64847
    v4 = call_51;
    a0.RefreshPersonalButtonForSkillButton(v4, a1); // metadata: void
    var __dup57 = __dup48;
    Assets.Scripts.GameSystem.AttackButton call_60 = __dup57.GetAttackButton(v0, 18); // metadata method 64847
    v5 = call_60;
    a0.RefreshPersonalButtonForSkillButton(v5, a1); // metadata: void
    var __dup66 = __dup57;
    Assets.Scripts.GameSystem.SkillButton call_68 = __dup66.GetButton(1); // metadata method 64845
    v6 = call_68;
    a0.RefreshPersonalButtonForSkillButton(v6, a1); // metadata: void
    var __dup74 = __dup66;
    Assets.Scripts.GameSystem.SkillButton call_76 = __dup74.GetButton(2); // metadata method 64845
    v7 = call_76;
    a0.RefreshPersonalButtonForSkillButton(v7, a1); // metadata: void
    var __dup82 = __dup74;
    Assets.Scripts.GameSystem.SkillButton call_84 = __dup82.GetButton(3); // metadata method 64845
    v8 = call_84;
    a0.RefreshPersonalButtonForSkillButton(v8, a1); // metadata: void
    var __dup90 = __dup82;
    Assets.Scripts.GameSystem.SkillButton call_92 = __dup90.GetButton(13); // metadata method 64845
    v9 = call_92;
    a0.RefreshPersonalButtonForSkillButton(v9, a1); // metadata: void
    var __dup98 = __dup90;
    Assets.Scripts.GameSystem.SkillButton call_100 = __dup98.GetButton(4); // metadata method 64845
    v10 = call_100;
    a0.RefreshPersonalButtonForSkillButton(v10, a1); // metadata: void
    var __dup106 = __dup98;
    Assets.Scripts.GameSystem.SkillButton call_108 = __dup106.GetButton(5); // metadata method 64845
    v11 = call_108;
    a0.RefreshPersonalButtonForSkillButton(v11, a1); // metadata: void
    var __dup114 = __dup106;
    Assets.Scripts.GameSystem.SkillButton call_116 = __dup114.GetButton(6); // metadata method 64845
    v12 = call_116;
    a0.RefreshPersonalButtonForSkillButton(v12, a1); // metadata: void
    var __dup122 = __dup114;
    Assets.Scripts.GameSystem.SkillButton call_124 = __dup122.GetButton(9); // metadata method 64845
    v13 = call_124;
    a0.RefreshPersonalButtonForSkillButton(v13, a1); // metadata: void
    var __dup130 = __dup122;
    Assets.Scripts.GameSystem.SkillButton call_132 = __dup130.GetButton(11); // metadata method 64845
    v14 = call_132;
    a0.RefreshPersonalButtonForSkillButton(v14, a1); // metadata: void
    Assets.Scripts.GameSystem.SkillButton call_139 = __dup130.GetButton(15); // metadata method 64845
    v15 = call_139;
    a0.RefreshPersonalButtonForSkillButton(v15, a1); // metadata: void
return;
