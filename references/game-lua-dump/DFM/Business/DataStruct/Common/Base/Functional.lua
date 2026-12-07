-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Functional
-- Debug source: @Functional.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Functional.lua
-- Native chunk: module_bytecode/000031_Functional.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Functional = {}
local Safe = require("DFM.Business.DataStruct.Common.Base.Safe")
local Callback = require("DFM.Business.DataStruct.Common.Base.Callback")
Functional.arg = Callback.arg
Functional.vararg = Callback.vararg
Functional.fixed = Callback.fixed
local FunctionObject = {}
Functional.FunctionObject = FunctionObject

function FunctionObject.New(func)
  local obj = setmetatable({}, {
    __index = FunctionObject,
    __call = FunctionObject.__call
  })
  obj.func = func
  return obj
end

local F = FunctionObject.New

function FunctionObject.Value(v)
  local obj = setmetatable({}, {
    __index = FunctionObject,
    __call = FunctionObject.__call
  })
  
  function obj.func()
    return v
  end
  
  return obj
end

local Fv = FunctionObject.Value

function FunctionObject:__call(...)
  if self.func then
    return self.func(...)
  end
end

function FunctionObject:Eq(fValue)
  return F(function(...)
    return self(...) == fValue(...)
  end)
end

function FunctionObject:Neq(fValue)
  return F(function(...)
    return self(...) ~= fValue(...)
  end)
end

function FunctionObject:GreaterThan(fValue)
  return F(function(...)
    return self(...) > fValue(...)
  end)
end

function FunctionObject:GreaterEq(fValue)
  return F(function(...)
    return self(...) >= fValue(...)
  end)
end

function FunctionObject:LessThan(fValue)
  return F(function(...)
    return self(...) < fValue(...)
  end)
end

function FunctionObject:LessEq(fValue)
  return F(function(...)
    return self(...) <= fValue(...)
  end)
end

function FunctionObject:Exist()
  return self:Neq(nil)
end

function FunctionObject:NotExist()
  return self:Eq(nil)
end

function FunctionObject:Then(nextFunc)
  return F(function(...)
    return nextFunc(self(...))
  end)
end

function FunctionObject:If(fIf, fElse)
  return F(function(...)
    if self(...) then
      return fIf ~= nil and fIf(...) or nil
    else
      return fElse ~= nil and fElse(...) or nil
    end
  end)
end

function FunctionObject:Args(...)
  local fParams = {
    ...
  }
  return F(function(...)
    local inParams = {
      ...
    }
    local callParams = {
      ...
    }
    for pos, fParam in pairs(fParams) do
      if fParam ~= nil then
        callParams[pos] = fParam(table.unpack(inParams))
      end
    end
    return self(table.unpack(callParams))
  end)
end

function FunctionObject:And(otherFunc)
  return F(function(...)
    return self(...) and otherFunc(...)
  end)
end

function FunctionObject:Or(otherFunc)
  return F(function(...)
    return self(...) and otherFunc(...)
  end)
end

function FunctionObject:Add(otherFunc)
  return F(function(...)
    return self(...) + otherFunc(...)
  end)
end

function FunctionObject:Sub(otherFunc)
  return F(function(...)
    return self(...) - otherFunc(...)
  end)
end

function FunctionObject:Mul(otherFunc)
  return F(function(...)
    return self(...) * otherFunc(...)
  end)
end

function FunctionObject:Div(otherFunc)
  return F(function(...)
    return self(...) / otherFunc(...)
  end)
end

function FunctionObject:Mod(otherFunc)
  return F(function(...)
    return self(...) % otherFunc(...)
  end)
end

function FunctionObject:Getf(indexFunc)
  return F(function(...)
    return self(...)[indexFunc(...)]
  end)
end

function FunctionObject:Idxf(tableFunc)
  return F(function(...)
    return tableFunc(...)[self(...)]
  end)
end

function FunctionObject:Get(index)
  return F(function(...)
    return self(...)[index]
  end)
