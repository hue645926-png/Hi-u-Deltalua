// HeroSkin_1 / OnClickLadderBtn: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00010_OnClickLadderBtn.ifx.
// CFG: M00010_OnClickLadderBtn.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLobbySystem::OnClickLadderBtn(Assets.Scripts.UI.OLDSYS_CUIEvent)
// VM arguments: Assets.Scripts.GameSystem.CLobbySystem a0, Assets.Scripts.UI.OLDSYS_CUIEvent a1
// ──────────────────────────────────────────────────────────
// block 10 · 160 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(15317); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L26;
L4:
    System.Boolean call_21 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(15317, ref v0, ref v1, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
    var __condition22 = call_21;
    if (!__condition22) goto L26;
L23:
    var __condition24 = v0;
    if (!__condition24) goto L26;
L25:
return;
L26:
    System.Boolean call_29 = bq.ccs.get_settings_value_bool("lobby.rank_entry.interaction_guard", 0, 0); // metadata method 249709
    var __condition30 = call_29;
    if (!__condition30) goto L132;
L31:
    Assets.Scripts.UI.OLDSYS_CUIManager call_31 = Singleton<Assets.Scripts.UI.OLDSYS_CUIManager>.GetInstance(); // metadata method 265051
    var __dup32 = call_31;
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_34 = __dup32.GetForm(LOBBY_FORM_PATH/*static*/); // metadata method 44304
    v2 = call_34;
    var __dup36 = __dup32;
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_38 = __dup36.GetForm(SYSENTRY_FORM_PATH/*static*/); // metadata method 44304
    v3 = call_38;
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_41 = __dup36.GetForm(FRIENDRANK_FORM_PATH/*static*/); // metadata method 44304
    v4 = call_41;
    System.Boolean call_45 = UnityEngine.Object.op_Inequality(v2, null); // metadata method 234810
    var __condition46 = call_45;
    if (!__condition46) goto L53;
L47:
    System.Boolean call_48 = v2.IsInFadeIn(); // metadata method 260067
    var __condition49 = call_48;
    if (__condition49) goto L73;
L50:
    System.Boolean call_51 = v2.IsInFadeOut(); // metadata method 260068
    var __condition52 = call_51;
    if (__condition52) goto L73;
L53:
    System.Boolean call_55 = UnityEngine.Object.op_Inequality(v3, null); // metadata method 234810
    var __condition56 = call_55;
    if (!__condition56) goto L63;
L57:
    System.Boolean call_58 = v3.IsInFadeIn(); // metadata method 260067
    var __condition59 = call_58;
    if (__condition59) goto L73;
L60:
    System.Boolean call_61 = v3.IsInFadeOut(); // metadata method 260068
    var __condition62 = call_61;
    if (__condition62) goto L73;
L63:
    System.Boolean call_65 = UnityEngine.Object.op_Inequality(v4, null); // metadata method 234810
    var __condition66 = call_65;
    if (!__condition66) goto L78;
L67:
    System.Boolean call_68 = v4.IsInFadeIn(); // metadata method 260067
    var __condition69 = call_68;
    if (__condition69) goto L73;
L70:
    System.Boolean call_71 = v4.IsInFadeOut(); // metadata method 260068
    var __condition72 = call_71;
    if (!__condition72) goto L78;
L73:
    System.Boolean call_75 = SGameLog/*static*/.info("[LobbyRankInteractionGuard] stage=click blocked=fade"); // metadata method 249773
    /*pop*/ call_75;
return;
L78:
    var __dup80 = new System.String[2];
    __dup80[0] = "ch_lobby_menu";
    var __dup84 = __dup80;
    __dup84[1] = "ch_lobby_friend_rank_expand";
    v5 = __dup84;
    v6 = 0;
    goto L127;   // 127
L92:
    v7 = v5[v6];
    System.Boolean call_98 = Assets.Scripts.UI.TimelineControlArbitrator.IsTargetOccupied(v7, ref v8); // metadata method 41137
    var __condition99 = call_98;
    if (!__condition99) goto L112;
L100:
    var __condition102 = v8.source;
    if (!__condition102) goto L107;
L103:
    var __condition106 = v8.source !=u 1;
    if (__condition106) goto L112;
L107:
    System.Boolean call_109 = SGameLog/*static*/.info("[LobbyRankInteractionGuard] stage=click blocked=lease"); // metadata method 249773
    /*pop*/ call_109;
return;
L112:
    System.Boolean call_113 = Assets.Scripts.UI.CUITimelineChannelBase.IsChannelRegistered(v7); // metadata method 40846
    var __condition114 = call_113;
    if (!__condition114) goto L123;
L115:
    System.Boolean call_116 = Assets.Scripts.UI.CUITimelineChannelBase.IsChannelPlayingSegment(v7); // metadata method 40847
    var __condition117 = call_116;
    if (!__condition117) goto L123;
L118:
    System.Boolean call_120 = SGameLog/*static*/.info("[LobbyRankInteractionGuard] stage=click blocked=playing"); // metadata method 249773
    /*pop*/ call_120;
return;
L123:
    v6 = (v6 + 1);
L127:
    var __condition131 = v6 < ((I4)v5.Length);
    if (__condition131) goto L92;
L132:
    System.Boolean call_135 = Assets.LuaAdapter.LuaInteraction.CallStatic<System.Boolean, System.Boolean>("AOV.VersionUpdate.VersionUpdateBannerSys", "NeedShowVersionUpdate", 0); // metadata method 36100
    var __condition136 = call_135;
    if (!__condition136) goto L142;
L137:
    System.Boolean call_139 = SGameLog/*static*/.info("Client version too old!"); // metadata method 249773
    /*pop*/ call_139;
return;
L142:
    System.Boolean call_143 = Assets.Scripts.GameSystem.CUICommonSystem.IsOldClientVersion(1); // metadata method 48663
    var __condition144 = call_143;
    if (!__condition144) goto L150;
L145:
    System.Boolean call_147 = SGameLog/*static*/.info("Client version too old!"); // metadata method 249773
    /*pop*/ call_147;
return;
L150:
    Assets.Scripts.GameLogic.TLogReport.TLogReportMgr call_150 = Singleton<Assets.Scripts.GameLogic.TLogReport.TLogReportMgr>.GetInstance(); // metadata method 265051
    call_150.ReportClickPanelTLog(127, 0); // metadata: void
    Assets.Scripts.UI.OLDSYS_CUIEventManager call_154 = Singleton<Assets.Scripts.UI.OLDSYS_CUIEventManager>.GetInstance(); // metadata method 265051
    call_154.DispatchUIEvent(437, 0, null); // metadata: void
return;
