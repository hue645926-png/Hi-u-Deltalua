-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Check.EquipmentCheckSwitchPanel
-- Debug source: @EquipmentCheckSwitchPanel.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Check/EquipmentCheckSwitchPanel.lua
-- Native chunk: module_bytecode/000214_EquipmentCheckSwitchPanel.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local CommonAddDecSlider = require("DFM.Business.Module.CommonWidgetModule.UI.CommonAddDecSlider")
local EquipmentCheckSwitchPanel = ui("EquipmentCheckSwitchPanel")
local EquipmentCheckTypeCfg = Facade.TableManager:GetTable("EquipmentCheckTypeConfig")

local function log(...)
  loginfo("[EquipmentCheckSwitchPanel]", ...)
end

function EquipmentCheckSwitchPanel:Ctor()
  self._wtSwitch = self:Wnd("WBP_EquipmentCheck_SwitchButton", UIWidgetBase)
  self._wtBtnOpen = self._wtSwitch:Wnd("Button_166", UIButton)
  self._wtBtnClose = self._wtSwitch:Wnd("Button", UIButton)
  self._wtTitle = self:Wnd("TextBlock_121", UITextBlock)
  self._wtBtnOpen:Event("OnClicked", self._OnOpen, self, true)
  self._wtBtnClose:Event("OnClicked", self._OnOpen, self, false)
end

function EquipmentCheckSwitchPanel:OnOpen()
  self.isSelected = self.BpSelected
  self._wtTitle:SetText(EquipmentCheckTypeCfg[self.BpPanelType].Title)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSelectEditTarget, self._OnSelectEditTarget, self)
end

function EquipmentCheckSwitchPanel:OnClose()
end

function EquipmentCheckSwitchPanel:OnShow()
end

function EquipmentCheckSwitchPanel:OnHide()
end

function EquipmentCheckSwitchPanel:OnInitExtraData()
end

function EquipmentCheckSwitchPanel:OnClicked()
  Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
end

function EquipmentCheckSwitchPanel:_OnOpen(bOpen)
  self._wtSwitch:Switched(not bOpen)
  Module.ArmedForce.Config.evtSwitchValueChanged:Invoke(self.BpPanelType, bOpen)
  Module.ArmedForce.Field:SetCurSelectEditTarget(self.BpPanelType)
end

function EquipmentCheckSwitchPanel:SetInitSwitchValue(bOpen)
  local a = self.BpPanelType
  self._wtSwitch:Switched(not bOpen)
end

function EquipmentCheckSwitchPanel:_OnSelectEditTarget(panelType)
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

return EquipmentCheckSwitchPanel
