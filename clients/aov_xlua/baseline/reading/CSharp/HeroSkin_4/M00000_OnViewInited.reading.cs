// HeroSkin_4 / OnViewInited: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00000_OnViewInited.ifx.
// CFG: M00000_OnViewInited.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CUIHeroSelectChatControlWindow::OnViewInited()
// VM arguments: Assets.Scripts.GameSystem.CUIHeroSelectChatControlWindow a0
// ──────────────────────────────────────────────────────────
// block 0 · 34 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    a0.SetShowType(); // metadata: void
    System.Boolean call_5 = SGameLog/*static*/.info("--------------------Modify Auto order!"); // metadata method 249773
    /*pop*/ call_5;
    UnityEngine.Transform call_8 = a0.transform; // metadata method 234519
    UnityEngine.Transform call_10 = call_8.Find("BanpickHeroSelectPanelRoot/SoldierSkinSendPanel/SubContainer"); // metadata method 235224
    v0 = call_10;
    System.Boolean call_14 = UnityEngine.Object.op_Inequality(v0, null); // metadata method 234810
    var __condition15 = call_14;
    if (!__condition15) goto L20;
L16:
    Assets.Scripts.UI.OLDSYS_CUICanvasAutoOrder call_17 = v0.GetComponent<Assets.Scripts.UI.OLDSYS_CUICanvasAutoOrder>(); // metadata method 234523
    call_17.iOrderValue = 12;
L20:
    UnityEngine.Transform call_21 = a0.transform; // metadata method 234519
    UnityEngine.Transform call_23 = call_21.Find("BanpickHeroSelectPanelRoot/SoldierSkinSendPanel/SubContainer/bg/Image/Bg"); // metadata method 235224
    v1 = call_23;
    System.Boolean call_27 = UnityEngine.Object.op_Inequality(v1, null); // metadata method 234810
    var __condition28 = call_27;
    if (!__condition28) goto L33;
L29:
    Assets.Scripts.UI.OLDSYS_CUICanvasAutoOrder call_30 = v1.GetComponent<Assets.Scripts.UI.OLDSYS_CUICanvasAutoOrder>(); // metadata method 234523
    call_30.iOrderValue = 13;
L33:
return;
