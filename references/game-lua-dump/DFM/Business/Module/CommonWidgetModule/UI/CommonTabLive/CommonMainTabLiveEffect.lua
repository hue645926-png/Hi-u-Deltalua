-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect
-- Debug sources: @CommonMainTabLiveEffect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMainTabLiveEffect = {}

-- Original source @CommonMainTabLiveEffect.lua, lines 17-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:Ctor]
CommonMainTabLiveEffect.Ctor = function(self)
  self.bEnabled = true
  self._wtSubBtn = self:Wnd("wtSubTabBtn", UIButton)
  self._wtSubBtn:Event("OnHovered", self._OnSubTabHovered, self)
  self._wtSubBtn:Event("OnUnhovered", self._OnSubTabUnhoverd, self)
  self._wtSubBtn:Event("OnReleased", self._OnSubTabReleased, self)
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
  self:SetIsLocked(false)
  self._wtTitleForImage = self:Wnd("DFTextBlock_72", UITextBlock)
  self.newVerticalBox = UDFVerticalBox()
  self._wtSlotContent:AddChild(self.newVerticalBox)
  self._subTabInsList = {}
  self._bSelected = self.bpIsSelected or false
  self._wtSubBtn:OverLoadSound(DFMAudioRes.UITab)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:OnInitExtraData]
CommonMainTabLiveEffect.OnInitExtraData = function(self, tabId)
  self.tabId = tabId
end

-- Original source @CommonMainTabLiveEffect.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:Destroy]
CommonMainTabLiveEffect.Destroy = function(self)
  self.newVerticalBox = nil
end

-- Original source @CommonMainTabLiveEffect.lua, lines 66-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:_OnSubTabReleased]
CommonMainTabLiveEffect.OnSubTabReleased = function(self)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:OnAnimStarted]
CommonMainTabLiveEffect.OnAnimStarted = function(self, anim)
  loginfo("CommonMainTabLiveEffect:OnAnimStarted(anim)", anim)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:OnAnimFinished]
CommonMainTabLiveEffect.OnAnimFinished = function(self, anim)
  if anim == self.WBP_CommonMainTabLiveS2_uncheckedUp and self._bSelected then
    self:PlayWidgetAnim(self.WBP_CommonMainTabLiveS2_loop, 0)
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 82-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:Itf_SetClicked]
CommonMainTabLiveEffect.Itf_SetClicked = function(self, bSelected)
  if bSelected then
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, true)
    self:StopAllAnimations()
    self:PlayWidgetAnim(self.WBP_CommonMainTabLiveS2_uncheckedUp)
    self:ShowNamedSlot(true)
  else
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, false)
    self:ShowNamedSlot(false)
  end
  self:bp_Selected(bSelected)
  self._bSelected = bSelected
end

-- Original source @CommonMainTabLiveEffect.lua, lines 102-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:Event]
CommonMainTabLiveEffect.Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self._wtSubBtn:RemoveEvent("OnClicked")
    local callBackIns = SafeCallBack(fCallback, ...)
    self._wtSubBtn:Event("OnClicked", callBackIns, self, ...)
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 112-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetBtnStyle]
CommonMainTabLiveEffect.SetBtnStyle = function(self, idx)
  if type(idx) == "number" then
    if idx == 0 then
      self:SetIsLocked(false)
    elseif idx == 1 then
      self:SetIsLocked(true)
    end
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:AddSubTabLiveToList]
CommonMainTabLiveEffect.AddSubTabLiveToList = function(self, subTab)
  table.insert(self._subTabInsList, subTab)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 126-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:AddSubTabLive]
CommonMainTabLiveEffect.AddSubTabLive = function(self, subTab)
  if self.newVerticalBox then
    self.newVerticalBox:AddChild(subTab)
    table.insert(self._subTabInsList, subTab)
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 134-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetArrowDisplay]
CommonMainTabLiveEffect.SetArrowDisplay = function(self, bVisible)
  if bVisible then
    self._wtImgArrowForImg:SetVisibility(ESlateVisibility.Visible)
    self._wtImgArrowForText:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtImgArrowForImg:SetVisibility(ESlateVisibility.Collapsed)
    self._wtImgArrowForText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:GetSubTabLiveList]
CommonMainTabLiveEffect.GetSubTabLiveList = function(self)
  return self._subTabInsList
end

-- Original source @CommonMainTabLiveEffect.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetItemSymbolByPath]
CommonMainTabLiveEffect.SetItemSymbolByPath = function(self, path)
  self._wtItemSymbol:AsyncSetImagePath(path)
  self._wtHbImg:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtHbTitle:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 154-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetTabTitle]
CommonMainTabLiveEffect.SetTabTitle = function(self, titleStr)
  self._wtTbTabTitle:SetText(titleStr)
  self._wtHbImg:SetVisibility(ESlateVisibility.Collapsed)
  self._wtHbTitle:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @CommonMainTabLiveEffect.lua, lines 160-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetTabSize]
CommonMainTabLiveEffect.SetTabSize = function(self, width, height)
  if self._wtSizeBox then
    if width then
      self._wtSizeBox:SetWidthOverride(width)
    end
    if height then
      self._wtSizeBox:SetHeightOverride(height)
    end
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 171-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:ShowNamedSlot]
CommonMainTabLiveEffect.ShowNamedSlot = function(self, bShow)
  if bShow then
    self._wtSlotContent:SelfHitTestInvisible()
    self._wtImgArrowForImg:SetRenderTransformAngle(180)
    self._wtImgArrowForText:SetRenderTransformAngle(180)
    self:PlayWidgetAnim(self.WBP_CommonMainTabLiveS2_open)
  else
    self._wtSlotContent:Collapsed()
    self._wtImgArrowForImg:SetRenderTransformAngle(0)
    self._wtImgArrowForText:SetRenderTransformAngle(0)
    self:PlayWidgetAnim(self.WBP_CommonMainTabLiveS2_open, 1, EUMGSequencePlayMode.Reverse)
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:IsNamedSlotShowed]
CommonMainTabLiveEffect.IsNamedSlotShowed = function(self)
  return self._wtSlotContent:IsVisible()
end

-- Original source @CommonMainTabLiveEffect.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetTabEnabled]
CommonMainTabLiveEffect.SetTabEnabled = function(self, bEnabled)
  if bEnabled then
    self._wtItemSymbol:SetRenderOpacity(DEFAULT_OPACITY)
  else
    self._wtItemSymbol:SetRenderOpacity(DISABLED_OPACITY)
  end
  self.bEnabled = bEnabled
end

-- Original source @CommonMainTabLiveEffect.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetLeftPadding]
CommonMainTabLiveEffect.SetLeftPadding = function(self, left)
  UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(self._wtTextCanvas):SetPadding(FMargin(left, 0, 0, 0))
end

-- Original source @CommonMainTabLiveEffect.lua, lines 203-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetShowSelectedTitle]
CommonMainTabLiveEffect.SetShowSelectedTitle = function(self, bShowSelectedTitle, title)
  if bShowSelectedTitle then
    self._wtTitleForImage:SelfHitTestInvisible()
    self._wtTitleForImage:SetText(title)
  else
    self._wtTitleForImage:Collapsed()
  end
end

-- Original source @CommonMainTabLiveEffect.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonMainTabLiveEffect][string:SetIsLocked]
CommonMainTabLiveEffect.SetIsLocked = function(self, bLocked)
  self.bLocked = bLocked
  if self.BP_SetIsLocked then
    self:BP_SetIsLocked(bLocked)
  end
end

return CommonMainTabLiveEffect
