-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop
-- Debug sources: @CommonHistoryMessagePop.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonHistoryMessagePop = {}

-- Original source @CommonHistoryMessagePop.lua, lines 15-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:Ctor]
CommonHistoryMessagePop.Ctor = function(self)
  self._wtEmptySlot = self:Wnd("EmptySlot", UIWidgetBase)
  self._wtTipsPanel = self:Wnd("DFHorizontalBox_45", UIWidgetBase)
  self._wtTipsPanel:SelfHitTestInvisible()
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWin:BindCloseCallBack(fCallbackIns)
  self._wtCommonPopWin:SetBackgroudClickable(true)
  self._wtTitleImage = self._wtCommonPopWin:Wnd("Image_002", UIImage)
  self._wtMaxHistoryTipsPanel = self:Wnd("DFHorizontalBox_45", UIWidgetBase)
  self._wtMaxHistoryTips = self:Wnd("DFTextBlock_45", UITextBlock)
  self._wtHistoryScroll = UIUtil.WndWaterfallScrollBox(self, "wtDFWaterfallScrollView_399", self._OnGetHistoryCount, self._OnProcessHistoryWidget, UIName2ID.StoreSweepHistory)
  self._wtTitleTabGroup = UIUtil.WndTabGroupBox(self, "wtDFTabV3GroupBoxClass3Dynamic", self._OnGroupBoxCount, self._OnGroupBoxWidget, self._OnGroupBoxIndexChanged)
  if IsHD() and self._wtTitleTabGroup then
    self._wtTabKeyIconLeft = self._wtTitleTabGroup:Wnd("WBP_GamepadKeyIconBox_Left", HDKeyIconBox)
    self._wtTabKeyIconRight = self._wtTitleTabGroup:Wnd("WBP_GamepadKeyIconBox_Right", HDKeyIconBox)
  end
  self.curIndex = 1
end

-- Original source @CommonHistoryMessagePop.lua, lines 74-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:OnInitExtraData]
CommonHistoryMessagePop.OnInitExtraData = function(self, title, historyInfos, bShowMaxHistoryTips, maxShowHistoryCount)
  self.title = title
  self.bShowMaxHistoryTips = bShowMaxHistoryTips or false
  self.maxShowHistoryCount = maxShowHistoryCount or 100
  if historyInfos.title and historyInfos.infoList then
    self.historyInfos = {historyInfos}
  else
    self.historyInfos = historyInfos or {}
  end
  if self.bShowMaxHistoryTips then
    self._wtMaxHistoryTipsPanel:Visible()
    self._wtMaxHistoryTips:SetText(string.format(Module.CommonTips.Config.Loc.MaxShowHistoryTips, self.maxShowHistoryCount))
  else
    self._wtMaxHistoryTipsPanel:Collapsed()
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 100-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:OnShowBegin]
CommonHistoryMessagePop.OnShowBegin = function(self)
  self._wtCommonPopWin:SetTitle(self.title)
  if #self.historyInfos > 1 then
    self._wtTitleTabGroup:Visible()
    self._wtTitleTabGroup:RefreshAllItems()
    self:SetType(0)
  else
    self._wtTitleTabGroup:Collapsed()
    self:SetType(1)
  end
  self:RefreshUI()
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:OnHideBegin]
CommonHistoryMessagePop.OnHideBegin = function(self)
  Module.ItemDetail:CloseAllPopUI()
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 131-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:OnNavBack]
CommonHistoryMessagePop.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

-- Original source @CommonHistoryMessagePop.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnCloseBtnClicked]
CommonHistoryMessagePop.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonHistoryMessagePop.lua, lines 140-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:RefreshUI]
CommonHistoryMessagePop.RefreshUI = function(self)
  local bIsEmpty = #self.historyInfos[self.curIndex].infoList == 0
  self:_SetEmptyStyle(bIsEmpty)
  if bIsEmpty then
    self._wtHistoryScroll:Collapsed()
  else
    self._wtHistoryScroll:Visible()
    self._wtHistoryScroll:RefreshAllItems()
    Timer.DelayCall(0.1, function()
      self._wtHistoryScroll:ScrollToStart()
    end)
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnGetHistoryCount]
CommonHistoryMessagePop.OnGetHistoryCount = function(self)
  return #self.historyInfos[self.curIndex].infoList or 0
