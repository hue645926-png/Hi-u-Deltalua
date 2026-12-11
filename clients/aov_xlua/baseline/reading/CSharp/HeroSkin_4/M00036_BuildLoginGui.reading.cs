// HeroSkin_4 / BuildLoginGui: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00036_BuildLoginGui.ifx.
// CFG: M00036_BuildLoginGui.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 36 · 98 instructions · handlers=[[0, 14, 1, 94, 94, 97]]
// ──────────────────────────────────────────────────────────
    XLua.LuaEnv call_1 = Assets.LuaAdapter.LuaRoot.LuaEnv; // metadata method 36150
    v0 = call_1;
    v4 = ((v0 == null) == 0);
    var __condition10 = v4;
    if (__condition10) goto L13;
L11:
    goto L97;   // 97
    // No incoming state in the current CFG model.
L12:
L13:
    var call_14 = M00034_EscapeLuaString(a0); // VM call; one return from target VM Ret operand
    v1 = call_14;
    var call_17 = M00034_EscapeLuaString(a1); // VM call; one return from target VM Ret operand
    v2 = call_17;
    v5 = new System.String[10];
    v5[0] = LuaFragment_S00122 /* source/IFix/HeroSkin_4/strings/S00122.lua.fragment */;
    v5[1] = v2;
    v5[2] = LuaFragment_S00123 /* source/IFix/HeroSkin_4/strings/S00123.lua.fragment */;
    System.Boolean call_37 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    var __condition38 = call_37;
    var __edge0_0 = v5;
    var __edge0_1 = 3;
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    if (__condition38) goto L41;
L39:
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = "Col(0.30,0.09,0.12,0.78)";
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    goto L42;   // 42
L41:
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = "Col(0.08,0.12,0.19,0.75)";
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
L42:
    __stack0[__stack1] = __stack2;
    v5[4] = "; local stT=mkT(stR,'StT','";
    v5[5] = v1;
    v5[6] = "',26,";
    System.Boolean call_58 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    var __condition59 = call_58;
    var __edge3_0 = v5;
    var __edge3_1 = 7;
    __stack0 = __edge3_0;
    __stack1 = __edge3_1;
    if (__condition59) goto L62;
L60:
    var __edge4_0 = __stack0;
    var __edge4_1 = __stack1;
    var __edge4_2 = "Col(1.0,0.52,0.55,1)";
    __stack0 = __edge4_0;
    __stack1 = __edge4_1;
    __stack2 = __edge4_2;
    goto L63;   // 63
L62:
    var __edge5_0 = __stack0;
    var __edge5_1 = __stack1;
    var __edge5_2 = "Col(0.68,0.80,0.92,1)";
    __stack0 = __edge5_0;
    __stack1 = __edge5_1;
    __stack2 = __edge5_2;
L63:
    __stack0[__stack1] = __stack2;
    v5[8] = LuaFragment_S00130 /* source/IFix/HeroSkin_4/strings/S00130.lua.fragment */;
    var __condition72 = a2 > 0;
    var __edge6_0 = v5;
    var __edge6_1 = 9;
    __stack0 = __edge6_0;
    __stack1 = __edge6_1;
    if (__condition72) goto L75;
L73:
    var __edge7_0 = __stack0;
    var __edge7_1 = __stack1;
    var __edge7_2 = "_kr_open_gui()";
    __stack0 = __edge7_0;
    __stack1 = __edge7_1;
    __stack2 = __edge7_2;
    goto L80;   // 80
L75:
    System.String call_77 = a2.ToString(); // metadata method 187540
    System.String call_79 = System.String.Concat(LuaFragment_S00132 /* source/IFix/HeroSkin_4/strings/S00132.lua.fragment */, call_77, ",1,function() _kr_open_gui() end); _sched=true; end end); if not _sched then _kr_open_gui() end"); // metadata method 186090
    var __edge8_0 = __stack0;
    var __edge8_1 = __stack1;
    var __edge8_2 = call_79;
    __stack0 = __edge8_0;
    __stack1 = __edge8_1;
    __stack2 = __edge8_2;
L80:
    __stack0[__stack1] = __stack2;
    System.String call_82 = System.String.Concat(v5); // metadata method 186092
    v3 = call_82;
    System.Text.Encoding call_85 = System.Text.Encoding.UTF8; // metadata method 191499
    System.Byte[] call_87 = call_85.GetBytes(v3); // metadata method 191472
    System.Object[] call_90 = v0.DoString(call_87, "@ui_gui", null); // metadata method 257504
    /*pop*/ call_90;
    goto L97;   // 97
    // No incoming state in the current CFG model.
L93:
L94:
    /*pop*/ caughtException_94;
    goto L97;   // 97
    // No incoming state in the current CFG model.
L96:
L97:
return;
    // handler table: [[0, 14, 1, 94, 94, 97]]
