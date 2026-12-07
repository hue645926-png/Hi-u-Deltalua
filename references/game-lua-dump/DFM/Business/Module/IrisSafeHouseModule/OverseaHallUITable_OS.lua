-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OverseaHallUITable_OS = {}

-- Original source =?, lines 12-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:ApplyMatchCardOnly].<upvalue:(*no name)>
OverseaHallUITable_OS.ApplyMatchCardOnly = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = rawget
  L3_1 = UITable
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "[OverseaHallUITable] entry nil uiId="
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE2_
  L4_1 = "[OverseaHallUITable] override uiId="
  L5_1 = A0_1
  L6_1 = "BPKey"
  L7_1 = L2_1.BPKey
  L8_1 = "->"
  L9_1 = A1_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L2_1.BPKey = A1_1
  L2_1.BPPath = nil
  L2_1.FullPath = nil
  L2_1.BPClassName = nil
  L3_1 = rawset
  L4_1 = UITable
  L5_1 = A0_1
  L6_1 = nil
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = UITable
  L3_1[A0_1] = L2_1
  L3_1 = L2_1.FullPath
  L3_1 = L3_1 ~= nil
  return L3_1
end

-- Original source =?, lines 28-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:ApplyHdSideBarGamepad].<upvalue:(*no name)>
OverseaHallUITable_OS.ApplyHdSideBarGamepad = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    L2_1 = false
    return L2_1
  end
  A1_1.BPPath = nil
  A1_1.FullPath = nil
  A1_1.BPClassName = nil
  L2_1 = rawset
  L3_1 = UITable
  L4_1 = A0_1
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = UITable
  L2_1[A0_1] = A1_1
  L2_1 = A1_1.FullPath
  L2_1 = L2_1 ~= nil
  return L2_1
end

-- Original source =?, lines 59-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:EnsureMobileLobbyTopBarBpRows].<upvalue:(*no name)>.<upvalue:(*no name)>
OverseaHallUITable_OS.EnsureMobileLobbyTopBarBpRows = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  if A0_1 then
    L1_1 = Facade
    if L1_1 then
      L1_1 = Facade
      L1_1 = L1_1.TableManager
      if L1_1 then
        goto lbl_12
      end
    end
  end
  L1_1 = nil
  do return L1_1 end
  ::lbl_12::
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "LuaAsset/LuaBpAssetConfig"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = L1_1[A0_1]
    if L2_1 then
      L2_1 = L1_1[A0_1]
      return L2_1
    end
  end
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "LuaAsset/LuaBpAssetConfig_OS"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L2_1[A0_1]
    if L3_1 then
      L3_1 = L2_1[A0_1]
      return L3_1
    end
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 75-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:EnsureMobileLobbyTopBarBpRows].<upvalue:(*no name)>
OverseaHallUITable_OS.EnsureMobileLobbyTopBarBpRows__L75_103 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  if A1_1 then
    L3_1 = A1_1.BPKey
    if L3_1 then
      goto lbl_8
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_8::
  L3_1 = A1_1.FullPath
  if L3_1 then
    L3_1 = A1_1.BPClassName
    if L3_1 then
      L3_1 = UIBPCls2LuaPath
      L4_1 = A1_1.BPClassName
      L3_1 = L3_1[L4_1]
      if L3_1 then
        L3_1 = true
        return L3_1
      end
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = A1_1.BPKey
  L3_1 = L3_1(L4_1)
  L4_1 = A2_1 or L4_1
  if not A2_1 then
    L4_1 = A1_1.BPKey
    L4_1 = _UPVALUE2_[L4_1]
  end
  if L3_1 then
    L5_1 = L3_1.FullPath
  end
  L5_1 = L4_1 or L5_1
  if not L5_1 and L4_1 then
    L5_1 = L4_1.fullPath
  end
  if L3_1 then
    L6_1 = L3_1.BPPath
  end
  L6_1 = L4_1 or L6_1
  if not L6_1 and L4_1 then
    L6_1 = L4_1.bpPath
  end
  if L3_1 then
    L7_1 = L3_1.BPClassName
  end
  L7_1 = L4_1 or L7_1
  if not L7_1 and L4_1 then
    L7_1 = L4_1.bpClassName
  end
  if not (L5_1 and L6_1) or not L7_1 then
    L8_1 = _UPVALUE3_
    L9_1 = "[OverseaHallUITable] _EnsureManualBpRow missing path BPKey="
    L10_1 = A1_1.BPKey
    L11_1 = " navId="
    L12_1 = A0_1
    L13_1 = " name="
    L14_1 = UIName2ID
    L14_1 = L14_1.GetNameByID
    if L14_1 then
      L14_1 = UIName2ID
      L14_1 = L14_1.GetNameByID
      L15_1 = A0_1
      L14_1 = L14_1(L15_1)
    end
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
    L8_1 = false
    return L8_1
  end
  L8_1 = _UPVALUE4_
  L9_1 = "[OverseaHallUITable] _EnsureManualBpRow navId="
  L10_1 = A0_1
  L11_1 = " BPKey="
  L12_1 = A1_1.BPKey
  L13_1 = " cls="
  L14_1 = L7_1
  L15_1 = " fromConfig="
  L16_1 = L3_1 ~= nil
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  A1_1.UINavID = A0_1
  A1_1.FullPath = L5_1
  A1_1.BPPath = L6_1
  A1_1.BPClassName = L7_1
  L8_1 = UIBPCls2LuaPath
  L9_1 = A1_1.LuaPath
  L8_1[L7_1] = L9_1
  L8_1 = UIBPCls2ID
  L8_1[L7_1] = A0_1
  L8_1 = UIBPPath2Cls
  L8_1[L6_1] = L7_1
  L8_1 = import
  L9_1 = "LuaUIBaseView"
  L8_1 = L8_1(L9_1)
  L8_1 = L8_1.RegisterUISetting
  L9_1 = L7_1
  L10_1 = A1_1
  L8_1(L9_1, L10_1)
  L8_1 = true
  return L8_1
end

