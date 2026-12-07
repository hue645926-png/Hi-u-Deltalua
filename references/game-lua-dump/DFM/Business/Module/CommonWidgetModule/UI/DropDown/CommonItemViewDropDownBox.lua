-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox
-- Debug sources: @CommonItemViewDropDownBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonItemViewDropDownBox = {}

-- Original source @CommonItemViewDropDownBox.lua, lines 18-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:Ctor]
CommonItemViewDropDownBox.Ctor = function(self)
  self._wtDFCommonCheckButton = self:Wnd("DFCommonCheckButton", UIWidgetBase)
  if IsHD() then
    self._wtCheckButtonKeyIcon = self._wtDFCommonCheckButton:Wnd("wtKeyIcon", UIWidgetBase)
    self._wtCheckButtonKeyIcon:Collapsed()
    self._bEnableDropDownShortcut = false
  end
  self._wtDFCommonCheckButton:Event("OnCheckedBoxStateChangedNative", self._OnCheckedBoxStateChangedNative, self)
  self._wtNamedSlot = self._wtDFCommonCheckButton:Wnd("NamedSlot", UIWidgetBase)
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox", self.OnGetPresetCount, self.OnPresetProcessTabItemWidget)
  self._fOnGetPresetCount = nil
  self._fOnPresetProcessTabItemWidget = nil
  self._fOnCheckedBoxStateChangedNative = nil
end

-- Original source @CommonItemViewDropDownBox.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:OnShowBegin]
CommonItemViewDropDownBox.OnShowBegin = function(self)
  self:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  self._wtNamedSlot:Collapsed()
  if IsHD() then
    self:EnableDropDownShortcut(true)
    self:_EnableGamepadFeature(true)
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:OnHideBegin]
CommonItemViewDropDownBox.OnHideBegin = function(self)
  if IsHD() then
    self:_EnableGamepadFeature(false)
    self:EnableDropDownShortcut(false)
    self:_EnableDropDownNavigation(false)
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 66-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:OnHide]
CommonItemViewDropDownBox.OnHide = function(self)
end

-- Original source @CommonItemViewDropDownBox.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:SwitchCheckButtonState]
CommonItemViewDropDownBox.SwitchCheckButtonState = function(self, eCheckButtonState)
  self:BP_SwitchCheckButtonState(eCheckButtonState)
  self:_OnCheckedBoxStateChangedNative(eCheckButtonState == ECheckButtonState.Checked)
end

-- Original source @CommonItemViewDropDownBox.lua, lines 92-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:InitDownBox]
CommonItemViewDropDownBox.InitDownBox = function(self, data)
  if data.tabName then
    self:SetMainTabText(data.tabName)
  end
  if data.subUINavID then
    self:RelinkTemplateWidget(data.subUINavID)
  end
  if data.caller then
    if data.fOnGetPresetCount and data.fOnPresetProcessTabItemWidget then
      self._fOnGetPresetCount = CreateCallBack(data.fOnGetPresetCount, data.caller)
      self._fOnPresetProcessTabItemWidget = CreateCallBack(data.fOnPresetProcessTabItemWidget, data.caller)
    else
      logerror("CommonItemViewDropDownBox:InitDownBox fOnGetPresetCount or fOnPresetProcessTabItemWidget is nil!!!")
    end
    if data.fOnCheckedBoxStateChangedNative then
      self._fOnCheckedBoxStateChangedNative = CreateCallBack(data.fOnCheckedBoxStateChangedNative, data.caller)
    end
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:RefreshTab]
CommonItemViewDropDownBox.RefreshTab = function(self)
  self._wtScrollGridBox:RefreshAllItems()
end

-- Original source @CommonItemViewDropDownBox.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:RefreshVisibleItemsNotReBuild]
CommonItemViewDropDownBox.RefreshVisibleItemsNotReBuild = function(self)
  self._wtScrollGridBox:RefreshVisibleItemsNotReBuild()
end

-- Original source @CommonItemViewDropDownBox.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:RefreshVisibleItems]
CommonItemViewDropDownBox.RefreshVisibleItems = function(self)
  self._wtScrollGridBox:RefreshVisibleItems()
end

-- Original source @CommonItemViewDropDownBox.lua, lines 128-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:RelinkTemplateWidget]
CommonItemViewDropDownBox.RelinkTemplateWidget = function(self, uiNavID)
  if isinvalid(self._wtScrollGridBox) then
    return
  end
  local path = UIName2ID.GetBPFullPathByID(uiNavID)
  if path == nil then
    return
  end
  self._wtScrollGridBox:RelinkTemplateWidget(path)
end

