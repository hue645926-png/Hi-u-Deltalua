// HeroSkin_4 / HashUtf8: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00020_HashUtf8.ifx.
// CFG: M00020_HashUtf8.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 20 · 22 instructions · handlers=[[2, -1, 3, 11, 11, 20]]
// ──────────────────────────────────────────────────────────
    v0 = new System.Security.Cryptography.SHA256Managed();
    System.Text.Encoding call_4 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_6 = call_4.GetBytes(a0); // metadata method 191472
    System.Byte[] call_7 = v0.ComputeHash(call_6); // metadata method 191735
    v1 = call_7;
    __leavePoint = 20; // VM falls through into finally; see cfg.json
L10:
    goto L11;   // 11
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L11:
    v2 = (v0 == null);
    var __condition16 = v2;
    if (__condition16) goto L19;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L17:
    v0.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L19:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L20:
return v1;
    // handler table: [[2, -1, 3, 11, 11, 20]]
