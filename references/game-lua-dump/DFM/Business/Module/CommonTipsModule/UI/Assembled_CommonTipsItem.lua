-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsItem
-- Debug sources: @Assembled_CommonTipsItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonTipsItem = {}

-- Original source @Assembled_CommonTipsItem.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsItem][string:Ctor]
Assembled_CommonTipsItem.Ctor = function(self)
end

-- Original source @Assembled_CommonTipsItem.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsItem][string:OnInitExtraData]
Assembled_CommonTipsItem.OnInitExtraData = function(self, data)
  self.data = data
end

-- Original source @Assembled_CommonTipsItem.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsItem][string:OnShowBegin]
Assembled_CommonTipsItem.OnShowBegin = function(self)
  if self.data and self.data.rowPadding then
    self.Slot:SetPadding(self.data.rowPadding)
  end
  self.data = nil
end

return Assembled_CommonTipsItem