-- Original source @CommonItemViewDropDownBox.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:SetMainTabText]
CommonItemViewDropDownBox.SetMainTabText = function(self, text)
  if self.BP_SetMainTabText then
    self:BP_SetMainTabText(text)
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:OnGetPresetCount]
CommonItemViewDropDownBox.OnGetPresetCount = function(self)
  if self._fOnGetPresetCount then
    return self._fOnGetPresetCount()
  else
    return 0
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 158-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:OnPresetProcessTabItemWidget]
CommonItemViewDropDownBox.OnPresetProcessTabItemWidget = function(self, position, droItem)
  if self._fOnPresetProcessTabItemWidget then
    self._fOnPresetProcessTabItemWidget(position, droItem)
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 164-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:_OnCheckedBoxStateChangedNative]
CommonItemViewDropDownBox.OnCheckedBoxStateChangedNative = function(self, bChecked)
  self:StopAllAnimations()
  if self._timerHandle then
    Timer.CancelDelay(self._timerHandle)
    self._timerHandle = nil
  end
  if bChecked then
    self._wtNamedSlot:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_SelectionAssemblyDroDownBox_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    if IsHD() then
      self:_EnableDropDownNavigation(true)
    end
  elseif self._wtNamedSlot:IsVisible() then
    if IsHD() then
      self:_EnableDropDownNavigation(false)
    end
    self._wtNamedSlot:HitTestInvisible()
    self:PlayAnimation(self.WBP_SelectionAssemblyDroDownBox_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self._timerHandle = Timer.DelayCall(self.WBP_SelectionAssemblyDroDownBox_out:GetEndTime(), function()
      self._wtNamedSlot:Collapsed()
    end, self)
  end
  if self._fOnCheckedBoxStateChangedNative then
    self._fOnCheckedBoxStateChangedNative(bChecked)
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:IsChecked]
CommonItemViewDropDownBox.IsChecked = function(self)
  return self._wtDFCommonCheckButton:IsChecked()
end

-- Original source @CommonItemViewDropDownBox.lua, lines 211-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:_ClickCheckButtonbyGamepad]
CommonItemViewDropDownBox.ClickCheckButtonbyGamepad = function(self)
  if not IsHD() then
    return
  end
  if isvalid(self._wtDFCommonCheckButton) then
    self._wtDFCommonCheckButton:NavigationClick()
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 222-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:_EnableGamepadFeature]
CommonItemViewDropDownBox.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    local OpenDropDownAction = setdefault(self._curOpenDropDownAction, DefaultOpenDropDownAction)
    local bIsChanged = self:IsChangedOpenDropDownAction(OpenDropDownAction)
    if bIsChanged then
      self._OpenDropDown = self:_InternalRemoveShortcut(self._OpenDropDown)
    end
    if not self._OpenDropDown and self._bEnableDropDownShortcut then
      self:SetLastOpenDropDownAction(OpenDropDownAction)
      self._OpenDropDown = self:AddInputActionBinding(OpenDropDownAction, EInputEvent.IE_Pressed, self._ClickCheckButtonbyGamepad, self, EDisplayInputActionPriority.UI_Stack)
      self._wtCheckButtonKeyIcon:SetOnlyDisplayOnGamepad(true)
      self._wtCheckButtonKeyIcon:InitByDisplayInputActionName(OpenDropDownAction, true, 0, true)
      self._wtCheckButtonKeyIcon:Visible()
    end
  elseif self._OpenDropDown then
    self._OpenDropDown = self:_InternalRemoveShortcut(self._OpenDropDown)
    self._wtCheckButtonKeyIcon:Collapsed()
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 252-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:_InternalRemoveShortcut]
CommonItemViewDropDownBox.InternalRemoveShortcut = function(self, InActionHandler)
  if IsHD() and InActionHandler then
    self:RemoveInputActionBinding(InActionHandler)
  end
  return nil
end

-- Original source @CommonItemViewDropDownBox.lua, lines 260-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:EnableDropDownShortcut]
CommonItemViewDropDownBox.EnableDropDownShortcut = function(self, bEnable)
  if not IsHD() then
    return
  end
  local bChange = bEnable ~= nil and self._bEnableDropDownShortcut ~= bEnable
  if bChange then
    self._bEnableDropDownShortcut = bEnable
    if bEnable then
      self:_EnableGamepadFeature(true)
    else
      self:_EnableGamepadFeature(false)
    end
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 276-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:EnableDropDownShortcutWithAction]
CommonItemViewDropDownBox.EnableDropDownShortcutWithAction = function(self, bEnable, OpenDropDownAction)
  if not IsHD() then
    return
  end
  local bChange = bEnable ~= nil and self._bEnableDropDownShortcut ~= bEnable or OpenDropDownAction and self._curOpenDropDownAction ~= OpenDropDownAction
  if bChange then
    self._bEnableDropDownShortcut = bEnable
    self._curOpenDropDownAction = OpenDropDownAction
    if bEnable then
      self:_EnableGamepadFeature(true)
    else
      self:_EnableGamepadFeature(false)
    end
  end
end

-- Original source @CommonItemViewDropDownBox.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:IsChangedOpenDropDownAction]
CommonItemViewDropDownBox.IsChangedOpenDropDownAction = function(self, OpenDropDownAction)
  return self._lastOpenDropDownAction == nil or OpenDropDownAction and OpenDropDownAction ~= self._lastOpenDropDownAction
end

-- Original source @CommonItemViewDropDownBox.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:SetLastOpenDropDownAction]
CommonItemViewDropDownBox.SetLastOpenDropDownAction = function(self, OpenDropDownAction)
  self._lastOpenDropDownAction = OpenDropDownAction
end

-- Original source @CommonItemViewDropDownBox.lua, lines 300-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.DropDown.CommonItemViewDropDownBox][string:_EnableDropDownNavigation]
CommonItemViewDropDownBox.EnableDropDownNavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._NavGroup then
      self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollGridBox, self, "Hittest")
      self._NavGroup:AddNavWidgetToArray(self._wtScrollGridBox)
      self._NavGroup:SetScrollRecipient(self._wtScrollGridBox)
      self._NavGroup:MarkIsStackControlGroup()
      self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  else
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup = nil
  end
end

return CommonItemViewDropDownBox
