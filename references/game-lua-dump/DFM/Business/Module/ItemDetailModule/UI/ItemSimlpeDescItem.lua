-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemSimlpeDescItem
-- Debug sources: @ItemSimlpeDescItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSimlpeDescItem = {}

-- Original source @ItemSimlpeDescItem.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSimlpeDescItem][string:Ctor]
ItemSimlpeDescItem.Ctor = function(self)
  self._wtLabelName = self:Wnd("wLabelName", UITextBlock)
end

-- Original source @ItemSimlpeDescItem.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSimlpeDescItem][string:OnInitExtraData]
ItemSimlpeDescItem.OnInitExtraData = function(self, labelContent)
  if labelContent == nil then
    logerror(" ItemSimlpeDescItem OnInitExtraData : labelContent is nil")
    return
  end
  self._wtLabelName:SetText(labelContent.LabelName)
end

return ItemSimlpeDescItem
