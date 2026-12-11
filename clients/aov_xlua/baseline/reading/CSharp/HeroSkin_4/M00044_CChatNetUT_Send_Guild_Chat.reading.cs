// HeroSkin_4 / CChatNetUT_Send_Guild_Chat: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00044_CChatNetUT_Send_Guild_Chat.ifx.
// CFG: M00044_CChatNetUT_Send_Guild_Chat.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CChatController::CChatNetUT_Send_Guild_Chat(System.String)
// VM arguments: Assets.Scripts.GameSystem.CChatController a0, System.String a1
// ──────────────────────────────────────────────────────────
// block 44 · 12 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    var call_2 = M00038_HandleKeyCommand(a1); // VM call; one return from target VM Ret operand
    v0 = (call_2 == 0);
    var __condition7 = v0;
    if (__condition7) goto L9;
L8:
    goto L11;   // 11
L9:
    Assets.Scripts.GameSystem.CChatNetUT.Send_Guild_Chat(a1); // metadata: void
L11:
return;
