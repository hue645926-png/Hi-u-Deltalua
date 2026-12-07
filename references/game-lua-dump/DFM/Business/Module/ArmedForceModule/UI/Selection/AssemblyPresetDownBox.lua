-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox
-- Debug sources: @AssemblyPresetDownBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyPresetDownBox = {}

-- Original source @AssemblyPresetDownBox.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:Ctor]
AssemblyPresetDownBox.Ctor = function(self)
  self._wtDFCommonCheckButton = self:Wnd("DFCommonCheckButton", UIWidgetBase)
  self._wtDFCommonCheckButton:Event("OnCheckedBoxStateChangedNative", self._OnCheckedBoxStateChangedNative, self)
  self._wtNamedSlot = self._wtDFCommonCheckButton:Wnd("NamedSlot", UIWidgetBase)
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox", self.OnGetPresetCount, self.OnPresetProcessTabItemWidget)
end

-- Original source @AssemblyPresetDownBox.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:OnShowBegin]
AssemblyPresetDownBox.OnShowBegin = function(self)
  self:SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

-- Original source @AssemblyPresetDownBox.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:OnHide]
AssemblyPresetDownBox.OnHide = function(self)
end

-- Original source @AssemblyPresetDownBox.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:SwitchCheckButtonState]
AssemblyPresetDownBox.SwitchCheckButtonState = function(self, eCheckButtonState)
  self:BP_SwitchCheckButtonState(eCheckButtonState)
  self:_OnCheckedBoxStateChangedNative(eCheckButtonState == ECheckButtonState.Checked)
end

-- Original source @AssemblyPresetDownBox.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:InitDownBox]
AssemblyPresetDownBox.InitDownBox = function(self, caller, fOnGetPresetCount, fOnPresetProcessTabItemWidget)
  self._fOnGetPresetCount = CreateCallBack(fOnGetPresetCount, caller)
  self._fOnPresetProcessTabItemWidget = CreateCallBack(fOnPresetProcessTabItemWidget, caller)
end

-- Original source @AssemblyPresetDownBox.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:RefreshTab]
AssemblyPresetDownBox.RefreshTab = function(self)
  self._wtScrollGridBox:RefreshAllItems()
end

-- Original source @AssemblyPresetDownBox.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:RefreshVisibleItemsNotReBuild]
AssemblyPresetDownBox.RefreshVisibleItemsNotReBuild = function(self)
  self._wtScrollGridBox:RefreshVisibleItemsNotReBuild()
end

-- Original source @AssemblyPresetDownBox.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:RelinkTemplateWidget]
AssemblyPresetDownBox.RelinkTemplateWidget = function(self, uiNavID)
  if isinvalid(self._wtScrollGridBox) then
    return
  end
  local path = UIName2ID.GetBPFullPathByID(uiNavID)
  if path == nil then
    return
  end
  self._wtScrollGridBox:RelinkTemplateWidget(path)
end

-- Original source @AssemblyPresetDownBox.lua, lines 78-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:OnGetPresetCount]
AssemblyPresetDownBox.OnGetPresetCount = function(self)
  if self._fOnGetPresetCount then
    return self._fOnGetPresetCount()
  else
    return 0
  end
end

-- Original source @AssemblyPresetDownBox.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:OnPresetProcessTabItemWidget]
AssemblyPresetDownBox.OnPresetProcessTabItemWidget = function(self, position, droItem)
  if self._fOnPresetProcessTabItemWidget then
    self._fOnPresetProcessTabItemWidget(position, droItem)
  end
end

-- Original source @AssemblyPresetDownBox.lua, lines 91-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:_OnCheckedBoxStateChangedNative]
AssemblyPresetDownBox.OnCheckedBoxStateChangedNative = function(self, bChecked)
  self:StopAllAnimations()
  if self._timerHandle then
    Timer.CancelDelay(self._timerHandle)
    self._timerHandle = nil
  end
  if bChecked then
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedForceMode == EArmedForceMode.MP then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPSelectionPreset)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLSelectionPreset)
    end
    self._wtNamedSlot:SelfHitTestInvisible()
    self:PlayAnimation(self.WBP_SelectionAssemblyDroDownBox_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._wtNamedSlot:HitTestInvisible()
    self:PlayAnimation(self.WBP_SelectionAssemblyDroDownBox_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self._timerHandle = Timer.DelayCall(self.WBP_SelectionAssemblyDroDownBox_out:GetEndTime(), function()
      self._wtNamedSlot:Collapsed()
    end)
  end
end

-- Original source @AssemblyPresetDownBox.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetDownBox][string:IsChecked]
AssemblyPresetDownBox.IsChecked = function(self)
  return self._wtDFCommonCheckButton:IsChecked()
end

return AssemblyPresetDownBox
