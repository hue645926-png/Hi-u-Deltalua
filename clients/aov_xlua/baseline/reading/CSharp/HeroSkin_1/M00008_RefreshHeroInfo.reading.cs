// HeroSkin_1 / RefreshHeroInfo: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00008_RefreshHeroInfo.ifx.
// CFG: M00008_RefreshHeroInfo.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.PlayerSelectHeroItemView::RefreshHeroInfo(Assets.Scripts.GameSystem.MemberInfo)
// VM arguments: Assets.Scripts.GameSystem.PlayerSelectHeroItemView a0, Assets.Scripts.GameSystem.MemberInfo a1
// ──────────────────────────────────────────────────────────
// block 8 · 218 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = default(ResData.RES_LANE_TYPE);
    System.Boolean call_4 = bq.TsHotfixCommonHelper.CheckNeedHot(17512); // metadata method 142901
    var __condition5 = call_4;
    if (!__condition5) goto L28;
L6:
    System.Boolean call_23 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(17512, ref v4, ref v5, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
    var __condition24 = call_23;
    if (!__condition24) goto L28;
L25:
    var __condition26 = v4;
    if (!__condition26) goto L28;
L27:
return;
L28:
    Assets.Scripts.GameSystem.CHeroSelectNormalSystem call_28 = Singleton<Assets.Scripts.GameSystem.CHeroSelectNormalSystem>.instance; // metadata method 265050
    ResData.RES_LANE_TYPE call_30 = call_28.GetMemberRoadType(a1); // metadata method 55899
    v0 = call_30;
    v1 = a1.ChoiceHero[0].stBaseInfo.stCommonInfo.dwHeroID;
    System.Boolean call_43 = UnityEngine.Object.op_Inequality(a0.questionIcon, null); // metadata method 234810
    var __condition44 = call_43;
    if (!__condition44) goto L51;
L45:
    GameObjectExtension.CustomSetActive(a0.questionIcon, (v1 == 0)); // metadata: void
L51:
    System.Boolean call_54 = UnityEngine.Object.op_Inequality(a0.LaneGo, null); // metadata method 234810
    var __condition55 = call_54;
    if (!__condition55) goto L60;
L56:
    GameObjectExtension.CustomSetActive(a0.LaneGo, 0); // metadata: void
L60:
    System.Boolean call_63 = UnityEngine.Object.op_Inequality(a0.LaneWithoutHeroGo, null); // metadata method 234810
    var __condition64 = call_63;
    if (!__condition64) goto L69;
L65:
    GameObjectExtension.CustomSetActive(a0.LaneWithoutHeroGo, 0); // metadata: void
L69:
    System.Boolean call_72 = UnityEngine.Object.op_Inequality(a0.HeroIconImage, null); // metadata method 234810
    var __condition73 = call_72;
    if (!__condition73) goto L81;
L74:
    UnityEngine.GameObject call_76 = a0.HeroIconImage.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_76, (v1 >u 0)); // metadata: void
L81:
    a0.RefreshIsPrepare(a1); // metadata: void
    var __condition85 = v1;
    if (!__condition85) goto L104;
L86:
    System.Boolean call_88 = a0.SetMowen(a1); // metadata method 56115
    /*pop*/ call_88;
    a0.RefreshSelectRoadType(a0.LaneGo, a0.LaneImage, v0); // metadata: void
    Assets.Scripts.GameSystem.CHeroSelectBaseSystem.setHeroSkinImage(a0.HeroIconImage, a1, a0.m_belongedFormScript); // metadata: void
    goto L166;   // 166
L104:
    System.Boolean call_106 = UnityEngine.Object.op_Implicit(a0.MowenItem); // metadata method 234765
    var __condition107 = call_106;
    if (!__condition107) goto L113;
L108:
    UnityEngine.GameObject call_110 = a0.MowenItem.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_110, 0); // metadata: void
