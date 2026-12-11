// HeroSkin_1 / OnBeginDrag: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00002_OnBeginDrag.ifx.
// CFG: M00002_OnBeginDrag.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.UI.OLDSYS_CUIMultiGestureDriver::OnBeginDrag(UnityEngine.EventSystems.PointerEventData)
// VM arguments: Assets.Scripts.UI.OLDSYS_CUIMultiGestureDriver a0, UnityEngine.EventSystems.PointerEventData a1
// ──────────────────────────────────────────────────────────
// block 2 · 231 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(25908); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L26;
L4:
    System.Boolean call_21 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(25908, ref v0, ref v1, a0, "o", a1, null, null, null, null, null, null, null, null, null, null, null); // metadata method 142903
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
    var __dup69 = new System.Object[4];
    System.Int32 call_72 = a1.pointerId; // metadata method 248609
    __dup69[0] = (object)call_72;
    var __dup75 = __dup69;
    UnityEngine.Vector2 call_78 = a1.position; // metadata method 248611
    __dup75[1] = (object)call_78;
    var __dup81 = __dup75;
    __dup81[2] = (object)a0.m_driverEnabled;
    var __dup87 = __dup81;
    var __dup91 = a0.m_gestureSlots;
    var __condition92 = __dup91;
    var __edge0_0 = SGameLog/*static*/;
    var __edge0_1 = "[OLDSYS_MultiGesture] OnBeginDrag pointerId={0}, pos={1}, driverEnabled={2}, slotsCount={3}";
    var __edge0_2 = __dup87;
    var __edge0_3 = __dup87;
    var __edge0_4 = 3;
    var __edge0_5 = __dup91;
    __stack0 = __edge0_0;
    __stack1 = __edge0_1;
    __stack2 = __edge0_2;
    __stack3 = __edge0_3;
    __stack4 = __edge0_4;
    __stack5 = __edge0_5;
    if (__condition92) goto L96;
L93:
    /*pop*/ __stack5;
    var __edge1_0 = __stack0;
    var __edge1_1 = __stack1;
    var __edge1_2 = __stack2;
    var __edge1_3 = __stack3;
    var __edge1_4 = __stack4;
    var __edge1_5 = 0;
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    __stack2 = __edge1_2;
    __stack3 = __edge1_3;
    __stack4 = __edge1_4;
    __stack5 = __edge1_5;
    goto L98;   // 98
L96:
    var __edge2_0 = __stack0;
    var __edge2_1 = __stack1;
    var __edge2_2 = __stack2;
    var __edge2_3 = __stack3;
    var __edge2_4 = __stack4;
    var __edge2_5 = ((I4)__stack5.Length);
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
    __stack2 = __edge2_2;
    __stack3 = __edge2_3;
    __stack4 = __edge2_4;
    __stack5 = __edge2_5;
L98:
    __stack3[__stack4] = (object)__stack5;
    System.String call_100 = System.String.Format(__stack1, __stack2); // metadata method 186096
    System.Boolean call_101 = __stack0.info(call_100); // metadata method 249773
    /*pop*/ call_101;
    var __condition105 = a0.m_driverEnabled;
    if (!__condition105) goto L109;
L106:
    var __condition108 = a0.m_deviceLevelAllowed;
    if (__condition108) goto L110;
L109:
return;
L110:
    System.Boolean call_111 = a0.HasActivePointer; // metadata method 44962
    var __condition112 = call_111;
    if (!__condition112) goto L125;
L113:
    System.Int32 call_116 = a1.pointerId; // metadata method 248609
    System.String call_121 = System.String.Format("[OLDSYS_MultiGesture] OnBeginDrag IGNORE: pointerId={0}, activePointerId={1}", (object)call_116, (object)a0.m_activePointerId); // metadata method 186094
    System.Boolean call_122 = SGameLog/*static*/.info(call_121); // metadata method 249773
    /*pop*/ call_122;
return;
L125:
    System.Int32 call_127 = a1.pointerId; // metadata method 248609
    a0.m_activePointerId = call_127;
    var __condition131 = a0.m_gestureSlots;
    if (!__condition131) goto L195;
L132:
    v2 = 0;
    goto L189;   // 189
L135:
    v3 = a0.m_gestureSlots[v2];
    var __condition141 = v3;
    if (!__condition141) goto L185;
L142:
    var __dup146 = new System.Object[5];
    __dup146[0] = (object)v2;
    var __dup151 = __dup146;
    __dup151[1] = (object)v3.direction;
    var __dup157 = __dup151;
    __dup157[2] = (object)v3.enabled;
    var __dup163 = __dup157;
    __dup163[3] = (object)v3.triggered;
    var __dup169 = __dup163;
    var __dup173 = v3.progressTargets;
    var __condition174 = __dup173;
    var __edge3_0 = SGameLog/*static*/;
    var __edge3_1 = "  [BeginDrag] slot[{0}] dir={1}, enabled={2}, triggered={3}, targets={4}";
    var __edge3_2 = __dup169;
    var __edge3_3 = __dup169;
    var __edge3_4 = 4;
    var __edge3_5 = __dup173;
    __stack0 = __edge3_0;
    __stack1 = __edge3_1;
    __stack2 = __edge3_2;
    __stack3 = __edge3_3;
    __stack4 = __edge3_4;
    __stack5 = __edge3_5;
    if (__condition174) goto L178;
L175:
    /*pop*/ __stack5;
    var __edge4_0 = __stack0;
    var __edge4_1 = __stack1;
    var __edge4_2 = __stack2;
    var __edge4_3 = __stack3;
    var __edge4_4 = __stack4;
    var __edge4_5 = 0;
    __stack0 = __edge4_0;
    __stack1 = __edge4_1;
    __stack2 = __edge4_2;
    __stack3 = __edge4_3;
    __stack4 = __edge4_4;
    __stack5 = __edge4_5;
    goto L180;   // 180
L178:
    var __edge5_0 = __stack0;
    var __edge5_1 = __stack1;
    var __edge5_2 = __stack2;
    var __edge5_3 = __stack3;
    var __edge5_4 = __stack4;
    var __edge5_5 = ((I4)__stack5.Length);
    __stack0 = __edge5_0;
    __stack1 = __edge5_1;
    __stack2 = __edge5_2;
    __stack3 = __edge5_3;
    __stack4 = __edge5_4;
    __stack5 = __edge5_5;
L180:
    __stack3[__stack4] = (object)__stack5;
    System.String call_182 = System.String.Format(__stack1, __stack2); // metadata method 186096
    System.Boolean call_183 = __stack0.info(call_182); // metadata method 249773
    /*pop*/ call_183;
L185:
    v2 = (v2 + 1);
L189:
    var __condition194 = v2 < ((I4)a0.m_gestureSlots.Length);
    if (__condition194) goto L135;
L195:
    UnityEngine.Vector2 call_197 = a1.position; // metadata method 248611
    a0.m_startPosition = call_197;
    UnityEngine.Vector2 call_200 = UnityEngine.Vector2.zero; // metadata method 234202
    a0.m_pendingDelta = call_200;
    a0.m_isDirectionLocked = 0;
    a0.m_lockedSlot = null;
    a0.CancelV2Settle(); // metadata: void
    a0.ReleaseV2Lease(); // metadata: void
    a0.m_v2FanoutActive = 0;
    a0.m_v2DragThresholdMet = 0;
    a0.m_v2Velocity = 0f;
    a0.m_bubbledToScrollRect = 0;
    a0.m_hasMeaningfulDrag = 0;
    a0.m_dragLogCount = 0;
return;
