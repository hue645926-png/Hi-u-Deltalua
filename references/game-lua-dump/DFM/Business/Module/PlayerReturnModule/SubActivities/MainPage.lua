-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage
-- Debug sources: @MainPage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MainPage = {}

-- Original source @MainPage.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:GetType]
MainPage.GetType = function(self)
  return ReturnActivityType.ReturnActivityTypeMainPage
end

-- Original source @MainPage.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:GetVOEventNameWhenFirstEnter]
MainPage.GetVOEventNameWhenFirstEnter = function(self)
  return nil
end

-- Original source @MainPage.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:GetSubPanelNavID]
MainPage.GetSubPanelNavID = function(self)
  return UIName2ID.PlayerReturnMainTips
end

-- Original source @MainPage.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:IsFinished]
MainPage.IsFinished = function(self)
  local signIn = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeAttend, self.armedForceMode)
  local task = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeNormalTask, self.armedForceMode)
  local newContent = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeNewContent, self.armedForceMode)
  local dailyMatch = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeFight, self.armedForceMode)
  return signIn:IsFinished() and task:IsFinished() and newContent:IsFinished() and dailyMatch:IsFinished()
end

-- Original source @MainPage.lua, lines 34-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:SetPlayerReturnClickEntrance]
MainPage.SetPlayerReturnClickEntrance = function(self, bClicked)
  local data = self:GetJsonStorage()
  data.PlayerReturnClickEntrance[self:GetArmedForceMode()] = bClicked
  self:SetJsonStorage(data)
end

-- Original source @MainPage.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.SubActivities.MainPage][string:GetPlayerReturnClickEntrance]
MainPage.GetPlayerReturnClickEntrance = function(self)
  local data = self:GetJsonStorage()
  return data.PlayerReturnClickEntrance[self:GetArmedForceMode()] == true
end

return MainPage
