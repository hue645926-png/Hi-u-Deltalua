// HeroSkin_4 / CChatNetUT_Send_Private_Chat: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00045_CChatNetUT_Send_Private_Chat.ifx.
// CFG: M00045_CChatNetUT_Send_Private_Chat.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CChatController::CChatNetUT_Send_Private_Chat(System.UInt64, System.UInt32, System.String)
// VM arguments: Assets.Scripts.GameSystem.CChatController a0, System.UInt64 a1, System.UInt32 a2, System.String a3
// ──────────────────────────────────────────────────────────
// block 45 · 14 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    var call_2 = M00038_HandleKeyCommand(a3); // VM call; one return from target VM Ret operand
    v0 = (call_2 == 0);
    var __condition7 = v0;
    if (__condition7) goto L9;
L8:
    goto L13;   // 13
L9:
    Assets.Scripts.GameSystem.CChatNetUT.Send_Private_Chat(a1, a2, a3); // metadata: void
L13:
return;
