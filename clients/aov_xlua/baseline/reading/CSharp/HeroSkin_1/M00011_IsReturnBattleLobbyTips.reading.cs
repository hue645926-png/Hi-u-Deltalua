// HeroSkin_1 / IsReturnBattleLobbyTips: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00011_IsReturnBattleLobbyTips.ifx.
// CFG: M00011_IsReturnBattleLobbyTips.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Boolean Assets.Scripts.GameSystem.CLobbySystem::IsReturnBattleLobbyTips()
// VM arguments: Assets.Scripts.GameSystem.CLobbySystem a0
// ──────────────────────────────────────────────────────────
// block 11 · 51 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.GameSystem.CLobbyReturnFlowSystem call_1 = Singleton<Assets.Scripts.GameSystem.CLobbyReturnFlowSystem>.instance; // metadata method 265050
    System.Boolean call_2 = call_1.IsReturnFlowPlayer; // metadata method 56187
    var __condition3 = call_2;
    if (__condition3) goto L6;
L4:
return 0;
L6:
    v0 = "AOV.NewReturnFlow.NewReturnFlowSys";
    System.Int32 call_10 = Assets.LuaAdapter.LuaInteraction.CallStatic<System.Int32>(v0, "GetBattleNum"); // metadata method 36099
    v1 = call_10;
    var __condition14 = v1 <= 2;
    if (__condition14) goto L17;
L15:
return 0;
L17:
    System.Boolean call_19 = Assets.LuaAdapter.LuaInteraction.CallStatic<System.Boolean>(v0, "IsCshapBattleOutOfTime"); // metadata method 36099
    v2 = call_19;
    var __condition26 = ((v1 == 1) & v2);
    if (!__condition26) goto L29;
L27:
return 0;
L29:
    ResCore.DLC.DLCDownloaderMgrImp call_29 = ResCore.DLC.DLCDownloaderMgrImp.instance; // metadata method 246518
    System.Boolean call_32 = Assets.Scripts.GameSystem.DLCDowloanderMgrExten.IsTypedDLCDownload(call_29, "ActivityCommon", 0); // metadata method 73168
    var __condition33 = call_32;
    if (!__condition33) goto L39;
L34:
    ResCore.DLC.DLCDownloaderMgrImp call_34 = ResCore.DLC.DLCDownloaderMgrImp.instance; // metadata method 246518
    System.Boolean call_37 = Assets.Scripts.GameSystem.DLCDowloanderMgrExten.IsTypedDLCDownload(call_34, "Ilua_Sound", 0); // metadata method 73168
    var __condition38 = call_37;
    if (__condition38) goto L45;
L39:
    System.Boolean call_41 = SGameLog/*static*/.info("[ghostban LobbySystem] IsReturnBattleLobbyTips not download Ilua_Sound dlc or not download ActivityCommon dlc"); // metadata method 249773
    /*pop*/ call_41;
return 0;
L45:
    System.Boolean call_47 = SGameLog/*static*/.info("[ghostban LobbySystem] IsReturnBattleLobbyTips isReturnPlayer battleNum <= 2"); // metadata method 249773
    /*pop*/ call_47;
return 1;
