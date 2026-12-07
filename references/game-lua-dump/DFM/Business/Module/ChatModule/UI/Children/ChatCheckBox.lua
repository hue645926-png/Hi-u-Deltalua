-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox
-- Debug sources: @ChatCheckBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatCheckBox = {}

-- Original source @ChatCheckBox.lua, lines 9-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:Ctor]
ChatCheckBox.Ctor = function(self)
  self._wtCheckBox = self:Wnd("CheckBox_01", UICheckBox)
  self._wtCheckBox:SetCallback(self._CheckChanged, self)
  self._wtBtn = self:Wnd("Button_386", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
end

-- Original source @ChatCheckBox.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:SetCallbackIns]
ChatCheckBox.SetCallbackIns = function(self, fCallback, inst)
  self._fCallback = fCallback
  self._callbackCaller = inst
end

-- Original source @ChatCheckBox.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:SetChecked]
ChatCheckBox.SetChecked = function(self, bIsChecked, bTriggerCallback)
  self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
  self:SetType()
end

-- Original source @ChatCheckBox.lua, lines 27-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:_CheckChanged]
ChatCheckBox.CheckChanged = function(self, bIsChecked)
  if self._callbackCaller then
    self._fCallback(self._callbackCaller, bIsChecked)
  else
    self._fCallback(bIsChecked)
  end
  self:SetType()
end

-- Original source @ChatCheckBox.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:_OnBtnClick]
ChatCheckBox.OnBtnClick = function(self)
  local bIsChecked = self._wtCheckBox:GetIsChecked()
  self._wtCheckBox:SetIsChecked(not bIsChecked, true)
end

-- Original source @ChatCheckBox.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatCheckBox][string:SetType]
ChatCheckBox.SetType = function(self)
  self:BP_Set_CheckText()
end

return ChatCheckBox
