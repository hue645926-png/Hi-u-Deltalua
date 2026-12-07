-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallStartItem_OS = {}

-- Original source =?, lines 8-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Ctor].<upvalue:(*no name)>
HallStartItem_OS.Ctor = function(...)
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = select
  L1_1 = "#"
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = ...
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_
  L1_1[1] = L2_1
  L2_1 = 1
  L3_1 = L0_1
  L4_1 = 1
  for L5_1 = L2_1, L3_1, L4_1 do
    L6_1 = #L1_1
    L6_1 = L6_1 + 1
    L7_1 = tostring
    L8_1 = select
    L9_1 = L5_1
    L10_1 = ...
    L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L1_1[L6_1] = L7_1
  end
  L2_1 = table
  L2_1 = L2_1.concat
  L3_1 = L1_1
  L4_1 = " "
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE2_
  L4_1 = L2_1
  L3_1(L4_1)
  L3_1 = print
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_IsCurrentModeSupportRank].<upvalue:(*no name)>
HallStartItem_OS.IsCurrentModeSupportRank = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.require
    L1_1 = "DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic"
    L0_1 = L0_1(L1_1)
    _ENV = L0_1
  end
  L0_1 = _ENV
  return L0_1
end

-- Original source =?, lines 104-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSupportRank].<upvalue:(*no name)>
HallStartItem_OS.RefreshSupportRank = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if not L0_1 then
    L0_1 = _UPVALUE1_.require
    L1_1 = "DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldPrepareLogic"
    L0_1 = L0_1(L1_1)
    _ENV = L0_1
  end
  L0_1 = _ENV
  return L0_1
end

-- Original source =?, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshLockState].<upvalue:(*no name)>
HallStartItem_OS.RefreshLockState = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = _ENV
    L1_1 = L1_1()
    L1_1 = L1_1.CheckRankLockedBySeasonLevel
    return L1_1()
  end
  L1_1 = _UPVALUE1_
  L1_1 = L1_1()
  L1_1 = L1_1.CheckRankLockedBySeasonLevel
  return L1_1()
end

-- Original source =?, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSwitchState].<upvalue:(*no name)>
HallStartItem_OS.RefreshSwitchState = function()
  local L0_1, L1_1
  L0_1 = Server
  L0_1 = L0_1.GameModeServer
  L1_1 = L0_1
  L0_1 = L0_1.HasSelectMapOrMapIsValid
  return L0_1(L1_1)
end

-- Original source =?, lines 124-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSwitchState].<upvalue:(*no name)>
HallStartItem_OS.RefreshSwitchState__L124_130 = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.GameModeServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMatchMode
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = L0_1.match_mode_id
    if L1_1 then
      L1_1 = L0_1.match_mode_id
      if L1_1 ~= 0 then
        goto lbl_15
      end
    end
  end
  L1_1 = true
  do return L1_1 end
  ::lbl_15::
  L1_1 = L0_1.game_rule
  L2_1 = MatchGameRule
  L2_1 = L2_1.SOLGameRule
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSwitchState].<upvalue:(*no name)>
HallStartItem_OS.RefreshSwitchState__L133_135 = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.BattlefieldEntry
  L1_1 = L0_1
  L0_1 = L0_1.CheckIsCommanderMode
  L0_1 = L0_1(L1_1)
  L0_1 = not L0_1
  return L0_1
end

-- Original source =?, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshVisibility].<upvalue:(*no name)>
HallStartItem_OS.RefreshVisibility = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.LobbySOLChallenge
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.LobbySOLChallenge
    L1_1 = L0_1
    L0_1 = L0_1.CheckInSOLChallengeMode
    L0_1 = L0_1(L1_1)
    if L0_1 then
      goto lbl_12
    end
  end
  L0_1 = false
  ::lbl_12::
  return L0_1
end

-- Original source =?, lines 147-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Ctor].<upvalue:(*no name)>
HallStartItem_OS.Ctor__L147_153 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.Wnd
  L5_1 = A1_1
  L6_1 = A2_1 or L6_1
  if not A2_1 then
    L6_1 = UIWidgetBase
  end
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "[HallStartItem_OS] _TryWnd missing widget:"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
  end
  return L3_1
end

-- Original source =?, lines 157-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Ctor].<upvalue:(*no name)>
HallStartItem_OS.Ctor__L157_165 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = ipairs
  L2_1 = _UPVALUE1_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = _UPVALUE2_
    L7_1 = A0_1
    L8_1 = L5_1
    L9_1 = UITextBlock
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    if L6_1 then
      return L6_1
    end
  end
  L1_1 = nil
  return L1_1
end

-- Original source =?, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Ctor].<upvalue:(*no name)>
HallStartItem_OS.Ctor__L168_171 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = A0_1
  L3_1 = "WBP_Common_SmallFlatRank_C_0"
  L4_1 = _UPVALUE1_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if not L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L3_1 = "WBP_Common_SmallFlatRank"
    L4_1 = _UPVALUE1_
    L1_1 = L1_1(L2_1, L3_1, L4_1)
  end
  return L1_1
end

