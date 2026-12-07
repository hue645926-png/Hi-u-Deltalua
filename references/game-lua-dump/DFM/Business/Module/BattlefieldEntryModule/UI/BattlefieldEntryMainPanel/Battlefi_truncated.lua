-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Battlefi_truncated = {}

-- Original source =?, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Install].<upvalue:(*no name)>
Battlefi_truncated.Install = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.BattlefieldEntry
  L0_1 = L0_1.Config
  L1_1 = _UPVALUE1_.GetMobileMainPanelTabInfo
  L2_1 = L0_1.MobileMainPanelTabInfo
  return L1_1(L2_1)
end

-- Original source =?, lines 17-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Install].<upvalue:(*no name)>
Battlefi_truncated.Install__L17_37 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._wtLobbyBottomBar
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Wnd
    L3_1 = "WBP_Common_LobbyBottomBar_OS"
    L4_1 = _ENV
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtLobbyBottomBar = L1_1
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1._wtLobbyBottomBar
    if L1_1 then
      L1_1 = A0_1._wtLobbyBottomBar
      L2_1 = L1_1
      L1_1 = L1_1.Collapsed
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.BindHdReflowEntrance
    L2_1 = A0_1
    L3_1 = "BattlefieldEntryMainPanel"
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_.BindActivityPanel
    L2_1 = A0_1
    L3_1 = "BattlefieldEntryMainPanel"
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE2_.IsMobileV2Login
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE2_.BindMobileActivityPanel
      L2_1 = A0_1
      L3_1 = "BattlefieldEntryMainPanel"
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE2_.BindMobileReflowEntrance
      L2_1 = A0_1
      L3_1 = "BattlefieldEntryMainPanel"
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE2_.ApplyMobileActivityPanelVisibility
      L2_1 = A0_1
      L1_1(L2_1)
    else
      L1_1 = _UPVALUE2_.CollapseMobileV2OnlyWidgets
      L2_1 = A0_1
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 39-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Install].<upvalue:(*no name)>
Battlefi_truncated.Install__L39_47 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1._wtRankEntranceBox
    if L1_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_1 = require
  L2_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.IsV2
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = A0_1._wtRankEntranceBox
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
end

-- Original source =?, lines 49-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Install].<upvalue:(*no name)>
Battlefi_truncated.Install__L49_76 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = table
  L1_1 = L1_1.insert
  L2_1 = A0_1
  L3_1 = {}
  L3_1.actionName = "H5LiveRadio"

  function L4_1()
    local L0_2, L1_2
    L0_2 = Facade
    L0_2 = L0_2.UIManager
    L1_2 = L0_2
    L0_2 = L0_2.CheckAnyBlockUIIsLoading
    L0_2 = L0_2(L1_2)
    if L0_2 then
      return
    end
    L0_2 = Module
    L0_2 = L0_2.LiveRadio
    L1_2 = L0_2
    L0_2 = L0_2.OnOpenUrl
    L0_2(L1_2)
  end

  L3_1.func = L4_1
  L3_1.iconID = "IconH5LiveRadio"
  L4_1 = {}

  function L5_1()
    local L0_2, L1_2
    L0_2 = Module
    L0_2 = L0_2.LiveRadio
    L1_2 = L0_2
    L0_2 = L0_2.GetIsH5ShowEntrance
    return L0_2(L1_2)
  end

  L4_1.fcontrolFunc = L5_1
  L5_1 = Module
  L5_1 = L5_1.LiveRadio
  L5_1 = L5_1.Config
  L5_1 = L5_1.evtH5LiveRadioRefresh
  L4_1.updateEvt = L5_1
  L3_1.displayData = L4_1
  L4_1 = {}
  L5_1 = {}
  L6_1 = EReddotTrieObserverType
  L6_1 = L6_1.H5LiveRadio
  L5_1.obType = L6_1
  L5_1.key = "H5LiveRadioMsg"
  L6_1 = {}
  L7_1 = EReddotType
  L7_1 = L7_1.Normal
  L6_1.reddotType = L7_1
  L5_1.reddotStyle = L6_1
  L4_1[1] = L5_1
  L3_1.reddot = L4_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 78-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Install]
