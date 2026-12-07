-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Misc.DFMGlobalFunction
-- Debug source: @DFMGlobalFunction.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Misc/DFMGlobalFunction.lua
-- Native chunk: module_bytecode/000137_DFMGlobalFunction.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local Gid = 0

function GetGid()
  Gid = Gid + 1
  return Gid
end

function GreaterThanBetweenUInt64s(a, b)
  if a == b then
    return false
  end
  if a < 0 and 0 < b then
    return true
  end
  if 0 < a and b < 0 then
    return false
  end
  return b < a
end
