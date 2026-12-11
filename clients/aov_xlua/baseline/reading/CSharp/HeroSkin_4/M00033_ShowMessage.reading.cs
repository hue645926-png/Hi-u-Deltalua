// HeroSkin_4 / ShowMessage: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00033_ShowMessage.ifx.
// CFG: M00033_ShowMessage.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 33 · 77 instructions · handlers=[[0, 14, 1, 73, 73, 76]]
// ──────────────────────────────────────────────────────────
    XLua.LuaEnv call_1 = Assets.LuaAdapter.LuaRoot.LuaEnv; // metadata method 36150
    v0 = call_1;
    v5 = ((v0 == null) == 0);
    var __condition10 = v5;
    if (__condition10) goto L13;
L11:
    goto L76;   // 76
    // No incoming state in the current CFG model.
L12:
L13:
    var call_14 = M00034_EscapeLuaString(a0); // VM call; one return from target VM Ret operand
    v1 = call_14;
    var call_17 = M00034_EscapeLuaString(a1); // VM call; one return from target VM Ret operand
    v2 = call_17;
    v6 = new System.String[9];
    v6[0] = LuaFragment_S00095 /* source/IFix/HeroSkin_4/strings/S00095.lua.fragment */;
    v6[1] = v2;
    v6[2] = "','";
    v6[3] = v1;
    v6[4] = "',false) end); elseif ui.OpenTips then pcall(function() ui:OpenTips('";
    v6[5] = v1;
    v6[6] = ": ";
    v6[7] = v2;
    v6[8] = "',false,6.0) end); end; end; end)";
    System.String call_59 = System.String.Concat(v6); // metadata method 186092
    v3 = call_59;
    System.Text.Encoding call_61 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_63 = call_61.GetBytes(v3); // metadata method 191472
    v4 = call_63;
    System.Object[] call_69 = v0.DoString(v4, "@ui_msg", null); // metadata method 257504
    /*pop*/ call_69;
    goto L76;   // 76
    // No incoming state in the current CFG model.
L72:
L73:
    /*pop*/ caughtException_73;
    goto L76;   // 76
    // No incoming state in the current CFG model.
L75:
L76:
return;
    // handler table: [[0, 14, 1, 73, 73, 76]]
