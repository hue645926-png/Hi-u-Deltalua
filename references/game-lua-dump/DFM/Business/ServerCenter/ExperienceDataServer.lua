-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ExperienceDataServer
-- Debug sources: @ExperienceDataServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExperienceDataServer = {}

-- Original source @ExperienceDataServer.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:OnDestroyServer].<upvalue:log>
ExperienceDataServer.OnDestroyServer = function(...)
  loginfo("[yixiaoguan]", "[ExperienceDataServer]", ...)
end

-- Original source @ExperienceDataServer.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:OnInitServer]
ExperienceDataServer.OnInitServer = function(self)
  log("ExperienceDataServer()")
  self._mapHeroId2ExperienceReason = {}
end

-- Original source @ExperienceDataServer.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:FetchServerData]
ExperienceDataServer.FetchServerData = function(self)
end

-- Original source @ExperienceDataServer.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:OnDestroyServer]
ExperienceDataServer.OnDestroyServer__L30_32 = function(self)
  log("OnDestroyServer()")
end

-- Original source @ExperienceDataServer.lua, lines 44-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:OnLoadingFrontend2Game]
ExperienceDataServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @ExperienceDataServer.lua, lines 48-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:UpdateExDataByItemId]
ExperienceDataServer.UpdateExDataByItemId = function(self, itemId, eExperienceReasonType)
  itemId = tonumber(itemId)
  eExperienceReasonType = setdefault(eExperienceReasonType, EExperienceReasonType.CoffeeNet)
  if itemId and ItemHelperTool.GetMainTypeById(itemId) == EItemType.Hero then
    self._mapHeroId2ExperienceReason[itemId] = eExperienceReasonType
  end
end

-- Original source @ExperienceDataServer.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:RemoveExDataByItemId]
ExperienceDataServer.RemoveExDataByItemId = function(self, itemId)
  itemId = tonumber(itemId)
  if itemId and ItemHelperTool.GetMainTypeById(itemId) == EItemType.Hero then
    self._mapHeroId2ExperienceReason[itemId] = nil
  end
end

-- Original source @ExperienceDataServer.lua, lines 67-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:IsExDataByItemId]
ExperienceDataServer.IsExDataByItemId = function(self, itemId)
  itemId = tonumber(itemId)
  if itemId and ItemHelperTool.GetMainTypeById(itemId) == EItemType.Hero then
    return self._mapHeroId2ExperienceReason[itemId] ~= nil
  end
end

-- Original source @ExperienceDataServer.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:GetExDataReasonByItemId]
ExperienceDataServer.GetExDataReasonByItemId = function(self, itemId)
  itemId = tonumber(itemId)
  if itemId and ItemHelperTool.GetMainTypeById(itemId) == EItemType.Hero then
    return self._mapHeroId2ExperienceReason[itemId]
  end
end

-- Original source @ExperienceDataServer.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ExperienceDataServer][string:ClearExDataByItemMainType]
ExperienceDataServer.ClearExDataByItemMainType = function(self, itemMainType)
  if itemMainType == EItemType.Hero then
    self._mapHeroId2ExperienceReason = {}
  end
end

return ExperienceDataServer
