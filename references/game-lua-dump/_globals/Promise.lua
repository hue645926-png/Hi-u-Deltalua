-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @Promise.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Promise = {}

-- Original source @Promise.lua, lines 21-29.
-- First live path: PRIMARY._G[string:Promise][string:Resolve].<upvalue:IsThenable>.<upvalue:IsCallable>
Promise.Promise_Resolve = function(obj)
  if type(obj) == "function" then
    return true
  end
  local mt = getmetatable(obj)
  if not mt then
    return false
  end
  if type(mt.__call) == "function" then
    return true
  end
  return false
end

-- Original source @Promise.lua, lines 32-40.
-- First live path: PRIMARY._G[string:Promise][string:Resolve].<upvalue:IsThenable>.<upvalue:IsIndexable>
Promise.Promise_Resolve__L32_40 = function(obj)
  if type(obj) == "table" then
    return true
  end
  if type(obj) == "userdata" then
    local mt = getmetatable(obj)
    if not mt then
      return false
    end
    return mt.__index ~= nil
  end
  return false
end

-- Original source @Promise.lua, lines 43-46.
-- First live path: PRIMARY._G[string:Promise][string:Resolve].<upvalue:IsThenable>
Promise.Promise_Resolve__L43_46 = function(obj)
  if not IsIndexable(obj) then
    return false
  end
  return IsCallable(obj.Then)
end

-- Original source @Promise.lua, lines 48-62.
-- First live path: PRIMARY._G[string:Promise][string:Ctor]
Promise.Promise_Ctor = function(self, Excutor)
  if not VersionUtil.IsShipping() then
    logwarning("Legacy promise created at ", debug.traceback())
  end
  self.Status = PENDING
  self.Excutor = Excutor or function()
  end
  self.OnFulilledFuns = {}
  self.OnRejecteds = {}
  self:Excute()
end

-- Original source @Promise.lua, lines 64-70.
-- First live path: PRIMARY._G[string:Promise][string:_Handle].<upvalue:isfunction>
Promise.Promise_Handle = function(f)
  if type(f) == "table" then
    local mt = getmetatable(f)
    return mt ~= nil and type(mt.__call) == "function"
  end
  return type(f) == "function"
end

-- Original source @Promise.lua, lines 72-124.
-- First live path: PRIMARY._G[string:Promise][string:_Handle]
Promise.Promise_Handle__L72_124 = function(self, OnFulfilled, OnRejected, resolve, reject)
  local function GetValue(fun, value)
    if isfunction(fun) then
      return fun(value)
    else
      return value
    end
  end

  if self.Status == PENDING then
    table.insert(self.OnFulilledFuns, function(value)
      local x, args = GetValue(OnFulfilled, value)
      if x == self then
        reject("TypeError Promise 里不能再返回自己~")
      end
      if x and x.Then then
        x:Then(function(Res)
          resolve(Res, args)
        end, function(Err)
          reject(Err)
        end)
      else
        resolve(x)
      end
    end)
    table.insert(self.OnRejecteds, function(value)
      local x, args = GetValue(OnRejected, value)
      if x and x.Then then
        x:Then(function(Res)
          resolve(Res, args)
        end, function(Err)
          reject(Err)
        end)
      else
        reject(x)
      end
    end)
  else
    if self.Status == FULFILLED then
      local x = GetValue(OnFulfilled, self.Value)
      resolve(x)
    end
    if self.Status == REJECTED then
      local x = GetValue(OnRejected, self.Reason)
      reject(x)
    end
  end
end

-- Original source @Promise.lua, lines 74-80.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnRejecteds][number:1].<upvalue:GetValue>
Promise.MatchServer_fPreEnterGame_OnRejecteds = function(fun, value)
  if isfunction(fun) then
    return fun(value)
  else
    return value
  end
end

-- Original source @Promise.lua, lines 82-98.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnFulilledFuns][number:1]
Promise.MatchServer_fPreEnterGame_OnFulilledFuns = function(value)
  local x, args = GetValue(OnFulfilled, value)
  if x == self then
    reject("TypeError Promise 里不能再返回自己~")
  end
  if x and x.Then then
    x:Then(function(Res)
      resolve(Res, args)
    end, function(Err)
      reject(Err)
    end)
  else
    resolve(x)
  end
end

-- Original source @Promise.lua, lines 100-111.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnRejecteds][number:1]
Promise.MatchServer_fPreEnterGame_OnRejecteds__L100_111 = function(value)
  local x, args = GetValue(OnRejected, value)
  if x and x.Then then
    x:Then(function(Res)
      resolve(Res, args)
    end, function(Err)
      reject(Err)
    end)
  else
    reject(x)
  end
end

-- Original source @Promise.lua, lines 126-134.
-- First live path: PRIMARY._G[string:Promise][string:Then]
Promise.Promise_Then = function(self, OnFulfilled, OnRejected)
  local NewPromise = Promise:NewIns(function(resolve, reject)
    self:_Handle(OnFulfilled, OnRejected, resolve, reject)
  end)
  return NewPromise
end

-- Original source @Promise.lua, lines 129-131.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnRejecteds][number:1].<upvalue:resolve>.<upvalue:self>[string:Excutor]
Promise.fPreEnterGame_OnRejecteds_Excutor = function(resolve, reject)
  self:_Handle(OnFulfilled, OnRejected, resolve, reject)
end

-- Original source @Promise.lua, lines 136-153.
-- First live path: PRIMARY._G[string:Promise][string:Resolve]
Promise.Promise_Resolve__L136_153 = function(self, args)
  if self.Status == PENDING then
    if IsThenable(args) then
      args:Then(function(...)
        self:Resolve(...)
      end, function(...)
        self:Reject(...)
      end)
      return
    end
    self.Status = FULFILLED
    self.Value = args
    for key, value in pairs(self.OnFulilledFuns) do
      value(args)
    end
  end
end

-- Original source @Promise.lua, lines 155-164.
-- First live path: PRIMARY._G[string:Promise][string:Reject]
Promise.Promise_Reject = function(self, reason)
  if self.Status == PENDING then
    self.Status = REJECTED
    self.Reason = reason
    for key, value in pairs(self.OnRejecteds) do
      value(reason)
    end
  end
end

-- Original source @Promise.lua, lines 166-172.
-- First live path: PRIMARY._G[string:Promise][string:Excute]
Promise.Promise_Excute = function(self)
  self.Excutor(function(args)
    self:Resolve(args)
  end, function(reason)
    self:Reject(reason)
  end)
end

-- Original source @Promise.lua, lines 167-169.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnRejecteds][number:1].<upvalue:resolve>
Promise.MatchServer_fPreEnterGame_OnRejecteds__L167_169 = function(args)
  self:Resolve(args)
end

-- Original source @Promise.lua, lines 169-171.
-- First live path: PRIMARY._G[string:Server][string:MatchServer][string:_fPreEnterGame].<upvalue:(*no name)>.<upvalue:callback>.<upvalue:(*no name)>.<upvalue:(*no name)>[string:OnRejecteds][number:1].<upvalue:reject>
Promise.MatchServer_fPreEnterGame_OnRejecteds__L169_171 = function(reason)
  self:Reject(reason)
end

return Promise
