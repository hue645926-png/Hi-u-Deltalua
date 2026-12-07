-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.ManagerFacade
-- Debug sources: @ManagerFacade.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ManagerFacade = {}

-- Original source @ManagerFacade.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerFacade][string:Ctor]
ManagerFacade.Ctor = function(self)
  self.managerList = {}
end

-- Original source @ManagerFacade.lua, lines 23-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerFacade][string:InitManager]
ManagerFacade.InitManager = function(self, mgrName, param, parent)
  local findMgr = Facade[mgrName .. "Manager"]
  if findMgr ~= nil then
    return findMgr
  end
  local mgrPath = ManagerUtil.GetManagerPathByName(mgrName)
  local mgr = require(mgrPath):NewIns(param, parent)
  table.insert(self.managerList, mgr)
  Facade[mgrName .. "Manager"] = mgr
  return mgr
end

-- Original source @ManagerFacade.lua, lines 35-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerFacade][string:EarlyDestroy]
ManagerFacade.EarlyDestroy = function(self)
end

-- Original source @ManagerFacade.lua, lines 39-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerFacade][string:Destroy]
ManagerFacade.Destroy = function(self)
  self:EarlyDestroy()
  if self.managerList then
    local length = #self.managerList
    for i = -length, -1 do
      local m = self.managerList[-i]
      if not hasdestroy(m) and m.Release then
        m:Release()
      end
    end
    self.managerList = nil
  end
end

-- Original source @ManagerFacade.lua, lines 56-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.ManagerFacade][string:ResetManagerByList]
ManagerFacade.ResetManagerByList = function(self, resetMgrNameList)
  for _, mgrFullName in pairs(resetMgrNameList) do
    if Facade[mgrFullName] and Facade[mgrFullName].Reset then
      Facade[mgrFullName]:Reset()
    end
  end
end

return ManagerFacade
