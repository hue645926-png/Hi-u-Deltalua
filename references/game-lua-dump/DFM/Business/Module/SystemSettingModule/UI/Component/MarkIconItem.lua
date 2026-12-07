-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem
-- Debug sources: @MarkIconItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarkIconItem = {}

-- Original source @MarkIconItem.lua, lines 13-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:Ctor]
MarkIconItem.Ctor = function(self)
  self._wtEmoButton = self:Wnd("DFButton_99", UIButton)
  self._wtEmoButton:Event("OnHovered", self._OnItemHovered, self)
  self._wtEmoButton:Event("OnUnHovered", self._OnItemUnhovered, self)
  self._wtRouletteIcon = self:Wnd("DFImage_113", UIImage)
  self._wtRouletteText = self:Wnd("DFTextBlock_75", UITextBlock)
  self._wtNoneIcon = self:Wnd("DFImage_180", UIImage)
  self.onButtonClicked = nil
  self.onButtonHovered = nil
  self.onButtonUnhovered = nil
  self._index = 0
end

-- Original source @MarkIconItem.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:OnInitExtraData]
MarkIconItem.OnInitExtraData = function(self, index, markingLocationType)
  self._index = index
  self._markingLocationType = markingLocationType
  self:SetCppValue("bHandleDrop", true)
end

-- Original source @MarkIconItem.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:OnOpen]
MarkIconItem.OnOpen = function(self)
  self._wtNoneIcon:Collapsed()
  self:BindEvent()
end

-- Original source @MarkIconItem.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:OnClose]
MarkIconItem.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @MarkIconItem.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:OnHide]
MarkIconItem.OnHide = function(self)
end

-- Original source @MarkIconItem.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:BindEvent]
MarkIconItem.BindEvent = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkRoletteUnSelected, self.UnselectMarkItem, self)
end

-- Original source @MarkIconItem.lua, lines 60-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:_OnItemHovered]
MarkIconItem.OnItemHovered = function(self)
  if Module.SystemSetting.Config.Event.evtOnMarkIconHovered then
    Module.SystemSetting.Config.Event.evtOnMarkIconHovered:Invoke(self)
  end
end

-- Original source @MarkIconItem.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:_OnItemUnhovered]
MarkIconItem.OnItemUnhovered = function(self)
  if Module.SystemSetting.Config.Event.evtOnMarkIconUnHovered then
    Module.SystemSetting.Config.Event.evtOnMarkIconUnHovered:Invoke(self)
  end
end

-- Original source @MarkIconItem.lua, lines 79-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:OnDrop]
MarkIconItem.OnDrop = function(self, InGeometry, InDragDropEvent, operation)
  local item = operation.DefaultDragVisual
  local markItem = self:GetIconInfoByID(item.id)
  if not markItem then
    return
  end
  self:_SetStyle(markItem.RouletteIconPath, markItem.MarkerName)
  self._markingLocationType = markItem.MarkingLocationType
  if IsHD() then
    SettingLogicHD.SetPlayerMarkRolette(self._index, self._markingLocationType)
  else
    BaseSettingLogic.SetPlayerMarkRolette(self._index, self._markingLocationType)
  end
  Module.SystemSetting.Config.Event.evtOnMarkRoletteChanged:Invoke()
end

-- Original source @MarkIconItem.lua, lines 97-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:UnselectMarkItem]
MarkIconItem.UnselectMarkItem = function(self, markingLocationType, index)
  if index ~= self._index - 1 then
    return
  end
  if markingLocationType == self._markingLocationType then
    self:_SetStyle()
    if IsHD() then
      SettingLogicHD.SetPlayerMarkRolette(self._index, 0)
    else
      BaseSettingLogic.SetPlayerMarkRolette(self._index, 0)
    end
  end
end

-- Original source @MarkIconItem.lua, lines 115-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:_SetStyle]
MarkIconItem.SetStyle = function(self, imagePath, text)
  local type = 2
  if imagePath == nil or imagePath.AssetPathName == "None" then
    type = 0
    local softPath = FSoftObjectPath()
    softPath:SetPath("Texture2D'/Game/UI/UIAtlas/System/Hero/Sp/Hero_Execution_Sp_01.Hero_Execution_Sp_01'")
    imagePath = softPath
  end
  if isvalid(self.BP_InitOutside) then
    self:BP_InitOutside(type, imagePath, text or "")
  end
end

-- Original source @MarkIconItem.lua, lines 131-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:GetIconInfoByID]
MarkIconItem.GetIconInfoByID = function(self, ID)
  if not ID then
    return
  end
  for _, markItem in pairs(MarkingLocationTypeDataTable) do
    if markItem.ID == ID then
      return markItem
    end
  end
end

-- Original source @MarkIconItem.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.MarkIconItem][string:SetLocationType]
MarkIconItem.SetLocationType = function(self, locationType)
  self._markingLocationType = locationType
end

return MarkIconItem
