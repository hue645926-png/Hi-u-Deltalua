// HeroSkin_1 / GetHOKDeviceDefaultLevel: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00000_GetHOKDeviceDefaultLevel.ifx.
// CFG: M00000_GetHOKDeviceDefaultLevel.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.String com.tencent.pandora.Pandora::GetHOKDeviceDefaultLevel()
// VM arguments: com.tencent.pandora.Pandora a0
// ──────────────────────────────────────────────────────────
// block 0 · 11 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_3 = SGameLog/*static*/.info("GetHOKDeviceDefaultLevel Fix"); // metadata method 249773
    /*pop*/ call_3;
    Assets.Scripts.GameSystem.PandoraSys call_5 = MonoSingleton<Assets.Scripts.GameSystem.PandoraSys>.instance; // metadata method 94424
    System.Int32 call_6 = call_5.GetPandoraDeviceLevel(); // metadata method 56982
    v0 = call_6;
    System.String call_9 = v0.ToString(); // metadata method 187540
return call_9;
