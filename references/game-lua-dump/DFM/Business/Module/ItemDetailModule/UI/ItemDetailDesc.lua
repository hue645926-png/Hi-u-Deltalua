-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailDesc
-- Debug sources: @ItemDetailDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailDesc = {}

-- Original source @ItemDetailDesc.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDesc][string:Ctor]
ItemDetailDesc.Ctor = function(self)
  self._wtDescriptionText = self:Wnd("wDescriptionText", UITextBlock)
  self._descriptiontext = nil
  self._bFlag = nil
end

-- Original source @ItemDetailDesc.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDesc][string:OnInitExtraData]
ItemDetailDesc.OnInitExtraData = function(self, descText, bFlag)
  self._descriptiontext = descText
  self._bFlag = bFlag
  self:SetItemText()
  self:SetStyle()
end

-- Original source @ItemDetailDesc.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDesc][string:SetItemText]
ItemDetailDesc.SetItemText = function(self)
  self._wtDescriptionText:SetText(self._descriptiontext)
end

-- Original source @ItemDetailDesc.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailDesc][string:SetStyle]
ItemDetailDesc.SetStyle = function(self)
  self:SetType(self._bFlag)
end

return ItemDetailDesc