-- Original source =?, lines 105-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>.<upvalue:(*no name)>
OverseaHallUITable_OS.Apply = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1
  if not A1_1 then
    L5_1 = _ENV
    L6_1 = "[OverseaHallUITable] ModeSelect entry nil navId="
    L7_1 = A0_1
    L5_1(L6_1, L7_1)
    return
  end
  L5_1 = _UPVALUE1_
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = {}
  L8_1.fullPath = A2_1
  L8_1.bpPath = A3_1
  L8_1.bpClassName = A4_1
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 117-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>
OverseaHallUITable_OS.Apply__L117_207 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.HallPrepareRegion
  L2_1 = "WBP_Hall_Start_OS"
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.HallPrepareRegionHD
  L2_1 = "WBP_Hall_StartPC_OS"
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.require
  L1_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.rawget
  L1_1 = _UPVALUE1_.UITable
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.HallStartItem_OS
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = _UPVALUE1_.UITable
    L1_1 = _UPVALUE1_.UIName2ID
    L1_1 = L1_1.HallStartItem_OS
    L2_1 = {}
    L3_1 = _UPVALUE1_.EUILayer
    L3_1 = L3_1.Sub
    L2_1.UILayer = L3_1
    L2_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.HallStartItem_OS"
    L2_1.BPKey = "WBP_Hall_Start_OS_Item"
    L0_1[L1_1] = L2_1
  end
  L0_1 = _UPVALUE1_.rawget
  L1_1 = _UPVALUE1_.UITable
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.HallPrepareRegion
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L1_1 = {}
    L2_1 = _UPVALUE1_.UIName2ID
    L2_1 = L2_1.HallStartItem_OS
    L1_1[1] = L2_1
    L0_1.SubUIs = L1_1
  end
  L1_1 = _UPVALUE1_.rawget
  L2_1 = _UPVALUE1_.UITable
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.HallPrepareRegionHD
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = {}
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.HallStartItem_OS
    L2_1[1] = L3_1
    L1_1.SubUIs = L2_1
  end
  L2_1 = _ENV
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.IrisWorldEntryMainPanel
  L4_1 = "WBP_Hal_SOL_Main_OS"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE1_.rawget
    L3_1 = _UPVALUE1_.UITable
    L4_1 = _UPVALUE1_.UIName2ID
    L4_1 = L4_1.ModeLobbyView_OS
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = _UPVALUE1_.UITable
      L3_1 = _UPVALUE1_.UIName2ID
      L3_1 = L3_1.ModeLobbyView_OS
      L4_1 = {}
      L5_1 = _UPVALUE1_.EUILayer
      L5_1 = L5_1.Stack
      L4_1.UILayer = L5_1
      L4_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyView_OS"
      L4_1.BPKey = "WBP_ModeHall_MainPanel_PC_OS"
      L5_1 = {}
      L6_1 = _UPVALUE1_.UIName2ID
      L6_1 = L6_1.ModeHallItem_OS
      L5_1[1] = L6_1
      L4_1.SubUIs = L5_1
      L5_1 = {}
      L5_1.bManuelAnim = true
      L4_1.Anim = L5_1
      L5_1 = {}
      L5_1.IsPoolEnable = true
      L4_1.ReConfig = L5_1
      L2_1[L3_1] = L4_1
      L2_1 = _UPVALUE1_.UITable
      L3_1 = _UPVALUE1_.UIName2ID
      L3_1 = L3_1.ModeHallItem_OS
      L4_1 = {}
      L5_1 = _UPVALUE1_.EUILayer
      L5_1 = L5_1.Sub
      L4_1.UILayer = L5_1
      L4_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeHallItem_OS"
      L4_1.BPKey = "WBP_ModeHallItem_PC_OS"
      L2_1[L3_1] = L4_1
    end
    L2_1 = _ENV
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.FrontChatMainPanel_PC
    L4_1 = "WBP_Chat_ChatPanel_OS"
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_.rawget
  L3_1 = _UPVALUE1_.UITable
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.ModeSelectMainPanel_OS
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_.UITable
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeSelectMainPanel_OS
    L4_1 = {}
    L5_1 = _UPVALUE1_.EUILayer
    L5_1 = L5_1.Stack
    L4_1.UILayer = L5_1
    L4_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeSelect_OS.ModeSelectMainPanel_OS"
    L4_1.BPKey = "WBP_ModeSelect_MainPanel_OS"
    L5_1 = {}
    L6_1 = _UPVALUE1_.UIName2ID
    L6_1 = L6_1.ModeSelectItem_OS
    L5_1[1] = L6_1
    L4_1.SubUIs = L5_1
    L5_1 = _UPVALUE1_.ESubStage
    L5_1 = L5_1.MainFlowLobby
    L4_1.LinkSubStage = L5_1
    L5_1 = {}
    L5_1.bManuelAnim = true
    L4_1.Anim = L5_1
    L5_1 = {}
    L5_1.IsPoolEnable = true
    L4_1.ReConfig = L5_1
    L2_1[L3_1] = L4_1
    L2_1 = _UPVALUE1_.UITable
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeSelectItem_OS
    L4_1 = {}
    L5_1 = _UPVALUE1_.EUILayer
    L5_1 = L5_1.Sub
    L4_1.UILayer = L5_1
    L4_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeSelect_OS.ModeSelectItem_OS"
    L4_1.BPKey = "WBP_ModeSelectItem_OS"
    L2_1[L3_1] = L4_1
    L2_1 = _UPVALUE2_
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeSelectMainPanel_OS
    L4_1 = _UPVALUE1_.UITable
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.ModeSelectMainPanel_OS
    L4_1 = L4_1[L5_1]
    L5_1 = "/Game/Oversea/BluePrints/UI/UMG/System/ModeHall/WBP_ModeSelect_MainPanel_OS.WBP_ModeSelect_MainPanel_OS_C"
    L6_1 = "Oversea/UMG/System/ModeHall.WBP_ModeSelect_MainPanel_OS"
    L7_1 = "WBP_ModeSelect_MainPanel_OS_C"
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
    L2_1 = _UPVALUE2_
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeSelectItem_OS
    L4_1 = _UPVALUE1_.UITable
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.ModeSelectItem_OS
    L4_1 = L4_1[L5_1]
    L5_1 = "/Game/Oversea/BluePrints/UI/UMG/System/ModeHall/WBP_ModeSelectItem_OS.WBP_ModeSelectItem_OS_C"
    L6_1 = "Oversea/UMG/System/ModeHall.WBP_ModeSelectItem_OS"
    L7_1 = "WBP_ModeSelectItem_OS_C"
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  end
  L2_1 = _UPVALUE1_.rawget
  L3_1 = _UPVALUE1_.UITable
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.ModeHallDirectMask_OS
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_.require
    L3_1 = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeHallDirectMask_OS"
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.UITable
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeHallDirectMask_OS
    L4_1 = {}
    L5_1 = _UPVALUE1_.EUILayer
    L5_1 = L5_1.Loading
    L4_1.UILayer = L5_1
    L4_1.LuaPath = "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeHallDirectMask_OS"
    L4_1.BPKey = "WBP_ModeHall_DirectMask_OS"
    L5_1 = {}
    L5_1.IsPoolEnable = true
    L4_1.ReConfig = L5_1
    L2_1[L3_1] = L4_1
    L2_1 = _UPVALUE2_
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.ModeHallDirectMask_OS
    L4_1 = _UPVALUE1_.UITable
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.ModeHallDirectMask_OS
    L4_1 = L4_1[L5_1]
    L5_1 = "/Game/Oversea/BluePrints/UI/UMG/System/ModeHall/WBP_ModeHall_DirectMask_OS.WBP_ModeHall_DirectMask_OS_C"
    L6_1 = "Oversea/UMG/System/ModeHall.WBP_ModeHall_DirectMask_OS"
    L7_1 = "WBP_ModeHall_DirectMask_OS_C"
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 212-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:ApplyHdSideBarGamepad]
OverseaHallUITable_OS.ApplyHdSideBarGamepad__L212_226 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if L0_1 then
      goto lbl_10
    end
  end
  L0_1 = false
  do return L0_1 end
  ::lbl_10::
  L0_1 = require
  L1_1 = _UPVALUE1_
  L0_1(L1_1)
  L0_1 = rawget
  L1_1 = UITable
  L2_1 = UIName2ID
  L2_1 = L2_1.SideBarGamepad
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "[OverseaHallUITable] SideBarGamepad UITable entry nil"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
  L1_1 = _UPVALUE1_
  L0_1.LuaPath = L1_1
  L1_1 = _UPVALUE3_
  L2_1 = UIName2ID
  L2_1 = L2_1.SideBarGamepad
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_
  L2_1 = "[OverseaHallUITable] SideBarGamepad -> SideBarGamepad_OS"
  L1_1(L2_1)
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 228-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>
OverseaHallUITable_OS.Apply__L228_262 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = ApplyHdSideBarGamepad
  L0_1()
  L0_1 = _UPVALUE1_.rawget
  L1_1 = _UPVALUE1_.UITable
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.BattlefieldEntryMainPanel
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1.BPKey = "WBP_Hall_Battle_Main_OS"
    L1_1 = _UPVALUE2_
    L2_1 = _UPVALUE1_.UIName2ID
    L2_1 = L2_1.BattlefieldEntryMainPanel
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = "WBP_Hall_Battle_ModeSelect_SmallItem_OS"
    if L1_1 then
      goto lbl_24
    end
  end
  L1_1 = "WBP_Hall_Battle_ModeSelect_SmallItem"
  ::lbl_24::
  L2_1 = _UPVALUE3_
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.BattlefieldModeSelectorModeItem
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.rawget
  L3_1 = _UPVALUE1_.UITable
  L4_1 = _UPVALUE1_.UIName2ID
  L4_1 = L4_1.ActivityMainPage
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1.BPKey = "WBP_Hall_ActivityTasks_OS"
    L2_1.LuaPath = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage_OS"
    L3_1 = _UPVALUE2_
    L4_1 = _UPVALUE1_.UIName2ID
    L4_1 = L4_1.ActivityMainPage
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE1_.require
  L4_1 = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.rawget
  L4_1 = _UPVALUE1_.UITable
  L5_1 = _UPVALUE1_.UIName2ID
  L5_1 = L5_1.PlayerReturnEntrance
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1.BPKey = "WBP_Reflow_Entrance_OS"
    L3_1.LuaPath = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
    L4_1 = _UPVALUE4_
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.PlayerReturnEntrance
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.PlayerReturnEntrance
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE5_
    L5_1 = "[OverseaHallUITable] PlayerReturnEntrance -> WBP_Reflow_Entrance_OS + PlayerReturnEntrance_OS"
    L4_1(L5_1)
  end
