-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.QuickPatchServer
-- Debug sources: @QuickPatchServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuickPatchServer = {}

-- Original source @QuickPatchServer.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:OnDestroyServer].<upvalue:log>
QuickPatchServer.OnDestroyServer = function(...)
  loginfo("[aidenliao]", "[QuickPatch]", ...)
end

-- Original source @QuickPatchServer.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:Ctor]
QuickPatchServer.Ctor = function(self)
  log("Ctor()")
  self._latestPatchVersion = 0
  self._lastFailedPatchVersion = -1
end

-- Original source @QuickPatchServer.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:FetchPatchData].<upvalue:LoadAndRunCode>.<upvalue:HandleErr>
QuickPatchServer.FetchPatchData = function(...)
  logerror(...)
  xpcall_err_handle_lua(...)
end

-- Original source @QuickPatchServer.lua, lines 28-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:FetchPatchData].<upvalue:LoadAndRunCode>
QuickPatchServer.FetchPatchData__L28_37 = function(luaCodeStr)
  local _, f, errmsg = xpcall(loadstring, HandleErr, luaCodeStr)
  if f then
    local bSuccess = xpcall(f, HandleErr)
    return bSuccess
  else
    log("script load failed!", luaCodeStr, errmsg)
  end
  return false
end

-- Original source @QuickPatchServer.lua, lines 39-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:FetchPatchData]
QuickPatchServer.FetchPatchData__L39_76 = function(self)
  log("FetchPatchData()")

  local function fHandlePatch(res)
    if res.result ~= 0 then
      log("Fetch quick patch failed")
      return
    end
    if #res.patches == 0 then
      log("cur client do not have quick patch, cur patch version = ", self._latestPatchVersion)
      return
    end
    local failedPatchList = {}
    for _, data in ipairs(res.patches) do
      self._latestPatchVersion = math.max(data.patch_id, self._latestPatchVersion)
      local retVal = LoadAndRunCode(data.content)
      if not retVal and self._lastFailedPatchVersion == -1 then
        self._lastFailedPatchVersion = self._lastFailedPatchVersion + data.patch_id
        log("first failed patch id = ", data.patch_id)
      end
    end
  end

  local req = pb.CSPatchQuickPatchReq:New()
  if self._lastFailedPatchVersion ~= -1 then
    req.curr_patch_id = self._lastFailedPatchVersion
    self._lastFailedPatchVersion = -1
  else
    req.curr_patch_id = self._latestPatchVersion
  end
  req:Request(fHandlePatch)
end

-- Original source @QuickPatchServer.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:OnInitServer]
QuickPatchServer.OnInitServer = function(self)
  log("OnInitServer()")
end

-- Original source @QuickPatchServer.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:FetchServerData]
QuickPatchServer.FetchServerData = function(self)
  self:FetchPatchData()
end

-- Original source @QuickPatchServer.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuickPatchServer][string:OnDestroyServer]
QuickPatchServer.OnDestroyServer__L86_88 = function(self)
  log("OnDestroyServer()")
end

return QuickPatchServer
