// HeroSkin_1 / OnMatching_OpenConfirmBox: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00015_OnMatching_OpenConfirmBox.ifx.
// CFG: M00015_OnMatching_OpenConfirmBox.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CMatchingSystem::OnMatching_OpenConfirmBox(Assets.Scripts.UI.OLDSYS_CUIEvent)
// VM arguments: Assets.Scripts.GameSystem.CMatchingSystem a0, Assets.Scripts.UI.OLDSYS_CUIEvent a1
// ──────────────────────────────────────────────────────────
// block 15 · 678 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v16 = default(ResData.RES_ENTERTAINMENT_MAP_SUB_TYPE);
    v44 = default(Assets.Scripts.UI.stUIEventParams);
    v0 = new AnonymousStorey_0();
    v0.__anonField_0 = a0;
    System.Boolean call_11 = bq.TsHotfixCommonHelper.CheckNeedHot(17697); // metadata method 142901
    var __condition12 = call_11;
    if (!__condition12) goto L35;
L13:
    System.Boolean call_30 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(17697, ref v6, ref v7, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
    var __condition31 = call_30;
    if (!__condition31) goto L35;
L32:
    var __condition33 = v6;
    if (!__condition33) goto L35;
L34:
return;
L35:
    NewbieWeakGuideControl call_35 = Singleton<NewbieWeakGuideControl>.GetInstance(); // metadata method 265051
    var __condition37 = call_35.curWeakMainLineConf;
    if (!__condition37) goto L47;
L38:
    NewbieWeakGuideControl call_38 = Singleton<NewbieWeakGuideControl>.GetInstance(); // metadata method 265051
    var __condition42 = call_38.curWeakMainLineConf.dwID !=u 449;
    if (__condition42) goto L47;
L43:
    NewbieWeakGuideControl call_43 = Singleton<NewbieWeakGuideControl>.GetInstance(); // metadata method 265051
    call_43.Complete(449, 0); // metadata: void
L47:
    System.Double call_47 = UnityEngine.Time.realtimeSinceStartupAsDouble; // metadata method 235041
    v1 = call_47;
    v2 = "进入匹配倒计时界面";
    var __condition53 = a0.IsUseGM;
    if (!__condition53) goto L59;
L54:
    M00018_Helper(a0, a0.GMPlayerCount); // void from target VM Ret operand
    goto L66;   // 66
L59:
    System.Int32 call_64 = Assets.Scripts.GameSystem.CLevelCfgLogicManager.GetMapPlayerNum(a0.mapId, a0.mapType); // metadata method 68094
    M00018_Helper(a0, call_64); // void from target VM Ret operand
L66:
    Assets.Scripts.UI.OLDSYS_CUIEventManager call_66 = Singleton<Assets.Scripts.UI.OLDSYS_CUIEventManager>.instance; // metadata method 265050
    call_66.DispatchUIEvent(1501, 0, null); // metadata: void
    a0.ProcessTeamRoom2MatchEvent(); // metadata: void
    a0.confirmPlayerNum = 0;
    Assets.Scripts.GameSystem.CRoomSystem call_76 = Singleton<Assets.Scripts.GameSystem.CRoomSystem>.GetInstance(); // metadata method 265051
    v3 = call_76.roomInfo;
    M00019_Helper(a0, 1); // void from target VM Ret operand
    a0.LoadConfirm2v2Func = null;
    a0.MatchingView2v2Ctrl = null;
    Assets.Scripts.GameSystem.CMatchingSystem call_88 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.MatchingTeamWindowViewNew call_89 = call_88.GetTeamWindowView(); // metadata method 58225
    v4 = call_89;
    System.Boolean call_93 = UnityEngine.Object.op_Inequality(v4, null); // metadata method 234810
    var __condition94 = call_93;
    if (!__condition94) goto L99;
L95:
    v4.CloseReturnFlowRewardTips(); // metadata: void
    v4.CloseWanWuBoxRewardTips(); // metadata: void
L99:
    var __condition100 = v3;
    if (!__condition100) goto L624;
L101:
    System.Boolean call_102 = v3.IsFiveCamp(); // metadata method 59415
    System.Boolean call_104 = v3.IsPlentyMode(); // metadata method 59418
    /*pop*/ call_104;
    System.Boolean call_107 = v3.IsAutoChessMode(); // metadata method 59419
    v8 = call_107;
    System.Boolean call_110 = v3.IsMasterMatchingMode(); // metadata method 59420
    v9 = call_110;
    System.Boolean call_113 = v3.IsRaceMode(); // metadata method 59421
    v10 = call_113;
    System.Boolean call_116 = v3.IsMiniRaceMode(); // metadata method 59425
    v11 = call_116;
    System.Boolean call_119 = v3.Is2v2Mode(); // metadata method 59422
    v12 = call_119;
    System.Boolean call_122 = v3.IsGuangAn(); // metadata method 59424
    v13 = call_122;
    System.Boolean call_125 = v3.IsBossRush(); // metadata method 59423
    v14 = call_125;
    var __condition129 = (call_102 | v10);
    if (__condition129) goto L133;
L130:
    System.Boolean call_131 = v3.IsTinyArena(); // metadata method 59426
    var __condition132 = call_131;
    if (!__condition132) goto L160;
L133:
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_136 = a0.OpenSubForm(PATH_MATCHING_CONFIRMBOX_FiveCamp/*static*/, 0); // metadata method 58215
    v15 = call_136;
    Assets.Scripts.Sound.CSoundManager call_138 = MonoSingleton<Assets.Scripts.Sound.CSoundManager>.GetInstance(); // metadata method 94423
    System.UInt32 call_141 = call_138.PostEvent("Play_UI_Matching_Scrimmage_Suc", null); // metadata method 36996
    /*pop*/ call_141;
    Utility.VibrateHelper(); // metadata: void
    Assets.Scripts.GameSystem.CMatchingView.AddDynamicObjectForFiveCamp(v15); // metadata: void
    UnityEngine.GameObject call_147 = v15.gameObject; // metadata method 234520
    var call_149 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    Assets.Scripts.GameSystem.CMatchingView.InitConfirmBoxForFiveCamp(call_147, call_149, ref v3, v15); // metadata: void
    a0.SetMatchingConfirmTitle(v15, 1, 0, 0); // metadata: void
    goto L622;   // 622
L160:
    var __condition161 = v8;
    if (!__condition161) goto L188;
L162:
    System.Int32 call_165 = Assets.Scripts.Framework.GameDataMgr.GetEntertainmentSubType(v3.roomAttrib.dwMapId); // metadata method 47175
    v16 = call_165;
    Utility.VibrateHelper(); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_171 = a0.OpenSubForm(PATH_MATCHING_CONFIRMBOX_AUTOCHESS/*static*/, 0); // metadata method 58215
    v17 = call_171;
    a0.SetMatchingConfirmTitle(v17, 0, 0, 1); // metadata: void
    var call_181 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    Assets.Scripts.GameSystem.CMatchingView.InitAutoChessConfirmBox(v17, call_181, ref v3, (v16 == 10)); // metadata: void
    goto L622;   // 622
L188:
    var __condition189 = v9;
    if (!__condition189) goto L197;
L190:
    XLua.LuaEnv call_190 = Assets.LuaAdapter.LuaRoot.LuaEnv; // metadata method 36150
    XLua.LuaTable call_191 = call_190.NewTable(); // metadata method 257509
    v18 = call_191;
    Assets.LuaAdapter.CUILuaView.Open("AOV.MasterMatch.MasterMatchingConfirm", v18); // metadata: void
    goto L622;   // 622
L197:
    var __condition198 = v12;
    if (!__condition198) goto L202;
L199:
    a0.Load2v2ConfirmBoxPanel(); // metadata: void
    goto L622;   // 622
L202:
    var __condition203 = v13;
    if (!__condition203) goto L262;
L204:
    System.Boolean call_204 = Assets.Scripts.GameSystem.CUICommonSystem.GetCurrentDeviceIsLow(); // metadata method 48654
    v19 = call_204;
    Utility.VibrateHelper(); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIManager call_207 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    call_207.CloseAllFormExceptLobbyAndMatchingTeam(1); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_213 = a0.OpenSubForm(PATH_MATCHING_CONFIRMBOX/*static*/, 0); // metadata method 58215
    v20 = call_213;
    UnityEngine.GameObject call_216 = v20.gameObject; // metadata method 234520
    UnityEngine.GameObject call_218 = Utility.FindChild(call_216, "PanelDynamicBG"); // metadata method 835
    v21 = call_218;
    Assets.Scripts.GameSystem.CUICommonSystem call_220 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    UnityEngine.GameObject call_227 = call_220.LoadHolidayDynamic(v20, v21, "MatchingConfirmHolidayGuangAnBG", "MatchingConfirmHolidayGuangAnBG", 0, v19); // metadata method 48601
    /*pop*/ call_227;
    System.Int32 call_231 = UnityEngine.Time.frameCount; // metadata method 235038
    bq.impl.param_wrapper call_232 = bq.impl.param_wrapper.op_Implicit(call_231); // metadata method 250000
    System.Boolean call_233 = SGameLog/*static*/.info("加载光暗对决的特殊资源{0}", call_232); // metadata method 249780
    /*pop*/ call_233;
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_236 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v22 = call_236;
    System.Int32 call_242 = a0.checkTeamLaderGradeMax(v3.roomAttrib.bMapType); // metadata method 58119
    v23 = call_242;
    a0.SetMatchingConfirmTitle(null, 0, 0, 0); // metadata: void
    System.Boolean call_252 = UnityEngine.Object.op_Inequality(v22, null); // metadata method 234810
    var __condition253 = call_252;
    if (!__condition253) goto L622;
L254:
    var call_257 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    v22.InitHeroCampListInfo(v20, call_257, ref v3, v23); // metadata: void
    goto L622;   // 622
L262:
    var __condition263 = v14;
    if (!__condition263) goto L322;
L264:
    System.Boolean call_264 = Assets.Scripts.GameSystem.CUICommonSystem.GetCurrentDeviceIsLow(); // metadata method 48654
    v24 = call_264;
    Utility.VibrateHelper(); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIManager call_267 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    call_267.CloseAllFormExceptLobbyAndMatchingTeam(1); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_273 = a0.OpenSubForm(PATH_MATCHING_CONFIRMBOX/*static*/, 0); // metadata method 58215
    v25 = call_273;
    UnityEngine.GameObject call_276 = v25.gameObject; // metadata method 234520
    UnityEngine.GameObject call_278 = Utility.FindChild(call_276, "PanelDynamicBG"); // metadata method 835
    v26 = call_278;
    Assets.Scripts.GameSystem.CUICommonSystem call_280 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    UnityEngine.GameObject call_287 = call_280.LoadHolidayDynamic(v25, v26, "MatchingConfirmHolidayBossRushBG", "MatchingConfirmHolidayBossRushBG", 0, v24); // metadata method 48601
    /*pop*/ call_287;
    System.Int32 call_291 = UnityEngine.Time.frameCount; // metadata method 235038
    bq.impl.param_wrapper call_292 = bq.impl.param_wrapper.op_Implicit(call_291); // metadata method 250000
    System.Boolean call_293 = SGameLog/*static*/.info("加载BossRush的特殊资源{0}", call_292); // metadata method 249780
    /*pop*/ call_293;
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_296 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v27 = call_296;
    System.Int32 call_302 = a0.checkTeamLaderGradeMax(v3.roomAttrib.bMapType); // metadata method 58119
    v28 = call_302;
    a0.SetMatchingConfirmTitle(null, 0, 0, 0); // metadata: void
    System.Boolean call_312 = UnityEngine.Object.op_Inequality(v27, null); // metadata method 234810
    var __condition313 = call_312;
    if (!__condition313) goto L622;
L314:
    var call_317 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    v27.InitHeroCampListInfo(v25, call_317, ref v3, v28); // metadata: void
    goto L622;   // 622
L322:
    System.Int32 call_326 = a0.checkTeamLaderGradeMax(v3.roomAttrib.bMapType); // metadata method 58119
    v29 = call_326;
    System.Boolean call_328 = Assets.Scripts.GameSystem.CUICommonSystem.GetCurrentDeviceIsLow(); // metadata method 48654
    v30 = call_328;
    NewbieGuideManager call_330 = MonoSingleton<NewbieGuideManager>.GetInstance(); // metadata method 94423
    call_330.StopCurrentGuide(); // metadata: void
    NewbieGuideManager call_332 = MonoSingleton<NewbieGuideManager>.GetInstance(); // metadata method 94423
    System.UInt32[] call_334 = System.Array.Empty<System.UInt32>(); // metadata method 188860
    System.Boolean call_335 = call_332.CheckTriggerTime(39, call_334); // metadata method 7227
    var __condition336 = call_335;
    if (__condition336) goto L346;
L337:
    var __condition338 = ignoreAnim/*static*/;
    if (__condition338) goto L346;
L339:
    var __condition341 = a0.formMultiMatchingIsShowWhenMatchingSuc;
    if (!__condition341) goto L346;
L342:
    var __edge0_0 = (v11 == 0);
    __stack0 = __edge0_0;
    goto L347;   // 347
L346:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L347:
    Assets.Scripts.GameSystem.CMatchingSystem call_347 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.MatchingTeamWindowViewNew call_348 = call_347.GetTeamWindowView(); // metadata method 58225
    v31 = call_348;
    System.Boolean call_352 = UnityEngine.Object.op_Inequality(v31, null); // metadata method 234810
    var __condition353 = call_352;
    if (!__condition353) goto L356;
L354:
    v31.HideStarProtect(); // metadata: void
L356:
    var __condition356 = __stack0;
    if (!__condition356) goto L427;
L357:
    System.Boolean call_359 = UnityEngine.Object.op_Inequality(v31, null); // metadata method 234810
    var __condition360 = call_359;
    if (!__condition360) goto L427;
L361:
    System.Boolean call_363 = UnityEngine.Object.op_Implicit(v31.BGCtrl); // metadata method 234765
    var __condition364 = call_363;
    if (!__condition364) goto L427;
L365:
    System.Boolean call_368 = UnityEngine.Object.op_Implicit(v31.BGCtrl.DynamicNormalBigBgView); // metadata method 234765
    var __condition369 = call_368;
    if (!__condition369) goto L427;
L370:
    Assets.Scripts.UI.CUITimelineScript call_373 = v31.BGCtrl.DynamicNormalBigBgView.GetComponentInChildren<Assets.Scripts.UI.CUITimelineScript>(); // metadata method 234530
    System.Boolean call_375 = UnityEngine.Object.op_Inequality(call_373, null); // metadata method 234810
    var __condition376 = call_375;
    if (!__condition376) goto L427;
L377:
    Assets.Scripts.UI.OLDSYS_CUIManager call_377 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_379 = call_377.GetForm(PATH_MATCHING_MULTI/*static*/); // metadata method 44304
    v32 = call_379;
    v31.LoadMatchConfirmRes(v11); // metadata: void
    GameObjectExtension.CustomSetActive(v31.formBlocker, 1); // metadata: void
    v31.SetchatListShow(0); // metadata: void
    UnityEngine.Transform call_393 = v31.DynamicVipShareSkinInfoPanel.transform; // metadata method 234519
    ComponentExt.CustomSetActive(call_393, 0); // metadata: void
    v31.CloseReturnFlowRewardTips(); // metadata: void
    v31.CloseFriendApplyInvitePanel(); // metadata: void
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_401 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v33 = call_401;
    a0.SetMatchingConfirmTitle(null, 0, 0, 0); // metadata: void
    System.Boolean call_411 = UnityEngine.Object.op_Inequality(v33, null); // metadata method 234810
    var __condition412 = call_411;
    if (!__condition412) goto L420;
L413:
    var call_416 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    v33.InitHeroCampListInfo(v32, call_416, ref v3, v29); // metadata: void
L420:
    Assets.Scripts.GameSystem.CInviteSystem call_420 = Singleton<Assets.Scripts.GameSystem.CInviteSystem>.instance; // metadata method 265050
    call_420.SwitchClickable(0); // metadata: void
    CUIAnimSystem.BroadCastAnimEvent("MulltiMatching_ComeToMatchingConfirm", null); // metadata: void
    goto L620;   // 620
L427:
    System.Boolean call_429 = UnityEngine.Object.op_Inequality(v31, null); // metadata method 234810
    var __condition430 = call_429;
    if (!__condition430) goto L467;
L431:
    System.Boolean call_433 = UnityEngine.Object.op_Implicit(v31.BGCtrl); // metadata method 234765
    var __condition434 = call_433;
    if (!__condition434) goto L467;
L435:
    System.Boolean call_438 = UnityEngine.Object.op_Implicit(v31.BGCtrl.DynamicNormalBigBgView); // metadata method 234765
    var __condition439 = call_438;
    if (!__condition439) goto L467;
L440:
    UnityEngine.Animator call_443 = v31.BGCtrl.DynamicNormalBigBgView.GetComponent<UnityEngine.Animator>(); // metadata method 234523
    System.Boolean call_445 = UnityEngine.Object.op_Inequality(call_443, null); // metadata method 234810
    var __condition446 = call_445;
    if (__condition446) goto L454;
L447:
    UnityEngine.Animator call_450 = v31.BGCtrl.DynamicNormalBigBgView.GetComponentInChildren<UnityEngine.Animator>(); // metadata method 234530
    System.Boolean call_452 = UnityEngine.Object.op_Inequality(call_450, null); // metadata method 234810
    var __condition453 = call_452;
    if (!__condition453) goto L467;
L454:
    System.Collections.IEnumerator call_460 = a0.LoadConfirm(v31, v11, v30, v3, v29); // metadata method 58111
    v34 = call_460;
    Assets.Scripts.Framework.GameFramework call_462 = MonoSingleton<Assets.Scripts.Framework.GameFramework>.instance; // metadata method 94424
    UnityEngine.Coroutine call_464 = call_462.StartCoroutine(v34); // metadata method 234695
    /*pop*/ call_464;
    goto L620;   // 620
L467:
    Utility.VibrateHelper(); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIManager call_468 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    call_468.CloseAllFormExceptLobbyAndMatchingTeam(1); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_474 = a0.OpenSubForm(PATH_MATCHING_CONFIRMBOX/*static*/, 0); // metadata method 58215
    v35 = call_474;
    UnityEngine.GameObject call_477 = v35.gameObject; // metadata method 234520
    UnityEngine.GameObject call_479 = Utility.FindChild(call_477, "PanelDynamicBG"); // metadata method 835
    v36 = call_479;
    var __condition482 = v11;
    if (!__condition482) goto L494;
L483:
    Assets.Scripts.GameSystem.CUICommonSystem call_483 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    call_483.LoadMiniRaceDynamic(v35, v36, "MiniRaceMatching/MatchingConfirmHoliday", "MatchingConfirmHolidayBG", 0, v30); // metadata: void
    Assets.Scripts.GameSystem.CMatchingSystem.SwitchMiniRaceBgm(1); // metadata: void
    goto L617;   // 617
L494:
    var __condition495 = v13;
    if (!__condition495) goto L512;
L496:
    Assets.Scripts.GameSystem.CUICommonSystem call_496 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    UnityEngine.GameObject call_503 = call_496.LoadHolidayDynamic(v35, v36, "MatchingConfirmHolidayGuangAnBG", "MatchingConfirmHolidayGuangAnBG", 0, v30); // metadata method 48601
    /*pop*/ call_503;
    System.Int32 call_507 = UnityEngine.Time.frameCount; // metadata method 235038
    bq.impl.param_wrapper call_508 = bq.impl.param_wrapper.op_Implicit(call_507); // metadata method 250000
    System.Boolean call_509 = SGameLog/*static*/.info("加载光暗对决的特殊资源{0}", call_508); // metadata method 249780
    /*pop*/ call_509;
    goto L617;   // 617
L512:
    System.Boolean call_514 = SGameLog/*static*/.info("[CMatchingSystem] 这里开始加载氛围资源"); // metadata method 249773
    /*pop*/ call_514;
    Assets.Scripts.GameSystem.CUICommonSystem call_516 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    System.Int32 call_517 = call_516.GetTinyAppID(); // metadata method 48596
    v37 = call_517;
    Assets.Scripts.GameSystem.CUICommonSystem call_519 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    System.Int32 call_520 = call_519.GetHolidayFallbackID(); // metadata method 48600
    v38 = call_520;
    var __condition524 = v37 <= 2000;
    if (__condition524) goto L528;
L525:
    var __condition527 = v37 < 100000;
    if (__condition527) goto L532;
L528:
    var __edge2_0 = (v38 > 0);
    __stack0 = __edge2_0;
    goto L533;   // 533
L532:
    var __edge3_0 = 1;
    __stack0 = __edge3_0;
L533:
    var __condition533 = __stack0;
    if (!__condition533) goto L565;
L534:
    v0.__anonField_1 = v35;
    var call_539 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    v0.__anonField_2 = call_539;
    v0.__anonField_3 = v3;
    v0.__anonField_4 = v29;
    v39 = new System.Action(v0, 17);
    Assets.Scripts.GameSystem.CUICommonSystem call_551 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    UnityEngine.GameObject call_562 = call_551.TryLoadHolidayTinyResource(v35, v36, "MatchingConfirmHolidayBG", "MatchingConfirmHolidayBG", 0, v30, v39, v39, 1, v39); // metadata method 48703
    /*pop*/ call_562;
    goto L617;   // 617
L565:
    System.Boolean call_567 = SGameLog/*static*/.info("[CMatchingSystem] 非小应用模式，使用传统加载方式"); // metadata method 249773
    /*pop*/ call_567;
    Assets.Scripts.GameSystem.CUICommonSystem call_569 = Singleton<Assets.Scripts.GameSystem.CUICommonSystem>.GetInstance(); // metadata method 265051
    UnityEngine.GameObject call_576 = call_569.LoadHolidayDynamic(v35, v36, "MatchingConfirmHolidayBG", "MatchingConfirmHolidayBG", 0, v30); // metadata method 48601
    /*pop*/ call_576;
    a0.SetMatchingConfirmTitle(null, 0, 0, 0); // metadata: void
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_585 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v40 = call_585;
    System.Boolean call_591 = UnityEngine.Object.op_Inequality(v40, null); // metadata method 234810
    bq.impl.param_wrapper call_592 = bq.impl.param_wrapper.op_Implicit(call_591); // metadata method 249991
    System.Boolean call_593 = SGameLog/*static*/.info("[CMatchingSystem] GetMatchingConfirmBoxHolidayView返回: {0}", call_592); // metadata method 249780
    /*pop*/ call_593;
    System.Boolean call_597 = UnityEngine.Object.op_Inequality(v40, null); // metadata method 234810
    var __condition598 = call_597;
    if (!__condition598) goto L617;
L599:
    System.Boolean call_601 = SGameLog/*static*/.info("[CMatchingSystem] 准备调用InitHeroCampListInfo"); // metadata method 249773
    /*pop*/ call_601;
    /*pop*/ new System.Diagnostics.StackTrace(1);
    var call_609 = M00020_Helper(a0); // VM call; one return from target VM Ret operand
    v40.InitHeroCampListInfo(v35, call_609, ref v3, v29); // metadata: void
    System.Boolean call_615 = SGameLog/*static*/.info("[CMatchingSystem] InitHeroCampListInfo调用完成"); // metadata method 249773
    /*pop*/ call_615;
L617:
    CUIAnimSystem.BroadCastAnimEvent("MatchingConfirm_Come", null); // metadata: void
L620:
    Assets.Scripts.GameSystem.CMatchingSystem.SwitchHolidayBgm(v11); // metadata: void
L622:
    a0.ProcessLingBaoMatchSpecialStatus(); // metadata: void
L624:
    System.Double call_624 = UnityEngine.Time.realtimeSinceStartupAsDouble; // metadata method 235041
    v5 = (call_624 - v1);
    ApolloDataReport call_628 = Singleton<ApolloDataReport>.instance; // metadata method 265050
    call_628.CostReportAndProfiler(v2, (v5 * 1000.0), 0); // metadata: void
    System.Boolean call_636 = Assets.Scripts.GameSystem.CUICommonSystem.GetCurrentDeviceIsLow(); // metadata method 48654
    ResCore.DLC.DLCDownloaderMgrImp call_637 = ResCore.DLC.DLCDownloaderMgrImp.instance; // metadata method 246518
    System.Boolean call_640 = Assets.Scripts.GameSystem.DLCDowloanderMgrExten.IsTypedDLCDownload(call_637, Holiday/*static*/, 0); // metadata method 73168
    v41 = call_640;
    var __condition646 = ((call_636 == 0) & v41);
    if (!__condition646) goto L677;
L647:
    Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayView call_648 = Assets.Scripts.GameSystem.CMatchingSystem.GetMatchingConfirmBoxHolidayView(0); // metadata method 58175
    v42 = call_648;
    v43 = null;
    System.Boolean call_654 = UnityEngine.Object.op_Inequality(v42, null); // metadata method 234810
    var __condition655 = call_654;
    if (!__condition655) goto L665;
L656:
    v43 = v42.HeroSelectTransition;
    bq.impl.param_wrapper call_662 = bq.impl.param_wrapper.op_Implicit(v43); // metadata method 249992
    System.Boolean call_663 = SGameLog/*static*/.info("[HeroSelectTransition] 确认界面获取的 heroSelectTransition = {0}", call_662); // metadata method 249780
    /*pop*/ call_663;
L665:
    System.Boolean call_666 = System.String.IsNullOrEmpty(v43); // metadata method 186225
    var __condition667 = call_666;
    if (__condition667) goto L677;
L668:
    v44 = default(Assets.Scripts.UI.stUIEventParams);
    &v44.tagStr = v43;
    Assets.Scripts.UI.CUIEventManager call_673 = Singleton<Assets.Scripts.UI.CUIEventManager>.GetInstance(); // metadata method 265051
    call_673.DispatchUIEvent(-908513575, v44); // metadata: void
L677:
return;