end

-- Original source =?, lines 265-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:EnsureMobileLobbyTopBarBpRows]
OverseaHallUITable_OS.EnsureMobileLobbyTopBarBpRows__L265_294 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if not L0_1 then
      L0_1 = _UPVALUE1_.IsMobileV2Login
      L0_1 = L0_1()
      if L0_1 then
        goto lbl_14
      end
    end
  end
  L0_1 = false
  do return L0_1 end
  ::lbl_14::
  L0_1 = require
  L1_1 = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
  L0_1(L1_1)
  L0_1 = require
  L1_1 = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage_OS"
  L0_1(L1_1)
  L0_1 = UIName2ID
  L0_1 = L0_1.PlayerReturnEntranceMobile
  L1_1 = rawget
  L2_1 = UITable
  L3_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = UITable
    L2_1 = {}
    L3_1 = EUILayer
    L3_1 = L3_1.Sub
    L2_1.UILayer = L3_1
    L2_1.LuaPath = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
    L2_1.BPKey = "WBP_Reflow_Entrance_Mobile"
    L1_1[L0_1] = L2_1
  end
  L1_1 = UIName2ID
  L1_1 = L1_1.ActivityMainPageMobileOS
  L2_1 = rawget
  L3_1 = UITable
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = UITable
    L3_1 = {}
    L4_1 = EUILayer
    L4_1 = L4_1.Sub
    L3_1.UILayer = L4_1
    L3_1.LuaPath = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage_OS"
    L3_1.BPKey = "WBP_Hall_ActivityTasks_Mobile_OS"
    L4_1 = {}
    L4_1.bManuelAnim = true
    L3_1.Anim = L4_1
    L2_1[L1_1] = L3_1
  end
  L2_1 = _UPVALUE2_
  L3_1 = L0_1
  L4_1 = UITable
  L4_1 = L4_1[L0_1]
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE2_
  L4_1 = L1_1
  L5_1 = UITable
  L5_1 = L5_1[L1_1]
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = L2_1 or L4_1
  if L2_1 then
    L4_1 = L3_1
  end
  return L4_1
end

-- Original source =?, lines 297-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RefreshMobileLobbyTopBarExtras]
OverseaHallUITable_OS.RefreshMobileLobbyTopBarExtras = function()
  local L0_1, L1_1, L2_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L0_1 = _UPVALUE1_.EnsureMobileLobbyTopBarBpRows
  L0_1()

  function L0_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = Facade
    if L1_2 then
      L1_2 = Facade
      L1_2 = L1_2.UIManager
      if L1_2 then
        L1_2 = Facade
        L1_2 = L1_2.UIManager
        L1_2 = L1_2.GetStackUIByUINavId
        if L1_2 then
          goto lbl_15
        end
      end
    end
    L1_2 = false
    do return L1_2 end
    ::lbl_15::
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.GetStackUIByUINavId
    L3_2 = A0_2
    L4_2 = true
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    L2_2 = L1_2 or L2_2
    if L1_2 then
      L2_2 = getfromweak
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
    end
    if not L2_2 then
      L3_2 = false
      return L3_2
    end
    L3_2 = _UPVALUE1_.IsMobileMainPanelEmbed
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = _UPVALUE1_.RefreshMobileMainPanelExtras
      L4_2 = L2_2
      L3_2(L4_2)
      L3_2 = _UPVALUE2_
      L4_2 = "[OverseaHallUITable] RefreshMobileLobbyTopBarExtras mainPanel embed panel="
      L5_2 = UIName2ID
      L5_2 = L5_2.GetNameByID
      L6_2 = A0_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = true
      return L3_2
    end
    L3_2 = L2_2._wtLobbyTopBar
    if L3_2 then
      L4_2 = L3_2.InitOverseaMobileLeftTopExtras
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.InitOverseaMobileLeftTopExtras
        L4_2(L5_2)
        L4_2 = _UPVALUE2_
        L5_2 = "[OverseaHallUITable] RefreshMobileLobbyTopBarExtras topBar panel="
        L6_2 = UIName2ID
        L6_2 = L6_2.GetNameByID
        L7_2 = A0_2
        L6_2, L7_2 = L6_2(L7_2)
        L4_2(L5_2, L6_2, L7_2)
        L4_2 = true
        return L4_2
      end
    end
    L4_2 = false
    return L4_2
  end

  L1_1 = L0_1
  L2_1 = UIName2ID
  L2_1 = L2_1.IrisWorldEntryMainPanel
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = L0_1
  L2_1 = UIName2ID
  L2_1 = L2_1.BattlefieldEntryMainPanel
  L1_1(L2_1)
end

-- Original source =?, lines 332-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:IsLoginV2]
OverseaHallUITable_OS.IsLoginV2 = function()
  local L0_1, L1_1
  L0_1 = REGION_OVERSEAS
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = require
  L1_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.IsV2
  if L1_1 then
    L1_1 = L0_1.IsV2
    L1_1 = L1_1()
  end
  return L1_1
end

