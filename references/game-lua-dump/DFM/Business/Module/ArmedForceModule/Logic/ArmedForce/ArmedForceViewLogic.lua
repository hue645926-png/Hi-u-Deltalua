-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic
-- Debug source: @ArmedForceViewLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceViewLogic.lua
-- Native chunk: module_bytecode/000193_ArmedForceViewLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceViewLogic = {}
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ButtonName2ID = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")

function ArmedForceViewLogic.ShowMainPanelProcess(enterFromType, optCallback)
  local function fOnLoadFinCallback(uiIns)
    Module.ArmedForce.Field:SetMainPanel(uiIns)
    
    if optCallback then
      optCallback()
    end
  end
  
  if DFHD_LUA == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDMainPanel, fOnLoadFinCallback, nil, enterFromType)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyMainPanel, fOnLoadFinCallback, nil, enterFromType)
  end
end

function ArmedForceViewLogic.CloseMainPanelProcess()
  local mainPanel = Module.ArmedForce.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.ArmedForce.Field:SetMainPanel(nil)
  end
end

function ArmedForceViewLogic.ShowSelectionPanelProcess(enterFromType, slotViewType)
  Module.ArmedForce:CloseMainPanel()
  enterFromType = setdefault(enterFromType, Module.ArmedForce.Config.EEnterFrom.HallMain)
  slotViewType = setdefault(slotViewType, ESlotType.Medicine)
  local cacheInfo2 = UIUtil.CreateCacheInfo(UIName2ID.AssemblySelectionMain, slotViewType)
  local UICacheList = {cacheInfo2}
  return Facade.UIManager:BatchShowStackUI(UICacheList)
end

function ArmedForceViewLogic.ShowSelectionMPPanelProcess(slotViewType)
  slotViewType = setdefault(slotViewType, ESlotType.MP_ArmedForceProp1)
  if ItemHelperTool.IsMPEquipmentSlotType(slotViewType) then
    local cacheInfo2 = UIUtil.CreateCacheInfo(UIName2ID.AssemblySelectionMPMain, slotViewType)
    local UICacheList = {cacheInfo2}
    return Facade.UIManager:BatchShowStackUI(UICacheList)
  else
    logerror("ArmedForceViewLogic.ShowSelectionMPPanelProcess slotViewType isnt MP SlotType")
    return nil
  end
end

function ArmedForceViewLogic.ShowSelectionMPPanelOnly(slotViewType)
  slotViewType = setdefault(slotViewType, ESlotType.MP_ArmedForceProp1)
  if ItemHelperTool.IsMPEquipmentSlotType(slotViewType) then
    return Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySelectionMPMain, nil, nil, slotViewType, ESlotGroup.MPApply)
  else
    logerror("ArmedForceViewLogic.ShowSelectionMPPanelOnly slotViewType isnt MP SlotType")
    return nil
  end
end

function ArmedForceViewLogic.ShowSelectionSOLPanelOnly(slotViewType, slotGroup, fOnLoadFinCallback, caller)
  Module.ArmedForce.Config.evtSubViewChanged:Invoke(Module.ArmedForce.Config.ESubViewType.Equipment)
  if slotViewType then
    ArmedForceViewLogic.HandleSignButtonClicked(slotViewType, slotGroup)
    return Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySelectionMain, fOnLoadFinCallback, caller, slotViewType, slotGroup)
  else
    logerror("ArmedForceViewLogic.ShowSelectionSOLPanelOnly slotViewType is nil")
    return nil
  end
end

ArmedForceViewLogic.SignButtonClickedSlotType2ButtonID = {
  [ESlotType.MainWeaponLeft] = ButtonName2ID.Enum.SOLAssemblyMainWeaponLeftSlot,
  [ESlotType.MainWeaponRight] = ButtonName2ID.Enum.SOLAssemblyMainWeaponRightSlot,
  [ESlotType.Pistrol] = ButtonName2ID.Enum.SOLAssemblyPistrolSlot,
  [ESlotType.MeleeWeapon] = ButtonName2ID.Enum.SOLAssemblyMeleeWeaponSlot,
  [ESlotType.Helmet] = ButtonName2ID.Enum.SOLAssemblyHelmetSlot,
  [ESlotType.BreastPlate] = ButtonName2ID.Enum.SOLAssemblyBreastPlateSlot,
  [ESlotType.Bag] = ButtonName2ID.Enum.SOLAssemblyBagSlot,
  [ESlotType.ChestHanging] = ButtonName2ID.Enum.SOLAssemblyChestHangingSlot
}

function ArmedForceViewLogic.HandleSignButtonClicked(slotViewType, slotGroup)
  if slotGroup == ESlotGroup.Player then
    local buttonID = ArmedForceViewLogic.SignButtonClickedSlotType2ButtonID[slotViewType]
    if buttonID and 0 < buttonID then
      LogAnalysisTool.SignButtonClicked(buttonID)
    end
  end
end

function ArmedForceViewLogic.CheckHasUnnecessaryItems()
  local containerSlotTypeList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer
  }
  
  local function fCheckHasUnnecessaryItemsForSlotType(slotType)
    local containerSlot = Server.InventoryServer:GetSlot(slotType)
    local itemList = containerSlot:GetItems()
    if itemList then
      for _, item in pairs(itemList) do
        if item.itemMainType ~= EItemType.Medicine then
          return true
        end
      end
    end
    return false
  end
  
  for _, slotType in pairs(containerSlotTypeList) do
    if fCheckHasUnnecessaryItemsForSlotType(slotType) then
      return true
    end
  end
  return false
end

function ArmedForceViewLogic.CheckNoMedicine()
  local medicineSlot = Server.InventoryServer:GetSlot(ESlotType.Medicine)
  local medicine = medicineSlot:GetEquipItem()
  return not medicine
end

return ArmedForceViewLogic