-- Original source =?, lines 176-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Ctor]
HallStartItem_OS.Ctor__L176_261 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "[HallStartItem_OS] Ctor"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsBuildRegionCN
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Collapsed
    L1_1(L2_1)
    A0_1._bDisabledByRegion = true
    return
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = "DFButton_0"
  L4_1 = _UPVALUE1_.UIButton
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = A0_1
    L3_1 = "DFButton"
    L4_1 = _UPVALUE1_.UIButton
    L1_1 = L1_1(L2_1, L3_1, L4_1)
  end
  A0_1._wtRootBtn = L1_1
  L1_1 = A0_1._wtRootBtn
  if L1_1 then
    L1_1 = A0_1._wtRootBtn
    L2_1 = L1_1
    L1_1 = L1_1.Event
    L3_1 = "OnClicked"
    L4_1 = A0_1._OnRootBtnClicked
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  else
    L1_1 = _UPVALUE3_
    L2_1 = "[HallStartItem_OS] root DFButton_0 not found, banner-click 无法跳排位; 仅 switch 可用"
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE4_
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  A0_1._wtRankTitleText = L1_1
  L1_1 = A0_1._wtRankTitleText
  if not L1_1 then
    L1_1 = _UPVALUE3_
    L2_1 = "[HallStartItem_OS] rank title TextBlock not found, tried:"
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.concat
    L4_1 = _UPVALUE5_
    L5_1 = ", "
    L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = "DFHorizontalBox_0"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtNoScoreCanvas = L1_1
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = "DFTextBlock_440"
  L4_1 = _UPVALUE1_.UITextBlock
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtRankText = L1_1
  L1_1 = _UPVALUE6_
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  A0_1._wtRankIcon = L1_1
  L1_1 = A0_1._wtRankIcon
  if L1_1 then
    L1_1 = A0_1._wtRankIcon
    L1_1 = L1_1.SetRankingIconByScore
    if not L1_1 then
      L1_1 = _UPVALUE3_
      L2_1 = "[HallStartItem_OS] rank icon bound but no SetRankingIconByScore, _cname="
      L3_1 = _UPVALUE1_.tostring
      L4_1 = A0_1._wtRankIcon
      L4_1 = L4_1._cname
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  else
    L1_1 = A0_1._wtRankIcon
    if not L1_1 then
      L1_1 = _UPVALUE3_
      L2_1 = "[HallStartItem_OS] WBP_Common_SmallFlatRank not found"
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = "WBP_CommonSwitch_OS"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtSwitch = L1_1
  L1_1 = A0_1._wtSwitch
  if L1_1 then
    L1_1 = A0_1._wtSwitch
    L2_1 = L1_1
    L1_1 = L1_1.Wnd
    L3_1 = "wtCheckBoxSwitch"
    L4_1 = _UPVALUE1_.UICheckBox
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    if L1_1 then
      goto lbl_107
    end
  end
  L1_1 = nil
  ::lbl_107::
  A0_1._wtSwitchCheckBox = L1_1
  L1_1 = A0_1._wtSwitch
  if L1_1 then
    L1_1 = A0_1._wtSwitchCheckBox
    if not L1_1 then
      L1_1 = _UPVALUE3_
      L2_1 = "[HallStartItem_OS] wtCheckBoxSwitch missing under WBP_CommonSwitch_OS"
      L1_1(L2_1)
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1._BindSwitch
  L1_1(L2_1)
  L1_1 = _UPVALUE7_
  L2_1 = "Ctor switch="
  L3_1 = A0_1._wtSwitch
  L3_1 = L3_1 ~= nil
  L4_1 = "checkBox="
  L5_1 = A0_1._wtSwitchCheckBox
  L5_1 = L5_1 ~= nil
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = "RedPoint"
  L4_1 = _UPVALUE1_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtReddotAnchor = L1_1
  A0_1._bIsMp = false
  A0_1._bSupportRank = true
  A0_1._bRankLocked = false
  A0_1._rankReddot = nil
  A0_1._bSyncingSwitch = false
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.RankingServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSeasonRankInfoUpdated
  L4_1 = A0_1._OnRankInfoUpdated
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TournamentServer
  L1_1 = L1_1.Events
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.TournamentServer
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtTournamentInfoUpdated
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddLuaEvent
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.TournamentServer
      L3_1 = L3_1.Events
      L3_1 = L3_1.evtTournamentInfoUpdated
      L4_1 = A0_1._OnRankInfoUpdated
      L5_1 = A0_1
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TeamServer
  L1_1 = L1_1.Events
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.TeamServer
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtRankMatchChanged
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddLuaEvent
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.TeamServer
      L3_1 = L3_1.Events
      L3_1 = L3_1.evtRankMatchChanged
      L4_1 = A0_1._OnRankMatchChanged
      L5_1 = A0_1
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L1_1 = L1_1.Events
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.GameModeServer
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtMatchModeUpdated
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddLuaEvent
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.GameModeServer
      L3_1 = L3_1.Events
      L3_1 = L3_1.evtMatchModeUpdated
      L4_1 = A0_1.Refresh
      L5_1 = A0_1
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L1_1 = L1_1.Events
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.GameModeServer
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtOnRankEnableRes
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddLuaEvent
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.GameModeServer
      L3_1 = L3_1.Events
      L3_1 = L3_1.evtOnRankEnableRes
      L4_1 = A0_1._OnEnableRankRes
      L5_1 = A0_1
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
  end
  _UPVALUE8_[A0_1] = true
  L2_1 = A0_1
  L1_1 = A0_1._RefreshVisibility
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RequestSeasonRankData
  L1_1(L2_1)
end

-- Original source =?, lines 263-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:OnClose]
HallStartItem_OS.OnClose = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "[HallStartItem_OS] OnClose"
  L1_1(L2_1)
  _UPVALUE1_[A0_1] = nil
  L2_1 = A0_1
  L1_1 = A0_1._UnregisterReddot
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
end

-- Original source =?, lines 272-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:SetNavGroup]
HallStartItem_OS.SetNavGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 and A1_1 then
    L2_1 = A0_1._bDisabledByRegion
    if not L2_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_1 = A0_1._wtRootBtn
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsVisible
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L2_1 = {}
  L3_1 = A0_1._wtRootBtn
  L2_1[1] = L3_1
  L3_1 = A0_1._wtSwitchCheckBox
  if L3_1 then
    L3_1 = A0_1._wtSwitchCheckBox
    L3_1 = L3_1.IsVisible
    if L3_1 then
      L3_1 = A0_1._wtSwitchCheckBox
      L4_1 = L3_1
      L3_1 = L3_1.IsVisible
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = #L2_1
        L3_1 = L3_1 + 1
        L4_1 = A0_1._wtSwitchCheckBox
        L2_1[L3_1] = L4_1
      end
    end
  end
  L4_1 = A1_1
  L3_1 = A1_1.CreateGroup
  L5_1 = {}
  L5_1.id = "HallPreSeason"
  L5_1.rootWidget = A0_1
  L5_1.members = L2_1
  L5_1.customBoundaryGroupRuleCaller = A1_1
  L7_1 = A1_1
  L6_1 = A1_1.MakeStaticCustomBoundaryGroupRule
  L8_1 = {}
  L9_1 = {}
  L10_1 = EUINavigation
  L10_1 = L10_1.Left
  L9_1.dir = L10_1
  L9_1.id = "SideBarGamepad1"
  L8_1[1] = L9_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.customBoundaryGroupRule = L6_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 302-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:SetIsMp]