-- Original source =?, lines 362-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindHdReflowEntrance].<upvalue:(*no name)>.<upvalue:(*no name)>
OverseaHallUITable_OS.BindHdReflowEntrance = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 then
    L4_1 = A1_1._cname
    if L4_1 ~= "PlayerReturnEntrance_OS" then
      goto lbl_7
    end
  end
  do return A1_1 end
  ::lbl_7::
  L4_1 = A1_1.__cppinst
  if not L4_1 then
    L5_1 = _ENV
    L6_1 = "[OverseaHallUITable] reflow wrong cname="
    L7_1 = A1_1._cname
    L8_1 = " no __cppinst name="
    L9_1 = A2_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
    return A1_1
  end
  L6_1 = A3_1
  L5_1 = A3_1.NewOn
  L7_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1)
  L6_1 = A0_1._wndWidgets
  if L6_1 and A2_1 then
    L6_1 = A0_1._wndWidgets
    L6_1[A2_1] = L5_1
  end
  L6_1 = _ENV
  L7_1 = "[OverseaHallUITable] reflow rebound cname="
  L8_1 = A1_1._cname
  L9_1 = "-> PlayerReturnEntrance_OS name="
  L10_1 = A2_1
  L6_1(L7_1, L8_1, L9_1, L10_1)
  return L5_1
end

-- Original source =?, lines 379-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindHdReflowEntrance].<upvalue:(*no name)>
OverseaHallUITable_OS.BindHdReflowEntrance__L379_395 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = nil
  L4_1 = nil
  L5_1 = ipairs
  L6_1 = A1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L11_1 = A0_1
    L10_1 = A0_1.Wnd
    L12_1 = L9_1
    L13_1 = A2_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L3_1 = L10_1
    if L3_1 then
      L4_1 = L9_1
      break
    end
  end
  if L3_1 then
    L5_1 = _UPVALUE1_
    L6_1 = A0_1
    L7_1 = L3_1
    L8_1 = L4_1
    L9_1 = A2_1
    L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
    L3_1 = L5_1
    L5_1 = L3_1.OnOpen
    if L5_1 then
      L6_1 = L3_1
      L5_1 = L3_1.OnOpen
      L5_1(L6_1)
    end
  end
  return L3_1
end

-- Original source =?, lines 401-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindHdReflowEntrance]
OverseaHallUITable_OS.BindHdReflowEntrance__L401_413 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = REGION_OVERSEAS
  if L2_1 then
    L2_1 = IsHD
    L2_1 = L2_1()
    if L2_1 and A0_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_1 = require
  L3_1 = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = A0_1
  L5_1 = _UPVALUE2_
  L6_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  A0_1._wtPlayerReturnEntrance = L3_1
  L4_1 = _UPVALUE3_
  L5_1 = "[OverseaHallUITable] BindHdReflowEntrance tag="
  L6_1 = tostring
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = "bind="
  L8_1 = L3_1 ~= nil
  L9_1 = "cname="
  L10_1 = L3_1 or L10_1
  if L3_1 then
    L10_1 = L3_1._cname
  end
  L11_1 = "v2="
  L12_1 = _UPVALUE4_.IsLoginV2
  L12_1 = L12_1()
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  if not L3_1 then
    L4_1 = _UPVALUE5_
    L5_1 = "[OverseaHallUITable] BindHdReflowEntrance failed tag="
    L6_1 = tostring
    L7_1 = A1_1
    L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  end
end

-- Original source =?, lines 416-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:IsMobileV2Login]
OverseaHallUITable_OS.IsMobileV2Login = function()
  local L0_1, L1_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_10
    end
  end
  L0_1 = false
  do return L0_1 end
  ::lbl_10::
  L0_1 = require
  L1_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.IsV2
  if L1_1 then
    L1_1 = L0_1.IsV2
    L1_1 = L1_1()
    if L1_1 then
      goto lbl_21
    end
  end
  L1_1 = false
  ::lbl_21::
  return L1_1
end

-- Original source =?, lines 424-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:IsMobileMpLobbyActivityEnabled]
OverseaHallUITable_OS.IsMobileMpLobbyActivityEnabled = function()
  local L0_1, L1_1
  L0_1 = IsMobileV2Login
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.BattlefieldEntry
  if L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.BattlefieldEntry
    L0_1 = L0_1.IsInMPLobby
    if L0_1 then
      L0_1 = _UPVALUE1_.Module
      L0_1 = L0_1.BattlefieldEntry
      L1_1 = L0_1
      L0_1 = L0_1.IsInMPLobby
      L0_1 = L0_1(L1_1)
      if L0_1 then
        goto lbl_23
      end
    end
  end
  L0_1 = false
  ::lbl_23::
  return L0_1
end

-- Original source =?, lines 432-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:IsMobileMainPanelEmbed]
OverseaHallUITable_OS.IsMobileMainPanelEmbed = function(A0_1)
  local L1_1
  L1_1 = A0_1 ~= nil
  return L1_1
end

-- Original source =?, lines 440-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindActivityPanel]
OverseaHallUITable_OS.BindActivityPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = REGION_OVERSEAS
  if L2_1 then
    L2_1 = IsHD
    L2_1 = L2_1()
    if L2_1 and A0_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_1 = A0_1._wtActivityPanel
  if L2_1 then
    return
  end
  L2_1 = require
  L3_1 = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage_OS"
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.Wnd
  L5_1 = "wtActivityPanel"
  L6_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if not L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.Wnd
    L5_1 = "WBP_Hall_ActivityTasks_OS"
    L6_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    if not L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.Wnd
      L5_1 = "WBP_Hall_ActivityTasks"
      L6_1 = L2_1
      L3_1 = L3_1(L4_1, L5_1, L6_1)
    end
  end
  A0_1._wtActivityPanel = L3_1
  L4_1 = _UPVALUE1_
  L5_1 = "[OverseaHallUITable] BindActivityPanel tag="
  L6_1 = tostring
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = "bind="
  L8_1 = L3_1 ~= nil
  L4_1(L5_1, L6_1, L7_1, L8_1)
  if not L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "[OverseaHallUITable] BindActivityPanel failed tag="
    L6_1 = tostring
    L7_1 = A1_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 461-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindMobileActivityPanel]
OverseaHallUITable_OS.BindMobileActivityPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = IsMobileMpLobbyActivityEnabled
  L2_1 = L2_1()
  if not L2_1 or not A0_1 then
    return
  end
  L2_1 = _UPVALUE1_.require
  L3_1 = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage_OS"
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.Wnd
  L5_1 = "WBP_Hall_ActivityTasks_Mobile_OS"
  L6_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if not L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.Wnd
    L5_1 = "WBP_Hall_ActivityTasks_Mobile"
    L6_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    if not L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.Wnd
      L5_1 = "wtActivityPanel"
      L6_1 = L2_1
      L3_1 = L3_1(L4_1, L5_1, L6_1)
    end
  end
  if L3_1 then
    A0_1._wtActivityPanel = L3_1
    A0_1._bMobileActivityOnMainPanel = true
  end
  L4_1 = _UPVALUE2_
  L5_1 = "[OverseaHallUITable] BindMobileActivityPanel tag="
  L6_1 = _UPVALUE1_.tostring
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = "bind="
  L8_1 = L3_1 ~= nil
  L4_1(L5_1, L6_1, L7_1, L8_1)
  if not L3_1 then
    L4_1 = _UPVALUE3_
    L5_1 = "[OverseaHallUITable] BindMobileActivityPanel failed tag="
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A1_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 482-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:BindMobileReflowEntrance]
OverseaHallUITable_OS.BindMobileReflowEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = IsMobileV2Login
  L2_1 = L2_1()
  if not L2_1 or not A0_1 then
    return
  end
  L2_1 = A0_1._wtPlayerReturnEntrance
  if L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.require
  L3_1 = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance_OS"
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_
  L4_1 = A0_1
  L5_1 = _UPVALUE3_
  L6_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    A0_1._wtPlayerReturnEntrance = L3_1
    A0_1._bMobileReflowOnMainPanel = true
  end
  L4_1 = _UPVALUE4_
  L5_1 = "[OverseaHallUITable] BindMobileReflowEntrance tag="
  L6_1 = _UPVALUE1_.tostring
  L7_1 = A1_1
  L6_1 = L6_1(L7_1)
  L7_1 = "bind="
  L8_1 = L3_1 ~= nil
  L9_1 = "cname="
  L10_1 = L3_1 or L10_1
  if L3_1 then
    L10_1 = L3_1._cname
  end
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if not L3_1 then
    L4_1 = _UPVALUE5_
    L5_1 = "[OverseaHallUITable] BindMobileReflowEntrance failed tag="
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A1_1
    L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 504-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:CollapseMobileV2OnlyWidgetsOnTopBar]
