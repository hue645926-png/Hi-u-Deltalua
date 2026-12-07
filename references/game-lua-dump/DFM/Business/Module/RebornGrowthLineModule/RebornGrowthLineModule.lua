-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule
-- Debug sources: @RebornGrowthLineModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowthLineModule = {}

-- Original source @RebornGrowthLineModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:Ctor]
RebornGrowthLineModule.Ctor = function(self)
end

-- Original source @RebornGrowthLineModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:OnInitModule]
RebornGrowthLineModule.OnInitModule = function(self)
  RebornGrowthLineEventLogic.AddListeners()
end

-- Original source @RebornGrowthLineModule.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:OnDestroyModule]
RebornGrowthLineModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
  RebornGrowthLineEventLogic.RemoveListeners()
end

-- Original source @RebornGrowthLineModule.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:OnGameFlowChangeLeave]
RebornGrowthLineModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @RebornGrowthLineModule.lua, lines 64-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:OnLoadingLogin2Frontend]
RebornGrowthLineModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @RebornGrowthLineModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:ShowMainPanel]
RebornGrowthLineModule.ShowMainPanel = function(self, ...)
  return RebornGrowthLineLogic.ShowMainPanelProcess(...)
end

-- Original source @RebornGrowthLineModule.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:CloseMainPanel]
RebornGrowthLineModule.CloseMainPanel = function(self)
  return RebornGrowthLineLogic.CloseMainPanelProcess()
end

-- Original source @RebornGrowthLineModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:DoSomeThing]
RebornGrowthLineModule.DoSomeThing = function(self, ...)
  return RebornGrowthLineLogic.DoSomeThingProcess(...)
end

-- Original source @RebornGrowthLineModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetBossSaeedLevelRow]
RebornGrowthLineModule.GetBossSaeedLevelRow = function(self, level)
  return RebornGrowthLineLogic.GetBossSaeedLevelRow(level)
end

-- Original source @RebornGrowthLineModule.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetLevelRowByMajorLevel]
RebornGrowthLineModule.GetLevelRowByMajorLevel = function(self, majorLevel)
  return RebornGrowthLineLogic.GetLevelRowByMajorLevel(majorLevel)
end

-- Original source @RebornGrowthLineModule.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetBossInfoById]
RebornGrowthLineModule.GetBossInfoById = function(self, bossId)
  return RebornGrowthLineLogic.GetBossInfoById(bossId)
end

-- Original source @RebornGrowthLineModule.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetQuestPrerequestName]
RebornGrowthLineModule.GetQuestPrerequestName = function(self)
  return RebornGrowthLineLogic.GetQuestPrerequestName()
end

-- Original source @RebornGrowthLineModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetCurLevelInfo]
RebornGrowthLineModule.GetCurLevelInfo = function(self)
  return RebornGrowthLineLogic.GetCurLevelInfo()
end

-- Original source @RebornGrowthLineModule.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetBossBGImg]
RebornGrowthLineModule.GetBossBGImg = function(self, bossId, isUnlocked)
  return RebornGrowthLineLogic.GetBossBGImg(bossId, isUnlocked)
end

-- Original source @RebornGrowthLineModule.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GetBossUpgradeAudioRowByMajorId]
RebornGrowthLineModule.GetBossUpgradeAudioRowByMajorId = function(self, majorId)
  return RebornGrowthLineLogic.GetBossUpgradeAudioRowByMajorId(majorId)
end

-- Original source @RebornGrowthLineModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:GenItemsByRewardInfo]
RebornGrowthLineModule.GenItemsByRewardInfo = function(self, rewardInfo)
  return RebornGrowthLineLogic.GenItemsByRewardInfo(rewardInfo)
end

-- Original source @RebornGrowthLineModule.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:ReceiveAwards]
RebornGrowthLineModule.ReceiveAwards = function(self)
  return RebornGrowthLineLogic.ReceiveAwards()
end

-- Original source @RebornGrowthLineModule.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:PlayArchiveAudio]
RebornGrowthLineModule.PlayArchiveAudio = function(self, voiceData)
  RebornGrowthLineLogic.PlayArchiveAudio(voiceData)
end

-- Original source @RebornGrowthLineModule.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:IsAudioPlaying]
RebornGrowthLineModule.IsAudioPlaying = function(self, voiceData)
  return RebornGrowthLineLogic.IsAudioPlaying(voiceData)
end

-- Original source @RebornGrowthLineModule.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.RebornGrowthLineModule][string:StopArchiveAudio]
RebornGrowthLineModule.StopArchiveAudio = function(self)
  RebornGrowthLineLogic.StopArchiveAudio()
end

return RebornGrowthLineModule