end

-- Original source @CommonHistoryMessagePop.lua, lines 160-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnProcessHistoryWidget]
CommonHistoryMessagePop.OnProcessHistoryWidget = function(self, index, widget)
  local historyInfo = self.historyInfos[self.curIndex].infoList[index]
  widget:CommonSetUp(index, historyInfo, self.historyInfos[self.curIndex].formatFunc)
end

-- Original source @CommonHistoryMessagePop.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnGroupBoxCount]
CommonHistoryMessagePop.OnGroupBoxCount = function(self)
  return #self.historyInfos or 0
end

-- Original source @CommonHistoryMessagePop.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnGroupBoxWidget]
CommonHistoryMessagePop.OnGroupBoxWidget = function(self, position, itemWidget)
  itemWidget:SetMainTitle(self.historyInfos[position + 1].title)
end

-- Original source @CommonHistoryMessagePop.lua, lines 175-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_OnGroupBoxIndexChanged]
CommonHistoryMessagePop.OnGroupBoxIndexChanged = function(self, position)
  self.curIndex = position + 1
  self:RefreshUI()
end

-- Original source @CommonHistoryMessagePop.lua, lines 181-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_SetEmptyStyle]
CommonHistoryMessagePop.SetEmptyStyle = function(self, bIsEmpty)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
  if bIsEmpty then
    self._wtEmptySlot:Visible()
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:BP_SetTypeWithParam(1)
      uiIns:Visible()
      uiIns:BP_SetText(Module.Store.Config.Loc.NothingContent)
    end
  else
    self._wtEmptySlot:Collapsed()
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 203-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_EnableGamepadFeature]
CommonHistoryMessagePop.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtTitleTabGroup then
    self._SelectNextTabHandle = self:AddInputActionBinding("Common_SwitchToNextTab_Trigger", EInputEvent.IE_Pressed, self._wtTitleTabGroup.OnNext, self._wtTitleTabGroup, EDisplayInputActionPriority.UI_Pop)
    self._SelectPrevTabHandle = self:AddInputActionBinding("Common_SwitchToPrevTab_Trigger", EInputEvent.IE_Pressed, self._wtTitleTabGroup.OnPrev, self._wtTitleTabGroup, EDisplayInputActionPriority.UI_Pop)
  end
  if self._wtTabKeyIconLeft then
    self._wtTabKeyIconLeft:SelfHitTestInvisible()
    self._wtTabKeyIconLeft:SetOnlyDisplayOnGamepad(true)
    self._wtTabKeyIconLeft:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0, false)
  end
  if self._wtTabKeyIconRight then
    self._wtTabKeyIconRight:SelfHitTestInvisible()
    self._wtTabKeyIconRight:SetOnlyDisplayOnGamepad(true)
    self._wtTabKeyIconRight:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0, false)
  end
  if not self._historyListGroup then
    self._historyListGroup = WidgetUtil.RegisterNavigationGroup(self._wtHistoryScroll, self, "Hittest")
  end
  if self._historyListGroup then
    self._historyListGroup:AddNavWidgetToArray(self._wtHistoryScroll)
    self._historyListGroup:SetScrollInfo(self._wtHistoryScroll, EGPUINavScrollingCondition.None)
  end
end

-- Original source @CommonHistoryMessagePop.lua, lines 238-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonHistoryMessagePop][string:_DisableGamepadFeature]
CommonHistoryMessagePop.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._SelectNextTabHandle then
    self:RemoveInputActionBinding(self._SelectNextTabHandle)
  end
  if self._SelectPrevTabHandle then
    self:RemoveInputActionBinding(self._SelectPrevTabHandle)
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._prizesListGroup = nil
  self._historyListGroup = nil
end

return CommonHistoryMessagePop
