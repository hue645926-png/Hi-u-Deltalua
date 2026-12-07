-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpRouteModule.JumpRouteModule
-- Debug sources: @JumpRouteModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpRouteModule = {}

-- Original source @JumpRouteModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:OnInitModule]
JumpRouteModule.OnInitModule = function(self)
end

-- Original source @JumpRouteModule.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:OnGameFlowChangeLeave]
JumpRouteModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @JumpRouteModule.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:GetJumpRouteInfo]
JumpRouteModule.GetJumpRouteInfo = function(self, moduleName, rewardId)
  return JumpRouteLogic.GetJumpRouteInfo(moduleName, rewardId)
end

-- Original source @JumpRouteModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:GetRewardDisplayType]
JumpRouteModule.GetRewardDisplayType = function(self, moduleName, rewardId)
  return JumpRouteLogic.GetRewardDisplayType(moduleName, rewardId)
end

-- Original source @JumpRouteModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:IsDisplayReward]
JumpRouteModule.IsDisplayReward = function(self, moduleName, rewardId)
  return JumpRouteLogic.IsDisplayReward(moduleName, rewardId)
end

-- Original source @JumpRouteModule.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:FiltterDataByDisplayType]
JumpRouteModule.FiltterDataByDisplayType = function(moduleName, fGetIdFunc, dataList)
  return JumpRouteLogic.FiltterDataByDisplayType(moduleName, fGetIdFunc, dataList)
end

-- Original source @JumpRouteModule.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpRouteModule.JumpRouteModule][string:SetBtnAndTipsInfo]
JumpRouteModule.SetBtnAndTipsInfo = function(jumpRouteInfo, wtBtnWidget, wtTipsWidget)
  return JumpRouteLogic.SetBtnAndTipsInfo(jumpRouteInfo, wtBtnWidget, wtTipsWidget)
end

return JumpRouteModule
