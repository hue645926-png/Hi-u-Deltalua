// HeroSkin_4 / CheckSend: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00037_CheckSend.ifx.
// CFG: M00037_CheckSend.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: Assets.Scripts.GameSystem.CChatController+enCheckChatResult Assets.Scripts.GameSystem.CChatController::CheckSend(Assets.Scripts.GameSystem.EChatChannel, System.String, System.Boolean)
// VM arguments: Assets.Scripts.GameSystem.CChatController a0, Assets.Scripts.GameSystem.EChatChannel a1, System.String a2, System.Boolean a3
// ──────────────────────────────────────────────────────────
// block 37 · 28 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v0 = default(Assets.Scripts.GameSystem.CChatController.enCheckChatResult);
    var call_4 = M00038_HandleKeyCommand(a2); // VM call; one return from target VM Ret operand
    v1 = (call_4 == 0);
    var __condition9 = v1;
    if (__condition9) goto L13;
L10:
    v0 = 5;
    goto L26;   // 26
L13:
    System.Boolean call_14 = System.String.IsNullOrEmpty(a2); // metadata method 186225
    v1 = (call_14 == 0);
    var __condition19 = v1;
    if (__condition19) goto L23;
L20:
    v0 = 5;
    goto L26;   // 26
L23:
    v0 = 0;
    goto L26;   // 26
L26:
return v0;
