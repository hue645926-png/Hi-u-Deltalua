// HeroSkin_1 / CreateLocalPlayer: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00040_CreateLocalPlayer.ifx.
// CFG: M00040_CreateLocalPlayer.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameLogic.LobbyLogic::CreateLocalPlayer(System.UInt32, System.UInt64, System.Int32)
// VM arguments: Assets.Scripts.GameLogic.LobbyLogic a0, System.UInt32 a1, System.UInt64 a2, System.Int32 a3
// ──────────────────────────────────────────────────────────
// block 40 · 12 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.GameSystem.CRoleInfoManager call_1 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    call_1.SetMaterUUID(a2); // metadata: void
    Assets.Scripts.GameSystem.CRoleInfoManager call_4 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_8 = call_4.CreateRoleInfo(1, a2, a3); // metadata method 68739
    /*pop*/ call_8;
    M00041_Helper(); // void from target VM Ret operand
return;