OverseaHallUITable_OS.CollapseMobileV2OnlyWidgetsOnTopBar = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = IsHD
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE1_.IsMobileV2Login
      L1_1 = L1_1()
      if not L1_1 and A0_1 then
        goto lbl_15
      end
    end
  end
  do return end
  ::lbl_15::
  L1_1 = ipairs
  L2_1 = _UPVALUE2_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L7_1 = A0_1
    L6_1 = A0_1.Wnd
    L8_1 = L5_1
    L9_1 = UIWidgetBase
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    if L6_1 then
      L8_1 = L6_1
      L7_1 = L6_1.Collapsed
      L7_1(L8_1)
      L7_1 = _UPVALUE3_
      L8_1 = "[OverseaHallUITable] CollapseMobileV2OnlyWidgetsOnTopBar name="
      L9_1 = L5_1
      L7_1(L8_1, L9_1)
    end
  end
  L1_1 = A0_1.RemoveOverseaMobileLeftTopExtras
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveOverseaMobileLeftTopExtras
    L1_1(L2_1)
  end
end

-- Original source =?, lines 522-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:CollapseMobileV2OnlyWidgets]
OverseaHallUITable_OS.CollapseMobileV2OnlyWidgets = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = REGION_OVERSEAS
  if L1_1 then
    L1_1 = IsHD
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE1_.IsMobileV2Login
      L1_1 = L1_1()
      if not L1_1 and A0_1 then
        goto lbl_15
      end
    end
  end
  do return end
  ::lbl_15::
  L1_1 = ipairs
  L2_1 = _UPVALUE2_
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L7_1 = A0_1
    L6_1 = A0_1.Wnd
    L8_1 = L5_1
    L9_1 = UIWidgetBase
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    if L6_1 then
      L8_1 = L6_1
      L7_1 = L6_1.Collapsed
      L7_1(L8_1)
      L7_1 = _UPVALUE3_
      L8_1 = "[OverseaHallUITable] CollapseMobileV2OnlyWidgets panel name="
      L9_1 = L5_1
      L7_1(L8_1, L9_1)
    end
  end
  A0_1._bMobileActivityOnMainPanel = false
  A0_1._bMobileReflowOnMainPanel = false
  L1_1 = A0_1._wtLobbyTopBar
  if L1_1 then
    L1_1 = _UPVALUE1_.CollapseMobileV2OnlyWidgetsOnTopBar
    L2_1 = A0_1._wtLobbyTopBar
    L1_1(L2_1)
  end
end

-- Original source =?, lines 542-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:ApplyMobileActivityPanelVisibility]
OverseaHallUITable_OS.ApplyMobileActivityPanelVisibility = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsMobileV2Login
  L1_1 = L1_1()
  if L1_1 and A0_1 then
    L1_1 = A0_1._wtActivityPanelBox
    if L1_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L1_1 = A0_1._bMobileActivityOnMainPanel
  if L1_1 then
    L1_1 = A0_1._wtActivityPanel
    if L1_1 then
      L1_1 = A0_1._wtActivityPanelBox
      L2_1 = L1_1
      L1_1 = L1_1.SelfHitTestInvisible
      L1_1(L2_1)
      L1_1 = _UPVALUE1_
      L2_1 = "[OverseaHallUITable] ApplyMobileActivityPanelVisibility visible"
      L1_1(L2_1)
  end
  else
    L1_1 = A0_1._wtActivityPanelBox
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
  end
end

-- Original source =?, lines 556-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RefreshMobileMainPanelExtras]
OverseaHallUITable_OS.RefreshMobileMainPanelExtras = function(A0_1)
  local L1_1, L2_1
  if A0_1 then
    L1_1 = IsMobileV2Login
    L1_1 = L1_1()
    if L1_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_1 = A0_1._wtActivityPanel
  if L1_1 then
    L1_1 = A0_1._wtActivityPanel
    L1_1 = L1_1.RefreshUI
    if L1_1 then
      L1_1 = A0_1._wtActivityPanel
      L2_1 = L1_1
      L1_1 = L1_1.RefreshUI
      L1_1(L2_1)
    end
  end
  L1_1 = A0_1._wtPlayerReturnEntrance
  if L1_1 then
    L1_1 = A0_1._wtPlayerReturnEntrance
    L1_1 = L1_1.RefreshLobbyVisibility
    if L1_1 then
      L1_1 = A0_1._wtPlayerReturnEntrance
      L2_1 = L1_1
      L1_1 = L1_1.RefreshLobbyVisibility
      L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 570-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:OnHallReflowShow]
