-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ImportHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ImportHelper = {}

-- Original source @ImportHelper.lua, lines 13-19.
-- First live path: PRIMARY._G[string:import]
ImportHelper.import = function(className)
  if _WITH_EDITOR == 1 then
    return ImportHelper.importClassEditorOnlyV1(className)
  else
    return ImportHelper.importClassStandalone(className)
  end
end

-- Original source @ImportHelper.lua, lines 232-236.
-- First live path: PRIMARY._G[string:UE].<metatable>[string:__index]
ImportHelper.UE_index = function(t, libName)
  local lib = import(libName)
  UE[libName] = lib
  return lib
end

return ImportHelper
