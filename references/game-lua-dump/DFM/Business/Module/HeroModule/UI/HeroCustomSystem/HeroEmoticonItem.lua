-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem
-- Debug sources: @HeroEmoticonItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroEmoticonItem = {}

-- Original source @HeroEmoticonItem.lua, lines 20-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:Ctor]
HeroEmoticonItem.Ctor = function(self)
  self._wtEmoButton = self:Wnd("DFButton_99", UIButton)
  self._wtEmoButton:Event("OnClicked", self._OnItemSelected, self)
  self._wtEmoButton:Event("OnHovered", self._OnItemHovered, self)
  self._wtEmoButton:Event("OnUnHovered", self._OnItemUnhovered, self)
  self._wtRouletteIcon = self:Wnd("DFImage_113", UIImage)
  self._wtRouletteText = self:Wnd("DFTextBlock_75", UITextBlock)
  self._wtMultiActionIcon = self:Wnd("DFImage_Interact", UIImage)
  self._wtWarningIcon = self:Wnd("DFImage_Interact_1", UIImage)
  self.onButtonClicked = nil
  self.onButtonHovered = nil
  self.onButtonUnhovered = nil
  self._index = 0
  self._accessoryId = 0
  self.showType = HeroConfig.EShowType.ToAddAdd
end

-- Original source @HeroEmoticonItem.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:OnInitExtraData]
HeroEmoticonItem.OnInitExtraData = function(self, index, accessoryId)
  self._index = index
  self._accessoryId = accessoryId
end

-- Original source @HeroEmoticonItem.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:SetItemData]
HeroEmoticonItem.SetItemData = function(self, accessoryId)
  self._accessoryId = accessoryId
end

-- Original source @HeroEmoticonItem.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:AddButtonEvent]
HeroEmoticonItem.AddButtonEvent = function(self, fOnButtonClicked, fOnButtonHovered, fOnButtonUnhovered)
  self.onButtonClicked = fOnButtonClicked
  self.onButtonHovered = fOnButtonHovered
  self.onButtonUnhovered = fOnButtonUnhovered
end

-- Original source @HeroEmoticonItem.lua, lines 70-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:OnClose]
HeroEmoticonItem.OnClose = function(self)
  self.onButtonClicked = nil
  self.onButtonHovered = nil
  self.onButtonUnhovered = nil
end

-- Original source @HeroEmoticonItem.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:OnShow]
HeroEmoticonItem.OnShow = function(self)
end

-- Original source @HeroEmoticonItem.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:OnHide]
HeroEmoticonItem.OnHide = function(self)
  self.onButtonClicked = nil
  self.onButtonHovered = nil
end

-- Original source @HeroEmoticonItem.lua, lines 117-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:_SetStyle]
HeroEmoticonItem.SetStyle = function(self, type, imagePath, text)
  local displayType = EEmotionItemType.Normal
  self.showType = type
  if imagePath == nil or imagePath.AssetPathName == "None" then
    local softPath = FSoftObjectPath()
    softPath:SetPath(HeroConfig.RouletteIcon)
    imagePath = softPath
  end
  if self._wtMultiActionIcon then
    local visibility = HeroHelperTool.IsMultiActionType(self._accessoryId) and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed
    self._wtMultiActionIcon:SetVisibility(visibility)
  end
  if self._wtWarningIcon and ItemHelperTool.GetSubTypeById(self._accessoryId) == EHeroAccessroy.Lines then
    local bLinkageNoFit = not HeroHelperTool.IsAllowPlayCrossLinkageLines(self._accessoryId)
    local visibility = bLinkageNoFit and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed
    self._wtWarningIcon:SetVisibility(visibility)
    displayType = bLinkageNoFit and EEmotionItemType.Disabled or EEmotionItemType.Normal
  end
  self:BP_InitOutside(type, imagePath, text or "")
  if self.SetLimeApplicationType ~= nil then
    self:SetLimeApplicationType(displayType)
  end
end

-- Original source @HeroEmoticonItem.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:SetButtonIsEnabled]
HeroEmoticonItem.SetButtonIsEnabled = function(self, isEnabled)
  self._wtEmoButton:SetIsEnabled(isEnabled)
end

-- Original source @HeroEmoticonItem.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCustomSystem.HeroEmoticonItem][string:_SetEnabled]
HeroEmoticonItem.SetEnabled = function(self, bEnable)
  local visibility = bEnable and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible
  self._wtWarningIcon:SetVisibility(visibility)
end

return HeroEmoticonItem