OverseaHallUITable_OS.OnHallReflowShow = function(A0_1)
  local L1_1, L2_1
  L1_1 = REGION_OVERSEAS
  if not L1_1 or not A0_1 then
    return
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.IsMobileV2Login
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE1_.CollapseMobileV2OnlyWidgets
      L2_1 = A0_1
      L1_1(L2_1)
      L1_1 = _UPVALUE1_.RefreshLobbyReflowEntrance
      L1_1()
      return
    end
    L1_1 = _UPVALUE1_.IsMobileMainPanelEmbed
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.RefreshMobileMainPanelExtras
      L2_1 = A0_1
      L1_1(L2_1)
    else
      L1_1 = Module
      L1_1 = L1_1.PlayerReturn
      if L1_1 then
        L1_1 = Module
        L1_1 = L1_1.PlayerReturn
        L1_1 = L1_1.RefreshLobbyEntrance
        if L1_1 then
          L1_1 = Module
          L1_1 = L1_1.PlayerReturn
          L2_1 = L1_1
          L1_1 = L1_1.RefreshLobbyEntrance
          L1_1(L2_1)
      end
      else
        L1_1 = _UPVALUE2_
        L2_1 = "[OverseaHallUITable] OnHallReflowShow RefreshLobbyEntrance missing, fallback RefreshLobbyReflowEntrance"
        L1_1(L2_1)
        L1_1 = _UPVALUE1_.RefreshLobbyReflowEntrance
        L1_1()
      end
    end
  else
    L1_1 = A0_1._wtPlayerReturnEntrance
    if L1_1 then
      L1_1 = A0_1._wtPlayerReturnEntrance
      L1_1 = L1_1.RefreshLobbyVisibility
      if L1_1 then
        L1_1 = A0_1._wtPlayerReturnEntrance
        L2_1 = L1_1
        L1_1 = L1_1.RefreshLobbyVisibility
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 594-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RefreshLobbyReflowEntrance]
OverseaHallUITable_OS.RefreshLobbyReflowEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = IsHD
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L0_1 = require
  L1_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.IsV2
  if L1_1 then
    L1_1 = L0_1.IsV2
    L1_1 = L1_1()
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = Facade
    if L1_2 then
      L1_2 = Facade
      L1_2 = L1_2.UIManager
      if L1_2 then
        L1_2 = Facade
        L1_2 = L1_2.UIManager
        L1_2 = L1_2.GetStackUIByUINavId
        if L1_2 then
          goto lbl_15
        end
      end
    end
    L1_2 = false
    do return L1_2 end
    ::lbl_15::
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.GetStackUIByUINavId
    L3_2 = A0_2
    L4_2 = true
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    L2_2 = L1_2 or L2_2
    if L1_2 then
      L2_2 = getfromweak
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
    end
    if not L2_2 then
      L3_2 = false
      return L3_2
    end
    L3_2 = _UPVALUE1_
    if L3_2 then
      L3_2 = _UPVALUE2_.IsMobileMainPanelEmbed
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = _UPVALUE2_.RefreshMobileMainPanelExtras
        L4_2 = L2_2
        L3_2(L4_2)
        L3_2 = _UPVALUE3_
        L4_2 = "[OverseaHallUITable] RefreshLobbyReflowEntrance mainPanel embed panel="
        L5_2 = UIName2ID
        L5_2 = L5_2.GetNameByID
        L6_2 = A0_2
        L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        L3_2 = true
        return L3_2
      end
    end
    L3_2 = L2_2._wtLobbyTopBar
    if not L3_2 then
      L4_2 = false
      return L4_2
    end
    L4_2 = _UPVALUE1_
    if L4_2 then
      L4_2 = _UPVALUE2_.EnsureMobileLobbyTopBarBpRows
      L4_2()
      L4_2 = L3_2.InitOverseaMobileLeftTopExtras
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.InitOverseaMobileLeftTopExtras
        L4_2(L5_2)
      end
    else
      L4_2 = L3_2.RefreshEmbeddedMobileReflow
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.RefreshEmbeddedMobileReflow
        L4_2(L5_2)
      end
    end
    L4_2 = _UPVALUE3_
    L5_2 = "[OverseaHallUITable] RefreshLobbyReflowEntrance topBar panel="
    L6_2 = UIName2ID
    L6_2 = L6_2.GetNameByID
    L7_2 = A0_2
    L6_2 = L6_2(L7_2)
    L7_2 = "v2="
    L8_2 = _UPVALUE1_
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = true
    return L4_2
  end

  L3_1 = L2_1
  L4_1 = UIName2ID
  L4_1 = L4_1.IrisWorldEntryMainPanel
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = L2_1
  L4_1 = UIName2ID
  L4_1 = L4_1.BattlefieldEntryMainPanel
  L3_1(L4_1)
end

