// HeroSkin_1 / FinishIntroVideo: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00006_FinishIntroVideo.ifx.
// CFG: M00006_FinishIntroVideo.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLiveEventSystem::FinishIntroVideo()
// VM arguments: Assets.Scripts.GameSystem.CLiveEventSystem a0
// ──────────────────────────────────────────────────────────
// block 6 · 62 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(25224); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(25224, ref v1, ref v2, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v1;
    if (!__condition11) goto L13;
L12:
return;
L13:
    Assets.Scripts.GameSystem.CRoleInfoManager call_13 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_14 = call_13.GetMasterRoleInfo(); // metadata method 68740
    v0 = call_14;
    var __condition17 = v0;
    if (!__condition17) goto L48;
L18:
    System.Boolean call_21 = bq.ccs.get_settings_value_bool("LiveEventSystem.UseServerPlayedFlag", 0, 0); // metadata method 249709
    var __condition22 = call_21;
    if (!__condition22) goto L33;
L23:
    v0.SetClientBits(180, 1, 1); // metadata: void
    System.Boolean call_30 = SGameLog/*static*/.info("[LiveEvent][IFix] FinishIntroVideo: persisted played flag to server bits"); // metadata method 249773
    /*pop*/ call_30;
    goto L52;   // 52
L33:
    var call_34 = M00005_Helper(v0); // VM call; one return from target VM Ret operand
    v3 = call_34;
    System.String call_37 = v3.ToString(); // metadata method 188457
    System.String call_39 = System.String.Concat(call_37, "_LiveEventVideo_Anniversary10"); // metadata method 186089
    UnityEngine.PlayerPrefs.SetInt(call_39, 1); // metadata: void
    UnityEngine.PlayerPrefs.Save(); // metadata: void
    System.Boolean call_45 = SGameLog/*static*/.info("[LiveEvent][IFix] FinishIntroVideo: persisted played flag to local prefs"); // metadata method 249773
    /*pop*/ call_45;
    goto L52;   // 52
L48:
    System.Boolean call_50 = SGameLog/*static*/.error("[LiveEvent] FinishIntroVideo: roleInfo is null, played flag NOT persisted"); // metadata method 249775
    /*pop*/ call_50;
L52:
    LOBBY_INTRO_VIDEO_FINISHED/*static*/.BroadCastEvent(); // metadata: void
    var call_57 = M00004_get_HasRealPlayedIntroVideo(a0); // VM call; one return from target VM Ret operand
    bq.impl.param_wrapper call_58 = bq.impl.param_wrapper.op_Implicit(call_57); // metadata method 249991
    System.Boolean call_59 = SGameLog/*static*/.info("[LiveEvent][IFix] FinishIntroVideo done, HasRealPlayedIntroVideo = {0}", call_58); // metadata method 249780
    /*pop*/ call_59;
return;
