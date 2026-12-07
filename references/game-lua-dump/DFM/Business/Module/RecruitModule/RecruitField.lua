-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecruitModule.RecruitField
-- Debug sources: @RecruitField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitField = {}

-- Original source @RecruitField.lua, lines 11-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:Ctor]
RecruitField.Ctor = function(self)
  self._filterData = {}
  self._lastFilterData = {}
  self._refreshPendingTime = 0
  self._refreshTimerHandle = nil
  self._recruitmentLifeTime = 0
  self._recruitmentTimerHandle = nil
  self._SOLMaps = nil
  self._SOLTargets = nil
  self._MPMaps = nil
  self._bIsRecruiting = false
  self._bHasFilteredRecruitment = false
  self._lastRecommendListInfo = nil
  self._lastMiniChatIndex = nil
  self._recruitmentList = nil
  self._miniChatRecruitmentList = nil
  self._appendedMiniChatRecruitmentList = nil
  self._teamIdsRequireMic = nil
  self._bFirstTimeOpenRecruitmentPanel = true
  self._lastTeamID = 0
  self._lastTeamCode = 0
  self._lastTeamCodeExpireTime = 0
  self._timerHandleList = {}
  self._isFromSOLChallengeActivity = nil
end

-- Original source @RecruitField.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetIsRecruitVar]
RecruitField.SetIsRecruitVar = function(self, bRecruitVar)
end

-- Original source @RecruitField.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetIsRecruitVar]
RecruitField.GetIsRecruitVar = function(self)
end

-- Original source @RecruitField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetMainPanel]
RecruitField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @RecruitField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetMainPanel]
RecruitField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @RecruitField.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetFilterData]
RecruitField.SetFilterData = function(self, key, data)
  self._filterData[key] = data
end

-- Original source @RecruitField.lua, lines 88-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetFilterData]
RecruitField.GetFilterData = function(self, key)
  for keyName, data in pairs(self._filterData) do
    if keyName == key then
      return data
    end
  end
  return nil
end

-- Original source @RecruitField.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetLastFilterData]
RecruitField.SetLastFilterData = function(self, key, data)
  self._lastFilterData[key] = data
end

-- Original source @RecruitField.lua, lines 101-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetLastFilterData]
RecruitField.GetLastFilterData = function(self, key)
  for keyName, data in pairs(self._lastFilterData) do
    if keyName == key then
      return data
    end
  end
  return nil
end

-- Original source @RecruitField.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetRefreshPendingTime]
RecruitField.GetRefreshPendingTime = function(self)
  return self._refreshPendingTime or 0
end

-- Original source @RecruitField.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetRefreshPendingTime]
RecruitField.SetRefreshPendingTime = function(self, seconds)
  self._refreshPendingTime = seconds or 0
end

-- Original source @RecruitField.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetRefreshTimer]
RecruitField.GetRefreshTimer = function(self)
  return self._refreshTimerHandle
end

-- Original source @RecruitField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetRefreshTimer]
RecruitField.SetRefreshTimer = function(self, handle)
  self._refreshTimerHandle = handle
end

-- Original source @RecruitField.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetRecruitmentLifeTime]
RecruitField.GetRecruitmentLifeTime = function(self)
  return self._recruitmentLifeTime or 0
end

-- Original source @RecruitField.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetRecruitmentLifeTime]
RecruitField.SetRecruitmentLifeTime = function(self, seconds)
  self._recruitmentLifeTime = seconds or 0
end

-- Original source @RecruitField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetRecruitmentTimer]
RecruitField.GetRecruitmentTimer = function(self)
  return self._recruitmentTimerHandle
end

-- Original source @RecruitField.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetRecruitmentTimer]
RecruitField.SetRecruitmentTimer = function(self, handle)
  self._recruitmentTimerHandle = handle
end

-- Original source @RecruitField.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetSOLMaps]
RecruitField.GetSOLMaps = function(self)
  return self._SOLMaps
