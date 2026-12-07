-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentViewLogic
-- Debug source: @EquipmentViewLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Equipment/EquipmentViewLogic.lua
-- Native chunk: module_bytecode/000201_EquipmentViewLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentViewLogic = {}
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local HandleEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic")
local CalcSpaceLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CalcSpaceLogic")
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")

function EquipmentViewLogic.OpenPlayerContainerProcess()
  local mainPanel = Module.ArmedForce.Field:GetMainPanel()
  if mainPanel then
    mainPanel:OnEquipBagPreviewClicked()
  end
end

function EquipmentViewLogic.EnterEditPresetMode(item)
  Server.InventoryServer:SetEditMode(EEditMode.Preset)
  Module.ItemDetail:CloseItemDetailPanel()
end

function EquipmentViewLogic.ShowPresetItemDetailProcess(item, itemWidget)
  local curPreset = Server.PresetServer:GetCurLoadedPreset()
  local btnNavId = UIName2ID.ItemDetailPanelBtnOneBtn
  local btnTypeList
  local bShowBtn = true
  local curView = Facade.UIManager:GetCurrentStackUI()
  if curPreset and curPreset:GetIsSystemPreset() then
    btnTypeList = {
      {
        fOnClick = HandleEquipLogic.HandleSystemPresetItemProcess,
        txt = Module.ArmedForce.Config.Loc.SelectionDefaultPresetBtnText
      }
    }
    bShowBtn = false
  elseif curView and curView.UINavID == UIName2ID.ContainerMainPanel then
    btnNavId = UIName2ID.ItemDetailPanelBtnSliderBtn
    if not item.InSlot or not item.InSlot:IsContainerSlot() then
      local ContainersInOrder = {
        ESlotType.BagContainer,
        ESlotType.ChestHangingContainer,
        ESlotType.SafeBoxContainer
      }
      local spaceNum = Server.InventoryServer:CalMaxNumOfItemCanPlace(item.id, ContainersInOrder, ESlotGroup.Preset)
      local maxStackNum = ItemConfigTool.GetMaxStacksNumById(item.id)
      local maxNum = spaceNum * maxStackNum
      item.num = maxStackNum
    end
    if item:IsEquipped() or item:IsInUserContainer() then
      btnTypeList = {
        {
          fOnClick = HandleEquipLogic.HandleCustomPresetItemProcess,
          txt = Module.ArmedForce.Config.Loc.DetailViewRemovePresetBtnText
        }
      }
    else
      btnTypeList = {
        {
          fOnClick = HandleEquipLogic.HandleCustomPresetItemProcess,
          txt = CommonConfig.Loc.Confirm
        }
      }
    end
  else
    btnTypeList = {
      {
        fOnClick = EquipmentViewLogic.EnterEditPresetMode,
        txt = Module.ArmedForce.Config.Loc.SelectionCustomPresetBtnText
      }
    }
    bShowBtn = false
  end
  Module.ItemDetail:OpenItemDetailPanel(item, itemWidget, false, bShowBtn, btnTypeList, btnNavId)
end

function EquipmentViewLogic.CheckSupplyEnoughBeforPrepareProcess(fOnConfirmCallbackIns, fOnCancelCallbackIns)
  return true
end

function EquipmentViewLogic._ShowConfirmCarrySupplyWindow(fOnConfirmCallbackIns, fOnCancelCallbackIns)
  local des = Module.ArmedForce.Config.Loc.CheckEnterBattleEmptySlotDes
  local confirmTxt = Module.ArmedForce.Config.Loc.CheckEnterSelection
  local cancelTxt = Module.ArmedForce.Config.Loc.CheckEnterBattle
  Module.CommonTips:ShowConfirmWindow(des, fOnConfirmCallbackIns, fOnCancelCallbackIns, cancelTxt, confirmTxt)
end

function EquipmentViewLogic.ShowSupplyChangeTip()
  local changeContainerTypes = {}
  local posStr
  local mapSlotType2bChanged = Module.ArmedForce.Field:GetMapSlotType2bChanged()
  for enum, bChange in pairs(mapSlotType2bChanged) do
    if bChange then
      local posStrPart = Module.Inventory.Config.SlotContainerNameMapping[enum]
      if not table.contains(changeContainerTypes, enum) then
        if posStr then
          local andText = NSLOCTEXT("ArmedForceModule", "Lua_ArmedForce_And", "和")
          posStr = posStr .. andText .. posStrPart
        else
          posStr = posStrPart
        end
        table.insert(changeContainerTypes, enum)
      end
    end
  end
  if posStr then
    local ArmedForceConfig = Module.ArmedForce.Config
    Module.CommonTips:ShowSimpleTip(ArmedForceConfig.Loc.ConfigCarryItem .. posStr)
  end
  Module.ArmedForce.Field:SetMapSlotType2bChanged({})
end

return EquipmentViewLogic