-- Original source =?, lines 648-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:InstallHallMainInOpacityGuard]
OverseaHallUITable_OS.InstallHallMainInOpacityGuard = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A0_1 then
    L4_1 = A0_1._OS_HallMainInOpacityGuard
    if not L4_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  A0_1._OS_HallMainInOpacityGuard = true
  L4_1 = _OS_HallMainInGuardByNavId
  if not L4_1 then
    L4_1 = {}
  end
  _OS_HallMainInGuardByNavId = L4_1
  L4_1 = _OS_HallMainInGuardByNavId
  L5_1 = {}
  L5_1.animField = A1_1
  L5_1.tag = A2_1
  L4_1[A3_1] = L5_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_.Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.GetCurrentStackUI
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = _UPVALUE0_.getfromweak
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_13
      end
    end
    L2_2 = nil
    ::lbl_13::
    L3_2 = L2_2 == A0_2
    return L3_2
  end

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _UPVALUE0_
    L1_2 = A0_2[L1_2]
    if L1_2 then
      return L1_2
    end
    L2_2 = _UPVALUE0_
    L3_2 = L2_2
    L2_2 = L2_2.gsub
    L4_2 = "_in$"
    L5_2 = "_In"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2[L2_2]
    return L3_2
  end

  function L6_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L3_2 = IsMobileV2Login
    L3_2 = L3_2()
    if L3_2 and A0_2 then
      L3_2 = _UPVALUE1_.hasdestroy
      L4_2 = A0_2
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        goto lbl_14
      end
    end
    L3_2 = false
    do return L3_2 end
    ::lbl_14::
    L3_2 = A0_2._OS_SnappingHallMainIn
    if L3_2 then
      L3_2 = false
      return L3_2
    end
    if not A2_2 then
      L3_2 = A0_2._OS_HallMainInSnapped
      if L3_2 then
        L3_2 = false
        return L3_2
      end
    end
    L3_2 = _UPVALUE2_
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.GetEndTime
      if L4_2 then
        L4_2 = A0_2.PlayWidgetAnimAt
        if L4_2 then
          goto lbl_39
        end
      end
    end
    L4_2 = false
    do return L4_2 end
    ::lbl_39::
    A0_2._OS_SnappingHallMainIn = true
    L5_2 = A0_2
    L4_2 = A0_2.PlayWidgetAnimAt
    L6_2 = L3_2
    L8_2 = L3_2
    L7_2 = L3_2.GetEndTime
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    A0_2._OS_HallMainInSnapped = true
    A0_2._OS_SnappingHallMainIn = false
    L4_2 = _UPVALUE3_
    L5_2 = "[HALL-INANIM-GUARD]"
    L6_2 = _UPVALUE4_
    L7_2 = "snap Main_in to end, reason="
    L8_2 = _UPVALUE1_.tostring
    L9_2 = A1_2
    L8_2, L9_2 = L8_2(L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L4_2 = true
    return L4_2
  end

  L7_1 = A0_1._OnLayerBinaryKeyReset

  function L8_1(A0_2, ...)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = IsMobileV2Login
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L1_2 = _UPVALUE2_
        L2_2 = "[HALL-INANIM-GUARD]"
        L3_2 = _UPVALUE3_
        L4_2 = "skip Main_in, not stack top"
        L1_2(L2_2, L3_2, L4_2)
        return
      end
    end
    L1_2 = IsMobileV2Login
    L1_2 = L1_2()
    if L1_2 then
      A0_2._OS_HallMainInSnapped = false
    end
    L1_2 = _UPVALUE4_
    if L1_2 then
      L1_2 = _UPVALUE4_
      L2_2 = A0_2
      L3_2, L4_2 = ...
      return L1_2(L2_2, L3_2, L4_2)
    end
  end

  A0_1._OnLayerBinaryKeyReset = L8_1
  L8_1 = A0_1.OnAnimFinished

  function L9_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2
    L2_2 = A0_2._OS_SnappingHallMainIn
    if L2_2 then
      return
    end
    L2_2 = _UPVALUE0_
    if L2_2 then
      L2_2 = _UPVALUE0_
      L3_2 = A0_2
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = IsMobileV2Login
    L2_2 = L2_2()
    if L2_2 then
      L2_2 = _UPVALUE2_
      L3_2 = A0_2
      L2_2 = L2_2(L3_2)
      if L2_2 and A1_2 == L2_2 then
        L3_2 = _UPVALUE3_
        L4_2 = A0_2
        L5_2 = "OnAnimFinished"
        L6_2 = false
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end

  A0_1.OnAnimFinished = L9_1
  L9_1 = _OS_HallMainInStackListener
  if not L9_1 then
    _OS_HallMainInStackListener = true
    L9_1 = _UPVALUE1_.Facade
    L9_1 = L9_1.UIManager
    L9_1 = L9_1.Events
    L9_1 = L9_1.evtStackUIChanged
    L10_1 = L9_1
    L9_1 = L9_1.AddListener
    
    function L11_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
      L2_2 = _UPVALUE0_.EStackAction
      L2_2 = L2_2.Pop
      if A1_2 == L2_2 then
        L2_2 = IsMobileV2Login
        L2_2 = L2_2()
        if L2_2 then
          goto lbl_10
        end
      end
      do return end
      ::lbl_10::
      L2_2 = _OS_HallMainInGuardByNavId
      if not L2_2 then
        return
      end
      L3_2 = _UPVALUE0_.pairs
      L4_2 = L2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = _UPVALUE0_.Facade
        L8_2 = L8_2.UIManager
        L9_2 = L8_2
        L8_2 = L8_2.GetStackUIByUINavId
        L10_2 = L6_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L9_2 = _UPVALUE0_.getfromweak
          L10_2 = L8_2
          L9_2 = L9_2(L10_2)
          if L9_2 then
            goto lbl_31
          end
        end
        L9_2 = nil
        ::lbl_31::
        if L9_2 then
          L10_2 = _UPVALUE0_.hasdestroy
          L11_2 = L9_2
          L10_2 = L10_2(L11_2)
          if not L10_2 then
            L10_2 = _UPVALUE0_.Facade
            L10_2 = L10_2.UIManager
            L11_2 = L10_2
            L10_2 = L10_2.GetCurrentStackUI
            L10_2 = L10_2(L11_2)
            if L10_2 then
              L11_2 = _UPVALUE0_.getfromweak
              L12_2 = L10_2
              L11_2 = L11_2(L12_2)
              if L11_2 then
                goto lbl_50
              end
            end
            L11_2 = nil
            ::lbl_50::
            if L11_2 == L9_2 then
              L12_2 = L7_2.animField
              L12_2 = L9_2[L12_2]
              if not L12_2 then
                L12_2 = L7_2.animField
                L13_2 = L12_2
                L12_2 = L12_2.gsub
                L14_2 = "_in$"
                L15_2 = "_In"
                L12_2 = L12_2(L13_2, L14_2, L15_2)
                L12_2 = L9_2[L12_2]
              end
              if L12_2 then
                L13_2 = L9_2.PlayWidgetAnimAt
                if L13_2 then
                  L13_2 = L12_2.GetEndTime
                  if L13_2 then
                    L9_2._OS_SnappingHallMainIn = true
                    L14_2 = L9_2
                    L13_2 = L9_2.PlayWidgetAnimAt
                    L15_2 = L12_2
                    L17_2 = L12_2
                    L16_2 = L12_2.GetEndTime
                    L16_2, L17_2 = L16_2(L17_2)
                    L13_2(L14_2, L15_2, L16_2, L17_2)
                    L9_2._OS_HallMainInSnapped = true
                    L9_2._OS_SnappingHallMainIn = false
                    L13_2 = _UPVALUE2_
                    L14_2 = "[HALL-INANIM-GUARD]"
                    L15_2 = L7_2.tag
                    L16_2 = "snap Main_in to end, reason=stack top pop"
                    L13_2(L14_2, L15_2, L16_2)
                  end
                end
              end
            end
          end
        end
      end
    end
    
    L9_1(L10_1, L11_1)
  end
  L9_1 = _UPVALUE2_
  L10_1 = "[OverseaHallUITable] InstallHallMainInOpacityGuard tag="
  L11_1 = A2_1
  L9_1(L10_1, L11_1)
end

-- Original source =?, lines 765-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>
OverseaHallUITable_OS.Apply__L765_783 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = require
  L1_1 = "DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS"
  L0_1(L1_1)
  L0_1 = rawget
  L1_1 = UITable
  L2_1 = UIName2ID
  L2_1 = L2_1.ModeHallBottomBarButton_OS
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = UITable
    L1_1 = UIName2ID
    L1_1 = L1_1.ModeHallBottomBarButton_OS
    L2_1 = {}
    L3_1 = EUILayer
    L3_1 = L3_1.Sub
    L2_1.UILayer = L3_1
    L2_1.LuaPath = "DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS"
    L2_1.BPKey = "WBP_Common_TopBarV1_LeftBottom_Item_OS"
    L0_1[L1_1] = L2_1
  end
  L0_1 = rawget
  L1_1 = UITable
  L2_1 = UIName2ID
  L2_1 = L2_1.LobbyBottomBar
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1.BPKey = "WBP_Common_LobbyBottomBar_OS"
    L1_1 = {}
    L2_1 = UIName2ID
    L2_1 = L2_1.BottomBarButton
    L3_1 = UIName2ID
    L3_1 = L3_1.ModeHallBottomBarButton_OS
    L1_1[1] = L2_1
    L1_1[2] = L3_1
    L0_1.SubUIs = L1_1
    L1_1 = _UPVALUE1_
    L2_1 = UIName2ID
    L2_1 = L2_1.LobbyBottomBar
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 785-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RevertToTrunk].<upvalue:(*no name)>
OverseaHallUITable_OS.RevertToTrunk = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.HallPrepareRegion
  L2_1 = "WBP_Hall_Start"
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.HallPrepareRegionHD
  L2_1 = "WBP_Hall_Start_PC"
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.rawget
  L1_1 = _UPVALUE1_.UITable
  L2_1 = _UPVALUE1_.UIName2ID
  L2_1 = L2_1.HallPrepareRegion
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1.SubUIs = nil
  end
  L1_1 = _UPVALUE1_.rawget
  L2_1 = _UPVALUE1_.UITable
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.HallPrepareRegionHD
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1.SubUIs = nil
  end
  L2_1 = _ENV
  L3_1 = _UPVALUE1_.UIName2ID
  L3_1 = L3_1.IrisWorldEntryMainPanel
  L4_1 = "WBP_Hal_SOL_Main"
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _ENV
    L3_1 = _UPVALUE1_.UIName2ID
    L3_1 = L3_1.FrontChatMainPanel_PC
    L4_1 = "WBP_Chat_ChatPanel"
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 803-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RevertToTrunk].<upvalue:(*no name)>
OverseaHallUITable_OS.RevertToTrunk__L803_831 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = rawget
  L1_1 = UITable
  L2_1 = UIName2ID
  L2_1 = L2_1.SideBarGamepad
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L1_1 = IsHD
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE1_
      L0_1.LuaPath = L1_1
      L1_1 = _UPVALUE2_
      L2_1 = UIName2ID
      L2_1 = L2_1.SideBarGamepad
      L3_1 = L0_1
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = rawget
  L2_1 = UITable
  L3_1 = UIName2ID
  L3_1 = L3_1.BattlefieldEntryMainPanel
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1.BPKey = "WBP_Hall_Battle_Main"
    L2_1 = _UPVALUE2_
    L3_1 = UIName2ID
    L3_1 = L3_1.BattlefieldEntryMainPanel
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE3_
    L3_1 = UIName2ID
    L3_1 = L3_1.BattlefieldModeSelectorModeItem
    L4_1 = "WBP_Hall_Battle_ModeSelect_SmallItem"
    L2_1(L3_1, L4_1)
  end
  L2_1 = rawget
  L3_1 = UITable
  L4_1 = UIName2ID
  L4_1 = L4_1.ActivityMainPage
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1.BPKey = "WBP_Hall_ActivityTasks"
    L2_1.LuaPath = "DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.ActivityMainPage"
    L3_1 = _UPVALUE2_
    L4_1 = UIName2ID
    L4_1 = L4_1.ActivityMainPage
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = rawget
  L4_1 = UITable
  L5_1 = UIName2ID
  L5_1 = L5_1.PlayerReturnEntrance
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1.BPKey = "WBP_Reflow_Entrance"
    L3_1.LuaPath = "DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance"
    L4_1 = _UPVALUE2_
    L5_1 = UIName2ID
    L5_1 = L5_1.PlayerReturnEntrance
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 833-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RevertToTrunk].<upvalue:(*no name)>
OverseaHallUITable_OS.RevertToTrunk__L833_840 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = rawget
  L1_1 = UITable
  L2_1 = UIName2ID
  L2_1 = L2_1.LobbyBottomBar
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1.BPKey = "WBP_Common_LobbyBottomBar"
    L1_1 = {}
    L2_1 = UIName2ID
    L2_1 = L2_1.BottomBarButton
    L1_1[1] = L2_1
    L0_1.SubUIs = L1_1
    L1_1 = _UPVALUE1_
    L2_1 = UIName2ID
    L2_1 = L2_1.LobbyBottomBar
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 843-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>.<upvalue:(*no name)>
OverseaHallUITable_OS.Apply__L843_861 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = rawget
  L4_1 = UITable
  L5_1 = A0_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "[OverseaHallUITable] RoleInfo entry nil uiId="
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE2_
  L5_1 = "[OverseaHallUITable] RoleInfo override uiId="
  L6_1 = A0_1
  L7_1 = "BPKey="
  L8_1 = L3_1.BPKey
  L9_1 = "->"
  L10_1 = A1_1
  if A2_1 then
    L11_1 = "LuaPath->"
    L12_1 = A2_1
    L11_1 = L11_1 .. L12_1
    if L11_1 then
      goto lbl_28
    end
  end
  L11_1 = ""
  ::lbl_28::
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L3_1.BPKey = A1_1
  if A2_1 then
    L3_1.LuaPath = A2_1
  end
  L3_1.BPPath = nil
  L3_1.FullPath = nil
  L3_1.BPClassName = nil
  L4_1 = rawset
  L5_1 = UITable
  L6_1 = A0_1
  L7_1 = nil
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = UITable
  L4_1[A0_1] = L3_1
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 863-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply].<upvalue:(*no name)>
OverseaHallUITable_OS.Apply__L863_876 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleInfoPersonal
  L2_1 = "WBP_RoleInfo_PersonalHomepage_OS"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleSubUI.RoleInfoPersonal_OS"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleInfoMPDetail
  L2_1 = "WBP_RoleInfo_Detail"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleSubUI.RoleInfoMPDetail_OS"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.PersonalInformation
  L2_1 = "WBP_RoleInfo_PersonalInformation_OS"
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleLevelIcon
  L2_1 = "WBP_RoleInfo_RankRewards_OS"
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 878-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RevertToTrunk].<upvalue:(*no name)>
OverseaHallUITable_OS.RevertToTrunk__L878_899 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleInfoPersonal
  L2_1 = "WBP_RoleInfo_PersonalHomepage"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleSubUI.RoleInfoPersonal"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleInfoMPDetail
  L2_1 = "WBP_RoleInfo_Detail"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleSubUI.RoleInfoMPDetail"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.PersonalInformation
  L2_1 = "WBP_RoleInfo_PersonalInformation"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleSubUI.PersonalInformation"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _ENV
  L1_1 = _UPVALUE1_.UIName2ID
  L1_1 = L1_1.RoleLevelIcon
  L2_1 = "WBP_RoleInfo_RankRewards"
  L3_1 = "DFM.Business.Module.RoleInfoModule.UI.RoleComponent.RoleLevelIcon"
  L0_1(L1_1, L2_1, L3_1)
