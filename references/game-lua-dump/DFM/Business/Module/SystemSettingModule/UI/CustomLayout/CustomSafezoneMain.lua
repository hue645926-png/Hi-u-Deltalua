-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain
-- Debug sources: @CustomSafezoneMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomSafezoneMain = {}

-- Original source @CustomSafezoneMain.lua, lines 15-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:Ctor]
CustomSafezoneMain.Ctor = function(self)
  self._wtBtnResetLayout = self:Wnd("wtShareImage", UIWidgetBase)
  self._wtBtnResetLayout = self:Wnd("ResetLayout", DFCommonButtonOnly)
  self._wtBtnResetLayout:Event("OnClicked", self._OnResetLayoutBtnClick, self)
  self._wtBtnStore = self:Wnd("Store", DFCommonButtonOnly)
  self._wtBtnStore:Event("OnClicked", self._OnStoreBtnClick, self)
  self._wtBtnQuit = self:Wnd("Quit", UIButton)
  self._wtBtnQuit:Event("OnClicked", self._OnQuitBtnClick, self)
  self._wtScreenBorders = self:Wnd("ScreenBorders", UIWidgetBase)
  self._wtTitleTxt = self:Wnd("PercentText", UITextBlock)
  self._wtDFCommonAddDecSliderV1 = self:Wnd("wtDFCommonAddDecSliderV1", DFCommonAddDecSlider)
  self._wtDFCommonAddDecSliderV1:Event("OnAddDecSliderCurNumChanged", self._OnAddDecSliderCurNumChanged, self)
  self._wtTopPanel = self:Wnd("CanvasPanel_3", UIWidgetBase)
  self._wtCheckBoxTop = self:Wnd("CheckBox_219", UICheckBox)
  self._wtCheckBoxTop:SetCallback(self._TopPanelChange, self)
  self._wtScreenBordersBox = self:Wnd("ScreenBordersBox", UIWidgetBase)
  self._wtNamedSlotLayout = self:Wnd("NamedSlot_76", UIWidgetBase)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  self.mCurMarginValue = nil
  self.mIsChange = false
end

-- Original source @CustomSafezoneMain.lua, lines 47-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:OnOpen]
CustomSafezoneMain.OnOpen = function(self)
  Module.CommonBar:SetTopBarVisible(false)
  self._wtBtnResetLayout:Collapsed()
  self._wtScreenBorders:Visible()
  self._wtBtnResetLayout:Visible()
  self._wtBtnStore:Visible()
  self._wtDFCommonAddDecSliderV1:Visible()
  self._wtScreenBordersBox:Visible()
  self.mCurMarginValue = DisplaySettingLogic.GetScreenMargin()
  self.mCurMarginValue = self.mCurMarginValue or 0
  self._wtDFCommonAddDecSliderV1:InitNum(self.mCurMarginValue, 1, 0, 100)
  self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  self:FetchLayoutPanel()
  self.mIsChange = false
  self._wtCustomLayout:SetAllDragBtnNotDragInCustom()
  self:HideEyeMoveBtn()
end

-- Original source @CustomSafezoneMain.lua, lines 70-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:OnClose]
CustomSafezoneMain.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlotLayout)
  self._wtCustomLayout = nil
  self._wtCustomBaseLayout = nil
  if self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
end

-- Original source @CustomSafezoneMain.lua, lines 84-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:HideEyeMoveBtn]
CustomSafezoneMain.HideEyeMoveBtn = function(self)
  if self._wtCustomBaseLayout then
    self._wtCanvasPanel_PlayerCtrl = self._wtCustomBaseLayout:Wnd("CanvasPanel_PlayerCtrl", UIWidgetBase)
    if self._wtCanvasPanel_PlayerCtrl then
      self._wtEyeMoveBtn = self._wtCanvasPanel_PlayerCtrl:Wnd("EyeMoveBtn", UIWidgetBase)
      if self._wtEyeMoveBtn then
        self._wtEyeMoveBtn:Collapsed()
      end
    end
  end
