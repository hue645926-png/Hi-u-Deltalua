-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaMemory.LuaVMProtoOpter
-- Debug sources: @LuaVMProtoOpter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaVMProtoOpter = {}

-- Original source @LuaVMProtoOpter.lua, lines 6-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaVMProtoOpter][string:PageoutToGame]
LuaVMProtoOpter.PageoutToGame = function()
  local isPageoutToGame = LuaVMProtoOpter.IsPageoutToGame()
  logerror("LuaVMProtoOpter.PageoutToGame, isPageoutToGame", isPageoutToGame)
  if not isPageoutToGame then
    return
  end
  local loadedprotos = package.loadedproto
  if loadedprotos == nil then
    return
  end
  local count = table.getrawsize(loadedprotos)
  local temp_table = Facade.LocalTObjectAllocerManager:Relloc(count)
  for k, v in pairs(loadedprotos) do
    local isInWhitelist = LuaVMProtoWhitelist.ToGame[k]
    if isInWhitelist ~= true then
      table.insert(temp_table, k)
    end
  end
  logerror("LuaVMProtoOpter.PageoutToGame", count, table.getrawsize(temp_table))
  for k, v in pairs(temp_table) do
    __protopageout(v)
  end
  Facade.LocalTObjectAllocerManager:Free(temp_table)
end

-- Original source @LuaVMProtoOpter.lua, lines 39-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaMemory.LuaVMProtoOpter][string:IsPageoutToGame]
LuaVMProtoOpter.IsPageoutToGame = function()
  return false
end

return LuaVMProtoOpter
