// HeroSkin_1 / OnEnter: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00029_OnEnter.ifx.
// CFG: M00029_OnEnter.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.PVELoadingView::OnEnter()
// VM arguments: Assets.Scripts.GameSystem.PVELoadingView a0
// ──────────────────────────────────────────────────────────
// block 29 · 649 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(5968); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(5968, ref v11, ref v12, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v11;
    if (!__condition11) goto L13;
L12:
return;
L13:
    System.Boolean call_15 = SGameLog/*static*/.info("[PVELoadingView] OnEnter"); // metadata method 249773
    /*pop*/ call_15;
    Assets.LuaAdapter.LuaInteraction.CallStatic<System.Boolean>("AOV.Career.CareerSys", "SetIsClickJumpTo", 0); // metadata: void
    System.Boolean call_24 = UnityEngine.Object.op_Equality(a0.mLoadingEffect, null); // metadata method 234809
    var __condition25 = call_24;
    if (!__condition25) goto L51;
L26:
    UnityEngine.Transform call_28 = a0.form.transform; // metadata method 234519
    UnityEngine.Transform call_30 = call_28.Find("LowerBg/ProgressBar/Fill Area/Fill/Image"); // metadata method 235224
    v13 = call_30;
    System.Boolean call_34 = UnityEngine.Object.op_Inequality(v13, null); // metadata method 234810
    var __condition35 = call_34;
    if (!__condition35) goto L40;
L36:
    UnityEngine.RectTransform call_38 = v13.GetComponent<UnityEngine.RectTransform>(); // metadata method 234523
    a0.mLoadingEffect = call_38;
L40:
    UnityEngine.GameObject call_42 = a0.mLoadingEffect.gameObject; // metadata method 234520
    Assets.Scripts.GameLogic.BattleLogic call_43 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.instance; // metadata method 265050
    System.Boolean call_44 = call_43.IsNewbieGuideLevel11(); // metadata method 76721
    var __condition45 = call_44;
    var __edge0_0 = call_42;
    __stack0 = __edge0_0;
    if (!__condition45) goto L49;
L46:
    Assets.Scripts.GameLogic.CBattleGuideManager call_46 = Singleton<Assets.Scripts.GameLogic.CBattleGuideManager>.instance; // metadata method 265050
    System.Boolean call_47 = call_46.IsCombinedNewbieGuide(); // metadata method 81420
    var __edge1_0 = __stack0;
    var __edge1_1 = call_47;
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    goto L50;   // 50
L49:
    var __edge2_0 = __stack0;
    var __edge2_1 = 0;
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
L50:
    GameObjectExtension.CustomSetActive(__stack0, __stack1); // metadata: void
L51:
    System.Boolean call_54 = UnityEngine.Object.op_Equality(a0.mFillbar, null); // metadata method 234809
    var __condition55 = call_54;
    if (!__condition55) goto L70;
L56:
    UnityEngine.Transform call_58 = a0.form.transform; // metadata method 234519
    UnityEngine.Transform call_60 = call_58.Find("LowerBg/ProgressBar/Fill Area/Fill"); // metadata method 235224
    v14 = call_60;
    System.Boolean call_64 = UnityEngine.Object.op_Inequality(v14, null); // metadata method 234810
    var __condition65 = call_64;
    if (!__condition65) goto L70;
L66:
    UnityEngine.RectTransform call_68 = v14.GetComponent<UnityEngine.RectTransform>(); // metadata method 234523
    a0.mFillbar = call_68;
L70:
    Assets.Scripts.GameLogic.BattleLogic call_70 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameLogic.SLevelContext call_71 = call_70.GetCurLvelContext(); // metadata method 76715
    v0 = call_71;
    v1 = 0;
    v2 = "";
    v3 = 0;
    var __condition80 = v0;
    if (!__condition80) goto L168;
L81:
    var __condition84 = v0.GameType !=u 2;
    if (__condition84) goto L166;
L85:
    var __condition88 = v0.iLevelID !=u 1;
    if (__condition88) goto L96;
L89:
    v1 = 1;
    CTextManager call_91 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_93 = call_91.GetText("loadingtips_Tutorial_1"); // metadata method 10112
    v2 = call_93;
    goto L168;   // 168
