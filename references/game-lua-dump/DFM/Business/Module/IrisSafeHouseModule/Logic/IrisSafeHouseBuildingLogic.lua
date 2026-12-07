-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseBuildingLogic
-- Debug sources: @IrisSafeHouseBuildingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseBuildingLogic = {}

-- Original source @IrisSafeHouseBuildingLogic.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseBuildingLogic][string:AddListener]
IrisSafeHouseBuildingLogic.AddListener = function()
end

-- Original source @IrisSafeHouseBuildingLogic.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseBuildingLogic][string:_OnAreaUpgrade]
IrisSafeHouseBuildingLogic.OnAreaUpgrade = function(areaID)
  local areaInfo = Logic.GetAreaInfo(areaID)
  logwarning("IrisSafeHouseBuildingLogic._OnAreaUpgrade ", areaID, " ", areaInfo.areaName)
  USafeHouseGameplayDelegates.Get(GetGameInstance()):SafeHouseAreaLevelUp(areaInfo and tostring(areaInfo.areaName) or "")
end

-- Original source @IrisSafeHouseBuildingLogic.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseBuildingLogic][string:AreaNameToAreaID]
IrisSafeHouseBuildingLogic.AreaNameToAreaID = function(areaName)
end

-- Original source @IrisSafeHouseBuildingLogic.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseBuildingLogic][string:GetAreaInfo]
IrisSafeHouseBuildingLogic.GetAreaInfo = function(areaID)
end

return IrisSafeHouseBuildingLogic