HallStartItem_OS.SetIsMp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._bDisabledByRegion
  if L2_1 then
    return
  end
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._bIsMp
  L2_1 = L2_1 ~= A1_1
  A0_1._bIsMp = A1_1
  if L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1._RequestSeasonRankData
    L3_1(L4_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.Refresh
  L3_1(L4_1)
end

-- Original source =?, lines 314-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RequestSeasonRankData]
HallStartItem_OS.RequestSeasonRankData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._bDisabledByRegion
  if L1_1 then
    return
  end
  L1_1 = CreateCallBack

  function L2_1()
    local L0_2, L1_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.Refresh
    L0_2(L1_2)
  end

  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = Server
    L2_1 = L2_1.TournamentServer
    L3_1 = L2_1
    L2_1 = L2_1.GetCurSerial
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = Server
      L2_1 = L2_1.TournamentServer
      L3_1 = L2_1
      L2_1 = L2_1.ReqSeasonRankInfo
      L4_1 = nil
      L5_1 = L1_1
      L2_1(L3_1, L4_1, L5_1)
    else
      L2_1 = L1_1
      L2_1()
    end
  else
    L2_1 = Server
    L2_1 = L2_1.RankingServer
    L3_1 = L2_1
    L2_1 = L2_1.GetCurSerial
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = Server
      L2_1 = L2_1.RankingServer
      L3_1 = L2_1
      L2_1 = L2_1.ReqSeasonRankInfo
      L4_1 = nil
      L5_1 = L1_1
      L2_1(L3_1, L4_1, L5_1)
    else
      L2_1 = L1_1
      L2_1()
    end
  end
end

-- Original source =?, lines 336-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshVisibility]
HallStartItem_OS.RefreshVisibility__L336_343 = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._bDisabledByRegion
  if L1_1 then
    return
  end
  L1_1 = _ENV
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Collapsed
    L1_1(L2_1)
  else
    L2_1 = A0_1
    L1_1 = A0_1.Visible
    L1_1(L2_1)
  end
end

-- Original source =?, lines 346-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:Refresh]
HallStartItem_OS.Refresh = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._bDisabledByRegion
  if L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._RefreshVisibility
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshLockState
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshRankTitleText
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshSupportRank
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshSwitchState
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshRankIcon
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RegisterReddot
  L1_1(L2_1)
end

-- Original source =?, lines 361-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_OnRootBtnClicked]
HallStartItem_OS.OnRootBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1._bDisabledByRegion
  if L1_1 then
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.PlayUIAudioEvent
  L3_1 = DFMAudioRes
  L3_1 = L3_1.UIClick
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_
  L2_1 = "[HallStartItem_OS] banner clicked isMp="
  L3_1 = A0_1._bIsMp
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.Guide
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.SendMsg
    if L1_1 then
      L1_1 = Module
      L1_1 = L1_1.Guide
      L2_1 = L1_1
      L1_1 = L1_1.SendMsg
      L3_1 = EGuideMsgSig
      L3_1 = L3_1.PrepareHallSeasonButtonClicked
      L4_1 = A0_1._bIsMp
      if L4_1 then
        L4_1 = "mp"
        if L4_1 then
          goto lbl_36
        end
      end
      L4_1 = "sol"
      ::lbl_36::
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = A0_1._bIsMp
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.ModuleUnlockServer
    L2_1 = L1_1
    L1_1 = L1_1.IsModuleUnlock
    L3_1 = SwitchModuleID
    L3_1 = L3_1.ModuleScoreMP
    L1_1 = L1_1(L2_1, L3_1)
    if not L1_1 then
      L1_1 = Server
      L1_1 = L1_1.ModuleUnlockServer
      L2_1 = L1_1
      L1_1 = L1_1.GetModuleUnlockInfoById
      L3_1 = SwitchModuleID
      L3_1 = L3_1.ModuleScoreMP
      L1_1 = L1_1(L2_1, L3_1)
      L2_1 = Module
      L2_1 = L2_1.CommonTips
      L3_1 = L2_1
      L2_1 = L2_1.ShowSimpleTip
      L4_1 = L1_1 or L4_1
      if L1_1 then
        L4_1 = L1_1.unlocktips
      end
      L2_1(L3_1, L4_1)
      return
    end
    L1_1 = Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.CheckIsCommanderMode
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = 2
      if L1_1 then
        goto lbl_72
      end
    end
    L1_1 = 1
    ::lbl_72::
    L2_1 = Module
    L2_1 = L2_1.Tournament
    L3_1 = L2_1
    L2_1 = L2_1.ShowMainPanel
    L4_1 = nil
    L5_1 = L1_1
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L1_1 = Server
  L1_1 = L1_1.ModuleUnlockServer
  L2_1 = L1_1
  L1_1 = L1_1.IsModuleUnlock
  L3_1 = SwitchModuleID
  L3_1 = L3_1.ModuleRankSOL
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = Server
    L1_1 = L1_1.ModuleUnlockServer
    L2_1 = L1_1
    L1_1 = L1_1.GetModuleUnlockInfoById
    L3_1 = SwitchModuleID
    L3_1 = L3_1.ModuleRankSOL
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = L1_1 or L4_1
    if L1_1 then
      L4_1 = L1_1.unlocktips
    end
    L2_1(L3_1, L4_1)
    return
  end
  L1_1 = Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.CheckMatchModeIsPeakRank
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = 2
    if L2_1 then
      goto lbl_111
    end
  end
  L2_1 = 1
  ::lbl_111::
  L3_1 = Module
  L3_1 = L3_1.Ranking
  L4_1 = L3_1
  L3_1 = L3_1.ShowMainPanel
  L5_1 = nil
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 401-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_BindSwitch]
HallStartItem_OS.BindSwitch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._wtSwitchCheckBox
  if L1_1 then
    L1_1 = A0_1._wtSwitchCheckBox
    L1_1 = L1_1.SetCallback
    if L1_1 then
      L1_1 = A0_1._wtSwitchCheckBox
      L2_1 = L1_1
      L1_1 = L1_1.SetCallback
      L3_1 = A0_1._OnSwitchChanged
      L4_1 = A0_1
      L1_1(L2_1, L3_1, L4_1)
      L1_1 = _ENV
      L2_1 = "_BindSwitch ok: wtCheckBoxSwitch SetCallback"
      L1_1(L2_1)
      return
    end
    L1_1 = A0_1._wtSwitchCheckBox
    L1_1 = L1_1.Event
    if L1_1 then
      L1_1 = _UPVALUE1_.pcall
      
      function L2_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = A0_1._wtSwitchCheckBox
        L1_2 = L0_2
        L0_2 = L0_2.Event
        L2_2 = "OnCheckStateChanged"
        L3_2 = A0_1._OnSwitchChanged
        L4_2 = A0_1
        L0_2(L1_2, L2_2, L3_2, L4_2)
      end
      
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L2_1 = _ENV
        L3_1 = "_BindSwitch ok: wtCheckBoxSwitch OnCheckStateChanged"
        L2_1(L3_1)
        return
      end
      L2_1 = _UPVALUE2_
      L3_1 = "[HallStartItem_OS] wtCheckBoxSwitch:Event(OnCheckStateChanged) failed"
      L2_1(L3_1)
    end
  end
  L1_1 = A0_1._wtSwitch
  if L1_1 then
    L1_1 = A0_1._wtSwitch
    L1_1 = L1_1.Event
    if L1_1 then
      L1_1 = _UPVALUE1_.pcall
      
      function L2_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = A0_1._wtSwitch
        L1_2 = L0_2
        L0_2 = L0_2.Event
        L2_2 = "OnSwitchChanged"
        L3_2 = A0_1._OnSwitchChanged
        L4_2 = A0_1
        L0_2(L1_2, L2_2, L3_2, L4_2)
      end
      
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L2_1 = _ENV
        L3_1 = "_BindSwitch ok: parent OnSwitchChanged"
        L2_1(L3_1)
        return
      end
      L2_1 = _UPVALUE2_
      L3_1 = "[HallStartItem_OS] WBP_CommonSwitch_OS:Event(OnSwitchChanged) failed"
      L2_1(L3_1)
    end
  end
  L1_1 = _ENV
  L2_1 = "_BindSwitch FAILED: no event bound"
  L1_1(L2_1)
