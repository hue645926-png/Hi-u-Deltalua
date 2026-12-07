-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Server.ServerBase
-- Debug sources: @ServerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ServerBase = {}

-- Original source @ServerBase.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerBase][string:Ctor]
ServerBase.Ctor = function(self, serverName)
  self.serverName = serverName
  self.bValid = false
end

-- Original source @ServerBase.lua, lines 24-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerBase][string:Destroy]
ServerBase.Destroy = function(self)
  self.bValid = false
  if self.Events and next(self.Events) then
    for _, evtIns in pairs(self.Events) do
      evtIns:RemoveAllListener()
      evtIns:Release()
    end
  end
  self.Events = {}
  logframe("Server--------[", self._cname, "] :  OnDestroyServer  ")
  self:OnDestroyServer()
end

return ServerBase
