-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Server.ServerManager
-- Debug sources: @ServerManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ServerManager = {}

-- Original source @ServerManager.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:Ctor]
ServerManager.Ctor = function(self)
  self._svrNameInOrderList = {}
  self:InitServerManager()
end

-- Original source @ServerManager.lua, lines 29-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:ServerInitFailHandle]
ServerManager.ServerInitFailHandle = function(serverName)
  local errTip = "所依赖的Server初始化失败,请检查" .. serverName
  local errStr = errTip .. "   " .. debug.traceback_slow()
  errStr = errStr .. "\n" .. inspectlocal(1)
  logerror(errStr)
  xpcall_err_handle_lua(errStr)
  return true
end

-- Original source @ServerManager.lua, lines 41-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:InitServerManager]
ServerManager.InitServerManager = function(self)
  setmetatable(Server, {
    __index = function(t, serverName)
      logbox("没有预先声明或者初始化失败的Server： 【" .. serverName .. "】!", debug.traceback_slow())
      return setmetatable({}, {
        __index = function(svr, value)
          return setmetatable({}, {
            __call = function(value, ...)
              local function xperrhandle()
                ServerManager.ServerInitFailHandle(serverName)
              end
              
              return xpcall(nil, xperrhandle, ...)
            end
          })
        end
      })
    end
  })
end

-- Original source @ServerManager.lua, lines 57-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:InitServer]
ServerManager.InitServer = function(self, serverName, bAutoLoading, ...)
  local fullServerName = ManagerUtil.GetFullServerName(serverName)
  if rawget(Server, fullServerName) then
    logerror("----------Server Init--------------Exist", serverName, "Please check class cname")
    return Server[fullServerName]
  end
  local serverPath = ManagerUtil.GetServerPathByName(serverName)
  logframe("----------Server Init--------------", serverPath)
  local serverCls = require(serverPath)
  local server = serverCls:NewIns(serverName)
  assertlog(server._cname == fullServerName, "Please check class cname!!!", server._cname, serverPath)
  server:Init(bAutoLoading, ...)
  Server[server._cname] = server
  table.insert(self._svrNameInOrderList, server._cname)
  return server
end

-- Original source @ServerManager.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:Destroy]
ServerManager.Destroy = function(self)
  for i = -#self._svrNameInOrderList, -1 do
    local order = -i
    local svrname = self._svrNameInOrderList[order]
    if Server[svrname] then
      Server[svrname]:Release()
    end
  end
  Server = {}
  self._svrNameInOrderList = {}
end

-- Original source @ServerManager.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnGameFlowChangeLeave]
ServerManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  for k, v in pairs(Server) do
    if v.GameFlowChangeLeave then
      trycall(v.GameFlowChangeLeave, v, gameFlowType)
    end
  end
end

-- Original source @ServerManager.lua, lines 97-104.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnGameFlowChangeEnter]
ServerManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  for k, v in pairs(Server) do
    if v.GameFlowChangeEnter then
      trycall(v.GameFlowChangeEnter, v, gameFlowType)
    end
  end
end

-- Original source @ServerManager.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnLoadingLogin2Frontend]
ServerManager.OnLoadingLogin2Frontend = function(self, gameFlowType)
  for k, v in pairs(Server) do
    if v ~= nil then
      trycall(v.LoadingLogin2Frontend, v, gameFlowType)
    end
  end
end

-- Original source @ServerManager.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnLoadingFrontend2Game]
ServerManager.OnLoadingFrontend2Game = function(self, gameFlowType)
  for k, v in pairs(Server) do
    if v ~= nil then
      trycall(v.LoadingFrontend2Game, v, gameFlowType)
    end
  end
end

-- Original source @ServerManager.lua, lines 122-128.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnLoadingGame2Frontend]
ServerManager.OnLoadingGame2Frontend = function(self, gameFlowType)
  for k, v in pairs(Server) do
    if v ~= nil then
      trycall(v.LoadingGame2Frontend, v, gameFlowType)
    end
  end
end

-- Original source @ServerManager.lua, lines 130-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Server.ServerManager][string:OnPostRestartSystem]
ServerManager.OnPostRestartSystem = function(self)
  for k, v in pairs(Server) do
    if v ~= nil then
      trycall(v.PostRestartSystem, v)
    end
  end
end

return ServerManager
