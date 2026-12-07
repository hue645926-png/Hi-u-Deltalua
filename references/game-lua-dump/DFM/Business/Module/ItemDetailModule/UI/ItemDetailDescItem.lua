-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescItem
-- Debug sources: @ItemDetailDescItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailDescItem = {}

-- Original source @ItemDetailDescItem.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescItem][string:Ctor]
ItemDetailDescItem.Ctor = function(self)
  self._wType1 = self:Wnd("Type_1", UITextBlock)
  self._wSplit1 = self:Wnd("split_1", UITextBlock)
  self._wType2 = self:Wnd("Type_2", UITextBlock)
  self._wSplit2 = self:Wnd("split_2", UITextBlock)
  self._wType3 = self:Wnd("Type_3", UITextBlock)
end

-- Original source @ItemDetailDescItem.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescItem][string:OnInitExtraData]
ItemDetailDescItem.OnInitExtraData = function(self)
end

-- Original source @ItemDetailDescItem.lua, lines 22-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDescItem][string:SetItemText]
ItemDetailDescItem.SetItemText = function(self, sourceTypeList)
  self._wType1:Collapsed()
  self._wSplit1:Collapsed()
  self._wType2:Collapsed()
  self._wSplit2:Collapsed()
  self._wType3:Collapsed()
  for key, text in pairs(sourceTypeList) do
    local textName = "Type_" .. tostring(key)
    local type = self:Wnd(textName, UITextBlock)
    type:SelfHitTestInvisible()
    type:SetText(text)
    if 1 < key then
      local splitName = "split_" .. tostring(key - 1)
      local split = self:Wnd(splitName, UITextBlock)
      split:SelfHitTestInvisible()
    end
  end
end

return ItemDetailDescItem