L96:
    var __condition99 = v0.iLevelID !=u 3;
    if (__condition99) goto L107;
L100:
    v1 = 2;
    CTextManager call_102 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_104 = call_102.GetText("loadingtips_Tutorial_2"); // metadata method 10112
    v2 = call_104;
    goto L168;   // 168
L107:
    var __condition110 = v0.iLevelID == 8;
    if (__condition110) goto L115;
L111:
    var __condition114 = v0.iLevelID !=u 2013;
    if (__condition114) goto L122;
L115:
    v1 = 3;
    CTextManager call_117 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_119 = call_117.GetText("loadingtips_Tutorial_3"); // metadata method 10112
    v2 = call_119;
    goto L168;   // 168
L122:
    var __condition125 = v0.iLevelID == 6;
    if (__condition125) goto L134;
L126:
    var __condition129 = v0.iLevelID == 2011;
    if (__condition129) goto L134;
L130:
    var __condition133 = v0.iLevelID !=u 2012;
    if (__condition133) goto L141;
L134:
    v1 = 4;
    CTextManager call_136 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_138 = call_136.GetText("loadingtips_Tutorial_4"); // metadata method 10112
    v2 = call_138;
    goto L168;   // 168
L141:
    var __condition144 = v0.iLevelID == 7;
    if (__condition144) goto L149;
L145:
    var __condition148 = v0.iLevelID !=u 9;
    if (__condition148) goto L154;
L149:
    v1 = 5;
    v3 = 1;
    goto L168;   // 168
L154:
    var __condition157 = v0.iLevelID !=u 2010;
    if (__condition157) goto L163;
L158:
    v1 = 6;
    v2 = Empty/*static*/;
    goto L168;   // 168
L163:
    v1 = 1;
    goto L168;   // 168
L166:
    v1 = 1;
L168:
    v4 = a0.form.m_formWidgets[5];
    GameObjectExtension.CustomSetActive(v4, 0); // metadata: void
    UnityEngine.UI.Text call_182 = a0.form.m_formWidgets[1].GetComponent<UnityEngine.UI.Text>(); // metadata method 234596
    System.String call_185 = a0.GenerateRandomPveLoadingTips(v1); // metadata method 68981
    call_182.text = call_185; // metadata: void
    a0.OnSetProgress(0f); // metadata: void
    v5 = a0.form.m_formWidgets[4];
    v6 = null;
    var __condition200 = v1 == 5;
    if (__condition200) goto L221;
L201:
    System.String call_206 = System.String.Format("{0}{1}{2}", "ISPDiff/", "Dynamic/Loading/LoadingNotice", (object)v1); // metadata method 186095
    v6 = call_206;
    ResCore.CResourceManager call_208 = ResCore.CResourceManager.instance; // metadata method 246061
    System.Boolean call_213 = call_208.IsResourceFileReady(v6, 0, 0, null); // metadata method 246116
    var __condition214 = call_213;
    if (__condition214) goto L226;
L215:
    System.String call_218 = System.String.Format("{0}{1}", "UGUI/Form/System/", "PvE/Adv/HeroTrainingCamp"); // metadata method 186094
    v6 = call_218;
    goto L226;   // 226
L221:
    System.String call_224 = System.String.Format("{0}{1}", "UGUI/Form/System/", "PvE/Adv/HeroTrainingCamp"); // metadata method 186094
    v6 = call_224;
L226:
    Assets.Scripts.GameLogic.CBattleGuideManager call_226 = Singleton<Assets.Scripts.GameLogic.CBattleGuideManager>.instance; // metadata method 265050
    System.Boolean call_229 = call_226.isTrainCampLevel(v0.iLevelID); // metadata method 81421
    v7 = call_229;
    Assets.Scripts.GameLogic.BattleLogic call_231 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.instance; // metadata method 265050
    System.Boolean call_232 = call_231.IsNewbieGuideLevel11(); // metadata method 76721
    var __condition233 = call_232;
    if (!__condition233) goto L237;
L234:
    Assets.Scripts.GameLogic.CBattleGuideManager call_234 = Singleton<Assets.Scripts.GameLogic.CBattleGuideManager>.instance; // metadata method 265050
    System.Boolean call_235 = call_234.IsCombinedNewbieGuide(); // metadata method 81420
    var __edge3_0 = call_235;
    __stack0 = __edge3_0;
    goto L238;   // 238
