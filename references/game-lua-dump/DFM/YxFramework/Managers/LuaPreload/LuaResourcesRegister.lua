-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaPreload.LuaResourcesRegister
-- Debug sources: @LuaResourcesRegister.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaResourcesRegister = {}

-- Original source @LuaResourcesRegister.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaResourcesRegister][string:Ctor]
LuaResourcesRegister.Ctor = function(self)
  self._uids = {}
end

-- Original source @LuaResourcesRegister.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaResourcesRegister][string:Destroy]
LuaResourcesRegister.Destroy = function(self)
  self._uids = nil
end

-- Original source @LuaResourcesRegister.lua, lines 18-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaResourcesRegister][string:Update]
LuaResourcesRegister.Update = function(self, list, unused, waitload)
  if unused ~= nil then
    for k, v in pairs(self._uids) do
      local wait_rm = list[k] == nil
      if wait_rm then
        table.insert(unused, k)
      end
    end
  end
  if waitload ~= nil then
    for uid, v in pairs(list) do
      if self._uids[uid] == nil then
        table.insert(waitload, uid)
      end
    end
  end
  self:Clear()
  for k, v in pairs(list) do
    self._uids[k] = true
  end
end

-- Original source @LuaResourcesRegister.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaResourcesRegister][string:Clear]
LuaResourcesRegister.Clear = function(self)
  table.clear(self._uids)
end

return LuaResourcesRegister
