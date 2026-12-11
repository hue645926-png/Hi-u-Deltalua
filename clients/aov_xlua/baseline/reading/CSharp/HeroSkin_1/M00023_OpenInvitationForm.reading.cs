// HeroSkin_1 / OpenInvitationForm: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00023_OpenInvitationForm.ifx.
// CFG: M00023_OpenInvitationForm.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CInviteSystem::OpenInvitationForm(System.Boolean, System.Int32, System.Boolean)
// VM arguments: Assets.Scripts.GameSystem.CInviteSystem a0, System.Boolean a1, System.Int32 a2, System.Boolean a3
// ──────────────────────────────────────────────────────────
// block 23 · 95 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(18402); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L32;
L4:
    System.Boolean call_27 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(18402, ref v2, ref v3, a0, "bib", ((U)&a1), ((U)&a2), ((U)&a3), null, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142906
    var __condition28 = call_27;
    if (!__condition28) goto L32;
L29:
    var __condition30 = v2;
    if (!__condition30) goto L32;
L31:
return;
L32:
    Assets.Scripts.UI.OLDSYS_CUIManager call_32 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_34 = call_32.GetForm(PATH_INVITATION_MSG_FORM/*static*/); // metadata method 44304
    v0 = call_34;
    System.Boolean call_38 = UnityEngine.Object.op_Equality(v0, null); // metadata method 234809
    var __condition39 = call_38;
    if (!__condition39) goto L75;
L40:
    System.Boolean call_42 = SGameLog/*static*/.info("没有get到邀请界面form，需要open"); // metadata method 249773
    /*pop*/ call_42;
    Assets.Scripts.UI.OLDSYS_CUIManager call_44 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_55 = call_44.OpenForm(PATH_INVITATION_MSG_FORM/*static*/, 0, 1, 0, null, 0, null, 0, null, 0); // metadata method 44278
    v0 = call_55;
    System.Boolean call_59 = UnityEngine.Object.op_Inequality(v0, null); // metadata method 234810
    var __condition60 = call_59;
    if (!__condition60) goto L79;
L61:
    UnityEngine.Transform call_62 = v0.transform; // metadata method 234519
    UnityEngine.Transform call_64 = call_62.Find("Panel/Right_TaskPanel"); // metadata method 235224
    v4 = call_64;
    System.Boolean call_68 = UnityEngine.Object.op_Inequality(v4, null); // metadata method 234810
    var __condition69 = call_68;
    if (!__condition69) goto L79;
L70:
    UnityEngine.GameObject call_71 = v4.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_71, 0); // metadata: void
    goto L79;   // 79
L75:
    System.Boolean call_77 = SGameLog/*static*/.info("已经get到了邀请界面form，无需open"); // metadata method 249773
    /*pop*/ call_77;
L79:
    var __dup80 = new System.Collections.Generic.Dictionary<System.String,System.Object>();
    __dup80.set_Item("type", "OpenInvitationForm"); // metadata: void
    System.String call_84 = NGame.MiniJSON.Json.Serialize(__dup80); // metadata method 143822
    v1 = call_84;
    com.tencent.pandora.Pandora call_86 = com.tencent.pandora.Pandora.Instance; // metadata method 32000
    call_86.DoJson(v1); // metadata: void
    a0.RefreshInvitationForm(a1, a2, a3); // metadata: void
return;
