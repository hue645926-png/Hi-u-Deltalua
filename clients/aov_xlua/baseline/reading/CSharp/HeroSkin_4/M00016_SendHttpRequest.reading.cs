// HeroSkin_4 / SendHttpRequest: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00016_SendHttpRequest.ifx.
// CFG: M00016_SendHttpRequest.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 16 · 201 instructions · handlers=[[0, 14, 33, 37, 37, 40], [2, -1, 56, 88, 88, 97], [2, -1, 54, 97, 97, 106], [2, -1, 51, 106, 106, 115], [2, -1, 127, 162, 162, 171], [0, 14, 116, 173, 173, 176], [0, 42, 4, 115, 115, 191], [0, 14, 4, 115, 191, 199]]
// ──────────────────────────────────────────────────────────
    *(a3) = "";
    var call_5 = M00017_PercentEncodeNonAsciiUrl(a0); // VM call; one return from target VM Ret operand
    System.Net.WebRequest call_6 = System.Net.WebRequest.Create(call_5); // metadata method 229067
    v0 = (System.Net.HttpWebRequest)call_6;
    v0.Method = "GET"; // metadata: void
    v0.Proxy = null; // metadata: void
    System.Net.WebHeaderCollection call_16 = v0.Headers; // metadata method 229080
    var call_18 = "X-Resource-Manifest-Context" /* hằng đã giải bằng VM3 */; // VM call; one return from target VM Ret operand
    call_16.Add(call_18, a1); // metadata: void
    System.IAsyncResult call_24 = v0.BeginGetResponse(null, null); // metadata method 229089
    v1 = call_24;
    System.Threading.WaitHandle call_27 = v1.AsyncWaitHandle; // metadata method 187469
    System.Boolean call_29 = call_27.WaitOne(a2); // metadata method 190391
    v12 = call_29;
    var __condition32 = v12;
    if (__condition32) goto L47;
L33:
    v0.Abort(); // metadata: void
    goto L40;   // 40
    // No incoming state in the current CFG model.
L36:
L37:
    /*pop*/ caughtException_37;
    goto L40;   // 40
    // No incoming state in the current CFG model.
L39:
L40:
    *(a3) = "ERR:NETWORK_TIMEOUT";
    v11 = null;
    goto L199;   // 199
    // No incoming state in the current CFG model.
L46:
L47:
    System.Net.WebResponse call_49 = v0.EndGetResponse(v1); // metadata method 229090
    v2 = call_49;
    System.IO.Stream call_52 = v2.GetResponseStream(); // metadata method 229111
    v3 = call_52;
    v4 = new System.IO.MemoryStream();
    v5 = new System.Byte[8192];
    goto L80;   // 80
L60:
    System.Int32 call_66 = v3.Read(v5, 0, ((I4)v5.Length)); // metadata method 195777
    v6 = call_66;
    v12 = (v6 > 0);
    var __condition73 = v12;
    if (__condition73) goto L75;
L74:
    goto L83;   // 83
L75:
    v4.Write(v5, 0, v6); // metadata: void
L80:
    v12 = 1;
    goto L60;   // 60
L83:
    System.Byte[] call_84 = v4.ToArray(); // metadata method 195349
    v11 = call_84;
    __leavePoint = 199; // VM falls through into finally; see cfg.json
L87:
    goto L88;   // 88
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L88:
    v12 = (v4 == null);
    var __condition93 = v12;
    if (__condition93) goto L96;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L94:
    v4.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L96:
__EndFinally(2); // context-dependent rethrow/continuation; see cfg.json
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L97:
    v12 = (v3 == null);
    var __condition102 = v12;
    if (__condition102) goto L105;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L103:
    v3.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L105:
__EndFinally(3); // context-dependent rethrow/continuation; see cfg.json
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L106:
    v12 = (v2 == null);
    var __condition111 = v12;
    if (__condition111) goto L114;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L112:
    v2.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L114:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L115:
    v7 = caughtException_115;
    System.Net.WebResponse call_117 = v7.Response; // metadata method 229025
    v12 = (call_117 == null);
    var __condition122 = v12;
    if (__condition122) goto L171;
L123:
    System.Net.WebResponse call_124 = v7.Response; // metadata method 229025
    System.IO.Stream call_125 = call_124.GetResponseStream(); // metadata method 229111
    v8 = call_125;
    v12 = (v8 == null);
    var __condition132 = v12;
    if (__condition132) goto L160;
L133:
    v9 = new System.Byte[128];
    System.Int32 call_142 = v8.Read(v9, 0, ((I4)v9.Length)); // metadata method 195777
    v10 = call_142;
    v12 = ((v10 > 0) == 0);
    var __condition151 = v12;
    if (__condition151) goto L160;
L152:
    System.Text.Encoding call_153 = System.Text.Encoding.UTF8; // metadata method 191499
    System.String call_157 = call_153.GetString(v9, 0, v10); // metadata method 191495
    System.String call_158 = call_157.Trim(); // metadata method 186154
    *(a3) = call_158;
L160:
    __leavePoint = 171; // VM falls through into finally; see cfg.json
L161:
    goto L162;   // 162
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L162:
    v12 = (v8 == null);
    var __condition167 = v12;
    if (__condition167) goto L170;
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L168:
    v8.Dispose(); // metadata: void
    // EH-context-dependent stack entry: heights=[0, 1]; see cfg.json
L170:
__EndFinally(-1); // context-dependent rethrow/continuation; see cfg.json
L171:
    goto L176;   // 176
    // No incoming state in the current CFG model.
L172:
L173:
    /*pop*/ caughtException_173;
    goto L176;   // 176
    // No incoming state in the current CFG model.
L175:
L176:
    System.Boolean call_178 = System.String.IsNullOrEmpty(*(a3)); // metadata method 186225
    v12 = (call_178 == 0);
    var __condition183 = v12;
    if (__condition183) goto L187;
L184:
    *(a3) = "ERR:NETWORK";
L187:
    v11 = null;
    goto L199;   // 199
    // No incoming state in the current CFG model.
L190:
L191:
    /*pop*/ caughtException_191;
    *(a3) = "ERR:NETWORK";
    v11 = null;
    goto L199;   // 199
    // No incoming state in the current CFG model.
L198:
L199:
return v11;
    // handler table: [[0, 14, 33, 37, 37, 40], [2, -1, 56, 88, 88, 97], [2, -1, 54, 97, 97, 106], [2, -1, 51, 106, 106, 115], [2, -1, 127, 162, 162, 171], [0, 14, 116, 173, 173, 176], [0, 42, 4, 115, 115, 191], [0, 14, 4, 115, 191, 199]]
