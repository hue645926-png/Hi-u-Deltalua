-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecruitModule.RecruitModule
-- Debug sources: @RecruitModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitModule = {}

-- Original source @RecruitModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:Ctor]
RecruitModule.Ctor = function(self)
end

-- Original source @RecruitModule.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:OnInitModule]
RecruitModule.OnInitModule = function(self)
  RecruitLogic.SetFirstTimeOpenRecruitmentPanel(true)
  RecruitLogic.SetHasFilteredRecruitment(false)
  RecruitLogic.SetIsRecruiting(false)
  RecruitEventLogic.AddLobbyListeners()
  self._CoTaskManager = CoTaskManager:NewIns()
end

-- Original source @RecruitModule.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:OnDestroyModule]
RecruitModule.OnDestroyModule = function(self)
  self._CoTaskManager:StopAllCoroutines()
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
  RecruitEventLogic.RemoveLobbyListeners()
end

-- Original source @RecruitModule.lua, lines 50-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:OnGameFlowChangeLeave]
RecruitModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      self:StopRecruitment()
    end
    RecruitLogic.SetHasFilteredRecruitment(false)
    RecruitLogic.ClearAllRecommendFilterData()
    RecruitLogic.ClearAllPublishFilterData()
    RecruitLogic.SetRecruitmentList(nil)
    RecruitLogic.SetMiniChatRecruitmentList(nil)
    RecruitLogic.SetAppendedMiniChatRecruitmentList(nil)
    RecruitLogic.SetLastRecommendListInfo(nil)
    RecruitLogic.SetLastMiniChatIndex(nil)
  end
end

-- Original source @RecruitModule.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:OnLoadingLogin2Frontend]
RecruitModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @RecruitModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:ShowMainPanel]
RecruitModule.ShowMainPanel = function(self, tabIndex)
  return RecruitLogic.ShowMainPanelProcess(tabIndex)
end

-- Original source @RecruitModule.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:CloseMainPanel]
RecruitModule.CloseMainPanel = function(self)
  return RecruitLogic.CloseMainPanelProcess()
end

-- Original source @RecruitModule.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:IsRecruiting]
RecruitModule.IsRecruiting = function(self)
  return RecruitLogic.IsRecruiting()
end

-- Original source @RecruitModule.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:StopRecruitment]
RecruitModule.StopRecruitment = function(self)
  if self:IsRecruiting() == true then
    RecruitLogic.StopRecruitment()
  end
end

-- Original source @RecruitModule.lua, lines 108-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:StopRecruitmentAndExitTeam]
RecruitModule.StopRecruitmentAndExitTeam = function(self)
  local fCallbackIns = CreateCallBack(function(self)
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam()
    end
  end, self)
  if self:IsRecruiting() == true then
    RecruitLogic.StopRecruitment(fCallbackIns)
  else
    fCallbackIns()
  end
end

-- Original source @RecruitModule.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:GetRecruitmentList]
RecruitModule.GetRecruitmentList = function(self)
  return RecruitLogic.GetRecruitmentList()
end

-- Original source @RecruitModule.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:GetMiniChatRecruitmentList]
RecruitModule.GetMiniChatRecruitmentList = function(self)
  return RecruitLogic.GetMiniChatRecruitmentList()
end

-- Original source @RecruitModule.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:GetAppendedMiniChatRecruitmentList]
RecruitModule.GetAppendedMiniChatRecruitmentList = function(self)
  return RecruitLogic.GetAppendedMiniChatRecruitmentList()
end

-- Original source @RecruitModule.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:LoadMiniChatRecruitment]
RecruitModule.LoadMiniChatRecruitment = function(self, bNeedReset)
  RecruitLogic.LoadMiniChatRecruitment(bNeedReset)
end

-- Original source @RecruitModule.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:LabelIDToOrderList]
RecruitModule.LabelIDToOrderList = function(self, LabelIDGroups)
  return RecruitLogic.LabelIDToOrderList(LabelIDGroups)
end

-- Original source @RecruitModule.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:OpenTeamCodePop]
RecruitModule.OpenTeamCodePop = function(self)
  RecruitLogic.OpenTeamCodePop()
end

-- Original source @RecruitModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:GetLastTeamCodeInfo]
RecruitModule.GetLastTeamCodeInfo = function(self)
  return RecruitLogic.GetLastTeamCodeInfo()
end

-- Original source @RecruitModule.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:SharedTeamCode]
RecruitModule.SharedTeamCode = function(self, bCopy, callBack)
  RecruitLogic.SharedTeamCode(bCopy, callBack)
end

-- Original source @RecruitModule.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:SharedRoomCode]
RecruitModule.SharedRoomCode = function(self, bCopy, callBack)
  RecruitLogic.SharedRoomCode(bCopy, callBack)
end

-- Original source @RecruitModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:RegisterTimerHandle]
RecruitModule.RegisterTimerHandle = function(self, key, time, count, callBack, caller)
  RecruitLogic.RegisterTimerHandle(key, time, count, callBack, caller)
end

-- Original source @RecruitModule.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:UnRegisterTimerHandle]
RecruitModule.UnRegisterTimerHandle = function(self, keyList)
  RecruitLogic.UnRegisterTimerHandle(keyList)
end

-- Original source @RecruitModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:CheckTimerHandleExistByKey]
RecruitModule.CheckTimerHandleExistByKey = function(self, key)
  return RecruitLogic.CheckTimerHandleExistByKey(key)
end

-- Original source @RecruitModule.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:GetIsFromSOLChallengeActivity]
RecruitModule.GetIsFromSOLChallengeActivity = function(self)
  return Module.Recruit.Field:GetIsFromSOLChallengeActivity()
end

-- Original source @RecruitModule.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitModule][string:SetIsFromSOLChallengeActivity]
RecruitModule.SetIsFromSOLChallengeActivity = function(self, isFromSOLChallengeActivity)
  Module.Recruit.Field:SetIsFromSOLChallengeActivity(isFromSOLChallengeActivity)
end

return RecruitModule