L113:
    Assets.Scripts.GameSystem.CHeroSelectBaseSystem call_113 = Singleton<Assets.Scripts.GameSystem.CHeroSelectBaseSystem>.instance; // metadata method 265050
    System.Boolean call_114 = call_113.IsMobaMode(); // metadata method 55319
    var __condition115 = call_114;
    if (!__condition115) goto L166;
L116:
    System.Boolean call_119 = bq.ccs.get_settings_value_bool("TNPC_ComputerHead", 0, 0); // metadata method 249709
    var __condition120 = call_119;
    if (__condition120) goto L129;
L121:
    a0.RefreshSelectRoadType(a0.LaneWithoutHeroGo, a0.LaneWithoutHeroImage, v0); // metadata: void
    goto L166;   // 166
L129:
    var __condition132 = a1.RoomMemberType !=u 2;
    if (__condition132) goto L159;
L133:
    Assets.Scripts.GameSystem.CHeroSelectBaseSystem call_133 = Singleton<Assets.Scripts.GameSystem.CHeroSelectBaseSystem>.instance; // metadata method 265050
    Assets.Scripts.GameSystem.RoomInfo call_134 = call_133.roomInfo; // metadata method 55317
    var __condition137 = call_134.roomAttrib.bWarmBattle;
    if (__condition137) goto L159;
L138:
    System.String call_142 = System.String.Concat(s_Sprite_System_HeroSelect_Dir/*static*/, "Img_ComputerHead"); // metadata method 186089
    Assets.Scripts.UI.ImageExtension.SetSprite(a0.HeroIconImage, call_142); // metadata: void
    System.Boolean call_147 = UnityEngine.Object.op_Inequality(a0.HeroIconImage, null); // metadata method 234810
    var __condition148 = call_147;
    if (!__condition148) goto L154;
L149:
    UnityEngine.GameObject call_151 = a0.HeroIconImage.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_151, 1); // metadata: void
L154:
    GameObjectExtension.CustomSetActive(a0.questionIcon, 0); // metadata: void
    goto L166;   // 166
L159:
    a0.RefreshSelectRoadType(a0.LaneWithoutHeroGo, a0.LaneWithoutHeroImage, v0); // metadata: void
L166:
    System.Boolean call_169 = UnityEngine.Object.op_Inequality(a0.LaneGo, null); // metadata method 234810
    var __condition170 = call_169;
    if (!__condition170) goto L175;
L171:
    System.Boolean call_173 = a0.LaneGo.activeSelf; // metadata method 234643
    var __edge0_0 = call_173;
    __stack0 = __edge0_0;
    goto L176;   // 176
L175:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L176:
    v2 = __stack0;
    System.Boolean call_180 = UnityEngine.Object.op_Inequality(a0.LaneWithoutHeroGo, null); // metadata method 234810
    var __condition181 = call_180;
    if (!__condition181) goto L186;
L182:
    System.Boolean call_184 = a0.LaneWithoutHeroGo.activeSelf; // metadata method 234643
    var __edge2_0 = call_184;
    __stack0 = __edge2_0;
    goto L187;   // 187
L186:
    var __edge3_0 = 0;
    __stack0 = __edge3_0;
L187:
    v3 = __stack0;
    var __condition191 = a0.last_afterShow == v2;
    if (__condition191) goto L200;
L192:
    var __condition195 = a0.last_beforeShow == v3;
    if (__condition195) goto L200;
L196:
    a0.replayRoadConflictTag = 1;
    goto L203;   // 203
L200:
    a0.replayRoadConflictTag = 0;
L203:
    a0.last_afterShow = v2;
    a0.last_beforeShow = v3;
    a0.SetHeroName(a1); // metadata: void
    var __condition214 = a0.needRefreshBattleGuessIcon;
    if (!__condition214) goto L217;
L215:
    a0.SetBattleGuessIconImg(); // metadata: void
L217:
return;