L237:
    var __edge4_0 = 0;
    __stack0 = __edge4_0;
L238:
    var __condition240 = (__stack0 | v7);
    if (!__condition240) goto L243;
L241:
    v6 = "ISPDiff/Dynamic/Loading/NewbieGuideLevel11";
L243:
    UnityEngine.Transform call_245 = a0.form.transform; // metadata method 234519
    UnityEngine.Transform call_247 = call_245.Find("ImgCDN"); // metadata method 235224
    v8 = call_247;
    Kyrios.VHostLogic call_249 = Kyrios.KyriosFramework.hostLogic; // metadata method 20206
    var call_250 = M00030_Helper(call_249); // VM call; one return from target VM Ret operand
    v9 = call_250.CaptainId;
    NucleusDrive.DataCenter.Table.Generic.KeyValueDataMap<System.UInt32,ResData.ResHeroCfgInfo> call_253 = Assets.Scripts.Framework.GameDataMgr.heroDatabin; // metadata method 46861
    ResData.ResHeroCfgInfo call_255 = call_253.GetDataByKey(v9); // metadata method 105750
    v10 = call_255;
    System.Boolean call_259 = UnityEngine.Object.op_Inequality(v8, null); // metadata method 234810
    var __condition260 = call_259;
    if (!__condition260) goto L265;
L261:
    UnityEngine.GameObject call_262 = v8.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_262, 0); // metadata: void
L265:
    var __condition266 = v10;
    if (!__condition266) goto L295;
L267:
    var __condition269 = v10.bIsTrainUse;
    if (!__condition269) goto L295;
L270:
    var __condition272 = v1 !=u 5;
    if (__condition272) goto L295;
L273:
    System.Boolean call_275 = UnityEngine.Object.op_Inequality(v8, null); // metadata method 234810
    var __condition276 = call_275;
    if (!__condition276) goto L433;
L277:
    UnityEngine.GameObject call_278 = v8.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_278, 1); // metadata: void
    UnityEngine.UI.Image call_282 = v8.GetComponent<UnityEngine.UI.Image>(); // metadata method 234523
    v15 = call_282;
    System.Boolean call_286 = UnityEngine.Object.op_Inequality(v15, null); // metadata method 234810
    var __condition287 = call_286;
    if (!__condition287) goto L433;
L288:
    Assets.Scripts.GameSystem.CDNSystem call_288 = Singleton<Assets.Scripts.GameSystem.CDNSystem>.instance; // metadata method 265050
    call_288.SetImageWithPicture(v10.szHeroTrainDrawPicName, 7, v15); // metadata: void
    goto L433;   // 433
L295:
    bq.impl.param_wrapper call_298 = bq.impl.param_wrapper.op_Implicit(bannerPath/*static*/); // metadata method 249992
    System.Boolean call_299 = SGameLog/*static*/.info("[PVELoadingView][OnEnter] current banner path = {0}", call_298); // metadata method 249780
    /*pop*/ call_299;
    var __condition302 = v0;
    if (!__condition302) goto L344;
L303:
    var __condition306 = v0.iLevelID == 2011;
    if (__condition306) goto L311;
L307:
    var __condition310 = v0.iLevelID !=u 2012;
    if (__condition310) goto L344;
L311:
    System.Boolean call_312 = System.String.IsNullOrEmpty(bannerPath/*static*/); // metadata method 186225
    var __condition313 = call_312;
    if (__condition313) goto L344;
L314:
    System.Boolean call_316 = SGameLog/*static*/.info("[PVELoadingView][OnEnter][加载Banner] 训练营凯撒魔龙模式 - 加载itop"); // metadata method 249773
    /*pop*/ call_316;
    System.Boolean call_320 = UnityEngine.Object.op_Inequality(v8, null); // metadata method 234810
    var __condition321 = call_320;
    if (!__condition321) goto L341;
L322:
    UnityEngine.GameObject call_323 = v8.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_323, 1); // metadata: void
    System.Boolean call_328 = UnityEngine.Object.op_Inequality(v5, null); // metadata method 234810
    var __condition329 = call_328;
    if (!__condition329) goto L341;
