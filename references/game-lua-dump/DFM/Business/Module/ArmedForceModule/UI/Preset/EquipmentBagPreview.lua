-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.EquipmentBagPreview
-- Debug source: @EquipmentBagPreview.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/EquipmentBagPreview.lua
-- Native chunk: module_bytecode/000242_EquipmentBagPreview.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentBagPreview = ui("EquipmentBagPreview")
local EquipmentViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentViewLogic")

function EquipmentBagPreview:Ctor()
  self._wtBtnBag = self:Wnd("DFMButton_Bag", UIButton)
  self._wtBtnBag:Event("OnClicked", self.OnBagBtnClick, self)
  self._operaSlotGroup = ESlotGroup.Player
end

function EquipmentBagPreview:OnInitExtraData()
end

function EquipmentBagPreview:OnOpen()
end

function EquipmentBagPreview:InitMiniContainersPreview(slotGroupId)
  self._operaSlotGroup = slotGroupId
end

function EquipmentBagPreview:OnBagBtnClick()
  if self._operaSlotGroup == ESlotGroup.Player then
    EquipmentViewLogic.OpenPlayerContainerProcess()
  elseif self._operaSlotGroup == ESlotGroup.Preset then
    Facade.UIManager:AsyncShowUI(UIName2ID.ContainerMainPanel)
  else
    if self._operaSlotGroup == ESlotGroup.Scav then
    else
    end
  end
end

function EquipmentBagPreview:OnClose()
end

return EquipmentBagPreview
