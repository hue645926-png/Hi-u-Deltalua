// HeroSkin_1 / OnPrepareFight: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00037_OnPrepareFight.ifx.
// CFG: M00037_OnPrepareFight.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean Assets.Scripts.GameLogic.BattleLogic::OnPrepareFight()
// VM arguments: Assets.Scripts.GameLogic.BattleLogic a0
// ──────────────────────────────────────────────────────────
// block 37 · 168 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v2 = default(CSProtocol.COM_GAME_TYPE);
    v4 = default(SGameRenderQuality);
    v5 = default(Assets.Scripts.Framework.EFPSMode);
    Kyrios.VAGE.VAgeWrapManger call_7 = Kyrios.KyriosFramework.VActionMgr; // metadata method 20204
    var __condition8 = call_7;
    if (!__condition8) goto L11;
L9:
    Kyrios.VAGE.VAgeWrapManger call_9 = Kyrios.KyriosFramework.VActionMgr; // metadata method 20204
    call_9.OnPostBeginPlay(); // metadata: void
L11:
    Assets.Scripts.GameLogic.LobbyLogic call_11 = Singleton<Assets.Scripts.GameLogic.LobbyLogic>.instance; // metadata method 265050
    var __condition13 = call_11.inMultiGame;
    if (__condition13) goto L17;
L14:
    PhoneNotify.PhoneNotifySystem call_14 = Singleton<PhoneNotify.PhoneNotifySystem>.GetInstance(); // metadata method 265051
    call_14.LoadPage("L3"); // metadata: void
L17:
    Kyrios.UnityObjMgr call_17 = Kyrios.KyriosFramework.unityAdapter; // metadata method 20200
    var __condition18 = call_17;
    if (!__condition18) goto L22;
L19:
    Kyrios.UnityObjMgr call_19 = Kyrios.KyriosFramework.unityAdapter; // metadata method 20200
    call_19.PauseHanleCmds = 0;
L22:
    a0.UpdateSettingAndOpenBattleForm_Noraml(); // metadata: void
    Assets.Scripts.GameLogic.SLevelContext call_25 = a0.GetCurLvelContext(); // metadata method 76715
    v0 = call_25;
    var __condition28 = v0;
    if (!__condition28) goto L40;
L29:
    var __condition31 = v0.bShowTrainingHelper;
    if (!__condition31) goto L40;
L32:
    System.Boolean call_33 = v0.IsAutoChessMode(); // metadata method 139344
    var __condition34 = call_33;
    if (__condition34) goto L40;
L35:
    Assets.Scripts.UI.OLDSYS_CUIEventManager call_35 = Singleton<Assets.Scripts.UI.OLDSYS_CUIEventManager>.GetInstance(); // metadata method 265051
    call_35.DispatchUIEvent(1190, 0, null); // metadata: void
L40:
    CameraSystem call_40 = MonoSingleton<CameraSystem>.GetInstance(); // metadata method 94423
    call_40.PrepareFight(); // metadata: void
    a0.SetCameraShakeState(0, null); // metadata: void
    UnityEngine.GameObject call_47 = UnityEngine.GameObject.Find("Design"); // metadata method 234668
    v1 = call_47;
    System.Boolean call_50 = UnityEngine.Object.op_Implicit(v1); // metadata method 234765
    var __condition51 = call_50;
    if (!__condition51) goto L56;
L52:
    Assets.Scripts.GameLogic.GlobalTrigger call_54 = v1.GetComponent<Assets.Scripts.GameLogic.GlobalTrigger>(); // metadata method 234596
    M00038_Helper(a0, call_54); // void from target VM Ret operand
L56:
    v2 = 1;
    var __condition60 = a0.gameContext;
    if (!__condition60) goto L70;
L61:
    Assets.Scripts.GameLogic.SLevelContext call_63 = a0.gameContext.levelContext; // metadata method 80466
    var __condition64 = call_63;
    if (!__condition64) goto L70;
L65:
    Assets.Scripts.GameLogic.SLevelContext call_67 = a0.gameContext.levelContext; // metadata method 80466
    v2 = call_67.GameType;
L70:
    // constrained prefix: CSProtocol.COM_GAME_TYPE
    System.String call_73 = v2.ToString(); // metadata method 189562
    System.String call_75 = System.String.Concat(call_73, "-"); // metadata method 186089
    v3 = call_75;
    SGameRenderQuality call_78 = Assets.Scripts.Framework.GameSettings.RenderQualityForUser; // metadata method 46395
    v4 = call_78;
    // constrained prefix: SGameRenderQuality
    System.String call_83 = v4.ToString(); // metadata method 189562
    System.String call_84 = System.String.Concat(v3, call_83); // metadata method 186089
    v3 = call_84;
    System.String call_88 = System.String.Concat(v3, "-"); // metadata method 186089
    v3 = call_88;
    Assets.Scripts.GameLogic.BattleLogic call_91 = Singleton<Assets.Scripts.GameLogic.BattleLogic>.GetInstance(); // metadata method 265051
    System.String call_92 = call_91.GetLevelTypeDescription(); // metadata method 76704
    System.String call_93 = System.String.Concat(v3, call_92); // metadata method 186089
    v3 = call_93;
    System.String call_97 = System.String.Concat(v3, "-"); // metadata method 186089
    v3 = call_97;
    Assets.Scripts.Framework.EFPSMode call_100 = Assets.Scripts.Framework.ConfigEnum<Assets.Scripts.Framework.EFPSMode>.op_Implicit(FPSMode/*static*/); // metadata method 47447
    v5 = call_100;
    var __condition105 = (v5 - 1);
    switch (__condition105) {
        case 0: goto L142;
        case 1: goto L134;
        case 2: goto L126;
        case 3: goto L118;
        case 4: goto L110;
        default: goto L109;
    }
L109:
    goto L150;   // 150
L110:
    v6 = 144;
    System.String call_114 = v6.ToString(); // metadata method 187540
    System.String call_115 = System.String.Concat(v3, call_114); // metadata method 186089
    v3 = call_115;
    goto L157;   // 157
L118:
    v6 = 120;
    System.String call_122 = v6.ToString(); // metadata method 187540
    System.String call_123 = System.String.Concat(v3, call_122); // metadata method 186089
    v3 = call_123;
    goto L157;   // 157
L126:
    v6 = 90;
    System.String call_130 = v6.ToString(); // metadata method 187540
    System.String call_131 = System.String.Concat(v3, call_130); // metadata method 186089
    v3 = call_131;
    goto L157;   // 157
L134:
    v6 = 60;
    System.String call_138 = v6.ToString(); // metadata method 187540
    System.String call_139 = System.String.Concat(v3, call_138); // metadata method 186089
    v3 = call_139;
    goto L157;   // 157
L142:
    v6 = 45;
    System.String call_146 = v6.ToString(); // metadata method 187540
    System.String call_147 = System.String.Concat(v3, call_146); // metadata method 186089
    v3 = call_147;
    goto L157;   // 157
L150:
    v6 = 30;
    System.String call_154 = v6.ToString(); // metadata method 187540
    System.String call_155 = System.String.Concat(v3, call_154); // metadata method 186089
    v3 = call_155;
L157:
    GarenaHelper call_157 = ApolloHelper.GetInstance(); // metadata method 5739
    call_157.PrepareGsdk(v3); // metadata: void
    GarenaHelper call_160 = ApolloHelper.GetInstance(); // metadata method 5739
    call_160.ApolloRepoertEvent("PrepareFight", null, 1, 1); // metadata: void
return 1;
