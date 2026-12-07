-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailBufferItem
-- Debug sources: @ItemDetailBufferItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailBufferItem = {}

-- Original source @ItemDetailBufferItem.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailBufferItem][string:Ctor]
ItemDetailBufferItem.Ctor = function(self)
  self._wBuffIcon = self:Wnd("wBuffIcon", UIImage)
  self._wtBuffNameText = self:Wnd("wBuffNameText", UITextBlock)
  self._wtBuffExText = self:Wnd("wBuffNameText_1", UITextBlock)
end

-- Original source @ItemDetailBufferItem.lua, lines 20-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailBufferItem][string:OnInitExtraData]
ItemDetailBufferItem.OnInitExtraData = function(self, buffCfg, extraDesc)
  if buffCfg and buffCfg.BuffIconPath then
    local buffIconPath = buffCfg.BuffIconPath
    if type(buffCfg.BuffIconPath) ~= "string" then
      buffIconPath = FLuaHelper.SoftObjectPtrToString(buffCfg.BuffIconPath)
    end
    if buffIconPath and buffIconPath ~= "" then
      self._wBuffIcon:AsyncSetImagePath(buffIconPath, false)
    else
      logerror(" ItemDetailBufferItem OnInitExtraData : BuffIconPath is nil or empty, BuffType : ", buffCfg.BuffType)
    end
  end
  self._wtBuffNameText:SetText(buffCfg.DisplayName)
  if extraDesc then
    self._wtBuffExText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtBuffExText:SetText(extraDesc)
  else
    self._wtBuffExText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailBufferItem.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailBufferItem][string:ReInit]
ItemDetailBufferItem.ReInit = function(self, buffCfg, extraDesc)
  self:OnInitExtraData(buffCfg, extraDesc)
end

-- Original source @ItemDetailBufferItem.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailBufferItem][string:FillEmptySpace]
ItemDetailBufferItem.FillEmptySpace = function(self)
  local slot = UWidgetLayoutLibrary.SlotAsWrapBoxSlot(self)
  slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  slot:SetFillEmptySpace(true)
end

return ItemDetailBufferItem
