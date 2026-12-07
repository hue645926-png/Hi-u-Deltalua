-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem
-- Debug sources: @HallCheckBoxItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallCheckBoxItem = {}

-- Original source @HallCheckBoxItem.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:Ctor]
HallCheckBoxItem.Ctor = function(self)
  self._wtCheckBox = self:Wnd("DFCheckBox_Icon", UICheckBox)
  self._wtGreyIcon = self:Wnd("DFImage_195", UIImage)
end

-- Original source @HallCheckBoxItem.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:Event]
HallCheckBoxItem.Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtCheckBox then
    logframe("Start binding!!! HallCheckBoxItem:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtCheckBox:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCheckBox_Icon], Failed to HallCheckBoxItem:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @HallCheckBoxItem.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:GetIsChecked]
HallCheckBoxItem.GetIsChecked = function(self)
  return self._wtCheckBox:GetIsChecked()
end

-- Original source @HallCheckBoxItem.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:SetIsChecked]
HallCheckBoxItem.SetIsChecked = function(self, bIsChecked, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, true)
  return self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
end

-- Original source @HallCheckBoxItem.lua, lines 32-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:SetCheckBoxGrey]
HallCheckBoxItem.SetCheckBoxGrey = function(self, bGrey, bDisable)
  if bGrey then
    self._wtGreyIcon:SelfHitTestInvisible()
    local type = ""
    if bDisable then
      type = "Disable"
      self._wtCheckBox:Visible()
    elseif self:GetIsChecked() then
      type = "Checked"
      self._wtCheckBox:Collapsed()
    else
      type = "Uncheck"
      self._wtCheckBox:Collapsed()
    end
    local path = Module.IrisSafeHouse.Config.CheckBoxBannedIcon[type]
    if path then
      self._wtGreyIcon:AsyncSetImagePath(path, false)
    end
  else
    self._wtGreyIcon:Collapsed()
    self._wtCheckBox:Visible()
  end
end

-- Original source @HallCheckBoxItem.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallCheckBoxItem][string:SelfClick]
HallCheckBoxItem.SelfClick = function(self)
  if IsHD() and self._wtCheckBox then
    self._wtCheckBox:SelfClick()
  end
end

return HallCheckBoxItem