end

-- Original source =?, lines 432-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_SetSwitchUI]
HallStartItem_OS.SetSwitchUI = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._bSyncingSwitch = true
  L2_1 = A0_1._wtSwitchCheckBox
  if L2_1 then
    L2_1 = A0_1._wtSwitchCheckBox
    L2_1 = L2_1.SetIsChecked
    if L2_1 then
      L2_1 = pcall
      
      function L3_1()
        local L0_2, L1_2, L2_2, L3_2
        L0_2 = A0_1._wtSwitchCheckBox
        L1_2 = L0_2
        L0_2 = L0_2.SetIsChecked
        L2_2 = _UPVALUE1_
        L3_2 = false
        L0_2(L1_2, L2_2, L3_2)
      end
      
      L2_1(L3_1)
  end
  else
    L2_1 = A0_1._wtSwitch
    if L2_1 then
      L2_1 = A0_1._wtSwitch
      L2_1 = L2_1.SetIsOn
      if L2_1 then
        L2_1 = pcall
        
        function L3_1()
          local L0_2, L1_2, L2_2, L3_2
          L0_2 = A0_1._wtSwitch
          L1_2 = L0_2
          L0_2 = L0_2.SetIsOn
          L2_2 = _UPVALUE1_
          L3_2 = false
          L0_2(L1_2, L2_2, L3_2)
        end
        
        L2_1(L3_1)
      else
        L2_1 = A0_1._wtSwitch
        L2_1 = L2_1.SetSwitchOn
        if L2_1 then
          L2_1 = pcall
          
          function L3_1()
            local L0_2, L1_2, L2_2
            L0_2 = A0_1._wtSwitch
            L1_2 = L0_2
            L0_2 = L0_2.SetSwitchOn
            L2_2 = _UPVALUE1_
            L0_2(L1_2, L2_2)
          end
          
          L2_1(L3_1)
        end
      end
    end
  end
  A0_1._bSyncingSwitch = false
end

-- Original source =?, lines 446-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_IsCurrentModeSupportRank]
HallStartItem_OS.IsCurrentModeSupportRank__L446_458 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._bIsMp
  if L1_1 then
    L1_1 = _ENV
    L1_1 = L1_1()
    L1_1 = L1_1.CheckIsSupportTournament
    if L1_1 then
      L2_1 = L1_1
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = true
        if L2_1 then
          goto lbl_17
        end
      end
    end
    L2_1 = false
    ::lbl_17::
    L3_1 = _UPVALUE1_
    L4_1 = "_IsCurrentModeSupportRank MP support="
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    return L2_1
  end
  L1_1 = _UPVALUE2_
  L1_1 = L1_1()
  L1_1 = L1_1.CheckRankLockedByRankScore
  if L1_1 then
    L2_1 = L1_1
    L2_1 = L2_1()
    if L2_1 then
      goto lbl_32
    end
  end
  L2_1 = false
  ::lbl_32::
  L3_1 = not L2_1
  L4_1 = _UPVALUE1_
  L5_1 = "_IsCurrentModeSupportRank SOL scoreLocked="
  L6_1 = L2_1
  L7_1 = "support="
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  return L3_1
end

-- Original source =?, lines 460-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_ApplyRankSwitch]
HallStartItem_OS.ApplyRankSwitch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = _ENV
  L4_1 = "_ApplyRankSwitch ON="
  L5_1 = A1_1
  L6_1 = "isMp="
  L7_1 = A0_1._bIsMp
  L8_1 = "showWindow="
  L9_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  if A1_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "[HOTPATCH_TEST] HallStartItem_OS WBP_CommonSwitch_OS ON isMp="
    L5_1 = A0_1._bIsMp
    L3_1(L4_1, L5_1)
  end
  L3_1 = A0_1._bIsMp
  if L3_1 then
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.TeamServer
    L4_1 = L3_1
    L3_1 = L3_1.EnableMPRankMatch
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  else
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.TeamServer
    L4_1 = L3_1
    L3_1 = L3_1.EnableSOLRankMatch
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_.Server
  L3_1 = L3_1.TeamServer
  L4_1 = L3_1
  L3_1 = L3_1.IsCaptial
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.TeamServer
    L4_1 = L3_1
    L3_1 = L3_1.SendEnableRankMatch
    L3_1(L4_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1._SetSwitchUI
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1._RefreshSupportRank
  L5_1 = A2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 480-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_OnSwitchChanged]
