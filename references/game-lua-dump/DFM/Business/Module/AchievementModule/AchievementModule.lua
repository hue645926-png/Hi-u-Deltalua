-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AchievementModule.AchievementModule
-- Debug source: @AchievementModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AchievementModule/AchievementModule.lua
-- Native chunk: module_bytecode/000149_AchievementModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAchievement)
local AchievementModule = class("AchievementModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local AchievementLogic = require("DFM.Business.Module.AchievementModule.Logic.AchievementLogic")
local AchievementEventLogic = require("DFM.Business.Module.AchievementModule.Logic.AchievementEventLogic")
local AchievementTable = Facade.TableManager:GetTable("Achievement")

function AchievementModule:Ctor()
end

function AchievementModule:OnInitModule()
  AchievementLogic.AddListener()
end

function AchievementModule:OnLoadModule()
end

function AchievementModule:OnUnloadModule()
end

function AchievementModule:OnDestroyModule()
  AchievementLogic.RemoveListener()
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

function AchievementModule:OnGameFlowChangeLeave(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

function AchievementModule:OnGameFlowChangeEnter(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

function AchievementModule:GetAchievementIconPathByID(id)
  local achievement = AchievementTable[id]
  if not achievement then
    return
  end
  return achievement.IconPath
end

function AchievementModule:GetAchievementTipByID(id)
  local achievement = AchievementTable[id]
  if not achievement then
    return
  end
  return achievement.Tips
end

function AchievementModule:GetAchievementDescByID(id)
  local achievement = AchievementTable[id]
  if not achievement then
    return
  end
  return achievement.Desc
end

function AchievementModule:GetAchievementLevelByID(id)
  local achievement = AchievementTable[id]
  if not achievement then
    return 3
  end
  return achievement.Level
end

function AchievementModule:GetAchievementOrderByID(id)
  local achievement = AchievementTable[id]
  if not achievement then
    loginfo("Invalid achievement ID " .. id)
    return 1
  end
  return achievement.Order
end

function AchievementModule:OnLoadingLogin2Frontend(gameFlowType)
end

function AchievementModule:OnLoadingGame2Frontend(gameFlowType)
end

function AchievementModule:OnLoadingFrontend2Game(gameFlowType)
end

function AchievementModule:ShowMainPanel(...)
  return AchievementLogic.ShowMainPanelProcess(...)
end

function AchievementModule:CloseMainPanel()
  return AchievementLogic.CloseMainPanelProcess()
end

function AchievementModule:DoSomeThing(...)
  return AchievementLogic.DoSomeThingProcess(...)
end

function AchievementModule:GetTable()
  return self.Field:GetTable()
end

function AchievementModule:GrantPlatformAchievement(AchievementID, Progress)
  AchievementLogic.GrantPlatformAchievement(AchievementID, Progress)
end

return AchievementModule
