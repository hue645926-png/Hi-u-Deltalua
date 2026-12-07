-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>
-- Debug sources: @GunsmithInspectorItemBaseAlloctorData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorItemBaseAlloc_truncated = {}

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:Ctor]
GunsmithInspectorItemBaseAlloc_truncated.Ctor = function(self)
  self._active = {}
  self._deactive = {}
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:Destroy]
GunsmithInspectorItemBaseAlloc_truncated.Destroy = function(self)
  self._active = nil
  self._deactive = nil
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:ProcessReset]
GunsmithInspectorItemBaseAlloc_truncated.ProcessReset = function(self)
  self:Reset()
  self._active = {}
  self._deactive = {}
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:Reset]
GunsmithInspectorItemBaseAlloc_truncated.Reset = function(self)
  local count = #self._active
  for i = count, 1, -1 do
    local itemBase = table.remove(self._active, i)
    self:Remove(itemBase)
  end
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 35-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:Add]
GunsmithInspectorItemBaseAlloc_truncated.Add = function(self, itemID)
  local itemBase
  local index = self:_GetItemIndex()
  if index < 1 then
    itemBase = ItemBase:NewIns()
    itemBase:SetFakeIDs(itemID, 0)
    table.insert(self._active, itemBase)
    return itemBase
  end
  itemBase = self._deactive[index]
  local bIsValid = isvalid(itemBase)
  if not bIsValid then
    itemBase = ItemBase:NewIns()
  end
  itemBase:SetFakeIDs(itemID, 0)
  table.remove(self._deactive, index)
  table.insert(self._active, itemBase)
  return itemBase
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:Remove]
GunsmithInspectorItemBaseAlloc_truncated.Remove = function(self, itemBase)
  if itemBase == nil then
    return
  end
  table.insert(self._deactive, itemBase)
end

-- Original source @GunsmithInspectorItemBaseAlloctorData.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorItemBaseAlloc<truncated>][string:_GetItemIndex]
GunsmithInspectorItemBaseAlloc_truncated.GetItemIndex = function(self)
  local bIsEmpty = table.isempty(self._deactive)
  if bIsEmpty then
    return 0
  end
  return #self._deactive
end

return GunsmithInspectorItemBaseAlloc_truncated
