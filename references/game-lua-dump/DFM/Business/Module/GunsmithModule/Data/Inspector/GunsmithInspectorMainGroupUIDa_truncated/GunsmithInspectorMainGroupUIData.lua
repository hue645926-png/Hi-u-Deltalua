-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>
-- Debug sources: @GunsmithInspectorMainGroupUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorMainGroupUIDa_truncated = {}

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:Ctor]
GunsmithInspectorMainGroupUIDa_truncated.Ctor = function(self)
  self._entities = {}
  self._count = 0
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:Destroy]
GunsmithInspectorMainGroupUIDa_truncated.Destroy = function(self)
  self._entities = nil
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:OnReset]
GunsmithInspectorMainGroupUIDa_truncated.OnReset = function(self)
  self._count = 0
  self:Clear()
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 26-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:Clear]
GunsmithInspectorMainGroupUIDa_truncated.Clear = function(self)
  for index, value in ipairs(self._entities) do
    if index > self._count then
      self._entities[index] = 0
    end
  end
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:Add]
GunsmithInspectorMainGroupUIDa_truncated.Add = function(self, uid)
  self._count = self._count + 1
  self._entities[self._count] = uid
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:GetCount]
GunsmithInspectorMainGroupUIDa_truncated.GetCount = function(self)
  return self._count
end

-- Original source @GunsmithInspectorMainGroupUIData.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainGroupUIDa<truncated>][string:GetUIDFromIndex]
GunsmithInspectorMainGroupUIDa_truncated.GetUIDFromIndex = function(self, index)
  local uid = self._entities[index]
  return uid
end

return GunsmithInspectorMainGroupUIDa_truncated
