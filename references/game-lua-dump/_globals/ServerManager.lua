-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ServerManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ServerManager = {}

-- Original source @ServerManager.lua, lines 42-52.
-- First live path: PRIMARY._G[string:Server].<metatable>[string:__index]
ServerManager.Server_index = function(t, serverName)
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

return ServerManager