HallStartItem_OS.OnSwitchChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = _ENV
  L3_1 = "_OnSwitchChanged ENTER raw="
  L4_1 = A1_1
  L5_1 = "type="
  L6_1 = _UPVALUE1_.type
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = "syncing="
  L8_1 = A0_1._bSyncingSwitch
  L9_1 = "isMp="
  L10_1 = A0_1._bIsMp
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = A0_1._bDisabledByRegion
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "_OnSwitchChanged SKIP region disabled"
    L2_1(L3_1)
    return
  end
  L2_1 = A0_1._bSyncingSwitch
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "_OnSwitchChanged SKIP syncing"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.SoundManager
  L3_1 = L2_1
  L2_1 = L2_1.PlayUIAudioEvent
  L4_1 = _UPVALUE1_.DFMAudioRes
  L4_1 = L4_1.UIClick
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.GetIsMatching
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.TeamServer
    L3_1 = L2_1
    L2_1 = L2_1.IsMatching
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_61
    end
  end
  L2_1 = _ENV
  L3_1 = "_OnSwitchChanged BLOCK matching"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.CommonTips
  L3_1 = L2_1
  L2_1 = L2_1.ShowSimpleTip
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Preparation
  L4_1 = L4_1.Config
  L4_1 = L4_1.Tips
  L4_1 = L4_1.CantSetInMatching
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1._SetSwitchUI
  L4_1 = not A1_1
  L2_1(L3_1, L4_1)
  do return end
  ::lbl_61::
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.TeamServer
  L3_1 = L2_1
  L2_1 = L2_1.IsMember
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "_OnSwitchChanged BLOCK member"
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Preparation
    L4_1 = L4_1.Config
    L4_1 = L4_1.Tips
    L4_1 = L4_1.OnlyCaptaionCanOperate
    L2_1(L3_1, L4_1)
    L3_1 = A0_1
    L2_1 = A0_1._SetSwitchUI
    L4_1 = not A1_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = _UPVALUE2_
  L3_1 = A0_1._bIsMp
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  if L2_1 then
    L5_1 = _ENV
    L6_1 = "_OnSwitchChanged BLOCK season lock"
    L5_1(L6_1)
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.CommonTips
    L6_1 = L5_1
    L5_1 = L5_1.ShowSimpleTip
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    L6_1 = A0_1
    L5_1 = A0_1._SetSwitchUI
    L7_1 = not A1_1
    L5_1(L6_1, L7_1)
    return
  end
  if A1_1 then
    L5_1 = A0_1._bIsMp
    if L5_1 then
      L5_1 = _UPVALUE3_
      L5_1 = L5_1()
      if not L5_1 then
        L5_1 = _ENV
        L6_1 = "_OnSwitchChanged BLOCK MP commander"
        L5_1(L6_1)
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.CommonTips
        L6_1 = L5_1
        L5_1 = L5_1.ShowSimpleTip
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.IrisSafeHouse
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.CantSelectRankByModeTip
        L5_1(L6_1, L7_1)
        L6_1 = A0_1
        L5_1 = A0_1._SetSwitchUI
        L7_1 = false
        L5_1(L6_1, L7_1)
        return
      end
    end
  end
  if A1_1 then
    L5_1 = A0_1._bIsMp
    if not L5_1 then
      L5_1 = _UPVALUE4_
      L5_1 = L5_1()
      if not L5_1 then
        L5_1 = _ENV
        L6_1 = "_OnSwitchChanged BLOCK SOL no map"
        L5_1(L6_1)
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.CommonTips
        L6_1 = L5_1
        L5_1 = L5_1.ShowSimpleTip
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.IrisSafeHouse
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.CantSelectRankByModeTip
        L5_1(L6_1, L7_1)
        L6_1 = A0_1
        L5_1 = A0_1._SetSwitchUI
        L7_1 = false
        L5_1(L6_1, L7_1)
        return
      end
    end
  end
  if A1_1 then
    L5_1 = A0_1._bIsMp
    if not L5_1 then
      L5_1 = _UPVALUE5_
      L5_1 = L5_1()
      if not L5_1 then
        L5_1 = _ENV
        L6_1 = "_OnSwitchChanged BLOCK SOL non-SOLGameRule"
        L5_1(L6_1)
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.CommonTips
        L6_1 = L5_1
        L5_1 = L5_1.ShowSimpleTip
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.IrisSafeHouse
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.CantSelectRankByModeTip
        L5_1(L6_1, L7_1)
        L6_1 = A0_1
        L5_1 = A0_1._SetSwitchUI
        L7_1 = false
        L5_1(L6_1, L7_1)
        return
      end
    end
  end
  if A1_1 then
    L6_1 = A0_1
    L5_1 = A0_1._IsCurrentModeSupportRank
    L5_1 = L5_1(L6_1)
    if not L5_1 then
      L5_1 = _ENV
      L6_1 = "_OnSwitchChanged no-score, show two-btn confirm"
      L5_1(L6_1)
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.IrisSafeHouse
      L5_1 = L5_1.Config
      L5_1 = L5_1.Loc
      L6_1 = A0_1._bIsMp
      if L6_1 then
        L6_1 = L5_1.ScoreTipText
        if L6_1 then
          goto lbl_195
        end
      end
      L6_1 = L5_1.RankTipText
      ::lbl_195::
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.CommonTips
      L8_1 = L7_1
      L7_1 = L7_1.ShowConfirmWindow
      L9_1 = L6_1
      
      function L10_1()
        local L0_2, L1_2, L2_2, L3_2
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2._ApplyRankSwitch
        L2_2 = true
        L3_2 = false
        L0_2(L1_2, L2_2, L3_2)
      end
      
      function L11_1()
        local L0_2, L1_2, L2_2
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2._SetSwitchUI
        L2_2 = false
        L0_2(L1_2, L2_2)
      end
      
      L12_1 = L5_1.Cancel
      L13_1 = L5_1.Confirm
      L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      return
    end
  end
  L5_1 = _ENV
  L6_1 = "_OnSwitchChanged apply rank switch ON="
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
  L6_1 = A0_1
  L5_1 = A0_1._ApplyRankSwitch
  L7_1 = A1_1
  L8_1 = false
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 569-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshLockState]
HallStartItem_OS.RefreshLockState__L569_572 = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = A0_1._bIsMp
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if not L1_1 then
    L2_1 = false
  end
  A0_1._bRankLocked = L2_1
end

-- Original source =?, lines 575-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_GetSwitchOn]
HallStartItem_OS.GetSwitchOn = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = nil
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = Server
    L2_1 = L2_1.TeamServer
    L3_1 = L2_1
    L2_1 = L2_1.GetEnableMPRankMatch
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1 or L1_1
    if not L2_1 then
      L1_1 = false
    end
  else
    L2_1 = Server
    L2_1 = L2_1.TeamServer
    L3_1 = L2_1
    L2_1 = L2_1.GetEnableSOLRankMatch
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1 or L1_1
    if not L2_1 then
      L1_1 = false
    end
  end
  L2_1 = A0_1._bRankLocked
  if L2_1 then
    L1_1 = false
  end
  L2_1 = A0_1._bIsMp
  if not L2_1 then
    L2_1 = _UPVALUE1_
    L2_1 = L2_1()
    if not L2_1 then
      L1_1 = false
    end
  end
  L2_1 = A0_1._bIsMp
  if not L2_1 then
    L2_1 = _UPVALUE2_
    L2_1 = L2_1()
    if not L2_1 then
      L1_1 = false
    end
  end
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = _UPVALUE3_
    L2_1 = L2_1()
    if not L2_1 then
      L1_1 = false
    end
  end
  return L1_1
