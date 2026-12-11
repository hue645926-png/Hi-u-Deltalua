// HeroSkin_4 / IsProtectedPreference: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_4/methods/M00026_IsProtectedPreference.ifx.
// CFG: M00026_IsProtectedPreference.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// ──────────────────────────────────────────────────────────
// block 26 · 62 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_3 = System.String.op_Equality(a0, "공간인덱스엔진.전장가시성동기화.활성화"); // metadata method 186072
    var __condition4 = call_3;
    if (__condition4) goto L57;
L5:
    System.Boolean call_7 = System.String.op_Equality(a0, "공간인덱스엔진.스킬재사용주기추적.활성화"); // metadata method 186072
    var __condition8 = call_7;
    if (__condition8) goto L57;
L9:
    System.Boolean call_11 = System.String.op_Equality(a0, "공간인덱스엔진.경계볼륨투영프레임.활성화"); // metadata method 186072
    var __condition12 = call_11;
    if (__condition12) goto L57;
L13:
    System.Boolean call_15 = System.String.op_Equality(a0, "공간인덱스엔진.중립오브젝트미니맵.표시모드"); // metadata method 186072
    var __condition16 = call_15;
    if (__condition16) goto L57;
L17:
    System.Boolean call_19 = System.String.op_Equality(a0, "전투보조알고리즘.정글오브젝트판정.활성화"); // metadata method 186072
    var __condition20 = call_19;
    if (__condition20) goto L57;
L21:
    System.Boolean call_23 = System.String.op_Equality(a0, "전투보조알고리즘.정글오브젝트판정.대상정책"); // metadata method 186072
    var __condition24 = call_23;
    if (__condition24) goto L57;
L25:
    System.Boolean call_27 = System.String.op_Equality(a0, "전투보조알고리즘.마무리임계치판정.활성화"); // metadata method 186072
    var __condition28 = call_27;
    if (__condition28) goto L57;
L29:
    System.Boolean call_31 = System.String.op_Equality(a0, "전투보조알고리즘.연계시퀀스모듈가.활성화"); // metadata method 186072
    var __condition32 = call_31;
    if (__condition32) goto L57;
L33:
    System.Boolean call_35 = System.String.op_Equality(a0, "전투보조알고리즘.연계시퀀스모듈나.활성화"); // metadata method 186072
    var __condition36 = call_35;
    if (__condition36) goto L57;
L37:
    System.Boolean call_39 = System.String.op_Equality(a0, "전투보조알고리즘.연계시퀀스모듈다.활성화"); // metadata method 186072
    var __condition40 = call_39;
    if (__condition40) goto L57;
L41:
    System.Boolean call_43 = System.String.op_Equality(a0, "전투보조알고리즘.탄도예측벡터연산.활성화"); // metadata method 186072
    var __condition44 = call_43;
    if (__condition44) goto L57;
L45:
    System.Boolean call_47 = System.String.op_Equality(a0, "전투보조알고리즘.탄도예측벡터연산.시각화모드"); // metadata method 186072
    var __condition48 = call_47;
    if (__condition48) goto L57;
L49:
    System.Boolean call_51 = System.String.op_Equality(a0, "전투보조알고리즘.탄도예측벡터연산.표적선택정책"); // metadata method 186072
    var __condition52 = call_51;
    if (__condition52) goto L57;
L53:
    System.Boolean call_55 = System.String.op_Equality(a0, "카메라투영행렬.시야거리배율.계수"); // metadata method 186072
    var __edge0_0 = call_55;
    __stack0 = __edge0_0;
    goto L58;   // 58
L57:
    var __edge1_0 = 1;
    __stack0 = __edge1_0;
L58:
    v0 = __stack0;
    goto L60;   // 60
L60:
return v0;
