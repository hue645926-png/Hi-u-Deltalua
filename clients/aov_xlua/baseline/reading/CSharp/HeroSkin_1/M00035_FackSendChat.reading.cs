// HeroSkin_1 / FackSendChat: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00035_FackSendChat.ifx.
// CFG: M00035_FackSendChat.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.PatSystem::FackSendChat(System.UInt64, System.UInt32, System.UInt64, System.UInt32, System.UInt32)
// VM arguments: Assets.Scripts.GameSystem.PatSystem a0, System.UInt64 a1, System.UInt32 a2, System.UInt64 a3, System.UInt32 a4, System.UInt32 a5
// ──────────────────────────────────────────────────────────
// block 35 · 140 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    Assets.Scripts.GameSystem.CUseable call_9 = Assets.Scripts.GameSystem.CUseableManager.CreateUseable(28, a5, 0, 0, 0, 0, ((I8)0)); // metadata method 69263
    v0 = call_9;
    Assets.Scripts.GameSystem.CRoleInfoManager call_11 = Singleton<Assets.Scripts.GameSystem.CRoleInfoManager>.GetInstance(); // metadata method 265051
    Assets.Scripts.GameSystem.CRoleInfo call_12 = call_11.GetMasterRoleInfo(); // metadata method 68740
    var __condition13 = call_12;
    if (__condition13) goto L15;
L14:
return;
L15:
    v1 = 0;
    v2 = "";
    v4 = 0;
    goto L47;   // 47
L22:
    var __condition28 = a0.m_viewFlyData.m_allPlayerUids[v4] !=u a3;
    if (__condition28) goto L43;
L29:
    var __condition35 = a0.m_viewFlyData.m_allPlayerWorldIds[v4] !=u a4;
    if (__condition35) goto L43;
L36:
    v2 = a0.m_viewFlyData.m_allPlayerNickName[v4];
    goto L54;   // 54
L43:
    v4 = (v4 + 1);
L47:
    var __condition53 = v4 < ((I4)a0.m_viewFlyData.m_allPlayerUids.Length);
    if (__condition53) goto L22;
L54:
    var __condition57 = a0.m_viewFlyData.m_targetPlayerUids;
    if (!__condition57) goto L95;
L58:
    v5 = 0;
    goto L88;   // 88
L61:
    var __condition67 = a0.m_viewFlyData.m_targetPlayerUids[v5] !=u a3;
    if (__condition67) goto L84;
L68:
    var __condition74 = a0.m_viewFlyData.m_targetlPlayerWorldIds[v5] !=u a4;
    if (__condition74) goto L84;
L75:
    v2 = a0.m_viewFlyData.m_targetPlayerNickName[v5];
    v1 = 1;
    goto L95;   // 95
L84:
    v5 = (v5 + 1);
L88:
    var __condition94 = v5 < ((I4)a0.m_viewFlyData.m_targetPlayerUids.Length);
    if (__condition94) goto L61;
L95:
    System.Boolean call_97 = System.String.op_Equality(v2, ""); // metadata method 186072
    var __condition98 = call_97;
    if (!__condition98) goto L104;
L99:
    System.Boolean call_101 = SGameLog/*static*/.error("找不到目标玩家"); // metadata method 249775
    /*pop*/ call_101;
return;
L104:
    CTextManager call_104 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_106 = call_104.GetText("Pat_Chat_Effect_Dec"); // metadata method 10112
    System.String call_110 = System.String.Format(call_106, v2, v0.m_name); // metadata method 186094
    v3 = call_110;
    Assets.Scripts.GameSystem.CRoomSystem call_112 = Singleton<Assets.Scripts.GameSystem.CRoomSystem>.instance; // metadata method 265050
    System.Boolean call_113 = call_112.IsInRoom; // metadata method 59466
    var __condition114 = call_113;
    if (!__condition114) goto L119;
L115:
    Assets.Scripts.GameSystem.IChatController call_115 = Assets.Scripts.GameSystem.UISys.CChatSystem; // metadata method 53252
    call_115.CChatNetUT_Send_Room_Chat(v3); // metadata: void
return;
L119:
    Assets.Scripts.GameSystem.CMatchingSystem call_119 = Singleton<Assets.Scripts.GameSystem.CMatchingSystem>.instance; // metadata method 265050
    System.Boolean call_120 = call_119.IsInMatchingTeam; // metadata method 58049
    var __condition121 = call_120;
    if (!__condition121) goto L127;
L122:
    Assets.Scripts.GameSystem.IChatController call_122 = Assets.Scripts.GameSystem.UISys.CChatSystem; // metadata method 53252
    call_122.CChatNetUT_Send_Team_Chat(v3, 1); // metadata: void
return;
L127:
    var __condition128 = v1;
    if (!__condition128) goto L136;
L129:
    CTextManager call_129 = Singleton<CTextManager>.GetInstance(); // metadata method 265051
    System.String call_131 = call_129.GetText("Pat_Chat_Opp_Dec_team1"); // metadata method 10112
    System.String call_134 = System.String.Format(call_131, v0.m_name); // metadata method 186093
    v3 = call_134;
L136:
    Assets.Scripts.GameSystem.IChatController call_136 = Assets.Scripts.GameSystem.UISys.CChatSystem; // metadata method 53252
    call_136.CChatUT_Send_SelectHero_Chat(v3); // metadata: void
return;
