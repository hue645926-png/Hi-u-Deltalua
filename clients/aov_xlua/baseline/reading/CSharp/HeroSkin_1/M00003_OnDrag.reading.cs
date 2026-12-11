// HeroSkin_1 / OnDrag: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00003_OnDrag.ifx.
// CFG: M00003_OnDrag.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.UI.OLDSYS_CUIMultiGestureDriver::OnDrag(UnityEngine.EventSystems.PointerEventData)
// VM arguments: Assets.Scripts.UI.OLDSYS_CUIMultiGestureDriver a0, UnityEngine.EventSystems.PointerEventData a1
// ──────────────────────────────────────────────────────────
// block 3 · 186 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(25909); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L26;
L4:
    System.Boolean call_21 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(25909, ref v0, ref v1, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
    var __condition22 = call_21;
    if (!__condition22) goto L26;
L23:
    var __condition24 = v0;
    if (!__condition24) goto L26;
L25:
return;
L26:
    System.Boolean call_29 = UnityEngine.Object.op_Inequality(a0.m_belongedFormScript, null); // metadata method 234810
    var __condition30 = call_29;
    if (!__condition30) goto L44;
L31:
    System.Boolean call_33 = a0.m_belongedFormScript.IsHided(); // metadata method 260079
    var __condition34 = call_33;
    if (__condition34) goto L43;
L35:
    System.Boolean call_37 = a0.m_belongedFormScript.IsInFadeIn(); // metadata method 260067
    var __condition38 = call_37;
    if (__condition38) goto L43;
L39:
    System.Boolean call_41 = a0.m_belongedFormScript.IsInFadeOut(); // metadata method 260068
    var __condition42 = call_41;
    if (!__condition42) goto L44;
L43:
return;
L44:
    System.Boolean call_47 = UnityEngine.Object.op_Inequality(a0.m_belongedFormScript, null); // metadata method 234810
    var __condition48 = call_47;
    if (!__condition48) goto L65;
L49:
    System.Boolean call_53 = System.String.op_Equality(a0.m_belongedFormScript.m_formPath, FRIENDRANK_FORM_PATH/*static*/); // metadata method 186072
    var __condition54 = call_53;
    if (!__condition54) goto L65;
L55:
    System.Boolean call_58 = bq.ccs.get_settings_value_bool("lobby.friend_rank.gesture_lua_guard", 1, 0); // metadata method 249709
    var __condition59 = call_58;
    if (!__condition59) goto L65;
L60:
    System.Boolean call_62 = Assets.LuaAdapter.LuaInteraction.CallStatic<System.Boolean>("AOV.Lobby.LobbyFriendRankWnd", "CanProcessLobbyGesture"); // metadata method 36099
    var __condition63 = call_62;
    if (__condition63) goto L65;
L64:
return;
L65:
    var __condition67 = a0.m_driverEnabled;
    if (!__condition67) goto L71;
L68:
    var __condition70 = a0.m_deviceLevelAllowed;
    if (__condition70) goto L76;
L71:
    System.Boolean call_73 = SGameLog/*static*/.info("[OLDSYS_MultiGesture] OnDrag SKIP: driverEnabled=false"); // metadata method 249773
    /*pop*/ call_73;
return;
L76:
    System.Boolean call_78 = a0.IsActivePointer(a1); // metadata method 44987
    var __condition79 = call_78;
    if (__condition79) goto L81;
L80:
return;
L81:
    var __condition83 = a0.m_isDirectionLocked;
    if (__condition83) goto L163;
L84:
    UnityEngine.Vector2 call_88 = a1.delta; // metadata method 248613
    UnityEngine.Vector2 call_89 = UnityEngine.Vector2.op_Addition(a0.m_pendingDelta, call_88); // metadata method 234190
    a0.m_pendingDelta = call_89;
    UnityEngine.Vector2 call_92 = a1.position; // metadata method 248611
    System.Single call_95 = UnityEngine.Vector2.Distance(call_92, a0.m_startPosition); // metadata method 234181
    var __condition98 = call_95 <u a0.m_directionLockThreshold;
    if (__condition98) goto L185;
L99:
    a0.m_hasMeaningfulDrag = 1;
    System.Boolean call_105 = a0.TryLockDirection(a0.m_pendingDelta); // metadata method 44991
    var __condition106 = call_105;
    if (!__condition106) goto L134;
L107:
    var __dup116 = a0.m_lockedSlot.progressTargets;
    var __condition117 = __dup116;
    var __edge0_0 = SGameLog/*static*/;
    var __edge0_1 = "[OLDSYS_MultiGesture] Direction LOCKED, dir={0}, targets={1}";
    var __edge0_2 = (object)a0.m_lockedSlot.direction;
    var __edge0_3 = __dup116;
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    __stack2 = __edge0_2;
    __stack3 = __edge0_3;
    if (__condition117) goto L121;
L118:
    /*pop*/ __stack3;
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = __stack2;
    var __edge1_3 = 0;
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    __stack3 = __edge1_3;
    goto L123;   // 123
L121:
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = __stack2;
    var __edge2_3 = ((I4)__stack3.Length);
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
    __stack3 = __edge2_3;
L123:
    System.String call_124 = System.String.Format(__stack1, __stack2, (object)__stack3); // metadata method 186094
    System.Boolean call_125 = __stack0.info(call_124); // metadata method 249773
    /*pop*/ call_125;
    UnityEngine.Vector2 call_131 = a1.position; // metadata method 248611
    a0.ForwardDragDelta(a0.m_pendingDelta, call_131); // metadata: void
return;
L134:
    System.Boolean call_142 = UnityEngine.Object.op_Inequality(a0.m_parentScrollRect, null); // metadata method 234810
    System.String call_144 = System.String.Format("[OLDSYS_MultiGesture] Direction lock FAILED, delta={0}, bubbleToScroll={1}", (object)a0.m_pendingDelta, (object)call_142); // metadata method 186094
    System.Boolean call_145 = SGameLog/*static*/.info(call_144); // metadata method 249773
    /*pop*/ call_145;
    System.Boolean call_150 = UnityEngine.Object.op_Inequality(a0.m_parentScrollRect, null); // metadata method 234810
    var __condition151 = call_150;
    if (!__condition151) goto L159;
L152:
    a0.m_bubbledToScrollRect = 1;
    a0.m_parentScrollRect.OnBeginDrag(a1); // metadata: void
L159:
    a0.m_isDirectionLocked = 1;
return;
L163:
    var __condition165 = a0.m_v2FanoutActive;
    if (!__condition165) goto L173;
L166:
    UnityEngine.Vector2 call_168 = a1.delta; // metadata method 248613
    UnityEngine.Vector2 call_170 = a1.position; // metadata method 248611
    a0.ForwardDragDelta(call_168, call_170); // metadata: void
return;
L173:
    var __condition175 = a0.m_bubbledToScrollRect;
    if (!__condition175) goto L185;
L176:
    System.Boolean call_179 = UnityEngine.Object.op_Inequality(a0.m_parentScrollRect, null); // metadata method 234810
    var __condition180 = call_179;
    if (!__condition180) goto L185;
L181:
    a0.m_parentScrollRect.OnDrag(a1); // metadata: void
L185:
return;