end

-- Original source =?, lines 901-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:IsApplied]
OverseaHallUITable_OS.IsApplied = function()
  local L0_1, L1_1
  L0_1 = _ENV
  return L0_1
end

-- Original source =?, lines 905-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:Apply]
OverseaHallUITable_OS.Apply__L905_918 = function()
  local L0_1, L1_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = _UPVALUE1_
    if not L0_1 then
      goto lbl_9
    end
  end
  L0_1 = _UPVALUE1_
  do return L0_1 end
  ::lbl_9::
  L0_1 = _UPVALUE2_
  L1_1 = "[OverseaHallUITable] Apply start"
  L0_1(L1_1)
  L0_1 = _UPVALUE3_
  L0_1()
  L0_1 = _UPVALUE4_
  L0_1()
  L0_1 = _UPVALUE5_
  L0_1()
  L0_1 = _UPVALUE6_
  L0_1()
  L0_1 = _UPVALUE7_.EnsureMobileLobbyTopBarBpRows
  L0_1()
  L0_1 = true
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_
  L1_1 = "[OverseaHallUITable] Apply done"
  L0_1(L1_1)
  L0_1 = true
  return L0_1
end

-- Original source =?, lines 920-931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:RevertToTrunk]
OverseaHallUITable_OS.RevertToTrunk__L920_931 = function()
  local L0_1, L1_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = _UPVALUE1_
    if L0_1 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L0_1 = _UPVALUE2_
  L1_1 = "[OverseaHallUITable] RevertToTrunk start"
  L0_1(L1_1)
  L0_1 = _UPVALUE3_
  L0_1()
  L0_1 = _UPVALUE4_
  L0_1()
  L0_1 = _UPVALUE5_
  L0_1()
  L0_1 = _UPVALUE6_
  L0_1()
  L0_1 = false
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_
  L1_1 = "[OverseaHallUITable] RevertToTrunk done"
  L0_1(L1_1)
end

-- Original source =?, lines 937-949.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS][string:ApplyMatchCardOnly]
OverseaHallUITable_OS.ApplyMatchCardOnly__L937_949 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = REGION_OVERSEAS
  if not L0_1 then
    return
  end
  L0_1 = IsHD
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = UIName2ID
  L1_1 = L1_1.BattlefieldModeSelectorModeItem
  L2_1 = "WBP_Hall_Battle_ModeSelect_SmallItem_OS"
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = rawget
  L2_1 = UITable
  L3_1 = UIName2ID
  L3_1 = L3_1.BattlefieldModeSelectorModeItem
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = "[OverseaHallUITable] ApplyMatchCardOnly ok="
  L4_1 = L0_1
  L5_1 = "BPKey="
  L6_1 = L1_1 or L6_1
  if L1_1 then
    L6_1 = L1_1.BPKey
  end
  L7_1 = "BPClassName="
  L8_1 = L1_1 or L8_1
  if L1_1 then
    L8_1 = L1_1.BPClassName
  end
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
end

return OverseaHallUITable_OS
