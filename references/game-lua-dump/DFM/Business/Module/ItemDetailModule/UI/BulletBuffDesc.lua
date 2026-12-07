-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.BulletBuffDesc
-- Debug sources: @BulletBuffDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BulletBuffDesc = {}

-- Original source @BulletBuffDesc.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.BulletBuffDesc][string:Ctor]
BulletBuffDesc.Ctor = function(self)
end

-- Original source @BulletBuffDesc.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.BulletBuffDesc][string:SetText]
BulletBuffDesc.SetText = function(self, text)
  self.wTextDesc:SetText(text)
end

return BulletBuffDesc
