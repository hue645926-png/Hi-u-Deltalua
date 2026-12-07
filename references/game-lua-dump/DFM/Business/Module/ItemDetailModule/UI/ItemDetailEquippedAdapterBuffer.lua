-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquippedAdapterBuffer
-- Debug sources: @ItemDetailEquippedAdapterBuffer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquippedAdapterBuffer = {}

-- Original source @ItemDetailEquippedAdapterBuffer.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquippedAdapterBuffer][string:Ctor]
ItemDetailEquippedAdapterBuffer.Ctor = function(self)
  self._wtTextDesc = self:Wnd("wTextDesc", UITextBlock)
end

-- Original source @ItemDetailEquippedAdapterBuffer.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquippedAdapterBuffer][string:ReInit]
ItemDetailEquippedAdapterBuffer.ReInit = function(self, buffDesc, isUpType)
  self._wtTextDesc:SetText(buffDesc)
  self:BpSetBuffType(isUpType)
end

return ItemDetailEquippedAdapterBuffer
