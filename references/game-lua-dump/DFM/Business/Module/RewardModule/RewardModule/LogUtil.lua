-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.RewardModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenRewardPanel].<upvalue:loginfo>
RewardModule.OpenRewardPanel = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardModule][string:OpenRewardSceneView].<upvalue:logerror>
RewardModule.OpenRewardSceneView = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return RewardModule