end

function FunctionObject:From(table)
  return F(function(...)
    return table[self(...)]
  end)
end

function FunctionObject:FixParams(...)
  local fixedParams = {
    ...
  }
  return F(function(...)
    local params = {
      ...
    }
    for pos, param in pairs(fixedParams) do
      params[pos] = param
    end
    return self(table.unpack(params))
  end)
end

function FunctionObject:Variant(...)
  return F(Callback.MakeCallback(self, ...))
end

function Functional.ForEachKey(t, f)
  for k in pairs(t) do
    f(k)
  end
end

function Functional.ForEachValue(t, f)
  for k, v in pairs(t) do
    f(v)
  end
end

function Functional.ForEachPair(t, f)
  for k, v in pairs(t) do
    f(k, v)
  end
end

function Functional.And(fA, fB)
  return F(function(...)
    return fA(...) and fB(...)
  end)
end

function Functional.Equal(value)
  return F(function(x)
    return x == value
  end)
end

function Functional.Neq(value)
  return F(function(x)
    return x ~= value
  end)
end

function Functional.Not(f)
  return F(function(...)
    return not f(...)
  end)
end

function Functional.Or(fA, fB)
  return F(function(...)
    return fA(...) or fB(...)
  end)
end

function Functional.Comb(fA, fB, fComb)
  return F(function(...)
    return fComb(fA(...), fB(...))
  end)
end

function Functional.FParam(f, fParam, ...)
  local fParams = {
    fParam,
    ...
  }
  return F(function(...)
    local inParams = {
      ...
    }
    local callParams = {
      ...
    }
    for pos, fParam in ipairs(fParams) do
      if fParam ~= nil then
        callParams[pos] = fParam(table.unpack(inParams))
      end
    end
    return f(table.unpack(callParams))
  end)
end

function Functional.Chain(fFirst, fThen, ...)
  local fList = {
    fFirst,
    fThen,
    ...
  }
  return F(function(...)
    local data = {
      ...
    }
    for idx, f in ipairs(fList) do
      data = {
        f(table.unpack(data))
      }
    end
    return table.unpack(data)
  end)
end

function Functional.Get(path, ...)
  return F(Safe.MakeGetter(path, ...))
end

function Functional.Set(path, ...)
  return F(Safe.MakeSetter(path, ...))
end

function Functional.Idx(table)
  return F(function(path, ...)
    return Safe.SafeGetter(table, Safe.MakePathTable(path, ...))
  end)
end

function Functional.If(fCond, optfDo, optfElse)
  return F(function(...)
    if fCond(...) then
      if optfDo then
        return optfDo(...)
      end
    elseif optfElse then
      return optfElse(...)
    end
  end)
end

function Functional.Call(f, ...)
  local args = {
    ...
  }
  return F(function()
    return f(table.unpack(args))
  end)
end

function Functional.Do(fA, fB, ...)
  local doList = {
    fA,
    fB,
    ...
  }
  return F(function(...)
    for _, f in ipairs(doList) do
      if f then
        f(...)
      end
    end
  end)
end

function Functional.HighFrequencyFilter(fExec, tMinIntervalSec, optOnFiltered)
  local lastExecTime = 0
  return F(function(...)
    local now = os.clock()
    local lastInterval = now - lastExecTime
    if lastInterval < tMinIntervalSec and optOnFiltered then
      return optOnFiltered(tMinIntervalSec, lastInterval)
    end
    lastExecTime = now
    return fExec(...)
  end)
end

function Functional.IsCallable(x)
  if type(x) == "function" then
    return true
  end
  local mt = getmetatable(x)
  if not mt then
    return false
  end
  return mt.__call ~= nil
end

Functional.V = Functional.FunctionObject.Value
Functional.F = Functional.FunctionObject.New
Functional.Input = F(function(...)
  return ...
end)
setmetatable(Functional, {
  __call = Functional.F
})
return Functional
