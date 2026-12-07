-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckSliderPanel
-- Debug source: @EquipmentCheckSliderPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Check/EquipmentCheckSliderPanel.lua
-- Native chunk: module_bytecode/000213_EquipmentCheckSliderPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local CommonAddDecSlider = require("DFM.Business.Module.CommonWidgetModule.UI.CommonAddDecSlider")
local EquipmentCheckSliderPanel = ui("EquipmentCheckSliderPanel")
local EquipmentCheckTypeCfg = Facade.TableManager:GetTable("EquipmentCheckTypeConfig")

local function log(...)
  loginfo("[EquipmentCheckSliderPanel]", ...)
end

function EquipmentCheckSliderPanel:Ctor()
  self._wtValue = self:Wnd("TextBlock_4", UITextBlock)
  self._wtTitle = self:Wnd("TextBlock_1", UITextBlock)
  self._wtNumSelector = self:Wnd("wtAddMinusWidget", CommonAddDecSlider)
end

function EquipmentCheckSliderPanel:OnOpen()
  self.isSelected = self.BpSelected
  self._wtTitle:SetText(string.format("%s:", EquipmentCheckTypeCfg[self.BpPanelType].Title))
  self:AddLuaEvent(Module.ArmedForce.Config.evtSelectEditTarget, self._OnSelectEditTarget, self)
end

function EquipmentCheckSliderPanel:OnClose()
end

function EquipmentCheckSliderPanel:OnShow()
end

function EquipmentCheckSliderPanel:OnHide()
end

function EquipmentCheckSliderPanel:OnInitExtraData()
end

function EquipmentCheckSliderPanel:SetInitSliderValue(value)
  if self.BpPanelType == EEquipmentPanelType.BreastPlateSliderPanel or self.BpPanelType == EEquipmentPanelType.HelmetSliderPanel then
    self._wtNumSelector:InitWidget(self._OnSliderChanged, self, 0, 100, value)
  elseif self.BpPanelType == EEquipmentPanelType.BagSliderPanel then
    self._wtNumSelector:InitWidget(self._OnSliderChanged, self, 0, 30, value)
  elseif self.BpPanelType == EEquipmentPanelType.MedicineSliderPanel then
    self._wtNumSelector:InitWidget(self._OnSliderChanged, self, 0, 300, value)
  end
end

function EquipmentCheckSliderPanel:OnClicked()
  Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
end

function EquipmentCheckSliderPanel:_OnSelectEditTarget(panelType)
  if panelType == self.BpPanelType then
    if not self.isSelected then
      self.isSelected = true
      self:Selected(self.isSelected)
    end
  else
    self.isSelected = false
    self:Selected(self.isSelected)
  end
end

function EquipmentCheckSliderPanel:_OnSliderChanged(curValue, minValue, maxValue)
  if self.BpPanelType == EEquipmentPanelType.BagSliderPanel then
    self._wtValue:SetText(StringUtil.PluralTextFormat(Module.ArmedForce.Config.Loc.ValueNumber, {SlotNum = curValue}))
  elseif self.BpPanelType == EEquipmentPanelType.BreastPlateSliderPanel or self.BpPanelType == EEquipmentPanelType.HelmetSliderPanel then
    self._wtValue:SetText(string.format(Module.ArmedForce.Config.Loc.ValuePercent, curValue))
  else
    self._wtValue:SetText(string.format("%s", curValue))
  end
  Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
  Module.ArmedForce.Config.evtSliderValueChanged:Invoke(self.BpAssociatedSlot, curValue)
end

return EquipmentCheckSliderPanel
