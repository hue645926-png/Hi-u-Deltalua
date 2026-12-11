// HeroSkin_4 / ComputeHMAC: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00015_ComputeHMAC.ifx.
// CFG: M00015_ComputeHMAC.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 15 · 28 instructions · handlers=[[2, -1, 6, 17, 17, 26]]
// ──────────────────────────────────────────────────────────
    System.Text.Encoding call_1 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_3 = call_1.GetBytes(a0); // metadata method 191472
    v0 = new System.Security.Cryptography.HMACSHA256(call_3);
    System.Text.Encoding call_7 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_9 = call_7.GetBytes(a1); // metadata method 191472
    System.Byte[] call_10 = v0.ComputeHash(call_9); // metadata method 191735
    v1 = call_10;
    var call_13 = M00009_BytesToLowerHex(v1); // VM call; one return from target VM Ret operand
    v2 = call_13;
    __leavePoint = 26; // VM falls through into finally; see cfg.json
L16:
    goto L17;   // 17
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L17:
    v3 = (v0 == null);
    var __condition22 = v3;
    if (__condition22) goto L25;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L23:
    v0.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L25:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L26:
return v2;
    // handler table: [[2, -1, 6, 17, 17, 26]]
