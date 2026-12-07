-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckBoxPanel
-- Debug source: @EquipmentCheckBoxPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Check/EquipmentCheckBoxPanel.lua
-- Native chunk: module_bytecode/000211_EquipmentCheckBoxPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local EquipmentCheckBoxPanel = ui("EquipmentCheckBoxPanel")
local EquipmentCheckTypeCfg = Facade.TableManager:GetTable("EquipmentCheckTypeConfig")

local function log(...)
  loginfo("[EquipmentCheckBoxPanel]", ...)
end

local DeBufSolt2DeBufId = {
  [1] = 1101,
  [2] = 1201,
  [3] = 1301
}

function EquipmentCheckBoxPanel:Ctor()
  self._wtTitle = self:Wnd("TextBlock_1", UITextBlock)
  local allCheckBoxItem = self:MultiWnd("WBP_EquipmentCheck_CheckItem", UIWidgetBase)
  self._wtCheckBoxItemList = {}
  for _, checkBoxItem in ipairs(allCheckBoxItem) do
    if self.BpPanelType == EEquipmentPanelType.DeBufCheckBoxPanel then
      checkBoxItem.BpSlot = DeBufSolt2DeBufId[checkBoxItem.BpSlot]
    end
    
    local function _OnCheckChange(caller, bIsChecked)
      if self.BpPanelType == EEquipmentPanelType.MainCheckBoxPanel then
        Module.ArmedForce.Config.evtMainCheckBoxChanged:Invoke(checkBoxItem.BpSlot, bIsChecked)
      elseif self.BpPanelType == EEquipmentPanelType.DeBufCheckBoxPanel then
        Module.ArmedForce.Config.evtDeBufCheckBoxChanged:Invoke(checkBoxItem.BpSlot, bIsChecked)
      end
      checkBoxItem:Selected(bIsChecked)
      Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
    end
    
    local checkBox = checkBoxItem:Wnd("CheckBox_113", UICheckBox)
    checkBoxItem.checkBox = checkBox
    checkBox:SetCallback(_OnCheckChange, self)
    self._wtCheckBoxItemList[checkBoxItem.BpSlot] = checkBoxItem
  end
end

function EquipmentCheckBoxPanel:OnOpen()
  self.isSelected = self.BpSelected
  self._wtTitle:SetText(EquipmentCheckTypeCfg[self.BpPanelType].Title)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSelectEditTarget, self._OnSelectEditTarget, self)
end

function EquipmentCheckBoxPanel:OnClose()
end

function EquipmentCheckBoxPanel:OnShow()
end

function EquipmentCheckBoxPanel:OnHide()
end

function EquipmentCheckBoxPanel:OnInitExtraData()
end

function EquipmentCheckBoxPanel:SetCheckBoxIsChecked(slot, bIsChecked, bTriggerCallback)
  self._wtCheckBoxItemList[slot].checkBox:SetIsChecked(bIsChecked, bTriggerCallback)
end

function EquipmentCheckBoxPanel:GetCheckBoxItemList()
  return self._wtCheckBoxItemList
end

function EquipmentCheckBoxPanel:OnClicked()
  Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
end

function EquipmentCheckBoxPanel:_OnSelectEditTarget(panelType)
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

return EquipmentCheckBoxPanel
