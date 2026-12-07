-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaCreateUI.LuaPreprocessUIGlobalConst
-- Debug sources: @LuaPreprocessUIGlobalConst.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPreprocessUIGlobalConst = {}

-- Original source @LuaPreprocessUIGlobalConst.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaPreprocessUIGlobalConst][string:GetConfigByUIId]
LuaPreprocessUIGlobalConst.GetConfigByUIId = function(uiId)
  local uiName = UIName2ID.GetNameByID(uiId)
  if not uiName then
    return nil
  end
  return LuaPreprocessUIConfig.allSettings[uiName]
end

return LuaPreprocessUIGlobalConst
