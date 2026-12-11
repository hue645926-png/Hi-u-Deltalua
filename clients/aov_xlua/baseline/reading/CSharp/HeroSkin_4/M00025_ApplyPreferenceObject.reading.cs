// HeroSkin_4 / ApplyPreferenceObject: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00025_ApplyPreferenceObject.ifx.
// CFG: M00025_ApplyPreferenceObject.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 25 · 371 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Int32 call_2 = a0.Length; // metadata method 186257
    v0 = call_2;
    goto L364;   // 364
L5:
    goto L10;   // 10
L6:
    a1 = (a1 + 1);
L10:
    var __condition12 = a1 >= v0;
    if (__condition12) goto L41;
L13:
    System.Char call_15 = a0.get_Chars(a1); // metadata method 186284
    var __condition17 = call_15 == 32;
    if (__condition17) goto L39;
L18:
    System.Char call_20 = a0.get_Chars(a1); // metadata method 186284
    var __condition22 = call_20 == 9;
    if (__condition22) goto L39;
L23:
    System.Char call_25 = a0.get_Chars(a1); // metadata method 186284
    var __condition27 = call_25 == 13;
    if (__condition27) goto L39;
L28:
    System.Char call_30 = a0.get_Chars(a1); // metadata method 186284
    var __condition32 = call_30 == 10;
    if (__condition32) goto L39;
L33:
    System.Char call_35 = a0.get_Chars(a1); // metadata method 186284
    var __edge0_0 = (call_35 == 44);
    __stack0 = __edge0_0;
    goto L40;   // 40
L39:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L40:
    goto L42;   // 42
L41:
    var __edge2_0 = 0;
    __stack0 = __edge2_0;
L42:
    v8 = __stack0;
    var __condition44 = v8;
    if (__condition44) goto L6;
L45:
    var __condition47 = a1 >= v0;
    if (__condition47) goto L56;
L48:
    System.Char call_50 = a0.get_Chars(a1); // metadata method 186284
    var __edge3_0 = ((call_50 == 125) == 0);
    __stack0 = __edge3_0;
    goto L57;   // 57
L56:
    var __edge4_0 = 0;
    __stack0 = __edge4_0;
L57:
    v8 = __stack0;
    var __condition59 = v8;
    if (__condition59) goto L61;
L60:
    goto L370;   // 370
L61:
    System.Char call_63 = a0.get_Chars(a1); // metadata method 186284
    v8 = (call_63 == 34);
    var __condition68 = v8;
    if (__condition68) goto L70;
L69:
    goto L370;   // 370
L70:
    var call_72 = M00022_ReadJsonQuotedString(a0, &a1); // VM call; one return from target VM Ret operand
    v1 = call_72;
    goto L79;   // 79
L75:
    a1 = (a1 + 1);
L79:
    var __condition81 = a1 >= v0;
    if (__condition81) goto L90;
L82:
    System.Char call_84 = a0.get_Chars(a1); // metadata method 186284
    var __edge5_0 = ((call_84 == 58) == 0);
    __stack0 = __edge5_0;
    goto L91;   // 91
L90:
    var __edge6_0 = 0;
    __stack0 = __edge6_0;
L91:
    v8 = __stack0;
    var __condition93 = v8;
    if (__condition93) goto L75;
L94:
    v8 = (a1 < v0);
    var __condition99 = v8;
    if (__condition99) goto L101;
L100:
    goto L370;   // 370
L101:
    a1 = (a1 + 1);
    goto L110;   // 110
L106:
    a1 = (a1 + 1);
L110:
    var __condition112 = a1 >= v0;
    if (__condition112) goto L136;
L113:
    System.Char call_115 = a0.get_Chars(a1); // metadata method 186284
    var __condition117 = call_115 == 32;
    if (__condition117) goto L134;
L118:
    System.Char call_120 = a0.get_Chars(a1); // metadata method 186284
    var __condition122 = call_120 == 9;
    if (__condition122) goto L134;