end

-- Original source =?, lines 594-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_GetReputationAward]
HallStartItem_OS.GetReputationAward = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  if L1_1 ~= nil then
    L1_1 = _ENV
    if L1_1 then
      L1_1 = true
      if L1_1 then
        goto lbl_11
      end
    end
    L1_1 = false
    ::lbl_11::
    return L1_1
  end
  L1_1 = A0_1._bIsMp
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.RoleInfoServer
    L2_1 = L1_1
    L1_1 = L1_1.GetTDMReputationRankAward
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = true
      if L1_1 then
        goto lbl_25
      end
    end
    L1_1 = false
    ::lbl_25::
    return L1_1
  end
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RoleInfoServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSOLReputationRankAward
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = true
    if L1_1 then
      goto lbl_36
    end
  end
  L1_1 = false
  ::lbl_36::
  return L1_1
end

-- Original source =?, lines 613-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshRankTipPoints]
HallStartItem_OS.RefreshRankTipPoints = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1
  L1_1 = A0_1._GetSwitchOn
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = A0_1._bSupportRank
    L2_1 = not L2_1
  end
  L3_1 = L1_1 or L3_1
  if L1_1 then
    L3_1 = A0_1._bSupportRank
    if L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1._GetReputationAward
      L3_1 = L3_1(L4_1)
    end
  end
  L4_1 = L2_1 or L4_1
  if not L2_1 then
    L4_1 = L3_1
  end
  if L2_1 then
    L6_1 = A0_1
    L5_1 = A0_1.SetStyle
    L7_1 = 0
    L5_1(L6_1, L7_1)
  elseif L3_1 then
    L6_1 = A0_1
    L5_1 = A0_1.SetStyle
    L7_1 = 1
    L5_1(L6_1, L7_1)
  end
  L5_1 = A0_1._wtNoScoreCanvas
  if L5_1 then
    if L4_1 then
      L5_1 = A0_1._wtNoScoreCanvas
      L6_1 = L5_1
      L5_1 = L5_1.Visible
      L5_1(L6_1)
    else
      L5_1 = A0_1._wtNoScoreCanvas
      L6_1 = L5_1
      L5_1 = L5_1.Collapsed
      L5_1(L6_1)
    end
  end
  L5_1 = A0_1._wtRankText
  if L5_1 then
    if L4_1 then
      L5_1 = A0_1._wtRankText
      L6_1 = L5_1
      L5_1 = L5_1.Collapsed
      L5_1(L6_1)
    else
      L5_1 = A0_1._wtRankText
      L6_1 = L5_1
      L5_1 = L5_1.SetText
      L7_1 = Module
      L7_1 = L7_1.IrisSafeHouse
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.RankLabel
      L5_1(L6_1, L7_1)
      L5_1 = A0_1._wtRankText
      L6_1 = L5_1
      L5_1 = L5_1.Visible
      L5_1(L6_1)
    end
  end
end

-- Original source =?, lines 645-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSupportRank]
HallStartItem_OS.RefreshSupportRank__L645_663 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = _ENV
    L2_1 = L2_1()
    L2_1 = L2_1.CheckIsSupportTournament
    if L2_1 then
      L3_1 = L2_1
      L3_1 = L3_1()
      if L3_1 then
        L3_1 = true
        if L3_1 then
          goto lbl_17
        end
      end
    end
    L3_1 = false
    ::lbl_17::
    A0_1._bSupportRank = L3_1
    L5_1 = A0_1
    L4_1 = A0_1._RefreshRankTipPoints
    L4_1(L5_1)
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1._GetSwitchOn
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.GameModeServer
    L3_1 = L2_1
    L2_1 = L2_1.CheckCanRankMatch
    if A1_1 then
      L4_1 = true
      if L4_1 then
        goto lbl_34
      end
    end
    L4_1 = false
    ::lbl_34::
    L2_1(L3_1, L4_1)
  else
    A0_1._bSupportRank = true
    L3_1 = A0_1
    L2_1 = A0_1._RefreshRankTipPoints
    L2_1(L3_1)
  end
end

