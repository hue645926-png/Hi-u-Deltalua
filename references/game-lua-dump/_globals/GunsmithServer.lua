-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GunsmithServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithServer = {}

-- Original source @GunsmithServer.lua, lines 305-316.
-- First live path: PRIMARY._G[string:Server][string:GunsmithServer][string:csWAssemblyGetDesignReqInsRecycleRunning][string:Events][string:evtOnPartFetchRes][string:_registry_map_][function:function: 000000034074E140].<key>
GunsmithServer.Events_evtOnPartFetchRes_registry_map = function(res)
  if res.result and res.result ~= 0 then
    self:_InternalCheckCSWAssemblyGetDesignReq()
    return
  end
  self:GetDataStore():SetSolutionData(res.designs)
  if res.finish then
    self:_InternalCheckCSWAssemblyGetDesignReq()
  end
end

-- Original source @GunsmithServer.lua, lines 318-320.
-- First live path: PRIMARY._G[string:Server][string:GunsmithServer][string:csWAssemblyGetDesignReqInsRecycleRunning][string:Events][string:evtOnPartFetchSuccess][string:_registry_map_][function:function: 000000034074C8B0].<key>
GunsmithServer.Events_evtOnPartFetchSuccess_registry_map = function(time)
  loginfo("[CSWAssemblyGetDesignReq] [分段拉取 - 方案] 已完成, 总共拉取次数:", time)
end

-- Original source @GunsmithServer.lua, lines 321-323.
-- First live path: PRIMARY._G[string:Server][string:GunsmithServer][string:csWAssemblyGetDesignReqInsRecycleRunning][string:Events][string:evtOnPartFetchFailure][string:_registry_map_][function:function: 00000003407473F0].<key>
GunsmithServer.Events_evtOnPartFetchFailure_registry_map = function(time)
  logerror("[CSWAssemblyGetDesignReq] 方案协议拉取失败, 已经拉取次数:", time)
end

return GunsmithServer
