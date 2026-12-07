-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnEntrance_OS = {}

-- Original source =?, lines 18-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:SetNavGroup]
PlayerReturnEntrance_OS.SetNavGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  A0_1._navMgr = A1_1
  L3_1 = A1_1
  L2_1 = A1_1.CreateGroup
  L4_1 = {}
  L4_1.id = "PlayerReturnEntrance"
  L4_1.rootWidget = A0_1
  L5_1 = {}
  L6_1 = A0_1
  L5_1[1] = L6_1
  L4_1.members = L5_1
  L4_1.customBoundaryGroupRuleCaller = A0_1
  L5_1 = A0_1._RowNavGroupRule
  L4_1.customBoundaryGroupRule = L5_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:_RowNavGroupRule]
PlayerReturnEntrance_OS.RowNavGroupRule = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = ResolveLobbyRowNeighborGroup
  L5_1 = A0_1._navMgr
  L6_1 = "PlayerReturnEntrance"
  L7_1 = A3_1
  return L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:Ctor].<upvalue:(*no name)>
PlayerReturnEntrance_OS.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = ipairs
  L2_1 = _UPVALUE1_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L7_1 = A0_1
    L6_1 = A0_1.Wnd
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

-- Original source =?, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:RefreshLobbyVisibility].<upvalue:(*no name)>
PlayerReturnEntrance_OS.RefreshLobbyVisibility = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = A0_1._playerReturnExpireTimer
    if L1_1 then
      L1_1 = _ENV
      L2_1 = L1_1
      L1_1 = L1_1.Cancel
      L3_1 = A0_1._playerReturnExpireTimer
      L1_1(L2_1, L3_1)
      A0_1._playerReturnExpireTimer = nil
    end
  end
end