Battlefi_truncated.Install__L78_205 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A0_1 then
    L1_1 = _installed
    if not L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  _installed = true
  L1_1 = _UPVALUE1_.EnsureLobbyDeferGatesInstalled
  L1_1()
  L1_1 = A0_1.Ctor

  function L2_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE1_
    L2_2 = A0_2
    L1_2(L2_2)
  end

  A0_1.Ctor = L2_1
  L2_1 = A0_1.OnOpen

  function L3_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE1_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE2_.IsConsole
    L1_2 = L1_2()
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2._StartH5LiveContestInfoPolling
      L1_2(L2_2)
    end
  end

  A0_1.OnOpen = L3_1
  L3_1 = A0_1.OnClose

  function L4_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE1_.IsConsole
    L1_2 = L1_2()
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2._StopH5LiveContestInfoPolling
      L1_2(L2_2)
    end
  end

  A0_1.OnClose = L4_1
  L4_1 = A0_1.OnShow
  L5_1 = _UPVALUE1_.WrapOnShow
  L6_1 = A0_1
  L7_1 = "mp_panel"
  L8_1 = L4_1

  function L9_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_.OnHallReflowShow
    L2_2 = A0_2
    L1_2(L2_2)
  end

  L5_1(L6_1, L7_1, L8_1, L9_1)
  L5_1 = _UPVALUE1_.WrapScreenMaterialLoadedComplete
  L6_1 = A0_1
  L7_1 = "mp_panel"
  L8_1 = A0_1.OnScreenMaterialLoadedComplete
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = A0_1._InitMainTabInputSummaryV2

  function L6_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = _UPVALUE0_
    if L3_2 then
      L3_2 = _UPVALUE0_
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
    L3_2 = _UPVALUE1_.IsConsole
    L3_2 = L3_2()
    if not L3_2 then
      L3_2 = _UPVALUE2_
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end

  A0_1._InitMainTabInputSummaryV2 = L6_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L2_2 = A0_2
    L1_2 = A0_2._StopH5LiveContestInfoPolling
    L1_2(L2_2)
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.LiveRadioServer
    L2_2 = L1_2
    L1_2 = L1_2.ReqH5LiveGetContestInfo
    L1_2(L2_2)
    L1_2 = _UPVALUE0_.Timer
    L2_2 = L1_2
    L1_2 = L1_2.NewIns
    L3_2 = _UPVALUE0_.Server
    L3_2 = L3_2.LiveRadioServer
    L3_2 = L3_2.PollingInterval
    L4_2 = 0
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    A0_2._h5LivePollingTimer = L1_2
    L1_2 = A0_2._h5LivePollingTimer
    L2_2 = L1_2
    L1_2 = L1_2.AddListener
    L3_2 = A0_2._OnH5LivePollingTick
    L4_2 = A0_2
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2._h5LivePollingTimer
    L2_2 = L1_2
    L1_2 = L1_2.Start
    L1_2(L2_2)
  end

  A0_1._StartH5LiveContestInfoPolling = L6_1

  function L6_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2._h5LivePollingTimer
    if L1_2 then
      L1_2 = A0_2._h5LivePollingTimer
      L2_2 = L1_2
      L1_2 = L1_2.Release
      L1_2(L2_2)
      A0_2._h5LivePollingTimer = nil
    end
  end

  A0_1._StopH5LiveContestInfoPolling = L6_1

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.LiveRadioServer
    L2_2 = L1_2
    L1_2 = L1_2.ReqH5LiveGetContestInfo
    L3_2 = true
    L1_2(L2_2, L3_2)
  end

  A0_1._OnH5LivePollingTick = L6_1
  L6_1 = A0_1._RegBottomBarTab

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L1_2 = _UPVALUE0_.ShouldHideMpBottomBarLoadoutTab
    L1_2 = L1_2()
    if not L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = A0_2
      return L1_2(L2_2)
    end
    L1_2 = _UPVALUE2_
    L1_2 = L1_2()
    L2_2 = {}
    L3_2 = {}
    L4_2 = {}
    L5_2 = {}
    L6_2 = _UPVALUE3_.ipairs
    L7_2 = L1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = {}
      L12_2 = L10_2.firstLockID
      L11_2.firstLockID = L12_2
      L12_2 = L10_2.secondLockID
      L11_2.secondLockID = L12_2
      L12_2 = L10_2.openUIID
      L11_2.uiNavID = L12_2
      L12_2 = L10_2.openFaildFunc
      L11_2.fFailedCallback = L12_2
      L11_2.failedCallbackCaller = nil
      L12_2 = L10_2.customCheckFunc
      L11_2.fCustomLockChecker = L12_2
      L11_2.customLockCheckerCaller = nil
      L12_2 = _UPVALUE3_.table
      L12_2 = L12_2.insert
      L13_2 = L2_2
      L14_2 = L10_2.name
      L12_2(L13_2, L14_2)
      L12_2 = _UPVALUE3_.table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L14_2 = L10_2.enName
      L12_2(L13_2, L14_2)
      L12_2 = _UPVALUE3_.table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = _UPVALUE3_.table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L10_2.reddotTrieTabRegItem
      if not L14_2 then
        L14_2 = {}
      end
      L12_2(L13_2, L14_2)
    end
    L6_2 = {}
    L6_2.tabTxtList = L2_2
    L6_2.tabTxtEnList = L3_2
    L7_2 = _UPVALUE3_.CreateCallBack
    L8_2 = A0_2._OnMainTabClicked
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.fCallbackIns = L7_2
    L6_2.defalutIdx = 1
    L6_2.bTriggerCallback = true
    L6_2.bNewReddotTrie = true
    L6_2.reddotTrieRegItemList = L5_2
    L6_2.lockDataList = L4_2
    L7_2 = _UPVALUE3_.Module
    L7_2 = L7_2.CommonBar
    L8_2 = L7_2
    L7_2 = L7_2.RegStackUIBottomBarTabGroupRegInfo
    L9_2 = A0_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = _UPVALUE4_
    L8_2 = "[BattlefieldEntryMainPanel_OS] bottom bar tabs without loadout, count="
    L9_2 = #L2_2
    L7_2(L8_2, L9_2)
  end

  A0_1._RegBottomBarTab = L7_1
  L7_1 = A0_1._OnMainTabClicked

  function L8_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = _UPVALUE0_.ShouldHideMpBottomBarLoadoutTab
    L3_2 = L3_2()
    if not L3_2 then
      L3_2 = _UPVALUE1_
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      return L3_2(L4_2, L5_2, L6_2)
    end
    L3_2 = _UPVALUE2_
    L3_2 = L3_2()
    L3_2 = L3_2[A1_2]
    if L3_2 then
      L4_2 = L3_2.openFunc
      if L4_2 then
        L4_2 = L3_2.openFunc
        L4_2()
      end
    end
  end

  A0_1._OnMainTabClicked = L8_1
  L8_1 = _UPVALUE5_.InstallHallMainInOpacityGuard
  L9_1 = A0_1
  L10_1 = "WBP_Hall_Battle_Main_in"
  L11_1 = "mp"
  L12_1 = _UPVALUE4_.UIName2ID
  L12_1 = L12_1.BattlefieldEntryMainPanel
  L8_1(L9_1, L10_1, L11_1, L12_1)
  L8_1 = _UPVALUE9_
  L9_1 = "[BattlefieldEntryMainPanel_OS] Install done"
  L8_1(L9_1)