L330:
    UnityEngine.UI.Image call_331 = v5.GetComponent<UnityEngine.UI.Image>(); // metadata method 234596
    System.Boolean call_333 = UnityEngine.Object.op_Equality(call_331, null); // metadata method 234809
    var __condition334 = call_333;
    if (!__condition334) goto L341;
L335:
    UnityEngine.UI.Image call_336 = v5.AddComponent<UnityEngine.UI.Image>(); // metadata method 234636
    /*pop*/ call_336;
    GameObjectExtension.CustomSetActive(v5, 0); // metadata: void
L341:
    Assets.Scripts.GameSystem.PVELoadingView.LoadDynamicPic(bannerPath/*static*/); // metadata: void
    goto L433;   // 433
L344:
    System.Boolean call_346 = SGameLog/*static*/.info("[PVELoadingView][OnEnter][加载Banner] 其他模式 - 加载prefab"); // metadata method 249773
    /*pop*/ call_346;
    ResCore.CResourceManager call_348 = ResCore.CResourceManager.instance; // metadata method 246061
    ResCore.CResource call_357 = call_348.GetResource(v6, typeof(UnityEngine.GameObject), 4, 0, 0, 1, 0); // metadata method 246087
    v16 = (call_357.m_content as UnityEngine.GameObject);
    System.Boolean call_363 = UnityEngine.Object.op_Inequality(v16, null); // metadata method 234810
    var __condition364 = call_363;
    if (!__condition364) goto L417;
L365:
    Assets.Scripts.GameLogic.BattleLogic call_365 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.instance; // metadata method 265050
    System.Boolean call_366 = call_365.IsNewbieGuideLevel11(); // metadata method 76721
    var __condition371 = ((call_366 == 0) & v7);
    if (!__condition371) goto L383;
L372:
    UnityEngine.GameObject call_374 = Utility.FindChild(v16, "txt"); // metadata method 835
    v18 = call_374;
    System.Boolean call_378 = UnityEngine.Object.op_Inequality(v18, null); // metadata method 234810
    var __condition379 = call_378;
    if (!__condition379) goto L383;
L380:
    GameObjectExtension.CustomSetActive(v18, 0); // metadata: void
L383:
    UnityEngine.GameObject call_384 = Assets.Scripts.UI.UIUtility.Instantiate<UnityEngine.GameObject>(v16); // metadata method 260168
    var __dup385 = call_384;
    Assets.Scripts.GameSystem.CUICommonSystem.InitializeChildTextComponent(__dup385, a0.form); // metadata: void
    var __dup389 = __dup385;
    UnityEngine.Transform call_390 = __dup389.transform; // metadata method 234637
    UnityEngine.Transform call_392 = v5.transform; // metadata method 234637
    call_390.SetParent(call_392); // metadata: void
    UnityEngine.Transform call_394 = __dup389.transform; // metadata method 234637
    v17 = (call_394 as UnityEngine.RectTransform);
    System.Boolean call_399 = UnityEngine.Object.op_Inequality(v17, null); // metadata method 234810
    var __condition400 = call_399;
    if (!__condition400) goto L433;
L401:
    UnityEngine.Vector2 call_402 = UnityEngine.Vector2.zero; // metadata method 234202
    v17.anchorMin = call_402; // metadata: void
    UnityEngine.Vector2 call_405 = UnityEngine.Vector2.one; // metadata method 234203
    v17.anchorMax = call_405; // metadata: void
    UnityEngine.Vector3 call_408 = UnityEngine.Vector3.one; // metadata method 234013
    v17.localScale = call_408; // metadata: void
    UnityEngine.Vector2 call_411 = UnityEngine.Vector2.zero; // metadata method 234202
    v17.offsetMin = call_411; // metadata: void
    UnityEngine.Vector2 call_414 = UnityEngine.Vector2.zero; // metadata method 234202
    v17.offsetMax = call_414; // metadata: void
    goto L433;   // 433
L417:
    System.Boolean call_419 = UnityEngine.Object.op_Inequality(v5, null); // metadata method 234810
    var __condition420 = call_419;
    if (!__condition420) goto L433;
