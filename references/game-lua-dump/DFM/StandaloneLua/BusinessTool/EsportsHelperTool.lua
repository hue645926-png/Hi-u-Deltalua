-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.EsportsHelperTool
-- Debug sources: @EsportsHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsHelperTool = {}

-- Original source @EsportsHelperTool.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentActiveTasksProto].<upvalue:_GetProto>
EsportsHelperTool.GetShopTournamentActiveTasksProto = function(tbl, id)
  if id == nil or tbl == nil then
    return {}
  end
  return tbl[tostring(id)] or tbl[id] or {}
end

-- Original source @EsportsHelperTool.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentBaseId].<upvalue:_HasProto>
EsportsHelperTool.IsShopTournamentBaseId = function(tbl, id)
  return next(_GetProto(tbl, id)) ~= nil
end

-- Original source @EsportsHelperTool.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentBase]
EsportsHelperTool.GetAllShopTournamentBase = function()
  return ShopTournamentBaseTable
end

-- Original source @EsportsHelperTool.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentBaseProto]
EsportsHelperTool.GetShopTournamentBaseProto = function(id)
  return _GetProto(ShopTournamentBaseTable, id)
end

-- Original source @EsportsHelperTool.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentBaseId]
EsportsHelperTool.IsShopTournamentBaseId__L68_70 = function(id)
  return _HasProto(ShopTournamentBaseTable, id)
end

-- Original source @EsportsHelperTool.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentTeam]
EsportsHelperTool.GetAllShopTournamentTeam = function()
  return ShopTournamentTeamTable
end

-- Original source @EsportsHelperTool.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentTeamProto]
EsportsHelperTool.GetShopTournamentTeamProto = function(teamId)
  return _GetProto(ShopTournamentTeamTable, teamId)
end

-- Original source @EsportsHelperTool.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentTeamId]
EsportsHelperTool.IsShopTournamentTeamId = function(teamId)
  return _HasProto(ShopTournamentTeamTable, teamId)
end

-- Original source @EsportsHelperTool.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentSchedule]
EsportsHelperTool.GetAllShopTournamentSchedule = function()
  return ShopTournamentScheduleTable
end

-- Original source @EsportsHelperTool.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentScheduleProto]
EsportsHelperTool.GetShopTournamentScheduleProto = function(scheduleId)
  return _GetProto(ShopTournamentScheduleTable, scheduleId)
end

-- Original source @EsportsHelperTool.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentScheduleId]
EsportsHelperTool.IsShopTournamentScheduleId = function(scheduleId)
  return _HasProto(ShopTournamentScheduleTable, scheduleId)
end

-- Original source @EsportsHelperTool.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentScheduleBaseLine]
EsportsHelperTool.GetAllShopTournamentScheduleBaseLine = function()
  return ShopTournamentScheduleBaseLineTable
end

-- Original source @EsportsHelperTool.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentScheduleBaseLineProto]
EsportsHelperTool.GetShopTournamentScheduleBaseLineProto = function(scheduleId)
  return _GetProto(ShopTournamentScheduleBaseLineTable, scheduleId)
end

-- Original source @EsportsHelperTool.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentScheduleBaseLineId]
EsportsHelperTool.IsShopTournamentScheduleBaseLineId = function(scheduleId)
  return _HasProto(ShopTournamentScheduleBaseLineTable, scheduleId)
end

-- Original source @EsportsHelperTool.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentGuessOption]
EsportsHelperTool.GetAllShopTournamentGuessOption = function()
  return ShopTournamentGuessOptionTable
end

-- Original source @EsportsHelperTool.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentGuessOptionProto]
EsportsHelperTool.GetShopTournamentGuessOptionProto = function(guessOptionId)
  return _GetProto(ShopTournamentGuessOptionTable, guessOptionId)
end

-- Original source @EsportsHelperTool.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentGuessOptionId]
EsportsHelperTool.IsShopTournamentGuessOptionId = function(guessOptionId)
  return _HasProto(ShopTournamentGuessOptionTable, guessOptionId)
end

-- Original source @EsportsHelperTool.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentExchange]
EsportsHelperTool.GetAllShopTournamentExchange = function()
  return ShopTournamentExchangeTable
end

-- Original source @EsportsHelperTool.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentExchangeProto]
EsportsHelperTool.GetShopTournamentExchangeProto = function(exchangeId)
  return _GetProto(ShopTournamentExchangeTable, exchangeId)
end

-- Original source @EsportsHelperTool.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentExchangeId]
EsportsHelperTool.IsShopTournamentExchangeId = function(exchangeId)
  return _HasProto(ShopTournamentExchangeTable, exchangeId)
end

-- Original source @EsportsHelperTool.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentBadgeExchange]
EsportsHelperTool.GetAllShopTournamentBadgeExchange = function()
  return ShopTournamentBadgeExchangeTable
end

-- Original source @EsportsHelperTool.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentBadgeExchangeProto]
EsportsHelperTool.GetShopTournamentBadgeExchangeProto = function(exchangeId)
  return _GetProto(ShopTournamentBadgeExchangeTable, exchangeId)
end

-- Original source @EsportsHelperTool.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentBadgeExchangeId]
EsportsHelperTool.IsShopTournamentBadgeExchangeId = function(exchangeId)
  return _HasProto(ShopTournamentBadgeExchangeTable, exchangeId)
end

-- Original source @EsportsHelperTool.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetAllShopTournamentActiveTasks]
EsportsHelperTool.GetAllShopTournamentActiveTasks = function()
  return ShopTournamentActiveTasksTable
end

-- Original source @EsportsHelperTool.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:GetShopTournamentActiveTasksProto]
EsportsHelperTool.GetShopTournamentActiveTasksProto__L209_211 = function(exchangeId)
  return _GetProto(ShopTournamentActiveTasksTable, exchangeId)
end

-- Original source @EsportsHelperTool.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.EsportsHelperTool][string:IsShopTournamentActiveTasksId]
EsportsHelperTool.IsShopTournamentActiveTasksId = function(exchangeId)
  return _HasProto(ShopTournamentActiveTasksTable, exchangeId)
end

return EsportsHelperTool
