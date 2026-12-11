// HeroSkin_4 / LicenseExchange: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00007_LicenseExchange.ifx.
// CFG: M00007_LicenseExchange.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 7 · 51 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    v5 = default(System.Guid);
    *(a4) = "";
    System.Guid call_6 = System.Guid.NewGuid(); // metadata method 187408
    v5 = call_6;
    System.String call_10 = v5.ToString("N"); // metadata method 187438
    v0 = call_10;
    var call_18 = M00008_BuildRequestForm(a0, a1, a2, v0, a3, &v1); // VM call; one return from target VM Ret operand
    v2 = call_18;
    var call_21 = "https://industrial-classification-louis-thoroughly.trycloudflare.com/통합보안아키텍처게이트웨이/분산클라이언트구성요소/실시간무결성검증및동기화파이프라인/양자내성세션교환채널" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    var call_25 = M00016_SendHttpRequest(call_21, v2, 15000, a4); // VM call; one return from target VM Ret operand
    v3 = call_25;
    var __condition28 = v3;
    if (!__condition28) goto L35;
L29:
    var __edge0_0 = (((I4)v3.Length) < 57);
    __stack0 = __edge0_0;
    goto L36;   // 36
L35:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L36:
    v6 = __stack0;
    var __condition38 = v6;
    if (__condition38) goto L46;
L39:
    var call_43 = M00018_DecodeResponseAndRunLua(v3, v1, v0, a1); // VM call; one return from target VM Ret operand
    v4 = call_43;
    goto L49;   // 49
L46:
    v4 = 0;
    goto L49;   // 49
L49:
return v4;
