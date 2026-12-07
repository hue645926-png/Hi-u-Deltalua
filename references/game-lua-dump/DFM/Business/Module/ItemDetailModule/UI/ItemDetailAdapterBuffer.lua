-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterBuffer
-- Debug sources: @ItemDetailAdapterBuffer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailAdapterBuffer = {}

-- Original source @ItemDetailAdapterBuffer.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterBuffer][string:Ctor]
ItemDetailAdapterBuffer.Ctor = function(self)
  self._wtTextDesc = self:Wnd("wTextDesc", UITextBlock)
end

-- Original source @ItemDetailAdapterBuffer.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterBuffer][string:ReInit]
ItemDetailAdapterBuffer.ReInit = function(self, buffDesc, isUpType)
  self._wtTextDesc:SetText(buffDesc)
  self:BpSetBuffType(isUpType)
end

return ItemDetailAdapterBuffer
