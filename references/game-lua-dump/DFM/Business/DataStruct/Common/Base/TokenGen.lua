-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.TokenGen
-- Debug source: @TokenGen.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/TokenGen.lua
-- Native chunk: module_bytecode/000039_TokenGen.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local TokenGen = {}

function TokenGen.New()
  local obj = setmetatable({}, {__index = TokenGen})
  obj:Init()
  return obj
end

function TokenGen:Init()
  self._next = 1
end

local GlobalTokenGen = TokenGen.New()

function TokenGen:Get()
  if not self then
    return GlobalTokenGen:Get()
  end
  local result = self._next
  self._next = self._next + 1
  return result
end

function TokenGen:SetNext(next)
  self._next = next
end

function TokenGen.NewF()
  local tokenGen = TokenGen.New()
  return function()
    return tokenGen:Get()
  end
end

return TokenGen
