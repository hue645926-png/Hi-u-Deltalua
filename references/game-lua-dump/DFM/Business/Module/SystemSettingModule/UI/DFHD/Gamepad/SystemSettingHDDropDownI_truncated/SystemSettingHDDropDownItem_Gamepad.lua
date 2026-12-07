-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>
-- Debug sources: @SystemSettingHDDropDownItem_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDropDownI_truncated = {}

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:Ctor]
SystemSettingHDDropDownI_truncated.Ctor = function(self)
  self._wtDropDown = UIUtil.WndDropDownBox(self, "WBP_DFTabGroupDroDownBox_Pc", function(curIndex, lastIndex)
  end)
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:BindEventOnOptionChanged]
SystemSettingHDDropDownI_truncated.BindEventOnOptionChanged = function(self, caller, functionCallBack)
  if self._wtDropDown then
    self._wtDropDown:Event("OnDropDownBoxIndexChanged", CreateCallBack(functionCallBack, caller), self)
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:BindEventOnMenuOpenChanged]
SystemSettingHDDropDownI_truncated.BindEventOnMenuOpenChanged = function(self, caller, functionCallBack)
  self._MenuOpenChanged = CreateCallBack(functionCallBack, caller)
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:InitDropDownBox]
SystemSettingHDDropDownI_truncated.InitDropDownBox = function(self, itemsKeyTextArr, itemsRightTextArr, initIndex, ...)
  UIUtil.InitDropDownBox(self._wtDropDown, itemsKeyTextArr, itemsRightTextArr, initIndex)
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:SetDropDownBoxIndex]
SystemSettingHDDropDownI_truncated.SetDropDownBoxIndex = function(self, initIndex)
  UIUtil.SetDropDownBoxByIndex(self._wtDropDown, initIndex)
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:OnOpen]
SystemSettingHDDropDownI_truncated.OnOpen = function(self)
  self:Event("OnMouseEnterEvent", self._OnMouseEnter, self)
  self:Event("OnMouseLeaveEvent", self._OnMouseLeave, self)
  if self._wtDropDown then
    self._wtDropDown:Event("PostOnMenuOpenChanged_GamepadUsed", self._OnDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 55-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:OnHide]
SystemSettingHDDropDownI_truncated.OnHide = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:OnClose]
SystemSettingHDDropDownI_truncated.OnClose = function(self)
  if self._wtDropDown and self._wtDropDown.MenuAnchor then
    self._wtDropDown:RemoveEvent("PostOnMenuOpenChanged_GamepadUsed")
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 73-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:_OnDropDownBoxOpenStateChanged]
SystemSettingHDDropDownI_truncated.OnDropDownBoxOpenStateChanged = function(self, bOpen)
  if self._MenuOpenChanged then
    self._MenuOpenChanged(self, bOpen)
  end
  if bOpen then
    self:_RegisterNavGroup()
    if not self._closeDropDownHandler then
      self._closeDropDownHandler = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
    end
  else
    self:_RemoveNavGroup()
    if self._closeDropDownHandler then
      self:RemoveInputActionBinding(self._closeDropDownHandler)
      self._closeDropDownHandler = nil
    end
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 95-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:_RegisterNavGroup]
SystemSettingHDDropDownI_truncated.RegisterNavGroup = function(self)
  if self._NavGroup then
    return
  end
  if self._wtDropDown and self._wtDropDown.ScrollGridBox and not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDropDown.ScrollGridBox, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtDropDown.ScrollGridBox)
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:_RemoveNavGroup]
SystemSettingHDDropDownI_truncated.RemoveNavGroup = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
end

-- Original source @SystemSettingHDDropDownItem_Gamepad.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDDropDownI<truncated>][string:_CloseDropDown]
SystemSettingHDDropDownI_truncated.CloseDropDown = function(self)
  if self._wtDropDown and self._wtDropDown.CloseMenu then
    self._wtDropDown:CloseMenu()
  end
end

return SystemSettingHDDropDownI_truncated
