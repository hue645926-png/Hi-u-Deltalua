-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallPrepareRegion_OS = {}

-- Original source =?, lines 15-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallMobile].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallMobile = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.Wnd
  L4_1 = "WBP_Hall_Start_OS_Item"
  L5_1 = UIWidgetBase
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A0_1._wtRankItemOS = L2_1
  L2_1 = A0_1._wtRankItemOS
  if not L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.Wnd
    L4_1 = "WBP_Hall_Start_OS_Item_C_0"
    L5_1 = UIWidgetBase
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    A0_1._wtRankItemOS = L2_1
  end
  L2_1 = A0_1._wtRankItemOS
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = A1_1
    L4_1 = "rank item _cname="
    L5_1 = A0_1._wtRankItemOS
    L5_1 = L5_1._cname
    if not L5_1 then
      L5_1 = "nil"
    end
    L2_1(L3_1, L4_1, L5_1)
  else
    L2_1 = _UPVALUE2_
    L3_1 = A1_1
    L4_1 = "WBP_Hall_Start_OS_Item not found"
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallMobile].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallMobile__L28_32 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._wtRankItemOS
  if L1_1 then
    L1_1 = A0_1._wtRankItemOS
    L1_1 = L1_1.SetIsMp
    if L1_1 then
      L1_1 = A0_1._wtRankItemOS
      L2_1 = L1_1
      L1_1 = L1_1.SetIsMp
      L3_1 = A0_1._bIsMp
      if not L3_1 then
        L3_1 = false
      end
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallHD].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallHD = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 and A1_1 then
    L2_1 = A0_1._wtRankItemOS
    if L2_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_1 = A1_1.RemoveGroup
  if L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.RemoveGroup
    L4_1 = "HallPreSeason"
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1._wtRankItemOS
  L2_1 = L2_1.SetNavGroup
  if L2_1 then
    L2_1 = A0_1._wtRankItemOS
    L3_1 = L2_1
    L2_1 = L2_1.SetNavGroup
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallHD].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallHD__L47_52 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1._navMgr
      if L1_1 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = A0_1._navMgr
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 57-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallMobile].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallMobile__L57_70 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1._wtLoadoutBtnOS
  if L1_1 then
    L1_1 = A0_1._wtLoadoutBtnOS
    return L1_1
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = nil
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFButton_98"
  L4_1 = UIButton
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.Event
    L4_1 = "OnClicked"
    L5_1 = A0_1._OnLoadoutBtnOSClicked
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    A0_1._wtLoadoutBtnOS = L1_1
  end
  L2_1 = A0_1._wtLoadoutBtnOS
  return L2_1
end

-- Original source =?, lines 79-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallMobile].<upvalue:(*no name)>
HallPrepareRegion_OS.InstallMobile__L79_99 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[HallPrepareRegion_OS] loadout btn nil, skip sync bShow="
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = A0_1._bIsMp
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[HallPrepareRegion_OS] sync loadout btn MP persistent -> show"
    L2_1(L3_1)
    L2_1 = A0_1._wtLoadoutBtnOS
    L3_1 = L2_1
    L2_1 = L2_1.Visible
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE2_.Server
  L2_1 = L2_1.GameModeServer
  L3_1 = L2_1
  L2_1 = L2_1.HasSelectMapOrMapIsValid
  L2_1 = L2_1(L3_1)
  if A1_1 and not L2_1 then
    A1_1 = false
  end
  L3_1 = _UPVALUE1_
  L4_1 = "[HallPrepareRegion_OS] sync loadout btn show="
  L5_1 = A1_1
  L6_1 = "hasMode="
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  if A1_1 then
    L3_1 = A0_1._wtLoadoutBtnOS
    L4_1 = L3_1
    L3_1 = L3_1.Visible
    L3_1(L4_1)
  else
    L3_1 = A0_1._wtLoadoutBtnOS
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
  end
end