L421:
    UnityEngine.UI.Image call_422 = v5.GetComponent<UnityEngine.UI.Image>(); // metadata method 234596
    System.Boolean call_424 = UnityEngine.Object.op_Equality(call_422, null); // metadata method 234809
    var __condition425 = call_424;
    if (!__condition425) goto L433;
L426:
    UnityEngine.UI.Image call_427 = v5.AddComponent<UnityEngine.UI.Image>(); // metadata method 234636
    GameObjectExtension.CustomSetActive(v5, 1); // metadata: void
    Assets.Scripts.UI.ImageExtension.SetSprite(call_427, v6); // metadata: void
L433:
    var __condition434 = v3;
    if (!__condition434) goto L644;
L435:
    GameObjectExtension.CustomSetActive(v4, 1); // metadata: void
    UnityEngine.Transform call_439 = v4.transform; // metadata method 234637
    UnityEngine.Transform call_441 = call_439.Find("Condition1"); // metadata method 235224
    v19 = call_441;
    UnityEngine.Transform call_444 = v4.transform; // metadata method 234637
    UnityEngine.Transform call_446 = call_444.Find("Condition2"); // metadata method 235224
    v20 = call_446;
    System.Boolean call_450 = UnityEngine.Object.op_Inequality(v19, null); // metadata method 234810
    var __condition451 = call_450;
    if (!__condition451) goto L644;
L452:
    System.Boolean call_454 = UnityEngine.Object.op_Inequality(v20, null); // metadata method 234810
    var __condition455 = call_454;
    if (!__condition455) goto L644;
L456:
    UnityEngine.GameObject call_457 = v19.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_457, 0); // metadata: void
    UnityEngine.GameObject call_461 = v20.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_461, 0); // metadata: void
    v21 = 8;
    NucleusDrive.DataCenter.Table.Generic.KeyValueDataMap<System.UInt32,ResData.ResGlobalInfo> call_466 = Assets.Scripts.Framework.GameDataMgr.globalInfoDatabin; // metadata method 46859
    ResData.ResGlobalInfo call_468 = call_466.GetDataByKey(264); // metadata method 105750
    v22 = call_468;
    var __condition471 = v22;
    if (!__condition471) goto L475;
L472:
    v21 = v22.dwConfValue;
L475:
    Assets.Scripts.GameSystem.CRoleInfoManager call_475 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_476 = call_475.GetMasterRoleInfo(); // metadata method 68740
    System.UInt32 call_477 = call_476.PvpLevel; // metadata method 68491
    v23 = call_477;
    var __condition481 = v23 <u v21;
    if (__condition481) goto L577;
L482:
    var __condition485 = a0.trainingTimes <= 0;
    if (__condition485) goto L577;
L486:
    UnityEngine.GameObject call_487 = v20.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_487, 1); // metadata: void
    UnityEngine.Transform call_492 = v20.Find("TxtTitle"); // metadata method 235224
    v24 = call_492;
    UnityEngine.Transform call_496 = v20.Find("TxtDescription"); // metadata method 235224
    v25 = call_496;
    UnityEngine.Transform call_500 = v20.Find("MiddleImg"); // metadata method 235224
    v26 = call_500;
    System.Int32 call_503 = trainLoadingCfgDatabin/*static*/.count; // metadata method 46798
    v27 = call_503;
    v28 = new System.Random();
    System.Int32 call_510 = v28.Next(1, v27); // metadata method 187924
    v29 = call_510;
    v30 = 0;
    goto L527;   // 527
L515:
    System.Int32 call_518 = v28.Next(1, v27); // metadata method 187924
    v29 = call_518;
    v30 = (v30 + 1);
    var __condition526 = v30 > 1000;
    if (__condition526) goto L534;
L527:
    var __condition530 = a0.lastRandomId !=u v29;
    if (__condition530) goto L534;
L531:
    var __condition533 = v27 > 1;
    if (__condition533) goto L515;
L534:
    a0.lastRandomId = v29;
    ResData.ResTrainLoadingConfig call_539 = trainLoadingCfgDatabin/*static*/.GetDataByIndex(v29); // metadata method 46811
    v31 = call_539;
    System.Boolean call_543 = UnityEngine.Object.op_Inequality(v24, null); // metadata method 234810
    var __condition544 = call_543;
    if (!__condition544) goto L644;
