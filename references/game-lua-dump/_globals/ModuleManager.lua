-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ModuleManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleManager = {}

-- Original source @ModuleManager.lua, lines 68-97.
-- First live path: PRIMARY._G[string:Module].<metatable>[string:__index]
ModuleManager.Module_index = function(t, moduleName)
  local moduleIns = self._moduleInsMap[moduleName]
  if moduleIns then
    if not moduleIns.bLoad and not moduleIns.bPauseLoading then
      pcall(fLoadModule, moduleIns, moduleName)
    end
  else
    logerror("没有预先声明的模块： 【" .. moduleName .. "】!", debug.traceback())
    return setmetatable({}, {
      __index = function(mod, value)
        return setmetatable({}, {
          __call = function(value, ...)
            local function xperrhandle()
              ModuleManager.ModuleInitFailHandle(moduleName)
            end
            
            return xpcall(nil, xperrhandle, ...)
          end
        })
      end
    })
  end
  return moduleIns
end

return ModuleManager
