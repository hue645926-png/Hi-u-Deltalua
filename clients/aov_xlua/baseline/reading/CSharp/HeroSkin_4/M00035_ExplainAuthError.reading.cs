// HeroSkin_4 / ExplainAuthError: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00035_ExplainAuthError.ifx.
// CFG: M00035_ExplainAuthError.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 35 · 129 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = System.String.IsNullOrEmpty(a0); // metadata method 186225
    v1 = (call_2 == 0);
    var __condition7 = v1;
    if (__condition7) goto L11;
L8:
    v0 = "Không thể kết nối máy chủ. Vui lòng kiểm tra mạng và thử lại.";
    goto L127;   // 127
L11:
    System.Int32 call_14 = a0.IndexOf("INVALID_KEY", 5); // metadata method 186187
    v1 = (call_14 < 0);
    var __condition19 = v1;
    if (__condition19) goto L23;
L20:
    v0 = "Mã bản quyền không hợp lệ hoặc không tồn tại. Vui lòng kiểm tra lại.";
    goto L127;   // 127
L23:
    System.Int32 call_26 = a0.IndexOf("KEY_EXPIRED", 5); // metadata method 186187
    v1 = (call_26 < 0);
    var __condition31 = v1;
    if (__condition31) goto L35;
L32:
    v0 = "Mã bản quyền đã hết hạn sử dụng. Vui lòng liên hệ Admin để gia hạn.";
    goto L127;   // 127
L35:
    System.Int32 call_38 = a0.IndexOf("KEY_DISABLED", 5); // metadata method 186187
    v1 = (call_38 < 0);
    var __condition43 = v1;
    if (__condition43) goto L47;
L44:
    v0 = "Mã bản quyền đang bị tạm khóa. Vui lòng liên hệ Admin để hỗ trợ.";
    goto L127;   // 127
L47:
    System.Int32 call_50 = a0.IndexOf("DEVICE_LIMIT", 5); // metadata method 186187
    var __condition52 = call_50 >= 0;
    if (__condition52) goto L66;
L53:
    System.Int32 call_56 = a0.IndexOf("ACTIVATION_ALREADY_USED", 5); // metadata method 186187
    var __condition58 = call_56 >= 0;
    if (__condition58) goto L66;
L59:
    System.Int32 call_62 = a0.IndexOf("DEVICE_MISMATCH", 5); // metadata method 186187
    var __edge0_0 = (call_62 < 0);
    __stack0 = __edge0_0;
    goto L67;   // 67
L66:
    var __edge1_0 = 0;
    __stack0 = __edge1_0;
L67:
    v1 = __stack0;
    var __condition69 = v1;
    if (__condition69) goto L73;
L70:
    v0 = "Mã này đã gắn với thiết bị khác. Vui lòng báo Admin đặt lại thiết bị.";
    goto L127;   // 127
L73:
    System.Int32 call_76 = a0.IndexOf("TOKEN_REUSE", 5); // metadata method 186187
    v1 = (call_76 < 0);
    var __condition81 = v1;
    if (__condition81) goto L85;
L82:
    v0 = "Phát hiện đăng nhập bất thường — mã đã bị tạm khóa. Liên hệ Admin để mở lại.";
    goto L127;   // 127
L85:
    System.Int32 call_88 = a0.IndexOf("TOKEN_REVOKED", 5); // metadata method 186187
    v1 = (call_88 < 0);
    var __condition93 = v1;
    if (__condition93) goto L97;
L94:
    v0 = "Phiên thiết bị đã được đặt lại. Vui lòng dán mã bản quyền để kích hoạt lại.";
    goto L127;   // 127
L97:
    System.Int32 call_100 = a0.IndexOf("PLATFORM_MISMATCH", 5); // metadata method 186187
    v1 = (call_100 < 0);
    var __condition105 = v1;
    if (__condition105) goto L109;
L106:
    v0 = "Mã này chỉ dùng cho hệ điều hành khác (iOS / Android).";
    goto L127;   // 127
L109:
    System.Int32 call_112 = a0.IndexOf("RATE_LIMIT", 5); // metadata method 186187
    v1 = (call_112 < 0);
    var __condition117 = v1;
    if (__condition117) goto L121;
L118:
    v0 = "Thao tác quá nhanh. Vui lòng chờ 1 phút rồi thử lại.";
    goto L127;   // 127
L121:
    System.String call_124 = System.String.Concat("Xác thực không thành công (", a0, "). Vui lòng thử lại hoặc báo Admin."); // metadata method 186090
    v0 = call_124;
    goto L127;   // 127
L127:
return v0;