-- Original source =?, lines 101-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallMobile]
HallPrepareRegion_OS.InstallMobile__L101_197 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = "[HallPrepareRegion_OS]"
  L2_1 = A0_1.Ctor

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = IsHD
    L1_2 = L1_2()
    if L1_2 then
      return
    end
    L1_2 = _UPVALUE2_
    L2_2 = A0_2
    L3_2 = _UPVALUE3_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE4_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = A0_2._wtRankCanvas
    if L1_2 then
      L1_2 = A0_2._wtRankCanvas
      L2_2 = L1_2
      L1_2 = L1_2.Collapsed
      L1_2(L2_2)
    end
  end

  A0_1.Ctor = L3_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2._bIsMp
    if L1_2 then
      L1_2 = require
      L2_2 = "DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig"
      L1_2 = L1_2(L2_2)
      L2_2 = _UPVALUE1_.SignButtonClicked
      L3_2 = L1_2.Enum
      L3_2 = L3_2.MPLobbyEquipment
      L2_2(L3_2)
      L2_2 = Module
      L2_2 = L2_2.ArmedForce
      L3_2 = L2_2
      L2_2 = L2_2.ShowMainMPPanel
      L2_2(L3_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2._OnLoadbtnCicked
      L1_2(L2_2)
    end
  end

  A0_1._OnLoadoutBtnOSClicked = L3_1
  L3_1 = A0_1.SetMpOrSOL

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE1_
    L3_2 = A0_2
    L2_2(L3_2)
    L2_2 = _UPVALUE2_
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.CheckShowLoadout
      L2_2(L3_2)
    end
  end

  A0_1.SetMpOrSOL = L4_1
  L4_1 = A0_1.ShowLoadout

  function L5_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE1_
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end

  A0_1.ShowLoadout = L5_1
  L5_1 = A0_1._OnMatchModeUpdated

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE1_
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.CheckShowLoadout
      L2_2(L3_2)
    end
  end

  A0_1._OnMatchModeUpdated = L6_1
  L6_1 = A0_1.OnShow

  function L7_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE1_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE2_
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.CheckShowLoadout
      L1_2(L2_2)
    end
  end

  A0_1.OnShow = L7_1
  L7_1 = A0_1._RefreshRankWidget

  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2._wtRankItemOS
    if L2_2 then
      L2_2 = A0_2._wtRankItemOS
      L2_2 = L2_2.Refresh
      if L2_2 then
        L2_2 = A0_2._wtRankItemOS
        L3_2 = L2_2
        L2_2 = L2_2.Refresh
        L2_2(L3_2)
        return
      end
    end
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end

  A0_1._RefreshRankWidget = L8_1
  L8_1 = A0_1._OnRankMatchChanged

  function L9_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2._wtRankItemOS
    if L2_2 then
      return
    end
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end

  A0_1._OnRankMatchChanged = L9_1
end

-- Original source =?, lines 199-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion_OS][string:InstallHD]
HallPrepareRegion_OS.InstallHD__L199_271 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = "[HallPrepareRegionHD_OS]"
  L2_1 = A0_1.Ctor

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _ENV
    L2_2 = A0_2
    L3_2 = _UPVALUE2_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE3_.IsV2
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = A0_2._wtSeasonBtn
      if L1_2 then
        L1_2 = A0_2._wtSeasonBtn
        L2_2 = L1_2
        L1_2 = L1_2.Collapsed
        L1_2(L2_2)
      end
      L1_2 = A0_2._seasonPanelCanvas
      if L1_2 then
        L1_2 = A0_2._seasonPanelCanvas
        L2_2 = L1_2
        L1_2 = L1_2.Collapsed
        L1_2(L2_2)
      end
    end
  end

  A0_1.Ctor = L3_1
  L3_1 = A0_1.SetMpOrSOL

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE1_
    L3_2 = A0_2
    L2_2(L3_2)
  end

  A0_1.SetMpOrSOL = L4_1
  L4_1 = A0_1.OnShow

  function L5_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE1_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = A0_2
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE2_
    L2_2 = A0_2
    L1_2(L2_2)
  end

  A0_1.OnShow = L5_1
  L5_1 = A0_1.SetNavGroup

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE1_
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end

  A0_1.SetNavGroup = L6_1
  L6_1 = A0_1._RefreshRankWidget

  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2._wtRankItemOS
    if L2_2 then
      L2_2 = A0_2._wtRankItemOS
      L2_2 = L2_2.Refresh
      if L2_2 then
        L2_2 = A0_2._wtRankItemOS
        L3_2 = L2_2
        L2_2 = L2_2.Refresh
        L2_2(L3_2)
        return
      end
    end
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end

  A0_1._RefreshRankWidget = L7_1
  L7_1 = A0_1._OnRankMatchChanged

  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2._wtRankItemOS
    if L2_2 then
      return
    end
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end

  A0_1._OnRankMatchChanged = L8_1
end

return HallPrepareRegion_OS