-- Original source =?, lines 666-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshRankTitleText]
HallStartItem_OS.RefreshRankTitleText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._wtRankTitleText
  if not L1_1 then
    return
  end
  L1_1 = ""
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = Server
    L2_1 = L2_1.TournamentServer
    if L2_1 then
      L2_1 = Server
      L2_1 = L2_1.TournamentServer
      L3_1 = L2_1
      L2_1 = L2_1.GetRankScore
      L4_1 = 0
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        goto lbl_21
      end
    end
    L2_1 = 0
    ::lbl_21::
    L3_1 = Module
    L3_1 = L3_1.Tournament
    L4_1 = L3_1
    L3_1 = L3_1.GetRankDataByScore
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L4_1 = L3_1.StarsDivided
      if L4_1 == -1 then
        L4_1 = Module
        L4_1 = L4_1.Tournament
        L5_1 = L4_1
        L4_1 = L4_1.GetStarNumByScore
        L6_1 = L2_1
        L4_1 = L4_1(L5_1, L6_1)
        L5_1 = StringUtil
        L5_1 = L5_1.PluralTextFormat
        L6_1 = Module
        L6_1 = L6_1.Tournament
        L6_1 = L6_1.Config
        L6_1 = L6_1.Loc
        L6_1 = L6_1.NameWithStar
        L7_1 = {}
        L8_1 = L3_1.Name
        L7_1.levelName = L8_1
        L7_1.starNum = L4_1
        L5_1 = L5_1(L6_1, L7_1)
        L1_1 = L5_1
      else
        L4_1 = L3_1.Name
        L1_1 = L4_1 or L1_1
        if not L4_1 then
          L1_1 = ""
        end
      end
    end
  else
    L2_1 = Server
    L2_1 = L2_1.GameModeServer
    L3_1 = L2_1
    L2_1 = L2_1.CheckMatchModeIsPeakRank
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = Server
      L2_1 = L2_1.RankingServer
      L3_1 = L2_1
      L2_1 = L2_1.GetPeakHasAttended
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = Server
        L2_1 = L2_1.RankingServer
        L3_1 = L2_1
        L2_1 = L2_1.GetPeakRankScore
        L2_1 = L2_1(L3_1)
        L3_1 = Module
        L3_1 = L3_1.Ranking
        L4_1 = L3_1
        L3_1 = L3_1.GetPeakMinorDataByScore
        L5_1 = L2_1
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 then
          L4_1 = L3_1.StarsDivided
          if L4_1 == -1 then
            L4_1 = Module
            L4_1 = L4_1.Ranking
            L5_1 = L4_1
            L4_1 = L4_1.GetPeakStarNumByScore
            L6_1 = L2_1
            L4_1 = L4_1(L5_1, L6_1)
            L5_1 = StringUtil
            L5_1 = L5_1.PluralTextFormat
            L6_1 = Module
            L6_1 = L6_1.Ranking
            L6_1 = L6_1.Config
            L6_1 = L6_1.Loc
            L6_1 = L6_1.NameWithStar
            L7_1 = {}
            L8_1 = L3_1.MinorRankName
            L7_1.levelName = L8_1
            L7_1.starNum = L4_1
            L5_1 = L5_1(L6_1, L7_1)
            L1_1 = L5_1
          else
            L4_1 = L3_1.MinorRankName
            L1_1 = L4_1 or L1_1
            if not L4_1 then
              L1_1 = ""
            end
          end
        end
      end
    else
      L2_1 = Server
      L2_1 = L2_1.RankingServer
      L3_1 = L2_1
      L2_1 = L2_1.GetHasAttended
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = Server
        L2_1 = L2_1.RankingServer
        L3_1 = L2_1
        L2_1 = L2_1.GetRankScore
        L2_1 = L2_1(L3_1)
        L3_1 = Module
        L3_1 = L3_1.Ranking
        L4_1 = L3_1
        L3_1 = L3_1.GetMinorDataByScore
        L5_1 = L2_1
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 then
          L4_1 = L3_1.StarsDivided
          if L4_1 == -1 then
            L4_1 = Module
            L4_1 = L4_1.Ranking
            L5_1 = L4_1
            L4_1 = L4_1.GetStarNumByScore
            L6_1 = L2_1
            L4_1 = L4_1(L5_1, L6_1)
            L5_1 = StringUtil
            L5_1 = L5_1.PluralTextFormat
            L6_1 = Module
            L6_1 = L6_1.Ranking
            L6_1 = L6_1.Config
            L6_1 = L6_1.Loc
            L6_1 = L6_1.NameWithStar
            L7_1 = {}
            L8_1 = L3_1.RankName
            L7_1.levelName = L8_1
            L7_1.starNum = L4_1
            L5_1 = L5_1(L6_1, L7_1)
            L1_1 = L5_1
          else
            L4_1 = L3_1.RankName
            L1_1 = L4_1 or L1_1
            if not L4_1 then
              L1_1 = ""
            end
          end
        end
      end
    end
  end
  if L1_1 == "" then
    L2_1 = _UPVALUE1_.Loc
    L2_1 = L2_1.NoRankDivision
    L1_1 = L2_1 or L1_1
    if not L2_1 then
      L1_1 = ""
    end
  end
  L2_1 = A0_1._wtRankTitleText
  L3_1 = L2_1
  L2_1 = L2_1.SetText
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 720-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshSwitchState]
HallStartItem_OS.RefreshSwitchState__L720_742 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Server
  L1_1 = L1_1.TeamServer
  L2_1 = L1_1
  L1_1 = L1_1.IsMember
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = A0_1._bRankLocked
    if L1_1 then
      L1_1 = A0_1._bIsMp
      if L1_1 then
        L1_1 = Server
        L1_1 = L1_1.TeamServer
        L2_1 = L1_1
        L1_1 = L1_1.GetEnableMPRankMatch
        L1_1 = L1_1(L2_1)
        if L1_1 then
          L2_1 = A0_1
          L1_1 = A0_1._ApplyRankSwitch
          L3_1 = false
          L1_1(L2_1, L3_1)
      end
      else
        L1_1 = A0_1._bIsMp
        if not L1_1 then
          L1_1 = Server
          L1_1 = L1_1.TeamServer
          L2_1 = L1_1
          L1_1 = L1_1.GetEnableSOLRankMatch
          L1_1 = L1_1(L2_1)
          if L1_1 then
            L2_1 = A0_1
            L1_1 = A0_1._ApplyRankSwitch
            L3_1 = false
            L1_1(L2_1, L3_1)
          end
        end
      end
    else
      L1_1 = A0_1._bIsMp
      if L1_1 then
        L1_1 = _UPVALUE1_
        L1_1 = L1_1()
        if not L1_1 then
          L1_1 = Server
          L1_1 = L1_1.TeamServer
          L2_1 = L1_1
          L1_1 = L1_1.GetEnableMPRankMatch
          L1_1 = L1_1(L2_1)
          if L1_1 then
            L2_1 = A0_1
            L1_1 = A0_1._ApplyRankSwitch
            L3_1 = false
            L1_1(L2_1, L3_1)
        end
      end
      else
        L1_1 = A0_1._bIsMp
        if not L1_1 then
          L1_1 = _UPVALUE2_
          L1_1 = L1_1()
          if L1_1 then
            L1_1 = _UPVALUE3_
            L1_1 = L1_1()
            if L1_1 then
              goto lbl_73
            end
          end
          L1_1 = Server
          L1_1 = L1_1.TeamServer
          L2_1 = L1_1
          L1_1 = L1_1.GetEnableSOLRankMatch
          L1_1 = L1_1(L2_1)
          if L1_1 then
            L2_1 = A0_1
            L1_1 = A0_1._ApplyRankSwitch
            L3_1 = false
            L1_1(L2_1, L3_1)
          end
        end
      end
    end
  end
  ::lbl_73::
  L1_1 = A0_1._wtSwitch
  if not L1_1 then
    L1_1 = A0_1._wtSwitchCheckBox
    if not L1_1 then
      return
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1._GetSwitchOn
  L1_1 = L1_1(L2_1)
  L3_1 = A0_1
  L2_1 = A0_1._SetSwitchUI
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 745-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RefreshRankIcon]
HallStartItem_OS.RefreshRankIcon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._wtRankIcon
  if L1_1 then
    L1_1 = A0_1._wtRankIcon
    L1_1 = L1_1.SetRankingIconByScore
    if L1_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_1 = A0_1._bIsMp
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.TournamentServer
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.TournamentServer
      L2_1 = L1_1
      L1_1 = L1_1.GetRankScore
      L3_1 = 0
      L1_1 = L1_1(L2_1, L3_1)
      if L1_1 then
        goto lbl_24
      end
    end
    L1_1 = 0
    ::lbl_24::
    L2_1 = A0_1._wtRankIcon
    L3_1 = L2_1
    L2_1 = L2_1.SetTournamentIconByScore
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  else
    L1_1 = Server
    L1_1 = L1_1.GameModeServer
    L2_1 = L1_1
    L1_1 = L1_1.CheckMatchModeIsPeakRank
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.RankingServer
      L2_1 = L1_1
      L1_1 = L1_1.GetPeakHasAttended
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtRankIcon
        L2_1 = L1_1
        L1_1 = L1_1.SetPeakIconByScore
        L3_1 = Server
        L3_1 = L3_1.RankingServer
        L4_1 = L3_1
        L3_1 = L3_1.GetPeakRankScore
        L3_1, L4_1 = L3_1(L4_1)
        L1_1(L2_1, L3_1, L4_1)
      else
        L1_1 = A0_1._wtRankIcon
        L2_1 = L1_1
        L1_1 = L1_1.SetRankIconNone
        L1_1(L2_1)
      end
    else
      L1_1 = Server
      L1_1 = L1_1.RankingServer
      L2_1 = L1_1
      L1_1 = L1_1.GetHasAttended
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtRankIcon
        L2_1 = L1_1
        L1_1 = L1_1.SetRankingIconByScore
        L3_1 = Server
        L3_1 = L3_1.RankingServer
        L4_1 = L3_1
        L3_1 = L3_1.GetRankScore
        L3_1, L4_1 = L3_1(L4_1)
        L1_1(L2_1, L3_1, L4_1)
      else
        L1_1 = A0_1._wtRankIcon
        L2_1 = L1_1
        L1_1 = L1_1.SetRankIconNone
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 770-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RegisterReddot].<upvalue:(*no name)>
HallStartItem_OS.RegisterReddot = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A0_1 then
    L1_1 = EReddotTrieObserverType
    L1_1 = L1_1.Tournament
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = EReddotTrieObserverType
  L1_1 = L1_1.Ranking
  ::lbl_9::
  if A0_1 then
    L2_1 = _UPVALUE1_
    if L2_1 then
      goto lbl_15
    end
  end
  L2_1 = _UPVALUE2_
  ::lbl_15::
  L3_1 = {}
  L4_1 = ipairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = Module
    L9_1 = L9_1.ReddotTrie
    L10_1 = L9_1
    L9_1 = L9_1.GetReddotData
    L11_1 = L1_1
    L12_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    if L9_1 then
      L10_1 = #L3_1
      L10_1 = L10_1 + 1
      L11_1 = {}
      L11_1.reddotData = L9_1
      L3_1[L10_1] = L11_1
    end
  end
  L4_1 = L3_1
  L5_1 = L1_1
  return L4_1, L5_1