L123:
    System.Char call_125 = a0.get_Chars(a1); // metadata method 186284
    var __condition127 = call_125 == 13;
    if (__condition127) goto L134;
L128:
    System.Char call_130 = a0.get_Chars(a1); // metadata method 186284
    var __edge7_0 = (call_130 == 10);
    __stack0 = __edge7_0;
    goto L135;   // 135
L134:
    var __edge8_0 = 1;
    __stack0 = __edge8_0;
L135:
    goto L137;   // 137
L136:
    var __edge9_0 = 0;
    __stack0 = __edge9_0;
L137:
    v8 = __stack0;
    var __condition139 = v8;
    if (__condition139) goto L106;
L140:
    v8 = (a1 < v0);
    var __condition145 = v8;
    if (__condition145) goto L147;
L146:
    goto L370;   // 370
L147:
    System.Char call_149 = a0.get_Chars(a1); // metadata method 186284
    v8 = ((call_149 == 34) == 0);
    var __condition156 = v8;
    if (__condition156) goto L170;
L157:
    var call_159 = M00022_ReadJsonQuotedString(a0, &a1); // VM call; one return from target VM Ret operand
    v2 = call_159;
    System.Boolean call_162 = System.String.IsNullOrEmpty(v1); // metadata method 186225
    v8 = call_162;
    var __condition165 = v8;
    if (__condition165) goto L169;
L166:
    UnityEngine.PlayerPrefs.SetString(v1, v2); // metadata: void
L169:
    goto L364;   // 364
L170:
    v3 = a1;
    goto L177;   // 177
L173:
    a1 = (a1 + 1);
L177:
    var __condition179 = a1 >= v0;
    if (__condition179) goto L208;
L180:
    System.Char call_182 = a0.get_Chars(a1); // metadata method 186284
    var __condition184 = call_182 == 44;
    if (__condition184) goto L208;
L185:
    System.Char call_187 = a0.get_Chars(a1); // metadata method 186284
    var __condition189 = call_187 == 125;
    if (__condition189) goto L208;
L190:
    System.Char call_192 = a0.get_Chars(a1); // metadata method 186284
    var __condition194 = call_192 == 32;
    if (__condition194) goto L208;
L195:
    System.Char call_197 = a0.get_Chars(a1); // metadata method 186284
    var __condition199 = call_197 == 13;
    if (__condition199) goto L208;
L200:
    System.Char call_202 = a0.get_Chars(a1); // metadata method 186284
    var __edge10_0 = ((call_202 == 10) == 0);
    __stack0 = __edge10_0;
    goto L209;   // 209
L208:
    var __edge11_0 = 0;
    __stack0 = __edge11_0;
L209:
    v8 = __stack0;
    var __condition211 = v8;
    if (__condition211) goto L173;
L212:
    System.String call_217 = a0.Substring(v3, (a1 - v3)); // metadata method 186146
    v4 = call_217;
    System.Boolean call_220 = System.String.IsNullOrEmpty(v1); // metadata method 186225
    var __condition221 = call_220;
    if (__condition221) goto L225;
L222:
    System.Boolean call_223 = System.String.IsNullOrEmpty(v4); // metadata method 186225
    var __edge12_0 = call_223;
    __stack0 = __edge12_0;
    goto L226;   // 226
L225:
    var __edge13_0 = 1;
    __stack0 = __edge13_0;
L226:
    v8 = __stack0;
    var __condition228 = v8;
    if (__condition228) goto L364;
L229:
    var call_230 = M00026_IsProtectedPreference(v1); // VM call; one return from target VM Ret operand
    v5 = call_230;
    System.Boolean call_234 = System.String.op_Equality(v4, "true"); // metadata method 186072
    v8 = (call_234 == 0);
    var __condition239 = v8;
    if (__condition239) goto L253;
L240:
    var __condition241 = v5;
    if (!__condition241) goto L245;
L242:
    var call_243 = M00027_IsPreferenceLocked(v1); // VM call; one return from target VM Ret operand
    var __edge14_0 = call_243;
    __stack0 = __edge14_0;
    goto L246;   // 246
