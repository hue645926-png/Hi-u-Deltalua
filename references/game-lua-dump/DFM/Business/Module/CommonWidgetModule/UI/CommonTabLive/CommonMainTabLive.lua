-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive
-- Debug sources: @CommonMainTabLive.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMainTabLive = {}

-- Original source @CommonMainTabLive.lua, lines 15-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:Ctor]
CommonMainTabLive.Ctor = function(self)
  self.bEnabled = true
  self._wtSubBtn = self:Wnd("wtSubTabBtn", UIButton)
  self._wtSizeBox = self:Wnd("wtSizeBoxTab", UIWidgetBase)
  self._wtItemSymbol = self:Wnd("wtImage_ItemSymbol", UIImage)
  self._wtTbTabTitle = self:Wnd("wtText_Title", UITextBlock)
  self._wtSlotContent = self:Wnd("wtChildSlot", UINamedSlot)
  self._wtCanvasClickPlay = self:Wnd("wtCanvasPanel_ClickPlay", UIWidgetBase)
  self._wtTextCanvas = self:Wnd("CanvasPanel_116", UIWidgetBase)
  self._wtHbImg = self:Wnd("wtHorizontalBox_image", UIWidgetBase)
  self._wtHbTitle = self:Wnd("wtHorizontalBox_text", UIWidgetBase)
  self._wtImgArrowForImg = self:Wnd("wtImage_dropdown", UIImage)
  self._wtImgArrowForText = self:Wnd("wtText_dropdown", UIImage)
  self._wtTitleForImage = self:Wnd("DFTextBlock_72", UITextBlock)
  self.newVerticalBox = UVerticalBox()
  self._wtSlotContent:AddChild(self.newVerticalBox)
  self._subTabInsList = {}
  self._wtSubBtn:OverLoadSound(DFMAudioRes.UITab)
end

-- Original source @CommonMainTabLive.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:OnInitExtraData]
CommonMainTabLive.OnInitExtraData = function(self, tabId)
  self.tabId = tabId
end

-- Original source @CommonMainTabLive.lua, lines 45-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:OnOpen]
CommonMainTabLive.OnOpen = function(self)
end

-- Original source @CommonMainTabLive.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:Destroy]
CommonMainTabLive.Destroy = function(self)
  self.newVerticalBox = nil
end

-- Original source @CommonMainTabLive.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:Itf_SetClicked]
CommonMainTabLive.Itf_SetClicked = function(self, bSelected)
  if bSelected then
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, true)
    self:PlayAnimationForward(self.Click, 1.0, false)
    Timer.DelayCall(0.4, function()
      self:PlayAnimation(self.selected_Loop, 0.0, 0, EUMGSequencePlayMode.PingPong, 1.0, false)
    end, self)
    self:ShowNamedSlot(true)
  else
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, false)
    self:PlayAnimationReverse(self.Click, 1.0, false)
    self:ShowNamedSlot(false)
  end
  self:bp_Selected(bSelected)
end

-- Original source @CommonMainTabLive.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:Event]
CommonMainTabLive.Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self._wtSubBtn:RemoveEvent("OnClicked")
    local callBackIns = SafeCallBack(fCallback, ...)
    self._wtSubBtn:Event("OnClicked", callBackIns, self, ...)
  end
end

-- Original source @CommonMainTabLive.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetBtnStyle]
CommonMainTabLive.SetBtnStyle = function(self, idx)
  if type(idx) == "number" then
    if idx == 0 then
      self:SetIsLocked(false)
    elseif idx == 1 then
      self:SetIsLocked(true)
    end
  end
end

-- Original source @CommonMainTabLive.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:AddSubTabLiveToList]
CommonMainTabLive.AddSubTabLiveToList = function(self, subTab)
  table.insert(self._subTabInsList, subTab)
end

-- Original source @CommonMainTabLive.lua, lines 101-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:AddSubTabLive]
CommonMainTabLive.AddSubTabLive = function(self, subTab)
  if self.newVerticalBox then
    self.newVerticalBox:AddChild(subTab)
    table.insert(self._subTabInsList, subTab)
  end
end

-- Original source @CommonMainTabLive.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetArrowDisplay]
CommonMainTabLive.SetArrowDisplay = function(self, bVisible)
  if bVisible then
    self._wtImgArrowForImg:SetVisibility(ESlateVisibility.Visible)
    self._wtImgArrowForText:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtImgArrowForImg:SetVisibility(ESlateVisibility.Collapsed)
    self._wtImgArrowForText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @CommonMainTabLive.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:GetSubTabLiveList]
CommonMainTabLive.GetSubTabLiveList = function(self)
  return self._subTabInsList
end

-- Original source @CommonMainTabLive.lua, lines 123-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetItemSymbolByPath]
CommonMainTabLive.SetItemSymbolByPath = function(self, path)
  self._wtItemSymbol:AsyncSetImagePath(path)
  self._wtHbImg:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtHbTitle:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonMainTabLive.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetTabTitle]
CommonMainTabLive.SetTabTitle = function(self, titleStr)
  self._wtTbTabTitle:SetText(titleStr)
  self._wtHbImg:SetVisibility(ESlateVisibility.Collapsed)
  self._wtHbTitle:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @CommonMainTabLive.lua, lines 135-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetTabSize]
CommonMainTabLive.SetTabSize = function(self, width, height)
  if self._wtSizeBox then
    if width then
      self._wtSizeBox:SetWidthOverride(width)
    end
    if height then
      self._wtSizeBox:SetHeightOverride(height)
    end
  end
end

-- Original source @CommonMainTabLive.lua, lines 146-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:ShowNamedSlot]
CommonMainTabLive.ShowNamedSlot = function(self, bShow)
  if bShow then
    self._wtSlotContent:SelfHitTestInvisible()
    self._wtImgArrowForImg:SetRenderTransformAngle(180)
    self._wtImgArrowForText:SetRenderTransformAngle(180)
  else
    self._wtSlotContent:Collapsed()
    self._wtImgArrowForImg:SetRenderTransformAngle(0)
    self._wtImgArrowForText:SetRenderTransformAngle(0)
  end
end

-- Original source @CommonMainTabLive.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:IsNamedSlotShowed]
CommonMainTabLive.IsNamedSlotShowed = function(self)
  return self._wtSlotContent:IsVisible()
end

-- Original source @CommonMainTabLive.lua, lines 162-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetTabEnabled]
CommonMainTabLive.SetTabEnabled = function(self, bEnabled)
  if bEnabled then
    self._wtItemSymbol:SetRenderOpacity(DEFAULT_OPACITY)
  else
    self._wtItemSymbol:SetRenderOpacity(DISABLED_OPACITY)
  end
  self.bEnabled = bEnabled
end

-- Original source @CommonMainTabLive.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetLeftPadding]
CommonMainTabLive.SetLeftPadding = function(self, left)
  UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(self._wtTextCanvas):SetPadding(FMargin(left, 0, 0, 0))
end

-- Original source @CommonMainTabLive.lua, lines 176-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLive][string:SetShowSelectedTitle]
CommonMainTabLive.SetShowSelectedTitle = function(self, bShowSelectedTitle, title)
  if bShowSelectedTitle then
    self._wtTitleForImage:SelfHitTestInvisible()
    self._wtTitleForImage:SetText(title)
  else
    self._wtTitleForImage:Collapsed()
  end
end

return CommonMainTabLive