end

-- Original source @CustomSafezoneMain.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:OnFoldStatusChanged]
CustomSafezoneMain.OnFoldStatusChanged = function(self)
  self:OnExitPanel()
end

-- Original source @CustomSafezoneMain.lua, lines 100-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:FetchLayoutPanel]
CustomSafezoneMain.FetchLayoutPanel = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlotLayout)
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CustomLayoutSOL, self._wtNamedSlotLayout)
  local newCell = getfromweak(weakUIIns)
  if newCell then
    self._wtCustomLayout = newCell
    self._wtCustomLayout:SetAttachPanel(self._wtAttachPanel)
    self._wtCustomBaseLayout = self._wtCustomLayout:Wnd("WBP_CustomBaseTemplate", UIWidgetBase)
  end
end

-- Original source @CustomSafezoneMain.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnResetLayoutBtnClick]
CustomSafezoneMain.OnResetLayoutBtnClick = function(self)
  self._wtDFCommonAddDecSliderV1:ChangeCurNum(0, 1)
end

-- Original source @CustomSafezoneMain.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnStoreBtnClick]
CustomSafezoneMain.OnStoreBtnClick = function(self)
  if self.mCurMarginValue and self.mCurMarginValue >= 0 then
    DisplaySettingLogic.SetScreenMargin(self.mCurMarginValue)
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SaveCustomLayoutComplete, 2)
    self.mIsChange = false
  end
end

-- Original source @CustomSafezoneMain.lua, lines 123-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnQuitBtnClick]
CustomSafezoneMain.OnQuitBtnClick = function(self)
  if self.mIsChange then
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.SaveCustomLayoutTips, CreateCallBack(self._OnCloseAndNotSave, self), nil, Module.CommonWidget.Config.Loc.CancelTextDefault, Module.CommonWidget.Config.Loc.ConfirmTextDefault)
    return
  end
  local marginValue = DisplaySettingLogic.GetScreenMargin()
  if marginValue ~= self.mCurMarginValue and marginValue and 0 <= marginValue then
    DisplaySettingLogic.TriggerSafeZoneAdjust(marginValue)
  end
  self:_OnClosePanel()
end

-- Original source @CustomSafezoneMain.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnAddDecSliderCurNumChanged]
CustomSafezoneMain.OnAddDecSliderCurNumChanged = function(self, curNum, changeNum)
  self:SetTitle(curNum)
  self.mCurMarginValue = curNum
  DisplaySettingLogic.TriggerSafeZoneAdjust(self.mCurMarginValue)
  self.mIsChange = true
end

-- Original source @CustomSafezoneMain.lua, lines 147-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_TopPanelChange]
CustomSafezoneMain.TopPanelChange = function(self, bIsChecked)
  if bIsChecked then
    self._wtTopPanel:Visible()
  else
    self._wtTopPanel:Collapsed()
  end
end

-- Original source @CustomSafezoneMain.lua, lines 155-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnCloseAndNotSave]
CustomSafezoneMain.OnCloseAndNotSave = function(self)
  local marginValue = DisplaySettingLogic.GetScreenMargin()
  if marginValue ~= self.mCurMarginValue and marginValue and 0 <= marginValue then
    DisplaySettingLogic.TriggerSafeZoneAdjust(marginValue)
  end
  self:_OnClosePanel()
end

-- Original source @CustomSafezoneMain.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:_OnClosePanel]
CustomSafezoneMain.OnClosePanel = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CustomSafezoneMain.lua, lines 169-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomSafezoneMain][string:SetTitle]
CustomSafezoneMain.SetTitle = function(self, cur)
  if cur < 0 or 100 < cur then
    return
  end
  self._wtTitleTxt:SetText(tostring(cur) .. "%")
end

return CustomSafezoneMain