end

-- Original source @RecruitField.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetSOLMaps]
RecruitField.SetSOLMaps = function(self, SOLMaps)
  self._SOLMaps = SOLMaps
end

-- Original source @RecruitField.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetSOLTargets]
RecruitField.GetSOLTargets = function(self)
  return self._SOLTargets
end

-- Original source @RecruitField.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetSOLTargets]
RecruitField.SetSOLTargets = function(self, SOLTargets)
  self._SOLTargets = SOLTargets
end

-- Original source @RecruitField.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetMPMaps]
RecruitField.GetMPMaps = function(self)
  return self._MPMaps
end

-- Original source @RecruitField.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetMPMaps]
RecruitField.SetMPMaps = function(self, MPMaps)
  self._MPMaps = MPMaps
end

-- Original source @RecruitField.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetMPLabelGroups]
RecruitField.SetMPLabelGroups = function(self, MPLabels)
  self._MPLabels = MPLabels
end

-- Original source @RecruitField.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetMPLabelGroups]
RecruitField.GetMPLabelGroups = function(self)
  return self._MPLabels
end

-- Original source @RecruitField.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetSOLLabelGroups]
RecruitField.SetSOLLabelGroups = function(self, SOLLabels)
  self._SOLLabels = SOLLabels
end

-- Original source @RecruitField.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetSOLLabelGroups]
RecruitField.GetSOLLabelGroups = function(self)
  return self._SOLLabels
end

-- Original source @RecruitField.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetIsRecruiting]
RecruitField.SetIsRecruiting = function(self, IsRecruiting)
  self._bIsRecruiting = IsRecruiting or false
end

-- Original source @RecruitField.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetIsRecruiting]
RecruitField.GetIsRecruiting = function(self)
  return self._bIsRecruiting or false
end

-- Original source @RecruitField.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetHasFilteredRecruitment]
RecruitField.SetHasFilteredRecruitment = function(self, bHasFiltered)
  self._bHasFilteredRecruitment = bHasFiltered or false
end

-- Original source @RecruitField.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetHasFilteredRecruitment]
RecruitField.GetHasFilteredRecruitment = function(self)
  return self._bHasFilteredRecruitment or false
end

-- Original source @RecruitField.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetLastRecommendListInfo]
RecruitField.SetLastRecommendListInfo = function(self, listInfo)
  self._lastRecommendListInfo = listInfo
end

-- Original source @RecruitField.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetLastRecommendListInfo]
RecruitField.GetLastRecommendListInfo = function(self)
  return self._lastRecommendListInfo
end

-- Original source @RecruitField.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetLastMiniChatIndex]
RecruitField.SetLastMiniChatIndex = function(self, index)
  self._lastMiniChatIndex = index
end

-- Original source @RecruitField.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetLastMiniChatIndex]
RecruitField.GetLastMiniChatIndex = function(self)
  return self._lastMiniChatIndex
end

-- Original source @RecruitField.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetRecruitmentList]
RecruitField.SetRecruitmentList = function(self, recruitmentList)
  self._recruitmentList = recruitmentList
end

-- Original source @RecruitField.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetRecruitmentList]
RecruitField.GetRecruitmentList = function(self)
  return self._recruitmentList
end

-- Original source @RecruitField.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:ClearRecruitmentList]
RecruitField.ClearRecruitmentList = function(self)
  self._recruitmentList = {}
end

-- Original source @RecruitField.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetMiniChatRecruitmentList]
RecruitField.SetMiniChatRecruitmentList = function(self, recruitmentList)
  self._miniChatRecruitmentList = recruitmentList
end

-- Original source @RecruitField.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetMiniChatRecruitmentList]
RecruitField.GetMiniChatRecruitmentList = function(self)
  return self._miniChatRecruitmentList
end

-- Original source @RecruitField.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetAppendedMiniChatRecruitmentList]
RecruitField.SetAppendedMiniChatRecruitmentList = function(self, recruitmentList)
  self._appendedMiniChatRecruitmentList = recruitmentList
