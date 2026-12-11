// HeroSkin_1 / refreshFriendInfo: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00021_refreshFriendInfo.ifx.
// CFG: M00021_refreshFriendInfo.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.MatchingTeamPlayerView::refreshFriendInfo(System.Int32, Assets.Scripts.GameSystem.TeamMember)
// VM arguments: Assets.Scripts.GameSystem.MatchingTeamPlayerView a0, System.Int32 a1, Assets.Scripts.GameSystem.TeamMember a2
// ──────────────────────────────────────────────────────────
// block 21 · 589 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v12 = default(Assets.Scripts.UI.stUIEventParams);
    v24 = default(Assets.Scripts.UI.stUIEventParams);
    System.Boolean call_6 = bq.TsHotfixCommonHelper.CheckNeedHot(18119); // metadata method 142901
    var __condition7 = call_6;
    if (!__condition7) goto L32;
L8:
    System.Boolean call_27 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(18119, ref v6, ref v7, a0, "io", ((U)&a1), a2, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142904
    var __condition28 = call_27;
    if (!__condition28) goto L32;
L29:
    var __condition30 = v6;
    if (!__condition30) goto L32;
L31:
return;
L32:
    Assets.Scripts.GameSystem.CMatchingSystem call_32 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.GetInstance(); // metadata method 265051
    v0 = call_32.teamInfo;
    System.Boolean call_37 = v0.IsSelfMember(a2); // metadata method 58019
    v1 = call_37;
    System.Boolean call_40 = v0.IsTeamMasterWithSelf(); // metadata method 58021
    /*pop*/ call_40;
    v2 = v0.bSelfSet;
    Assets.Scripts.GameSystem.IFriendController call_45 = Assets.Scripts.GameSystem.UISys.CFriendController; // metadata method 53253
    Assets.Scripts.GameSystem.IFriendModel call_46 = call_45.model; // metadata method 53654
    System.Boolean call_53 = call_46.IsFriend(a2.uID.ullUid, a2.uID.iLogicWorldId); // metadata method 53701
    v3 = call_53;
    var __condition56 = v3;
    if (__condition56) goto L63;
L57:
    Assets.Scripts.GameSystem.CInviteSystem call_57 = Singleton<Assets.Scripts.GameSystem.CInviteSystem>.GetInstance(); // metadata method 265051
    System.String call_61 = call_57.GetInviteGuildMemberName(a2.uID.ullUid); // metadata method 59247
    var __edge0_0 = call_61;
    __stack0 = __edge0_0;
    goto L71;   // 71
L63:
    Assets.Scripts.GameSystem.CInviteSystem call_63 = Singleton<Assets.Scripts.GameSystem.CInviteSystem>.GetInstance(); // metadata method 265051
    System.String call_70 = call_63.GetInviteFriendName(a2.uID.ullUid, a2.uID.iLogicWorldId); // metadata method 59246
    var __edge1_0 = call_70;
    __stack0 = __edge1_0;
L71:
    v4 = __stack0;
    var __condition74 = a2.TeamUpPrivateInfo;
    if (!__condition74) goto L156;
L75:
    var __condition77 = v0.TeamUpPublicInfo;
    if (!__condition77) goto L164;
L78:
    Assets.Scripts.GameSystem.TeamMember call_79 = v0.GetMasterMemberInfo(); // metadata method 58020
    v8 = call_79;
    var __condition83 = v8.TeamUpPrivateInfo;
    if (!__condition83) goto L90;
L84:
    var __edge2_0 = (v8.TeamUpPrivateInfo.dwPostfixID == 0);
    __stack0 = __edge2_0;
    goto L91;   // 91
L90:
    var __edge3_0 = 0;
    __stack0 = __edge3_0;
L91:
    v9 = __stack0;
    System.Boolean call_93 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    var __condition94 = call_93;
    if (__condition94) goto L97;
L95:
    var __edge4_0 = v4;
    __stack0 = __edge4_0;
    goto L99;   // 99
L97:
    var __edge5_0 = a2.MemberName;
    __stack0 = __edge5_0;
L99:
    v4 = __stack0;
    var __condition101 = v1;
    if (!__condition101) goto L124;
L102:
    var __condition103 = v2;
    if (__condition103) goto L124;
L104:
    var __condition105 = v9;
    if (!__condition105) goto L116;
L106:
    var __condition107 = v1;
    if (!__condition107) goto L116;
L108:
    a0.m_LastdwPrefixID = v0.TeamUpPublicInfo.dwPrefixID;
    a0.m_LastdwPostfixID = 0;
L116:
    System.String call_121 = Assets.Scripts.GameSystem.CTeamUpSystem.GetTeamUpFullNickName(a0.m_LastdwPrefixID, a0.m_LastdwPostfixID, v4); // metadata method 59051
    v4 = call_121;
    goto L164;   // 164
L124:
    var __condition125 = v9;
    if (!__condition125) goto L134;
L126:
    System.String call_131 = Assets.Scripts.GameSystem.CTeamUpSystem.GetTeamUpFullNickName(v0.TeamUpPublicInfo.dwPrefixID, 0, v4); // metadata method 59051
    v4 = call_131;
    goto L143;   // 143
L134:
    System.String call_141 = Assets.Scripts.GameSystem.CTeamUpSystem.GetTeamUpFullNickName(v0.TeamUpPublicInfo.dwPrefixID, a2.TeamUpPrivateInfo.dwPostfixID, v4); // metadata method 59051
    v4 = call_141;
L143:
    var __condition144 = v1;
    if (!__condition144) goto L164;
L145:
    a0.m_LastdwPrefixID = v0.TeamUpPublicInfo.dwPrefixID;
    a0.m_LastdwPostfixID = a2.TeamUpPrivateInfo.dwPostfixID;
    goto L164;   // 164
L156:
    var __condition157 = v1;
    if (!__condition157) goto L164;
L158:
    a0.m_LastdwPrefixID = 0;
    a0.m_LastdwPostfixID = 0;
L164:
    var __condition165 = v3;
    if (!__condition165) goto L178;
L166:
    System.Boolean call_167 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    var __condition168 = call_167;
    if (__condition168) goto L171;
L169:
    var __edge6_0 = v4;
    __stack0 = __edge6_0;
    goto L173;   // 173
L171:
    var __edge7_0 = a2.MemberName;
    __stack0 = __edge7_0;
L173:
    v4 = __stack0;
    System.String call_176 = System.String.Format("<color=#bbc9fe>{0}</color>", v4); // metadata method 186093
    v4 = call_176;
L178:
    System.Boolean call_181 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    var __condition182 = call_181;
    var __edge8_0 = a0.txtPlayerName;
    __stack0 = __edge8_0;
    if (__condition182) goto L185;
L183:
    var __edge9_0 = __stack0;
    var __edge9_1 = v4;
    __stack0 = __edge9_0;
    __stack1 = __edge9_1;
    goto L187;   // 187
L185:
    var __edge10_0 = __stack0;
    var __edge10_1 = a2.MemberName;
    __stack0 = __edge10_0;
    __stack1 = __edge10_1;
L187:
    __stack0.text = __stack1; // metadata: void
    a0.SetPlayerNameColor(a2); // metadata: void
    System.Boolean call_194 = UnityEngine.Object.op_Inequality(a0.addFriend, null); // metadata method 234810
    var __condition195 = call_194;
    if (!__condition195) goto L235;
L196:
    var __condition197 = v3;
    if (__condition197) goto L202;
L198:
    var __edge11_0 = (v1 == 0);
    __stack0 = __edge11_0;
    goto L203;   // 203
L202:
    var __edge12_0 = 0;
    __stack0 = __edge12_0;
L203:
    v10 = __stack0;
    GameObjectExtension.CustomSetActive(a0.addFriend, v10); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIMiniEventScript call_210 = a0.addFriend.GetComponent<Assets.Scripts.UI.OLDSYS_CUIMiniEventScript>(); // metadata method 234596
    v11 = call_210;
    System.Boolean call_214 = UnityEngine.Object.op_Inequality(null, v11); // metadata method 234810
    var __condition215 = call_214;
    if (!__condition215) goto L235;
L216:
    var __condition217 = v10;
    if (!__condition217) goto L235;
L218:
    v12 = default(Assets.Scripts.UI.stUIEventParams);
    &v12.commonUInt64Param1 = a2.uID.ullUid;
    &v12.commonUInt32Param1 = a2.uID.iLogicWorldId;
    v11.SetUIEvent(1, 319, v12); // metadata: void
L235:
    UnityEngine.GameObject call_237 = a0.Head.gameObject; // metadata method 234520
    Assets.Scripts.UI.OLDSYS_CUIEventScript call_238 = call_237.GetComponent<Assets.Scripts.UI.OLDSYS_CUIEventScript>(); // metadata method 234596
    v5 = call_238;
    var __condition241 = v1;
    if (!__condition241) goto L293;
L242:
    var call_242 = M00022_Helper(); // VM call; one return from target VM Ret operand
    var __condition243 = call_242;
    if (__condition243) goto L473;
L244:
    Assets.Scripts.GameSystem.CRoleInfoManager call_244 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_245 = call_244.GetMasterRoleInfo(); // metadata method 68740
    v13 = call_245;
    var __condition248 = v13;
    if (!__condition248) goto L288;
L249:
    v14 = null;
    var __condition253 = a2.TeamUpPrivateInfo;
    if (!__condition253) goto L278;
L254:
    System.String call_258 = Assets.Scripts.GameSystem.CTeamUpSystem.GetTeamUpHeadIconPathByID(a2.TeamUpPrivateInfo.dwHeadID, 1); // metadata method 59088
    v14 = call_258;
    var __condition261 = v14;
    if (!__condition261) goto L278;
L262:
    var __condition264 = a0.m_lastHeadUrl;
    if (!__condition264) goto L270;
L265:
    System.Boolean call_268 = a0.m_lastHeadUrl.Equals(v14); // metadata method 186068
    var __condition269 = call_268;
    if (__condition269) goto L278;
L270:
    GameObjectExtension.CustomSetActive(a0.CustomHeadEffect, 0); // metadata: void
    GameObjectExtension.CustomSetActive(a0.CustomHeadEffect, 1); // metadata: void
L278:
    a0.m_lastHeadUrl = v14;
    a0.Head.SetHead(v13, a0.m_lastHeadUrl); // metadata: void
    goto L473;   // 473
L288:
    System.Boolean call_290 = SGameLog/*static*/.error("Master Role info is NULL!!!"); // metadata method 249775
    /*pop*/ call_290;
    goto L473;   // 473
L293:
    v15 = a2.HeadIcon;
    v16 = a2.HeadFrameId;
    v17 = a2.HeadPendantId;
    v18 = a2.SwitchHeadPendant;
    Assets.Scripts.GameSystem.IFriendController call_305 = Assets.Scripts.GameSystem.UISys.CFriendController; // metadata method 53253
    Assets.Scripts.GameSystem.IFriendModel call_306 = call_305.model; // metadata method 53654
    System.Boolean call_313 = call_306.IsGameFriend(a2.uID.ullUid, a2.uID.iLogicWorldId); // metadata method 53702
    v19 = call_313;
    Assets.Scripts.GameSystem.IFriendController call_315 = Assets.Scripts.GameSystem.UISys.CFriendController; // metadata method 53253
    Assets.Scripts.GameSystem.IFriendModel call_316 = call_315.model; // metadata method 53654
    var __condition324 = v19;
    var __edge13_0 = call_316;
    var __edge13_1 = a2.uID.ullUid;
    var __edge13_2 = a2.uID.iLogicWorldId;
    __stack0 = __edge13_0;
    __stack1 = __edge13_1;
    __stack2 = __edge13_2;
    if (__condition324) goto L327;
L325:
    var __edge14_0 = __stack0;
    var __edge14_1 = __stack1;
    var __edge14_2 = __stack2;
    var __edge14_3 = 6;
    __stack0 = __edge14_0;
    __stack1 = __edge14_1;
    __stack2 = __edge14_2;
    __stack3 = __edge14_3;
    goto L328;   // 328
L327:
    var __edge15_0 = __stack0;
    var __edge15_1 = __stack1;
    var __edge15_2 = __stack2;
    var __edge15_3 = 1;
    __stack0 = __edge15_0;
    __stack1 = __edge15_1;
    __stack2 = __edge15_2;
    __stack3 = __edge15_3;
L328:
    CSProtocol.COMDT_FRIEND_INFO call_328 = __stack0.getFriendByUidAndLogicWorldID(__stack1, __stack2, __stack3); // metadata method 53705
    v20 = call_328;
    var __condition331 = v20;
    if (!__condition331) goto L336;
L332:
    System.String call_334 = StringHelper.UTF8BytesToString(ref v20.szHeadUrl); // metadata method 265080
    v15 = call_334;
L336:
    var __condition338 = a2.TeamUpPrivateInfo;
    if (!__condition338) goto L367;
L339:
    System.String call_343 = Assets.Scripts.GameSystem.CTeamUpSystem.GetTeamUpHeadIconPathByID(a2.TeamUpPrivateInfo.dwHeadID, 1); // metadata method 59088
    v23 = call_343;
    var __condition346 = v23;
    if (!__condition346) goto L349;
L347:
    v15 = v23;
L349:
    var __condition350 = v23;
    if (!__condition350) goto L367;
L351:
    var __condition353 = a0.m_lastHeadUrl;
    if (!__condition353) goto L359;
L354:
    System.Boolean call_357 = a0.m_lastHeadUrl.Equals(v23); // metadata method 186068
    var __condition358 = call_357;
    if (__condition358) goto L367;
L359:
    GameObjectExtension.CustomSetActive(a0.CustomHeadEffect, 0); // metadata: void
    GameObjectExtension.CustomSetActive(a0.CustomHeadEffect, 1); // metadata: void
L367:
    a0.m_lastHeadUrl = v15;
    v21 = 0;
    Assets.Scripts.GameSystem.IFriendController call_372 = Assets.Scripts.GameSystem.UISys.CFriendController; // metadata method 53253
    Assets.Scripts.GameSystem.IFriendModel call_373 = call_372.model; // metadata method 53654
    System.Boolean call_380 = call_373.IsFriend(a2.uID.ullUid, a2.uID.iLogicWorldId); // metadata method 53701
    var __condition381 = call_380;
    if (!__condition381) goto L385;
L382:
    v21 = a2.GameVipLevel;
L385:
    a0.Head.SetHead(a0.m_lastHeadUrl, v16, v17, v21, v18); // metadata: void
    Assets.Scripts.GameSystem.CMatchingSystem call_396 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.GetInstance(); // metadata method 265051
    CSProtocol.COM_BATTLE_MAP_TYPE call_397 = call_396.CurrentMatchingMapType; // metadata method 58039
    bq.impl.param_wrapper call_398 = bq.impl.param_wrapper.op_Implicit(call_397); // metadata method 250000
    System.Boolean call_399 = SGameLog/*static*/.info("CurrentMatchingMapType：{0}", call_398); // metadata method 249780
    /*pop*/ call_399;
    Assets.Scripts.GameSystem.CMatchingSystem call_401 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.GetInstance(); // metadata method 265051
    CSProtocol.COM_BATTLE_MAP_TYPE call_402 = call_401.CurrentMatchingMapType; // metadata method 58039
    v22 = (call_402 == 8);
    bq.impl.param_wrapper call_409 = bq.impl.param_wrapper.op_Implicit(v22); // metadata method 249991
    System.Boolean call_410 = SGameLog/*static*/.info("isPlentyMode = {0}", call_409); // metadata method 249780
    /*pop*/ call_410;
    System.Boolean call_414 = UnityEngine.Object.op_Inequality(v5, null); // metadata method 234810
    var __condition415 = call_414;
    if (!__condition415) goto L473;
L416:
    var __condition417 = v22;
    if (__condition417) goto L473;
L418:
    v5.enabled = 0; // metadata: void
    v5.enabled = 1; // metadata: void
    v24 = default(Assets.Scripts.UI.stUIEventParams);
    &v24.commonUInt64Param1 = a2.uID.ullUid;
    &v24.commonUInt32Param1 = a2.uID.iLogicWorldId;
    v5.SetUIEvent(2, 33405, v24); // metadata: void
    v5.SetUIEvent(3, 33403); // metadata: void
    v5.SetUIEvent(4, 33404); // metadata: void
    a0.btnShow.enabled = 0; // metadata: void
    a0.btnShow.enabled = 1; // metadata: void
    a0.btnShow.SetUIEvent(2, 33405, v24); // metadata: void
    a0.btnShow.SetUIEvent(3, 33403); // metadata: void
    a0.btnShow.SetUIEvent(4, 33404); // metadata: void
L473:
    System.Boolean call_475 = UnityEngine.Object.op_Inequality(v5, null); // metadata method 234810
    var __condition476 = call_475;
    if (!__condition476) goto L496;
L477:
    v5.m_onClickEventID = 468;
    &v5.m_onClickEventParams.commonUInt64Param1 = a2.uID.ullUid;
    &v5.m_onClickEventParams.tag2 = a2.uID.iLogicWorldId;
    &v5.m_onClickEventParams.tag3 = a1;
L496:
    var __condition499 = a2.IntimacyFriendType <= 0;
    if (__condition499) goto L580;
L500:
    UnityEngine.GameObject call_502 = a0.imgFriendRelationIcon.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_502, 1); // metadata: void
    ResCore.DLC.DLCDownloaderMgrImp call_505 = ResCore.DLC.DLCDownloaderMgrImp.instance; // metadata method 246518
    System.Boolean call_508 = Assets.Scripts.GameSystem.DLCDowloanderMgrExten.IsTypedDLCDownload(call_505, FriendRelation/*static*/, 0); // metadata method 73168
    v25 = call_508;
    bq.impl.param_wrapper call_515 = bq.impl.param_wrapper.op_Implicit(a2.uID.ullUid); // metadata method 250003
    bq.impl.param_wrapper call_518 = bq.impl.param_wrapper.op_Implicit(a2.IntimacyFriendType); // metadata method 250000
    bq.impl.param_wrapper call_521 = bq.impl.param_wrapper.op_Implicit(a2.IntimacyFriendShowLevel); // metadata method 250001
    bq.impl.param_wrapper call_523 = bq.impl.param_wrapper.op_Implicit(v25); // metadata method 249991
    bq.impl.param_wrapper call_526 = bq.impl.param_wrapper.op_Implicit(a2.MemberName); // metadata method 249992
    System.Boolean call_527 = SGameLog/*static*/.info("sundy:亲密显示UI变化, ullUid={0}, IntimacyFriendType={1}, IntimacyFriendShowLevel={2},download={3},name={4}", call_515, call_518, call_521, call_523, call_526); // metadata method 249808
    /*pop*/ call_527;
    var __condition530 = v25;
    if (!__condition530) goto L549;
