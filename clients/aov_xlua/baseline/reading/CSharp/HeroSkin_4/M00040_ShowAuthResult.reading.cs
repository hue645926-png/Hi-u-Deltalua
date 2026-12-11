// HeroSkin_4 / ShowAuthResult: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00040_ShowAuthResult.ifx.
// CFG: M00040_ShowAuthResult.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 40 · 103 instructions · handlers=[[0, 14, 1, 99, 99, 102]]
// ──────────────────────────────────────────────────────────
    XLua.LuaEnv call_1 = Assets.LuaAdapter.LuaRoot.LuaEnv; // metadata method 36150
    v0 = call_1;
    v4 = ((v0 == null) == 0);
    var __condition10 = v4;
    if (__condition10) goto L13;
L11:
    goto L102;   // 102
    // No incoming state in the current CFG model.
L12:
L13:
    var call_14 = M00034_EscapeLuaString(a1); // VM call; one return from target VM Ret operand
    v1 = call_14;
    var call_17 = M00034_EscapeLuaString(a2); // VM call; one return from target VM Ret operand
    v2 = call_17;
    v5 = new System.String[15];
    v5[0] = "pcall(function() if rawget(_G,'__kr_key_gui_wait') then   rawset(_G,'__kr_key_gui_ok',";
    var __condition29 = a0;
    var __edge0_0 = v5;
    var __edge0_1 = 1;
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    if (__condition29) goto L32;
L30:
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = "false";
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    goto L33;   // 33
L32:
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = "true";
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
L33:
    __stack0[__stack1] = __stack2;
    v5[2] = ");   rawset(_G,'__kr_key_gui_msg','";
    v5[3] = v2;
    v5[4] = "');   rawset(_G,'__kr_key_gui_ttl','";
    v5[5] = v1;
    v5[6] = LuaFragment_S00150 /* source/IFix/HeroSkin_4/strings/S00150.lua.fragment */;
    v5[7] = v2;
    v5[8] = "','";
    v5[9] = v1;
    v5[10] = "',false) end); elseif ui and ui.OpenTips then pcall(function() ui:OpenTips('";
    v5[11] = v1;
    v5[12] = ": ";
    v5[13] = v2;
    v5[14] = "',false,6.0) end); end; end)";
    System.String call_87 = System.String.Concat(v5); // metadata method 186092
    v3 = call_87;
    System.Text.Encoding call_90 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_92 = call_90.GetBytes(v3); // metadata method 191472
    System.Object[] call_95 = v0.DoString(call_92, "@ui_res", null); // metadata method 257504
    /*pop*/ call_95;
    goto L102;   // 102
    // No incoming state in the current CFG model.
L98:
L99:
    /*pop*/ caughtException_99;
    goto L102;   // 102
    // No incoming state in the current CFG model.
L101:
L102:
return;
    // handler table: [[0, 14, 1, 99, 99, 102]]
