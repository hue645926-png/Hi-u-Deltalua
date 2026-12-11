// HeroSkin_1 / BeginOpenLadderEntryVisual: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00013_BeginOpenLadderEntryVisual.ifx.
// CFG: M00013_BeginOpenLadderEntryVisual.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLadderSystem::BeginOpenLadderEntryVisual()
// VM arguments: Assets.Scripts.GameSystem.CLadderSystem a0
// ──────────────────────────────────────────────────────────
// block 13 · 103 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(26260); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(26260, ref v0, ref v1, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v0;
    if (!__condition11) goto L13;
L12:
return;
L13:
    Assets.Scripts.UI.OLDSYS_CUIFormScript call_14 = a0.GetLadderEntryForm(); // metadata method 57722
    System.Boolean call_16 = UnityEngine.Object.op_Inequality(call_14, null); // metadata method 234810
    var __condition17 = call_16;
    if (!__condition17) goto L19;
L18:
return;
L19:
    var __condition21 = a0.m_ladderEntryFadeHandle;
    if (!__condition21) goto L27;
L22:
    var call_24 = M00014_Helper(a0.m_ladderEntryFadeHandle); // VM call; one return from target VM Ret operand
    var __condition25 = call_24;
    if (!__condition25) goto L27;
L26:
return;
L27:
    System.Boolean call_30 = bq.ccs.get_settings_value_bool("lobby.rank_entry.interaction_guard", 0, 0); // metadata method 249709
    var __condition31 = call_30;
    if (!__condition31) goto L86;
L32:
    var __dup34 = new System.String[2];
    __dup34[0] = "ch_lobby_menu";
    var __dup38 = __dup34;
    __dup38[1] = "ch_lobby_friend_rank_expand";
    v2 = __dup38;
    v3 = 0;
    goto L81;   // 81
L46:
    v4 = v2[v3];
    System.Boolean call_52 = Assets.Scripts.UI.TimelineControlArbitrator.IsTargetOccupied(v4, ref v5); // metadata method 41137
    var __condition53 = call_52;
    if (!__condition53) goto L66;
L54:
    var __condition56 = v5.source;
    if (!__condition56) goto L61;
L57:
    var __condition60 = v5.source !=u 1;
    if (__condition60) goto L66;
L61:
    System.Boolean call_63 = SGameLog/*static*/.info("[LobbyRankInteractionGuard] stage=reply blocked=lease"); // metadata method 249773
    /*pop*/ call_63;
return;
L66:
    System.Boolean call_67 = Assets.Scripts.UI.CUITimelineChannelBase.IsChannelRegistered(v4); // metadata method 40846
    var __condition68 = call_67;
    if (!__condition68) goto L77;
L69:
    System.Boolean call_70 = Assets.Scripts.UI.CUITimelineChannelBase.IsChannelPlayingSegment(v4); // metadata method 40847
    var __condition71 = call_70;
    if (!__condition71) goto L77;
L72:
    System.Boolean call_74 = SGameLog/*static*/.info("[LobbyRankInteractionGuard] stage=reply blocked=playing"); // metadata method 249773
    /*pop*/ call_74;
return;
L77:
    v3 = (v3 + 1);
L81:
    var __condition85 = v3 < ((I4)v2.Length);
    if (__condition85) goto L46;
L86:
    Assets.Scripts.GameSystem.CLadderSystem.NotifyLobbyBackdropState(98279); // metadata: void
    NewbieWeakGuideControl call_88 = Singleton<NewbieWeakGuideControl>.GetInstance(); // metadata method 265051
    System.Boolean call_89 = call_88.IsLobbyGuide(); // metadata method 7390
    var __condition90 = call_89;
    if (!__condition90) goto L93;
L91:
    NewbieWeakGuideControl call_91 = Singleton<NewbieWeakGuideControl>.GetInstance(); // metadata method 265051
    call_91.Stop(); // metadata: void
L93:
    Assets.Scripts.UI.OLDSYS_CUIFormScript[] call_94 = Assets.Scripts.GameSystem.CLadderSystem.GetLobbyFadeOutForms(); // metadata method 57728
    Assets.Scripts.UI.FormFadeBatchHandle call_100 = Assets.Scripts.UI.FormFadeBatch.Play(call_94, 1, new System.Action<Assets.Scripts.UI.FormFadeBatchResult>(a0, methodof(Assets.Scripts.GameSystem.CLadderSystem.OnLobbyFormsFadeOutCompleted)), 3f); // metadata method 43372
    a0.m_ladderEntryFadeHandle = call_100;
return;