end

-- Original source =?, lines 786-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_RegisterReddot]
HallStartItem_OS.RegisterReddot__L786_799 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1._wtReddotAnchor
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._UnregisterReddot
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = A0_1._bIsMp
  L1_1, L2_1 = L1_1(L2_1)
  L3_1 = #L1_1
  if L3_1 == 0 then
    L3_1 = _UPVALUE1_
    L4_1 = "[HallStartItem_OS] _RegisterReddot no reward reddotData, isMp="
    L5_1 = A0_1._bIsMp
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.ReddotTrie
  L4_1 = L3_1
  L3_1 = L3_1.RegisterStaticReddotDot
  L5_1 = A0_1._wtReddotAnchor
  L6_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  A0_1._rankReddot = L3_1
  L3_1 = _UPVALUE3_
  L4_1 = "[HallStartItem_OS] _RegisterReddot isMp="
  L5_1 = A0_1._bIsMp
  L6_1 = "obType="
  L7_1 = _UPVALUE2_.tostring
  L8_1 = L2_1
  L7_1 = L7_1(L8_1)
  L8_1 = "count="
  L9_1 = #L1_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 801-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_UnregisterReddot]
HallStartItem_OS.UnregisterReddot = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._rankReddot
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.ReddotTrie
    L2_1 = L1_1
    L1_1 = L1_1.UnRegisterStaticReddotDot
    L3_1 = A0_1._rankReddot
    L1_1(L2_1, L3_1)
    A0_1._rankReddot = nil
  end
end

-- Original source =?, lines 811-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_OnRankInfoUpdated]
HallStartItem_OS.OnRankInfoUpdated = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._RefreshRankTitleText
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshSupportRank
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshRankIcon
  L1_1(L2_1)
end

-- Original source =?, lines 817-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_OnRankMatchChanged]
HallStartItem_OS.OnRankMatchChanged = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._RefreshSwitchState
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshSupportRank
  L1_1(L2_1)
end

-- Original source =?, lines 824-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:_OnEnableRankRes]
HallStartItem_OS.OnEnableRankRes = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1
  L3_1 = A0_1._bDisabledByRegion
  if not L3_1 then
    L3_1 = A0_1._bIsMp
    if not L3_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  if A1_1 then
    L3_1 = true
    if L3_1 then
      goto lbl_14
    end
  end
  L3_1 = false
  ::lbl_14::
  A0_1._bSupportRank = L3_1
  L4_1 = A0_1
  L3_1 = A0_1._RefreshRankTipPoints
  L3_1(L4_1)
end

-- Original source =?, lines 838-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:DebugSetForceReputationAward]
HallStartItem_OS.DebugSetForceReputationAward = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  _ENV = A0_1
  L1_1 = 0
  L2_1 = _UPVALUE1_.pairs
  L3_1 = _UPVALUE2_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1 in L2_1, L3_1, L4_1 do
    if L5_1 then
      L6_1 = L5_1._bDisabledByRegion
      if not L6_1 then
        L6_1 = L5_1._RefreshRankTipPoints
        if L6_1 then
          L7_1 = L5_1
          L6_1 = L5_1._RefreshRankTipPoints
          L6_1(L7_1)
          L1_1 = L1_1 + 1
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 851-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:DebugGetForceReputationAward]
HallStartItem_OS.DebugGetForceReputationAward = function()
  local L0_1, L1_1
  L0_1 = _ENV
  return L0_1
end

-- Original source =?, lines 856-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS][string:DebugGetLiveItemCount]
HallStartItem_OS.DebugGetLiveItemCount = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = 0
  L1_1 = pairs
  L2_1 = _UPVALUE1_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1 in L1_1, L2_1, L3_1 do
    L0_1 = L0_1 + 1
  end
  return L0_1
end

return HallStartItem_OS
