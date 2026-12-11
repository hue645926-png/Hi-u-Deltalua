// HeroSkin_4 / HashUtf8EmptySafe: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00006_HashUtf8EmptySafe.ifx.
// CFG: M00006_HashUtf8EmptySafe.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 6 · 30 instructions · handlers=[[2, -1, 3, 19, 19, 28]]
// ──────────────────────────────────────────────────────────
    v0 = new System.Security.Cryptography.SHA256Managed();
    System.Text.Encoding call_4 = System.Text.Encoding.UTF8; // metadata method 191499
    var __dup6 = a0;
    var __condition7 = __dup6;
    var __edge0_0 = v0;
    var __edge0_1 = call_4;
    var __edge0_2 = __dup6;
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    __stack2 = __edge0_2;
    if (__condition7) goto L10;
L8:
    /*pop*/ __stack2;
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = "";
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
L10:
    System.String call_10 = __stack2.Trim(); // metadata method 186154
    var call_12 = "|KR_L2_TOK_2026" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    System.String call_13 = System.String.Concat(call_10, call_12); // metadata method 186089
    System.Byte[] call_14 = __stack1.GetBytes(call_13); // metadata method 191472
    System.Byte[] call_15 = __stack0.ComputeHash(call_14); // metadata method 191735
    v1 = call_15;
    __leavePoint = 28; // VM falls through into finally; see cfg.json
L18:
    goto L19;   // 19
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L19:
    v2 = (v0 == null);
    var __condition24 = v2;
    if (__condition24) goto L27;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L25:
    v0.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L27:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L28:
return v1;
    // handler table: [[2, -1, 3, 19, 19, 28]]
