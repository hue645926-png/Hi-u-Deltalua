-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AchievementModule.Logic.AchievementLogic
-- Debug source: @AchievementLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AchievementModule/Logic/AchievementLogic.lua
-- Native chunk: module_bytecode/000151_AchievementLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAchievement)
local UDFMAchievementsManager = import("DFMAchievementsManager")
local DFMAchievementsManager = UDFMAchievementsManager.Get(GetWorld())
local AchievementLogic = {}
local PlatformAchievementOverrides = {
  [1018] = function(playerInfo, gameMode)
    if gameMode ~= "SOL" then
      return false
    end
    local endGame = playerInfo.end_game
    if not endGame then
      loginfo("PlatformAchievementOverride [1018]: end_game is nil, skip")
      return false
    end
    local carryOutProfitPrice = endGame.carry_out_profit_price or 0
    local costPrice = endGame.cost_price or 0
    local totalPrice = carryOutProfitPrice + costPrice
    loginfo(string.format("PlatformAchievementOverride [1018]: carry_out_profit_price = %d, cost_price = %d,threshold = 1000000", carryOutProfitPrice, costPrice))
    return 1000000 < carryOutProfitPrice
  end,
  [1045] = function(playerInfo, gameMode)
    if gameMode ~= "TDM" then
      return false
    end
    local killPlayerCount = playerInfo.kill_player_count or 0
    local killAiCount = playerInfo.kill_ai_count or 0
    local totalKills = killPlayerCount + killAiCount
    loginfo(string.format("PlatformAchievementOverride [1045]: kill_player_count = %d, kill_ai_count = %d, total = %d, threshold = 50", killPlayerCount, killAiCount, totalKills))
    return 50 <= totalKills
  end
}

function AchievementLogic.HasPlatformAchievementOverride(AchievementID)
  return PlatformAchievementOverrides[AchievementID] ~= nil
end

function AchievementLogic.ProcessPlatformAchievementOverrides(playerInfo, gameMode)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  for achievementID, overrideFunc in pairs(PlatformAchievementOverrides) do
    local success, result = pcall(overrideFunc, playerInfo, gameMode)
    if not success then
      logerror(string.format("PlatformAchievementOverride error for ID %s: %s", tostring(achievementID), tostring(result)))
    elseif result == true then
      AchievementLogic.GrantPlatformAchievement(achievementID, 100)
    end
  end
end

function AchievementLogic.DoSomeThingProcess(...)
end

function AchievementLogic.ShowMainPanelProcess(...)
end

function AchievementLogic.OnMainPanelCreateFinished(uiIns)
  Module.Achievement.Field:SetMainPanel(uiIns)
end

function AchievementLogic.CloseMainPanelProcess()
end

function AchievementLogic.AddListener()
  if IsPS5Family() or IsXboxSeries() then
    Module.Login.Config.Events.evtOnLoginSuccess:AddListener(AchievementLogic._OnLoginSuccess)
  end
end

function AchievementLogic.RemoveListener()
  if IsPS5Family() or IsXboxSeries() then
    Module.Login.Config.Events.evtOnLoginSuccess:RemoveAllListener()
  end
end

function AchievementLogic._OnLoginSuccess()
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  loginfo("AchievementLogic._OnLoginSuccess")
  if DFMAchievementsManager then
    DFMAchievementsManager:OnLoginCompleted()
  end
end

function AchievementLogic.GrantPlatformAchievement(AchievementID, Progress)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if DFMAchievementsManager then
    DFMAchievementsManager:GrantAchievement(AchievementID, Progress)
  else
    logerror("DFMAchievementsManager is nil")
  end
end

return AchievementLogic