end

-- Original source =?, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Ctor]
Battlefi_truncated.Ctor = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 95-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnOpen]
Battlefi_truncated.OnOpen = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.IsConsole
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._StartH5LiveContestInfoPolling
    L1_1(L2_1)
  end
end

-- Original source =?, lines 106-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnClose]
Battlefi_truncated.OnClose = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.IsConsole
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._StopH5LiveContestInfoPolling
    L1_1(L2_1)
  end
end

-- Original source =?, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnShow].<upvalue:(*no name)>
Battlefi_truncated.OnShow = function(A0_1)
  local L1_1, L2_1
  L1_1 = OnHallReflowShow
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 124-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_InitMainTabInputSummaryV2]
Battlefi_truncated.InitMainTabInputSummaryV2 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  if L3_1 then
    L3_1 = _ENV
    L4_1 = A0_1
    L5_1 = A1_1
    L6_1 = A2_1
    L3_1(L4_1, L5_1, L6_1)
  end
  L3_1 = _UPVALUE1_.IsConsole
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _UPVALUE2_
    L4_1 = A1_1
    L3_1(L4_1)
  end
end

-- Original source =?, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_StartH5LiveContestInfoPolling]
Battlefi_truncated.StartH5LiveContestInfoPolling = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1._StopH5LiveContestInfoPolling
  L1_1(L2_1)
  L1_1 = Server
  L1_1 = L1_1.LiveRadioServer
  L2_1 = L1_1
  L1_1 = L1_1.ReqH5LiveGetContestInfo
  L1_1(L2_1)
  L1_1 = Timer
  L2_1 = L1_1
  L1_1 = L1_1.NewIns
  L3_1 = Server
  L3_1 = L3_1.LiveRadioServer
  L3_1 = L3_1.PollingInterval
  L4_1 = 0
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._h5LivePollingTimer = L1_1
  L1_1 = A0_1._h5LivePollingTimer
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = A0_1._OnH5LivePollingTick
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = A0_1._h5LivePollingTimer
  L2_1 = L1_1
  L1_1 = L1_1.Start
  L1_1(L2_1)
