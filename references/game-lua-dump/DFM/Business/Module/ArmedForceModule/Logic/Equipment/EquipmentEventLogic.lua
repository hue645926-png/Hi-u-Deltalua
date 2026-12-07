-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentEventLogic
-- Debug source: @EquipmentEventLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Equipment/EquipmentEventLogic.lua
-- Native chunk: module_bytecode/000200_EquipmentEventLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentEventLogic = {}
local HandleEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic")

function EquipmentEventLogic.AddEquipmentListeners()
  Module.ItemDetail.Config.evtItemUnEquipOperation:AddListener(EquipmentEventLogic.OnItemUnEquipOperation)
  Module.ItemDetail.Config.evtItemCarryOperation:AddListener(EquipmentEventLogic.OnItemCarryOperation)
  ItemSlot.evtItemPosChanged:AddListener(EquipmentEventLogic.OnItemPosChanged)
  Server.PresetServer.Events.evtUsePrePreset:AddListener(EquipmentEventLogic.OnUsePrePreset)
  Server.InventoryServer.Events.evtSupplyDataUpdate:AddListener(EquipmentEventLogic.OnServerSupplyDataUpdate)
  Server.ArmedForceServer.Events.evtCustomFitCheckData:AddListener(EquipmentEventLogic.OnCustomFitCheckDataUpdate)
end

function EquipmentEventLogic.RemoveEquipmentListeners()
  Module.ItemDetail.Config.evtItemUnEquipOperation:RemoveListener(EquipmentEventLogic.OnItemUnEquipOperation)
  Module.ItemDetail.Config.evtItemCarryOperation:RemoveListener(EquipmentEventLogic.OnItemCarryOperation)
  ItemSlot.evtItemPosChanged:RemoveListener(EquipmentEventLogic.OnItemPosChanged)
  Server.PresetServer.Events.evtUsePrePreset:RemoveListener(EquipmentEventLogic.OnUsePrePreset)
  Server.InventoryServer.Events.evtSupplyDataUpdate:RemoveListener(EquipmentEventLogic.OnServerSupplyDataUpdate)
  Server.ArmedForceServer.Events.evtCustomFitCheckData:RemoveListener(EquipmentEventLogic.OnCustomFitCheckDataUpdate)
end

function EquipmentEventLogic.AddEquipmentListenersForItem()
  Module.ItemDetail.Config.evtItemUnEquipOperation:AddListener(EquipmentEventLogic.OnItemUnEquipOperation)
  Module.ItemDetail.Config.evtItemCarryOperation:AddListener(EquipmentEventLogic.OnItemCarryOperation)
end

function EquipmentEventLogic.RemoveEquipmentListenersForItem()
  Module.ItemDetail.Config.evtItemUnEquipOperation:RemoveListener(EquipmentEventLogic.OnItemUnEquipOperation)
  Module.ItemDetail.Config.evtItemCarryOperation:RemoveListener(EquipmentEventLogic.OnItemCarryOperation)
end

function EquipmentEventLogic.OnItemUnEquipOperation(item)
  Module.ArmedForce:TryHandleItem(item)
end

function EquipmentEventLogic.OnItemCarryOperation(item)
  Module.ArmedForce:TryHandleItem(item)
end

function EquipmentEventLogic.OnItemPosChanged(item, oldSlot)
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset then
    HandleEquipLogic.CheckPresetChangeNeedSave()
  end
end

function EquipmentEventLogic.OnUsePrePreset(prePreset)
  local lackItems = prePreset:GetLackItems()
  if lackItems and 0 < #lackItems then
    if not Server.PresetServer:GetIsQuickBuy() then
      Module.ArmedForce:ShowBuyPresetItemPanel(prePreset)
    else
      Server.PresetServer:ApplyPreset(prePreset, lackItems)
    end
  else
    Server.PresetServer:ApplyPreset(prePreset, {})
  end
end

function EquipmentEventLogic.OnServerSupplyDataUpdate(item, oldSlot)
  local SupplyDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.SupplyDataLogic")
  SupplyDataLogic.InitAllSupplyDatas()
end

function EquipmentEventLogic.OnCustomFitCheckDataUpdate()
  Module.ArmedForce:CheckEquipmentBeforEnterGame()
end

return EquipmentEventLogic
