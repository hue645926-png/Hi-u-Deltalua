-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView
-- Debug sources: @SandBoxMapImageTabView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapImageTabView = {}

-- Original source @SandBoxMapImageTabView.lua, lines 9-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:Ctor]
SandBoxMapImageTabView.Ctor = function(self)
  self._wtTabBtn = self:Wnd("DFButton_0", UIWidgetBase)
  if IsHD() then
    self._wtTabBtn:Event("OnHovered", self.OnHovered, self)
    self._wtTabBtn:Event("OnUnhovered", self.OnUnhovered, self)
    self._wtTabBtn:Event("OnPressed", self.OnPressed, self)
  end
  self._wtTabImage = self:Wnd("DFImage_Icon", UIImage)
  self._wtTabBg = self:Wnd("DFImage_Bg", UIImage)
  self._wtTabTitle = self:Wnd("DFLEDRichTextBlock_128", UITextBlock)
  self._wtTabSubTitle = self:Wnd("DFLEDRichTextBlock", UITextBlock)
  self._wtBtnPanel = self:Wnd("DFCanvasPanel_101", UIWidgetBase)
end

-- Original source @SandBoxMapImageTabView.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnOpen]
SandBoxMapImageTabView.OnOpen = function(self)
  loginfo("[SandBoxMapImageTabView] OnOpen")
end

-- Original source @SandBoxMapImageTabView.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnClose]
SandBoxMapImageTabView.OnClose = function(self)
  loginfo("[SandBoxMapImageTabView] OnClose")
  self:DestroyReddot()
end

-- Original source @SandBoxMapImageTabView.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnShow]
SandBoxMapImageTabView.OnShow = function(self)
  loginfo("[SandBoxMapImageTabView] OnShow")
end

-- Original source @SandBoxMapImageTabView.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnHide]
SandBoxMapImageTabView.OnHide = function(self)
  loginfo("[SandBoxMapImageTabView] OnHide")
end

-- Original source @SandBoxMapImageTabView.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnAnimFinished]
SandBoxMapImageTabView.OnAnimFinished = function(self, anim)
end

-- Original source @SandBoxMapImageTabView.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:BindEvent]
SandBoxMapImageTabView.BindEvent = function(self, event, fEvent, caller, ...)
  if self._wtTabBtn then
    self._wtTabBtn:Event(event, fEvent, caller, ...)
  end
end

-- Original source @SandBoxMapImageTabView.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:RemoveEvent]
SandBoxMapImageTabView.RemoveEvent = function(self, event)
  if self._wtTabBtn then
    self._wtTabBtn:RemoveEvent(event)
  end
end

-- Original source @SandBoxMapImageTabView.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:SetData]
SandBoxMapImageTabView.SetData = function(self, title, subTitle, imagePath, reddotTrieRegItem)
  self._wtTabTitle:SetText(title)
  self._wtTabSubTitle:SetText(subTitle)
  self._wtTabImage:AsyncSetImagePath(imagePath, false)
  self:AddReddot(reddotTrieRegItem)
end

-- Original source @SandBoxMapImageTabView.lua, lines 62-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:AddReddot]
SandBoxMapImageTabView.AddReddot = function(self, reddotTrieRegItem)
  if reddotTrieRegItem then
    self._reddotInfo = {}
    if reddotTrieRegItem.bDynamicReddot then
      self._reddotInfo.reddot = Module.ReddotTrie:RegisterDynamicReddot(reddotTrieRegItem.observerType, reddotTrieRegItem.dynamicType, reddotTrieRegItem.fCheckFunc, reddotTrieRegItem.param, self._wtBtnPanel, reddotTrieRegItem.styleParam)
      self._reddotInfo.isDynamic = true
      self._reddotInfo.observerType = reddotTrieRegItem.observerType
      self._reddotInfo.dynamicType = reddotTrieRegItem.dynamicType
    else
      self._reddotInfo.reddot = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(self._wtBtnPanel, reddotTrieRegItem.reddotDataConfigWithStyleList)
    end
  end
end

-- Original source @SandBoxMapImageTabView.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:DestroyReddot]
SandBoxMapImageTabView.DestroyReddot = function(self)
  if self._reddotInfo and self._reddotInfo.reddot then
    if self._reddotInfo.isDynamic then
      Module.ReddotTrie:UnRegisterDynamicReddot(self._reddotInfo.observerType, self._reddotInfo.dynamicType, self._reddotInfo.reddot)
    else
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotInfo.reddot)
    end
  end
end

-- Original source @SandBoxMapImageTabView.lua, lines 98-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:Select]
SandBoxMapImageTabView.Select = function(self, bSelect)
  bSelect = setdefault(bSelect, true)
  if bSelect then
    if not self._bSelect then
      self._wtTabTitle:SetInCheckedStyle(ETextChecked.Checked)
      self._wtTabSubTitle:SetInCheckedStyle(ETextChecked.Checked)
      self:SetType(1)
      self:PlayAnimation(self.WBP_StrategicSelection_Tabs_01_selected, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  else
    self:SetType(0)
    self._wtTabTitle:SetInCheckedStyle(ETextChecked.Unchecked)
    self._wtTabSubTitle:SetInCheckedStyle(ETextChecked.Unchecked)
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Tabs_01_selected) then
      self:StopAnimation(self.WBP_StrategicSelection_Tabs_01_selected)
    end
  end
  self._bSelect = bSelect
end

-- Original source @SandBoxMapImageTabView.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnHovered]
SandBoxMapImageTabView.OnHovered = function(self)
  if self._bSelect then
    return
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_01_hover, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapImageTabView.lua, lines 125-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnUnhovered]
SandBoxMapImageTabView.OnUnhovered = function(self)
  if self._bSelect then
    return
  end
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Tabs_01_hover) then
    self:StopAnimation(self.WBP_StrategicSelection_Tabs_01_hover)
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_01_hover, 0, 1, EUMGSequencePlayMode.Reverse, 1, false)
end

-- Original source @SandBoxMapImageTabView.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:OnPressed]
SandBoxMapImageTabView.OnPressed = function(self)
  if self._bSelect then
    return
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_01_press, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapImageTabView.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapImageTabView][string:SetModeType]
SandBoxMapImageTabView.SetModeType = function(self, modeType)
  self._modeType = modeType
  if Module.SandBoxMap.Config.ModeBgImage[modeType] then
    self._wtTabBg:AsyncSetImagePath(Module.SandBoxMap.Config.ModeBgImage[modeType], false)
  end
end

return SandBoxMapImageTabView