L545:
    System.Boolean call_547 = UnityEngine.Object.op_Inequality(v25, null); // metadata method 234810
    var __condition548 = call_547;
    if (!__condition548) goto L644;
L549:
    System.Boolean call_551 = UnityEngine.Object.op_Inequality(v26, null); // metadata method 234810
    var __condition552 = call_551;
    if (!__condition552) goto L644;
L553:
    UnityEngine.UI.Text call_554 = v24.GetComponent<UnityEngine.UI.Text>(); // metadata method 234523
    CTextManager call_555 = Singleton<CTextManager>.instance; // metadata method 265050
    System.String call_558 = call_555.GetText(v31.szLoadingTitle); // metadata method 10112
    call_554.text = call_558; // metadata: void
    UnityEngine.UI.Text call_561 = v25.GetComponent<UnityEngine.UI.Text>(); // metadata method 234523
    CTextManager call_562 = Singleton<CTextManager>.instance; // metadata method 265050
    System.String call_565 = call_562.GetText(v31.szLoadingDesc); // metadata method 10112
    call_561.text = call_565; // metadata: void
    UnityEngine.UI.Image call_568 = v26.GetComponent<UnityEngine.UI.Image>(); // metadata method 234523
    System.String call_572 = System.String.Concat(s_Sprite_System_Newbie_Dir/*static*/, v31.szLoadingPic); // metadata method 186089
    Assets.Scripts.UI.ImageExtension.SetSprite(call_568, call_572, 1, 0); // metadata: void
    goto L644;   // 644
L577:
    var __condition579 = v23 <u v21;
    if (__condition579) goto L586;
L580:
    a0.trainingTimes = (a0.trainingTimes + 1);
L586:
    UnityEngine.GameObject call_587 = v19.gameObject; // metadata method 234520
    GameObjectExtension.CustomSetActive(call_587, 1); // metadata: void
    /*pop*/ v10.szImagePath;
    v32 = v10.szName;
    v33 = v10.szHeroTitle;
    v34 = v10.szHeroWarmTips;
    UnityEngine.Transform call_604 = v19.Find("TxtContainer/TxtName"); // metadata method 235224
    v35 = call_604;
    UnityEngine.Transform call_608 = v19.Find("TxtContainer/TxtTitle"); // metadata method 235224
    v36 = call_608;
    UnityEngine.Transform call_612 = v19.Find("TxtDescription"); // metadata method 235224
    v37 = call_612;
    System.Boolean call_616 = UnityEngine.Object.op_Inequality(v35, null); // metadata method 234810
    var __condition617 = call_616;
    if (!__condition617) goto L644;
L618:
    System.Boolean call_620 = UnityEngine.Object.op_Inequality(v36, null); // metadata method 234810
    var __condition621 = call_620;
    if (!__condition621) goto L644;
L622:
    System.Boolean call_624 = UnityEngine.Object.op_Inequality(v37, null); // metadata method 234810
    var __condition625 = call_624;
    if (!__condition625) goto L644;
L626:
    UnityEngine.UI.Text call_627 = v35.GetComponent<UnityEngine.UI.Text>(); // metadata method 234523
    CTextManager call_628 = Singleton<CTextManager>.instance; // metadata method 265050
    System.String call_630 = call_628.GetText(v32); // metadata method 10112
    call_627.text = call_630; // metadata: void
    UnityEngine.UI.Text call_633 = v36.GetComponent<UnityEngine.UI.Text>(); // metadata method 234523
    CTextManager call_634 = Singleton<CTextManager>.instance; // metadata method 265050
    System.String call_636 = call_634.GetText(v33); // metadata method 10112
    call_633.text = call_636; // metadata: void
    UnityEngine.UI.Text call_639 = v37.GetComponent<UnityEngine.UI.Text>(); // metadata method 234523
    CTextManager call_640 = Singleton<CTextManager>.instance; // metadata method 265050
    System.String call_642 = call_640.GetText(v34); // metadata method 10112
    call_639.text = call_642; // metadata: void
L644:
    a0.SetNewbeeTips(v3, v2); // metadata: void
return;
