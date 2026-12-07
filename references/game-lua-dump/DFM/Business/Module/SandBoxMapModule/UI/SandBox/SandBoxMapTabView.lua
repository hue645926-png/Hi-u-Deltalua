-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView
-- Debug sources: @SandBoxMapTabView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapTabView = {}

-- Original source @SandBoxMapTabView.lua, lines 9-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:Ctor]
SandBoxMapTabView.Ctor = function(self)
  self._wtTabBtn = self:Wnd("DFButton_0", UIWidgetBase)
  if IsHD() then
    self._wtTabBtn:Event("OnHovered", self.OnHovered, self)
    self._wtTabBtn:Event("OnUnhovered", self.OnUnhovered, self)
    self._wtTabBtn:Event("OnPressed", self.OnPressed, self)
  end
  self._wtTabImage = self:Wnd("DFImage_Icon", UIImage)
  self._wtTabBg = self:Wnd("DFImage_RedOwlHunting", UIImage)
  self._wtTabTitle = self:Wnd("DFLEDRichTextBlock_128", UITextBlock)
  self._wtTabSubTitle = self:Wnd("DFLEDRichTextBlock", UITextBlock)
  self._wtBtnPanel = self:Wnd("DFCanvasPanel_101", UIWidgetBase)
  self._wtTimeIcon = self:Wnd("DFImage_118", UIImage)
end

-- Original source @SandBoxMapTabView.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnOpen]
SandBoxMapTabView.OnOpen = function(self)
  loginfo("[SandBoxMapTabView] OnOpen")
end

-- Original source @SandBoxMapTabView.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnClose]
SandBoxMapTabView.OnClose = function(self)
  loginfo("[SandBoxMapTabView] OnClose")
  self:DestroyReddot()
end

-- Original source @SandBoxMapTabView.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnShow]
SandBoxMapTabView.OnShow = function(self)
  loginfo("[SandBoxMapTabView] OnShow")
end

-- Original source @SandBoxMapTabView.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnHide]
SandBoxMapTabView.OnHide = function(self)
  loginfo("[SandBoxMapTabView] OnHide")
end

-- Original source @SandBoxMapTabView.lua, lines 41-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnAnimFinished]
SandBoxMapTabView.OnAnimFinished = function(self, anim)
end

-- Original source @SandBoxMapTabView.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:BindEvent]
SandBoxMapTabView.BindEvent = function(self, event, fEvent, caller, ...)
  if self._wtTabBtn then
    self._wtTabBtn:Event(event, fEvent, caller, ...)
  end
end

-- Original source @SandBoxMapTabView.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:RemoveEvent]
SandBoxMapTabView.RemoveEvent = function(self, event)
  if self._wtTabBtn then
    self._wtTabBtn:RemoveEvent(event)
  end
end

-- Original source @SandBoxMapTabView.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:SetData]
SandBoxMapTabView.SetData = function(self, title, subTitle, imagePath, reddotTrieRegItem)
  self._wtTabTitle:SetText(title)
  self._wtTabSubTitle:SetText(subTitle)
  self._wtTabImage:AsyncSetImagePath(imagePath, false)
  self:AddReddot(reddotTrieRegItem)
end

-- Original source @SandBoxMapTabView.lua, lines 63-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:AddReddot]
SandBoxMapTabView.AddReddot = function(self, reddotTrieRegItem)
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

-- Original source @SandBoxMapTabView.lua, lines 89-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:DestroyReddot]
SandBoxMapTabView.DestroyReddot = function(self)
  if self._reddotInfo and self._reddotInfo.reddot then
    if self._reddotInfo.isDynamic then
      Module.ReddotTrie:UnRegisterDynamicReddot(self._reddotInfo.observerType, self._reddotInfo.dynamicType, self._reddotInfo.reddot)
    else
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotInfo.reddot)
    end
  end
end

-- Original source @SandBoxMapTabView.lua, lines 99-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:Select]
SandBoxMapTabView.Select = function(self, bSelect)
  bSelect = setdefault(bSelect, true)
  if bSelect then
    if not self._bSelect then
      self._wtTabTitle:SetInCheckedStyle(ETextChecked.Checked)
      self._wtTabSubTitle:SetInCheckedStyle(ETextChecked.Checked)
      if self._modeType == Module.SandBoxMap.Config.EModeType.Boss then
        self._wtTabBg:SelfHitTestInvisible()
        self:PlayAnimation(self.WBP_StrategicSelection_Tabs_RedOwlHunting, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      end
      self:SetType(1)
      self:PlayAnimation(self.WBP_StrategicSelection_Tabs_selected, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  else
    self:SetType(0)
    self._wtTabBg:Collapsed()
    self._wtTabTitle:SetInCheckedStyle(ETextChecked.Unchecked)
    self._wtTabSubTitle:SetInCheckedStyle(ETextChecked.Unchecked)
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Tabs_selected) then
      self:StopAnimation(self.WBP_StrategicSelection_Tabs_selected)
    end
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Tabs_RedOwlHunting) then
      self:StopAnimation(self.WBP_StrategicSelection_Tabs_RedOwlHunting)
    end
    self:PlayAnimation(self.WBP_StrategicSelection_Tabs_Empty, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._bSelect = bSelect
end

-- Original source @SandBoxMapTabView.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnHovered]
SandBoxMapTabView.OnHovered = function(self)
  if self._bSelect then
    return
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_hover, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapTabView.lua, lines 135-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnUnhovered]
SandBoxMapTabView.OnUnhovered = function(self)
  if self._bSelect then
    return
  end
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Tabs_hover) then
    self:StopAnimation(self.WBP_StrategicSelection_Tabs_hover)
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_Empty, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapTabView.lua, lines 145-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:OnPressed]
SandBoxMapTabView.OnPressed = function(self)
  if self._bSelect then
    return
  end
  self:PlayAnimation(self.WBP_StrategicSelection_Tabs_press, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapTabView.lua, lines 152-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabView][string:SetModeType]
SandBoxMapTabView.SetModeType = function(self, modeType)
  self._modeType = modeType
  if modeType == Module.SandBoxMap.Config.EModeType.SOLChallenge then
    local bLocked = Module.SandBoxMap:CheckSOLChallengeIsLocked()
    if bLocked then
      self._wtTimeIcon:SelfHitTestInvisible()
      self._wtTimeIcon:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Lock, false)
    else
      self._wtTimeIcon:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Clock, false)
      if Server.LobbySOLChallengeServer:IsMatchScheduleOpen() then
        self._wtTimeIcon:SelfHitTestInvisible()
      else
        self._wtTimeIcon:Collapsed()
      end
    end
  else
    self._wtTimeIcon:Collapsed()
  end
end

return SandBoxMapTabView