end

-- Original source @RecruitField.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetAppendedMiniChatRecruitmentList]
RecruitField.GetAppendedMiniChatRecruitmentList = function(self)
  return self._appendedMiniChatRecruitmentList
end

-- Original source @RecruitField.lua, lines 246-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:ClearMiniChatRecruitmentList]
RecruitField.ClearMiniChatRecruitmentList = function(self)
  self._miniChatRecruitmentList = {}
  self._appendedMiniChatRecruitmentList = {}
end

-- Original source @RecruitField.lua, lines 252-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:AddTeamIdRequireMic]
RecruitField.AddTeamIdRequireMic = function(self, teamId)
  self._teamIdsRequireMic = setdefault(self._teamIdsRequireMic, {})
  self._teamIdsRequireMic[teamId] = true
end

-- Original source @RecruitField.lua, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:CheckTeamIdRequireMic]
RecruitField.CheckTeamIdRequireMic = function(self)
  self._teamIdsRequireMic = setdefault(self._teamIdsRequireMic, {})
  return self._teamIdsRequireMic[teamId] == true
end

-- Original source @RecruitField.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:ClearTeamIdRequireMic]
RecruitField.ClearTeamIdRequireMic = function(self)
  self._teamIdsRequireMic = nil
end

-- Original source @RecruitField.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetFirstTimeOpenRecruitmentPanel]
RecruitField.SetFirstTimeOpenRecruitmentPanel = function(self, bfirstTime)
  self._bFirstTimeOpenRecruitmentPanel = bfirstTime or false
end

-- Original source @RecruitField.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetFirstTimeOpenRecruitmentPanel]
RecruitField.GetFirstTimeOpenRecruitmentPanel = function(self)
  return self._bFirstTimeOpenRecruitmentPanel or false
end

-- Original source @RecruitField.lua, lines 275-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetLastTeamCodeInfo]
RecruitField.SetLastTeamCodeInfo = function(self, teamID, teamCode, teamCodeExpireTime)
  self._lastTeamID = teamID
  self._lastTeamCode = teamCode
  self._lastTeamCodeExpireTime = teamCodeExpireTime
end

-- Original source @RecruitField.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetLastTeamCodeInfo]
RecruitField.GetLastTeamCodeInfo = function(self)
  return self._lastTeamID, self._lastTeamCode, self._lastTeamCodeExpireTime
end

-- Original source @RecruitField.lua, lines 285-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:RegisterTimerHandle]
RecruitField.RegisterTimerHandle = function(self, key, time, count, callBack, caller)
  if self._timerHandleList[key] then
    return
  end
  self._timerHandleList[key] = Timer:NewIns(time, count)
  self._timerHandleList[key]:AddListener(callBack, caller)
  self._timerHandleList[key]:Start()
end

-- Original source @RecruitField.lua, lines 295-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:UnRegisterTimerHandle]
RecruitField.UnRegisterTimerHandle = function(self, keyList)
  for _, key in pairs(keyList) do
    if self._timerHandleList[key] then
      self._timerHandleList[key]:Release()
      self._timerHandleList[key] = nil
    end
  end
end

-- Original source @RecruitField.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:CheckTimerHandleExistByKey]
RecruitField.CheckTimerHandleExistByKey = function(self, key)
  return self._timerHandleList[key]
end

-- Original source @RecruitField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:GetIsFromSOLChallengeActivity]
RecruitField.GetIsFromSOLChallengeActivity = function(self)
  return self._isFromSOLChallengeActivity
end

-- Original source @RecruitField.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.RecruitField][string:SetIsFromSOLChallengeActivity]
RecruitField.SetIsFromSOLChallengeActivity = function(self, isFromSOLChallengeActivity)
  self._isFromSOLChallengeActivity = isFromSOLChallengeActivity
end

return RecruitField