end

-- Original source =?, lines 141-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_StopH5LiveContestInfoPolling]
Battlefi_truncated.StopH5LiveContestInfoPolling = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._h5LivePollingTimer
  if L1_1 then
    L1_1 = A0_1._h5LivePollingTimer
    L2_1 = L1_1
    L1_1 = L1_1.Release
    L1_1(L2_1)
    A0_1._h5LivePollingTimer = nil
  end
end

-- Original source =?, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnH5LivePollingTick]
Battlefi_truncated.OnH5LivePollingTick = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.LiveRadioServer
  L2_1 = L1_1
  L1_1 = L1_1.ReqH5LiveGetContestInfo
  L3_1 = true
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 153-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RegBottomBarTab]
Battlefi_truncated.RegBottomBarTab = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = ShouldHideMpBottomBarLoadoutTab
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    return L1_1(L2_1)
  end
  L1_1 = _UPVALUE2_
  L1_1 = L1_1()
  L2_1 = {}
  L3_1 = {}
  L4_1 = {}
  L5_1 = {}
  L6_1 = _UPVALUE3_.ipairs
  L7_1 = L1_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = {}
    L12_1 = L10_1.firstLockID
    L11_1.firstLockID = L12_1
    L12_1 = L10_1.secondLockID
    L11_1.secondLockID = L12_1
    L12_1 = L10_1.openUIID
    L11_1.uiNavID = L12_1
    L12_1 = L10_1.openFaildFunc
    L11_1.fFailedCallback = L12_1
    L11_1.failedCallbackCaller = nil
    L12_1 = L10_1.customCheckFunc
    L11_1.fCustomLockChecker = L12_1
    L11_1.customLockCheckerCaller = nil
    L12_1 = _UPVALUE3_.table
    L12_1 = L12_1.insert
    L13_1 = L2_1
    L14_1 = L10_1.name
    L12_1(L13_1, L14_1)
    L12_1 = _UPVALUE3_.table
    L12_1 = L12_1.insert
    L13_1 = L3_1
    L14_1 = L10_1.enName
    L12_1(L13_1, L14_1)
    L12_1 = _UPVALUE3_.table
    L12_1 = L12_1.insert
    L13_1 = L4_1
    L14_1 = L11_1
    L12_1(L13_1, L14_1)
    L12_1 = _UPVALUE3_.table
    L12_1 = L12_1.insert
    L13_1 = L5_1
    L14_1 = L10_1.reddotTrieTabRegItem
    if not L14_1 then
      L14_1 = {}
    end
    L12_1(L13_1, L14_1)
  end
  L6_1 = {}
  L6_1.tabTxtList = L2_1
  L6_1.tabTxtEnList = L3_1
  L7_1 = _UPVALUE3_.CreateCallBack
  L8_1 = A0_1._OnMainTabClicked
  L9_1 = A0_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.fCallbackIns = L7_1
  L6_1.defalutIdx = 1
  L6_1.bTriggerCallback = true
  L6_1.bNewReddotTrie = true
  L6_1.reddotTrieRegItemList = L5_1
  L6_1.lockDataList = L4_1
  L7_1 = _UPVALUE3_.Module
  L7_1 = L7_1.CommonBar
  L8_1 = L7_1
  L7_1 = L7_1.RegStackUIBottomBarTabGroupRegInfo
  L9_1 = A0_1
  L10_1 = L6_1
  L7_1(L8_1, L9_1, L10_1)
  L7_1 = _UPVALUE4_
  L8_1 = "[BattlefieldEntryMainPanel_OS] bottom bar tabs without loadout, count="
  L9_1 = #L2_1
  L7_1(L8_1, L9_1)
end

-- Original source =?, lines 192-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMainTabClicked]
Battlefi_truncated.OnMainTabClicked = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = ShouldHideMpBottomBarLoadoutTab
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = A0_1
    L5_1 = A1_1
    L6_1 = A2_1
    return L3_1(L4_1, L5_1, L6_1)
  end
  L3_1 = _UPVALUE2_
  L3_1 = L3_1()
  L3_1 = L3_1[A1_1]
  if L3_1 then
    L4_1 = L3_1.openFunc
    if L4_1 then
      L4_1 = L3_1.openFunc
      L4_1()
    end
  end
end

