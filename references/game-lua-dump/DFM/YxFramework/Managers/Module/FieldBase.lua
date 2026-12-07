-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Module.FieldBase
-- Debug sources: @FieldBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FieldBase = {}

-- Original source @FieldBase.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldBase][string:Ctor]
FieldBase.Ctor = function(self, moduleName)
  self.moduleName = moduleName
  rawset(self, "_is_enable_", true)
end

-- Original source @FieldBase.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.FieldBase][string:Destroy]
FieldBase.Destroy = function(self)
  self:ClearField()
  self:OnDestroyField()
end

return FieldBase