L245:
    var __edge15_0 = 0;
    __stack0 = __edge15_0;
L246:
    v8 = __stack0;
    var __condition248 = v8;
    if (__condition248) goto L252;
L249:
    UnityEngine.PlayerPrefs.SetInt(v1, 1); // metadata: void
L252:
    goto L364;   // 364
L253:
    System.Boolean call_255 = System.String.op_Equality(v4, "false"); // metadata method 186072
    v8 = (call_255 == 0);
    var __condition260 = v8;
    if (__condition260) goto L273;
L261:
    UnityEngine.PlayerPrefs.SetInt(v1, 0); // metadata: void
    v8 = (v5 == 0);
    var __condition269 = v8;
    if (__condition269) goto L272;
L270:
    M00024_ClearPreferenceLock(v1); // void from target VM Ret operand
L272:
    goto L364;   // 364
L273:
    System.Int32 call_275 = v4.IndexOf(46); // metadata method 186170
    v8 = (call_275 < 0);
    var __condition280 = v8;
    if (__condition280) goto L322;
L281:
    System.Globalization.CultureInfo call_283 = System.Globalization.CultureInfo.InvariantCulture; // metadata method 196842
    System.Boolean call_285 = System.Single.TryParse(v4, 167, call_283, ref v6); // metadata method 188020
    v8 = (call_285 == 0);
    var __condition290 = v8;
    if (__condition290) goto L321;
L291:
    v8 = (v6 >u 0f);
    var __condition296 = v8;
    if (__condition296) goto L309;
L297:
    UnityEngine.PlayerPrefs.SetFloat(v1, v6); // metadata: void
    v8 = (v5 == 0);
    var __condition305 = v8;
    if (__condition305) goto L308;
L306:
    M00024_ClearPreferenceLock(v1); // void from target VM Ret operand
L308:
    goto L321;   // 321
L309:
    var __condition310 = v5;
    if (!__condition310) goto L314;
L311:
    var call_312 = M00027_IsPreferenceLocked(v1); // VM call; one return from target VM Ret operand
    var __edge16_0 = call_312;
    __stack0 = __edge16_0;
    goto L315;   // 315
L314:
    var __edge17_0 = 0;
    __stack0 = __edge17_0;
L315:
    v8 = __stack0;
    var __condition317 = v8;
    if (__condition317) goto L321;
L318:
    UnityEngine.PlayerPrefs.SetFloat(v1, v6); // metadata: void
L321:
    goto L364;   // 364
L322:
    System.Globalization.CultureInfo call_324 = System.Globalization.CultureInfo.InvariantCulture; // metadata method 196842
    System.Boolean call_326 = System.Int32.TryParse(v4, 7, call_324, ref v7); // metadata method 187552
    v8 = (call_326 == 0);
    var __condition331 = v8;
    if (__condition331) goto L364;
L332:
    v8 = ((v7 == 0) == 0);
    var __condition339 = v8;
    if (__condition339) goto L352;
L340:
    UnityEngine.PlayerPrefs.SetInt(v1, 0); // metadata: void
    v8 = (v5 == 0);
    var __condition348 = v8;
    if (__condition348) goto L351;
L349:
    M00024_ClearPreferenceLock(v1); // void from target VM Ret operand
L351:
    goto L364;   // 364
L352:
    var __condition353 = v5;
    if (!__condition353) goto L357;
L354:
    var call_355 = M00027_IsPreferenceLocked(v1); // VM call; one return from target VM Ret operand
    var __edge18_0 = call_355;
    __stack0 = __edge18_0;
    goto L358;   // 358
L357:
    var __edge19_0 = 0;
    __stack0 = __edge19_0;
L358:
    v8 = __stack0;
    var __condition360 = v8;
    if (__condition360) goto L364;
L361:
    UnityEngine.PlayerPrefs.SetInt(v1, v7); // metadata: void
L364:
    v8 = (a1 < v0);
    var __condition369 = v8;
    if (__condition369) goto L5;
L370:
return;
