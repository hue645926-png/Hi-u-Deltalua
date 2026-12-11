// HeroSkin_1 / OnEnter: góc nhìn C# để đọc; compiler của dự án đọc source/IFix/HeroSkin_1/methods/M00032_OnEnter.ifx.
// CFG: M00032_OnEnter.cfg.json
// Source reconstruction aid, NOT a buildable original C# method.
// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.
// EH context, local types, reference lifetimes and full evaluation order remain unresolved.
// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.
// HOOK: System.Void Assets.Scripts.GameSystem.CLogicWaitEmailLogic::OnEnter()
// VM arguments: Assets.Scripts.GameSystem.CLogicWaitEmailLogic a0
// ──────────────────────────────────────────────────────────
// block 32 · 44 instructions · handlers=none
// ──────────────────────────────────────────────────────────
    System.Boolean call_2 = bq.TsHotfixCommonHelper.CheckNeedHot(24851); // metadata method 142901
    var __condition3 = call_2;
    if (!__condition3) goto L13;
L4:
    System.Boolean call_8 = bq.TsHotfixCommonHelper.TryExecuteHotUpdateUnsafe(24851, ref v0, ref v1, a0); // metadata method 142902
    var __condition9 = call_8;
    if (!__condition9) goto L13;
L10:
    var __condition11 = v0;
    if (!__condition11) goto L13;
L12:
return;
L13:
    var __condition17 = (a0.m_startParam as System.String);
    var __edge0_0 = a0;
    __stack0 = __edge0_0;
    if (__condition17) goto L20;
L18:
    var __edge1_0 = __stack0;
    var __edge1_1 = Empty/*static*/;
    __stack0 = __edge1_0;
    __stack1 = __edge1_1;
    goto L23;   // 23
L20:
    var __edge2_0 = __stack0;
    var __edge2_1 = (System.String)a0.m_startParam;
    __stack0 = __edge2_0;
    __stack1 = __edge2_1;
L23:
    __stack0.m_email = __stack1;
    a0.InitViewData(); // metadata: void
    PLAYER_JOIN_TEAM/*static*/.AddEventHandler(new System.Action(a0, methodof(Assets.Scripts.GameSystem.CLogicWaitEmailLogic.OnCloseThisForm))); // metadata: void
    Assets.Scripts.UI.CUIEventManager call_31 = Singleton<Assets.Scripts.UI.CUIEventManager>.GetInstance(); // metadata method 265051
    call_31.AddUIEventListener(92661, new System.Action<Assets.Scripts.UI.CUIEvent>(a0, methodof(Assets.Scripts.GameSystem.CLogicWaitEmailLogic.OnReAuthentication))); // metadata: void
    Assets.Scripts.UI.CUIEventManager call_37 = Singleton<Assets.Scripts.UI.CUIEventManager>.GetInstance(); // metadata method 265051
    call_37.AddUIEventListener(92662, new System.Action<Assets.Scripts.UI.CUIEvent>(a0, methodof(Assets.Scripts.GameSystem.CLogicWaitEmailLogic.OnEnterGame))); // metadata: void
return;