-- Original source =?, lines 57-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:Ctor]
PlayerReturnEntrance_OS.Ctor__L57_81 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsBuildRegionCN
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Collapsed
    L1_1(L2_1)
    A0_1._bDisabledByRegion = true
    return
  end
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  A0_1._wtCountDownText = L1_1
  L1_1 = A0_1._wtCountDownText
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "[PlayerReturnEntrance_OS] countdown DFTextBlock not found"
    L1_1(L2_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFButton_1"
  L4_1 = UIButton
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtButton = L1_1
  L1_1 = A0_1._wtButton
  if L1_1 then
    L1_1 = A0_1._wtButton
    L2_1 = L1_1
    L1_1 = L1_1.Event
    L3_1 = "OnClicked"
    L4_1 = A0_1.OnClicked
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  A0_1._updateTicker = nil
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Wnd
    L3_1 = "WBP_CommonKeyIconBox"
    L4_1 = HDKeyIconBox
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1.wtKeyIconBox = L1_1
    L1_1 = A0_1._navMgr
    if not L1_1 then
      L1_1 = _UPVALUE3_.Create
      L2_1 = A0_1
      L1_1 = L1_1(L2_1)
      A0_1._navMgr = L1_1
    end
  end
end

-- Original source =?, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:_UpdateCountdownText]
PlayerReturnEntrance_OS.UpdateCountdownText = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtCountDownText
  if not L1_1 then
    return
  end
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 92-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:RefreshLobbyVisibility]
PlayerReturnEntrance_OS.RefreshLobbyVisibility__L92_137 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Get
  L2_1 = _UPVALUE1_.ReturnActivityType
  L2_1 = L2_1.ReturnActivityTypeMainPage
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.ArmedForceServer
  L4_1 = L3_1
  L3_1 = L3_1.GetCurArmedForceMode
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1(L4_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.PlayerReturn
  L3_1 = L2_1
  L2_1 = L2_1.IsActive
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.LobbySOLChallenge
    L3_1 = L2_1
    L2_1 = L2_1.CheckInSOLChallengeMode
    L2_1 = L2_1(L3_1)
    L2_1 = not L2_1
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[PlayerReturnEntrance_OS] RefreshLobbyVisibility bShow="
  L5_1 = L2_1
  L6_1 = "hd="
  L7_1 = _UPVALUE1_.IsHD
  L7_1, L8_1, L9_1, L10_1 = L7_1()
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_.is_ui_invalid
    L4_1 = A0_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.Collapsed
      L3_1(L4_1)
    end
    L4_1 = L1_1
    L3_1 = L1_1.SetPlayerReturnClickEntrance
    L5_1 = false
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE3_
    L4_1 = A0_1
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1.UnregisterRedDot
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.PlayerReturn
  L3_1 = L3_1.Field
  L4_1 = L3_1 or L4_1
  if L3_1 then
    L4_1 = L3_1._lobbyEntranceUiIns
  end
  if L4_1 and L4_1 ~= A0_1 then
    L5_1 = _UPVALUE3_
    L6_1 = L4_1
    L5_1(L6_1)
  end
  if L3_1 then
    L3_1._lobbyEntranceUiIns = A0_1
  end
  L5_1 = _UPVALUE3_
  L6_1 = A0_1
  L5_1(L6_1)
  L5_1 = _UPVALUE4_
  L6_1 = L5_1
  L5_1 = L5_1.New
  L7_1 = "timestamp"
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.PlayerReturn
  L9_1 = L8_1
  L8_1 = L8_1.GetExpireTime
  L8_1 = L8_1(L9_1)
  L9_1 = A0_1.HideLobbyEntrance
  L10_1 = A0_1
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  A0_1._playerReturnExpireTimer = L5_1
  L6_1 = A0_1
  L5_1 = A0_1.Visible
  L5_1(L6_1)
  L6_1 = A0_1
  L5_1 = A0_1.RegisterRedDot
  L5_1(L6_1)
  L6_1 = L1_1
  L5_1 = L1_1.GetActivityInfo
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.IsHD
  L6_1 = L6_1()
  if L6_1 then
    L7_1 = A0_1
    L6_1 = A0_1.Wnd
    L8_1 = "DFTextBlock_54"
    L9_1 = _UPVALUE1_.UITextBlock
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    A0_1._wtTitle = L6_1
    L6_1 = A0_1._wtTitle
    if L6_1 and L5_1 then
      L6_1 = L5_1.name
      if L6_1 then
        L6_1 = A0_1._wtTitle
        L7_1 = L6_1
        L6_1 = L6_1.SetText
        L8_1 = L5_1.name
        L6_1(L7_1, L8_1)
      end
    end
    L7_1 = A0_1
    L6_1 = A0_1._SetCountDownEnable
    L8_1 = true
    L6_1(L7_1, L8_1)
  else
    L7_1 = L1_1
    L6_1 = L1_1.GetPlayerReturnClickEntrance
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L7_1 = A0_1
      L6_1 = A0_1._SetCountDownEnable
      L8_1 = true
      L6_1(L7_1, L8_1)
    else
      L6_1 = A0_1._wtCountDownText
      if L6_1 then
        L6_1 = A0_1._wtCountDownText
        L7_1 = L6_1
        L6_1 = L6_1.SetText
        L8_1 = _UPVALUE1_.Module
        L8_1 = L8_1.PlayerReturn
        L8_1 = L8_1.Config
        L8_1 = L8_1.Loc
        L8_1 = L8_1.ReflowTitle
        L6_1(L7_1, L8_1)
      end
    end
  end
end

-- Original source =?, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:OnShowBegin]
PlayerReturnEntrance_OS.OnShowBegin = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RefreshLobbyVisibility
  L1_1(L2_1)
end

-- Original source =?, lines 144-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:HideLobbyEntrance]
PlayerReturnEntrance_OS.HideLobbyEntrance = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._SetCountDownEnable
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.is_ui_invalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "[PlayerReturnEntrance_OS] HideLobbyEntrance skip stale ins cname="
    L3_1 = A0_1._cname
    L1_1(L2_1, L3_1)
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.RefreshLobbyVisibility
  L1_1(L2_1)
end

-- Original source =?, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS][string:OnHideBegin]
PlayerReturnEntrance_OS.OnHideBegin = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1(L2_1)
end

return PlayerReturnEntrance_OS