L531:
    ComponentExt.CustomSetActive(a0.imgFriendRelationLevelBg, 1); // metadata: void
    Assets.Scripts.GameSystem.CUICommonSystem.SethRelationLevelBg(a0.imgFriendRelationLevelBg, a2.IntimacyFriendType); // metadata: void
    Assets.Scripts.GameSystem.CUICommonSystem.SetRelationIconByType(a0.imgFriendRelationIcon, a2.IntimacyFriendType, a2.IntimacyFriendShowLevel, 1); // metadata: void
    goto L560;   // 560
L549:
    ComponentExt.CustomSetActive(a0.imgFriendRelationLevelBg, 0); // metadata: void
    Assets.Scripts.GameSystem.CUICommonSystem.SetRelationIconByType(a0.imgFriendRelationIcon, a2.IntimacyFriendType, 1, 1); // metadata: void
L560:
    var __condition563 = a2.IntimacyFriendShowLevel <u 1;
    if (__condition563) goto L571;
L564:
    System.String call_568 = a2.IntimacyFriendShowLevel.ToString(); // metadata method 188426
    a0.txtFriendRelationLevel.text = call_568; // metadata: void
    goto L585;   // 585
L571:
    a0.txtFriendRelationLevel.text = ""; // metadata: void
    ComponentExt.CustomSetActive(a0.imgFriendRelationLevelBg, 0); // metadata: void
    goto L585;   // 585
L580:
    UnityEngine.GameObject call_582 = a0.imgFriendRelationIcon.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_582, 0); // metadata: void
L585:
    a0.ShowMiniRaceCampIncon(ref a2); // metadata: void
return;
