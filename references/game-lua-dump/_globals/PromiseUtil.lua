-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PromiseUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PromiseUtil = {}

-- Original source @PromiseUtil.lua, lines 2-35.
-- First live path: PRIMARY._G[string:PromiseAll]
PromiseUtil.PromiseAll = function(args)
  return Promise:NewIns(function(resolve, reject)
    if #args == 0 then
      resolve()
    end
    local pendingNum = #args
    local values = {}
    local errNum = 0
    
    local function Synchronizer(value, bResolve)
      pendingNum = pendingNum - 1
      if not bResolve then
        errNum = errNum + 1
      end
      table.insert(values, value)
      if pendingNum == 0 then
        if 0 < errNum then
          reject(values)
        else
          resolve(values)
        end
      end
    end
    
    for _, promise in pairs(args) do
      promise:Then(function(value)
        Synchronizer(value, true)
      end, function(reason)
        Synchronizer(reason, false)
      end)
    end
  end)
end

-- Original source @PromiseUtil.lua, lines 37-47.
-- First live path: PRIMARY._G[string:PromiseRace]
PromiseUtil.PromiseRace = function(args)
  return Promise:NewIns(function(resolve, reject)
    for _, promise in pairs(args) do
      promise:Then(function(value)
        resolve(value)
      end, function(reason)
        reject(reason)
      end)
    end
  end)
end

-- Original source @PromiseUtil.lua, lines 49-55.
-- First live path: PRIMARY._G[string:PWaitForSeconds]
PromiseUtil.PWaitForSeconds = function(time, value)
  return Promise:NewIns(function(resolve, reject)
    Timer.DelayCall(time, function()
      resolve(value)
    end)
  end)
end

-- Original source @PromiseUtil.lua, lines 58-78.
-- First live path: PRIMARY._G[string:PWaitUntil]
PromiseUtil.PWaitUntil = function(fun, timeout, value)
  local timerIns = Timer:NewIns(1, 0)
  local timeout = setdefault(timeout, 0)
  return Promise:NewIns(function(resolve, reject)
    local time = 0
    timerIns:AddListener(function(dt)
      time = time + 1
      if timeout and 0 < timeout and time > timeout then
        reject("timeout")
        timerIns:Stop()
        return
      end
      if fun and fun() then
        resolve(value)
        timerIns:Stop()
      end
    end)
    timerIns:Start()
  end)
end

-- Original source @PromiseUtil.lua, lines 82-89.
-- First live path: PRIMARY._G[string:PAsyncLoadResources]
PromiseUtil.PAsyncLoadResources = function(Path, priority)
  return Promise:NewIns(function(resolve)
    Facade.ResourceManager:AsyncLoadResources(nil, Path, function(mapPath2ResIns)
      resolve(mapPath2ResIns)
    end, nil, priority)
  end)
end

-- Original source @PromiseUtil.lua, lines 91-97.
-- First live path: PRIMARY._G[string:PRequsetURL]
PromiseUtil.PRequsetURL = function(URL, priority)
  return Promise:NewIns(function(resolve)
    Facade.ResourceManager:HttpLoadResources(nil, {URL}, function(mapPath2ResIns)
      resolve(mapPath2ResIns)
    end, nil, priority)
  end)
end

return PromiseUtil
