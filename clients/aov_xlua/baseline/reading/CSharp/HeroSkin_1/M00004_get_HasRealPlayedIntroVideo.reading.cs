// HeroSkin_1 / get_HasRealPlayedIntroVideo: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00004_get_HasRealPlayedIntroVideo.ifx.
// CFG: M00004_get_HasRealPlayedIntroVideo.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean Assets.Scripts.GameSystem.CLiveEventSystem::get_HasRealPlayedIntroVideo()
// VM arguments: Assets.Scripts.GameSystem.CLiveEventSystem a0
// ──────────────────────────────────────────────────────────
// block 4 · 60 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_4 = bq.ccs.get_settings_value_bool("LobbyLiveEventVideo.ForcePlayed", 0, 0); // metadata method 249709
    var __condition5 = call_4;
    if (!__condition5) goto L12;
L6:
    System.Boolean call_8 = SGameLog/*static*/.info("[LiveEvent] HasPlayedIntroVideo: force played by cloud ctrl"); // metadata method 249773
    /*pop*/ call_8;
return 1;
L12:
    Assets.Scripts.GameSystem.CRoleInfoManager call_12 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_13 = call_12.GetMasterRoleInfo(); // metadata method 68740
    v0 = call_13;
    var __condition16 = v0;
    if (__condition16) goto L23;
L17:
    System.Boolean call_19 = SGameLog/*static*/.info("[LiveEvent] HasPlayedIntroVideo: roleInfo is null, return false"); // metadata method 249773
    /*pop*/ call_19;
return 0;
L23:
    System.Boolean call_26 = bq.ccs.get_settings_value_bool("LiveEventSystem.UseServerPlayedFlag", 0, 0); // metadata method 249709
    var __condition27 = call_26;
    if (!__condition27) goto L40;
L28:
    System.Boolean call_30 = v0.IsClientBitsSet(180); // metadata method 68423
    v2 = call_30;
    bq.impl.param_wrapper call_35 = bq.impl.param_wrapper.op_Implicit(v2); // metadata method 249991
    System.Boolean call_36 = SGameLog/*static*/.info("[LiveEvent][IFix] HasRealPlayedIntroVideo: server bits played={0}", call_35); // metadata method 249780
    /*pop*/ call_36;
return v2;
L40:
    var call_41 = M00005_Helper(v0); // VM call; one return from target VM Ret operand
    v3 = call_41;
    System.String call_44 = v3.ToString(); // metadata method 188457
    System.String call_46 = System.String.Concat(call_44, "_LiveEventVideo_Anniversary10"); // metadata method 186089
    System.Int32 call_48 = UnityEngine.PlayerPrefs.GetInt(call_46, 0); // metadata method 234389
    v1 = (call_48 >u 0);
    bq.impl.param_wrapper call_55 = bq.impl.param_wrapper.op_Implicit(v1); // metadata method 249991
    System.Boolean call_56 = SGameLog/*static*/.info("[LiveEvent][IFix] HasRealPlayedIntroVideo: local prefs played={0}", call_55); // metadata method 249780
    /*pop*/ call_56;
return v1;