-- Original source =?, lines 350-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnShow]
Battlefi_truncated.OnShow__L350_361 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = TryBeginDeferOnShow
  L2_1 = A0_1
  L3_1 = _UPVALUE1_
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE3_
  if L1_1 then
    L1_1 = _UPVALUE3_
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE4_
  L2_1 = _UPVALUE1_
  L3_1 = "OnShow done"
  L4_1 = "mask="
  L5_1 = _UPVALUE5_
  L5_1 = L5_1()
  L6_1 = "defer="
  L7_1 = _UPVALUE6_.tostring
  L8_1 = A0_1._osDeferMaskRelease
  if not L8_1 then
    L8_1 = false
  end
  L7_1 = L7_1(L8_1)
  L8_1 = "gates="
  L9_1 = _UPVALUE7_
  L10_1 = A0_1
  L9_1, L10_1 = L9_1(L10_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 367-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnScreenMaterialLoadedComplete]
Battlefi_truncated.OnScreenMaterialLoadedComplete = function(A0_1)
  local L1_1, L2_1
  L1_1 = NotifyScreenMaterialReady
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    L1_1(L2_1)
  end
end

-- Original source =?, lines 660-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLayerBinaryKeyReset].<upvalue:origLayerReset>.<upvalue:(*no name)>
Battlefi_truncated.OnLayerBinaryKeyReset = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUI
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = getfromweak
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_13
    end
  end
  L2_1 = nil
  ::lbl_13::
  L3_1 = L2_1 == A0_1
  return L3_1
end

-- Original source =?, lines 667-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished].<upvalue:origOnAnimFinished>.<upvalue:(*no name)>
Battlefi_truncated.OnAnimFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L1_1 = A0_1[L1_1]
  if L1_1 then
    return L1_1
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.gsub
  L4_1 = "_in$"
  L5_1 = "_In"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = A0_1[L2_1]
  return L3_1
end

-- Original source =?, lines 676-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished].<upvalue:origOnAnimFinished>.<upvalue:(*no name)>
Battlefi_truncated.OnAnimFinished__L676_696 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = IsMobileV2Login
  L3_1 = L3_1()
  if L3_1 and A0_1 then
    L3_1 = _UPVALUE1_.hasdestroy
    L4_1 = A0_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      goto lbl_14
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_14::
  L3_1 = A0_1._OS_SnappingHallMainIn
  if L3_1 then
    L3_1 = false
    return L3_1
  end
  if not A2_1 then
    L3_1 = A0_1._OS_HallMainInSnapped
    if L3_1 then
      L3_1 = false
      return L3_1
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.GetEndTime
    if L4_1 then
      L4_1 = A0_1.PlayWidgetAnimAt
      if L4_1 then
        goto lbl_39
      end
    end
  end
  L4_1 = false
  do return L4_1 end
  ::lbl_39::
  A0_1._OS_SnappingHallMainIn = true
  L5_1 = A0_1
  L4_1 = A0_1.PlayWidgetAnimAt
  L6_1 = L3_1
  L8_1 = L3_1
  L7_1 = L3_1.GetEndTime
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  A0_1._OS_HallMainInSnapped = true
  A0_1._OS_SnappingHallMainIn = false
  L4_1 = _UPVALUE3_
  L5_1 = "[HALL-INANIM-GUARD]"
  L6_1 = _UPVALUE4_
  L7_1 = "snap Main_in to end, reason="
  L8_1 = _UPVALUE1_.tostring
  L9_1 = A1_1
  L8_1, L9_1 = L8_1(L9_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 700-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLayerBinaryKeyReset].<upvalue:origLayerReset>
Battlefi_truncated.OnLayerBinaryKeyReset__L700_711 = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsMobileV2Login
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = "[HALL-INANIM-GUARD]"
      L3_1 = _UPVALUE3_
      L4_1 = "skip Main_in, not stack top"
      L1_1(L2_1, L3_1, L4_1)
      return
    end
  end
  L1_1 = IsMobileV2Login
  L1_1 = L1_1()
  if L1_1 then
    A0_1._OS_HallMainInSnapped = false
  end
  L1_1 = _UPVALUE4_
  if L1_1 then
    L1_1 = _UPVALUE4_
    L2_1 = A0_1
    L3_1, L4_1 = ...
    return L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 715-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished].<upvalue:origOnAnimFinished>
Battlefi_truncated.OnAnimFinished__L715_728 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._OS_SnappingHallMainIn
  if L2_1 then
    return
  end
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_.IsMobileV2Login
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = A0_1
    L2_1 = L2_1(L3_1)
    if L2_1 and A1_1 == L2_1 then
      L3_1 = _UPVALUE3_
      L4_1 = A0_1
      L5_1 = "OnAnimFinished"
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

return Battlefi_truncated
