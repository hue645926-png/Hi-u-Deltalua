-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel
-- Debug sources: @GameTeamInviteViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameTeamInviteViewModel = {}

-- Original source @GameTeamInviteViewModel.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:Ctor]
GameTeamInviteViewModel.Ctor = function(self)
  self.mPendingReqNum = 0
  self.mInviteDataCache = {}
  self.mDirectRejectCache = {}
  self.mCurIndex = nil
  self.mCycleTimer = nil
  self.mIsInGameStage = false
  self.mNoReceiveInvite = false
end

-- Original source @GameTeamInviteViewModel.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:AddListeners]
GameTeamInviteViewModel.AddListeners = function(self)
  self:AddLuaEvent(Server.TeamServer.Events.evtWhenGamingReceiveTeamInvite, self._OnReceiveTeamInvite, self)
  self:AddLuaEvent(Module.Chat.Config.evtNoReceiveIngameInvite, self._OnNoReceiveIngameInvite, self)
end

-- Original source @GameTeamInviteViewModel.lua, lines 26-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:_OnReceiveTeamInvite]
GameTeamInviteViewModel.OnReceiveTeamInvite = function(self, ntf, fConfirmFunction, fRefuseFunction)
  if not self.mIsInGameStage then
    return
  end
  if self:GetNoReceiveSignal() then
    return
  end
  if not Server.TeamServer.EnterFlowType == EGameFlowStageType.Game then
    return
  end
  if IsConsole() then
    return
  end
  if self:DirectRejectIfNeed(ntf, fRefuseFunction) then
    return
  end
  self:AddSingleCacheData(ntf, fConfirmFunction, fRefuseFunction)
end

-- Original source @GameTeamInviteViewModel.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:_OnNoReceiveIngameInvite]
GameTeamInviteViewModel.OnNoReceiveIngameInvite = function(self)
  self.mNoReceiveInvite = true
  self:AutoRejectRemainApply()
  Module.Chat.Config.evtInGameTeamInviteUpdate:Invoke(Module.Team.Config.InGameInviteStateEnum.NoReceive)
end

-- Original source @GameTeamInviteViewModel.lua, lines 58-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:DirectRejectIfNeed]
GameTeamInviteViewModel.DirectRejectIfNeed = function(self, dataValue, fRefuseFunction)
  local targetPlayerId
  if dataValue.inviteType == "TeamInvite" then
    targetPlayerId = dataValue.Inviter.player_id
  else
    targetPlayerId = dataValue.apply_player.player_id
  end
  if not targetPlayerId then
    return false
  end
  for _, value in ipairs(self.mDirectRejectCache) do
    if value == targetPlayerId then
      if fRefuseFunction then
        if dataValue.inviteType == "TeamInvite" then
          fRefuseFunction(dataValue.TeamID, dataValue.Inviter.player_id, "", dataValue.source)
        else
          fRefuseFunction("")
        end
      end
      return true
    end
  end
  return false
end

-- Original source @GameTeamInviteViewModel.lua, lines 89-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:AddSingleCacheData]
GameTeamInviteViewModel.AddSingleCacheData = function(self, cacheData, fConfirmFunction, fRefuseFunction)
  if cacheData == nil then
    return
  end
  cacheData.custom_arrive_time = TimeUtil:GetCurrentTime()
  cacheData.custom_invitestate = Module.Team.Config.InGameInviteStateEnum.PendingRes
  cacheData.customConfirmFunc = fConfirmFunction
  cacheData.customRefuseFunc = fRefuseFunction
  table.insert(self.mInviteDataCache, cacheData)
  self.mPendingReqNum = self.mPendingReqNum + 1
  Server.ChatServer:AddTeamInviteMsg(#self.mInviteDataCache)
  self:UpdateCurIndex(true)
  if self.mCycleTimer == nil then
    self:StartCycleTimer()
  end
  self:_RefreshPendingHUDState()
  Module.Chat.Config.evtInGameTeamInviteUpdate:Invoke(Module.Team.Config.InGameInviteStateEnum.PendingRes)
end

-- Original source @GameTeamInviteViewModel.lua, lines 116-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:_RefreshPendingHUDState]
GameTeamInviteViewModel.RefreshPendingHUDState = function(self)
  if self.mPendingReqNum and self.mPendingReqNum > 0 then
    Facade.GameFlowManager:AddHUDState("TeamInvitePendingRes", nil, true)
  else
    Facade.GameFlowManager:RemoveHUDState("TeamInvitePendingRes", false, true)
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 124-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:RejectInviteByIndex]
GameTeamInviteViewModel.RejectInviteByIndex = function(self, index)
  local dataValue = self:GetCacheData(index)
  if dataValue and dataValue.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
    if dataValue.customRefuseFunc then
      if dataValue.inviteType == "TeamInvite" then
        dataValue.customRefuseFunc(dataValue.TeamID, dataValue.Inviter.player_id, "", dataValue.source)
        table.insert(self.mDirectRejectCache, dataValue.Inviter.player_id)
      else
        dataValue.customRefuseFunc("")
        table.insert(self.mDirectRejectCache, dataValue.apply_player.player_id)
      end
    end
    dataValue.custom_invitestate = Module.Team.Config.InGameInviteStateEnum.Rejected
    self.mPendingReqNum = self.mPendingReqNum - 1
    if index == self.mCurIndex then
      self:UpdateCurIndex()
    end
    self:_RefreshPendingHUDState()
    Module.Chat.Config.evtInGameTeamInviteUpdate:Invoke(Module.Team.Config.InGameInviteStateEnum.Rejected)
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 148-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:AgreeInviteByIndex]
GameTeamInviteViewModel.AgreeInviteByIndex = function(self, index)
  local dataValue = self:GetCacheData(index)
  if dataValue and dataValue.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
    if dataValue.customConfirmFunc then
      if dataValue.inviteType == "TeamApply" then
        dataValue.customConfirmFunc()
      else
        dataValue.customConfirmFunc(dataValue.TeamID, dataValue.Inviter.player_id, dataValue.source)
      end
    end
    dataValue.custom_invitestate = Module.Team.Config.InGameInviteStateEnum.Agreed
    self.mPendingReqNum = self.mPendingReqNum - 1
    if index == self.mCurIndex then
      self:UpdateCurIndex()
    end
    self:AutoRejectRemainApply()
    self:_RefreshPendingHUDState()
    Module.Chat.Config.evtInGameTeamInviteUpdate:Invoke(Module.Team.Config.InGameInviteStateEnum.Agreed)
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 171-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:AutoRejectRemainApply]
GameTeamInviteViewModel.AutoRejectRemainApply = function(self)
  local function ActiveRejectSingleApply(elementValue)
    if not elementValue then
      return
    end
    if elementValue.custom_invitestate ~= Module.Team.Config.InGameInviteStateEnum.PendingRes then
      return
    end
    if elementValue.customRefuseFunc then
      if elementValue.inviteType == "TeamInvite" then
        elementValue.customRefuseFunc(elementValue.TeamID, elementValue.Inviter.player_id, "", elementValue.source)
      else
        elementValue.customRefuseFunc("")
      end
    end
    elementValue.custom_invitestate = Module.Team.Config.InGameInviteStateEnum.Rejected
    self.mPendingReqNum = self.mPendingReqNum - 1
  end

  local maxIndex = #self.mInviteDataCache
  local startIndex = self.mCurIndex
  local endIndex = maxIndex
  for index = startIndex, endIndex do
    local element = self.mInviteDataCache[index]
    ActiveRejectSingleApply(element)
  end
  self:UpdateCurIndex()
  self:_RefreshPendingHUDState()
end

-- Original source @GameTeamInviteViewModel.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:GetCacheData]
GameTeamInviteViewModel.GetCacheData = function(self, index)
  return self.mInviteDataCache[index]
end

-- Original source @GameTeamInviteViewModel.lua, lines 209-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:ConvenientAgreeInvite]
GameTeamInviteViewModel.ConvenientAgreeInvite = function(self)
  local dataValue, index = self:GetTheOldestPendingReq()
  if dataValue and index then
    self:AgreeInviteByIndex(index)
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 216-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:ConvenientRejectInvite]
GameTeamInviteViewModel.ConvenientRejectInvite = function(self)
  local dataValue, index = self:GetTheOldestPendingReq()
  if dataValue and index then
    self:RejectInviteByIndex(index)
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 223-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:HaveOldestPendingReq]
GameTeamInviteViewModel.HaveOldestPendingReq = function(self)
  local dataValue, index = self:GetTheOldestPendingReq()
  if dataValue and index then
    return true
  end
  return false
end

-- Original source @GameTeamInviteViewModel.lua, lines 232-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:GetTheOldestPendingReq]
GameTeamInviteViewModel.GetTheOldestPendingReq = function(self)
  if self.mCurIndex == nil or self.mCurIndex == -1 then
    self:UpdateCurIndex()
  end
  if self.mCurIndex == nil or self.mCurIndex == -1 then
    return nil, nil
  end
  local startIndex = self.mCurIndex
  local endIndex = #self.mInviteDataCache
  for index = startIndex, endIndex do
    local element = self.mInviteDataCache[index]
    if element and element.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
      return element, index
    end
  end
  return nil, nil
end

-- Original source @GameTeamInviteViewModel.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:GetPendingSum]
GameTeamInviteViewModel.GetPendingSum = function(self)
  return self.mPendingReqNum
end

-- Original source @GameTeamInviteViewModel.lua, lines 259-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:GetTargetModeStr]
GameTeamInviteViewModel.GetTargetModeStr = function(self, dataValue)
  local modeName = Module.Social.Config.Loc.NoTarget
  if dataValue.inviteType ~= "TeamInvite" then
    return ""
  end
  if not dataValue.Modes or not dataValue.Modes[1].game_mode then
    return modeName
  end
  if dataValue.Modes[1].game_mode == MatchGameMode.TDMGameMode then
    modeName = Module.GameMode:GetTDMModeNameByGroupId(dataValue.GroupID)
  elseif dataValue.Modes[1].game_rule == MatchGameRule.ArenaGameRule then
    modeName = Module.GameMode:GetGameRuleNameByMatchModeId(dataValue.Modes[1].match_mode_id)
  elseif dataValue.Modes[1].match_mode_id ~= 0 then
    modeName = Module.GameMode:GetSOLMapNameByMatchMode(dataValue.Modes[1])
  end
  return modeName
end

-- Original source @GameTeamInviteViewModel.lua, lines 286-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:SpliceRebornPrefixIfNeed]
GameTeamInviteViewModel.SpliceRebornPrefixIfNeed = function(self, originModeName, Modes)
  if not Modes or not Modes[1].game_mode then
    return originModeName
  end
  if Modes[1].game_mode == MatchGameMode.WorldGameMode and Modes[1].reborn_boss_type == 1 then
    local targetModeName = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.InGameRebornModePrefix, {
      PredixStr = Module.SandBoxMap.Config.Loc.BossModeText,
      originModeName = originModeName
    })
    return targetModeName
  end
  return originModeName
end

-- Original source @GameTeamInviteViewModel.lua, lines 307-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:UpdateCurIndex]
GameTeamInviteViewModel.UpdateCurIndex = function(self, isAddElement)
  isAddElement = setdefault(isAddElement, false)
  if self.mCurIndex == nil then
    self.mCurIndex = 1
  elseif self.mCurIndex == -1 then
    if isAddElement then
      self.mCurIndex = #self.mInviteDataCache
    end
  else
    local maxIndex = #self.mInviteDataCache
    if maxIndex < self.mCurIndex then
      self.mCurIndex = 1
    end
    
    local function CanTriggerStateChange()
      local curTime = TimeUtil:GetCurrentTime()
      local startIndex = self.mCurIndex
      local endIndex = maxIndex
      local nothingChange = true
      for index = startIndex, endIndex do
        local result = self:SingleItemBeExpired(index, curTime)
        if result then
          nothingChange = false
          if index == endIndex then
            self.mCurIndex = -1
          end
        else
          local element = self.mInviteDataCache[index]
          if index == self.mCurIndex and element.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
            break
          end
          if element and element.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
            self.mCurIndex = index
            break
          end
        end
      end
      return nothingChange, startIndex
    end
    
    local nothingChangeValue, startIndexVal = CanTriggerStateChange()
    if not nothingChangeValue then
      self:_RefreshPendingHUDState()
      Module.Chat.Config.evtInGameTeamInviteUpdate:Invoke(Module.Team.Config.InGameInviteStateEnum.Expired, startIndexVal)
    end
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 365-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:SingleItemBeExpired]
GameTeamInviteViewModel.SingleItemBeExpired = function(self, index, curTime)
  local element = self.mInviteDataCache[index]
  if element == nil then
    return false
  end
  if curTime > element.custom_arrive_time + Module.Social.Config.DEFAULT_APPOINT_COLD_TIME and element.custom_invitestate == Module.Team.Config.InGameInviteStateEnum.PendingRes then
    element.custom_invitestate = Module.Team.Config.InGameInviteStateEnum.Expired
    self.mPendingReqNum = self.mPendingReqNum - 1
    return true
  end
  return false
end

-- Original source @GameTeamInviteViewModel.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:GetNoReceiveSignal]
GameTeamInviteViewModel.GetNoReceiveSignal = function(self)
  return self.mNoReceiveInvite
end

-- Original source @GameTeamInviteViewModel.lua, lines 388-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:RemoveCycleTimer]
GameTeamInviteViewModel.RemoveCycleTimer = function(self)
  if self.mCycleTimer ~= nil then
    self.mCycleTimer:Stop()
    self.mCycleTimer:Release()
    self.mCycleTimer = nil
  end
end

-- Original source @GameTeamInviteViewModel.lua, lines 396-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:StartCycleTimer]
GameTeamInviteViewModel.StartCycleTimer = function(self)
  local function TimeArrive()
    self:UpdateCurIndex()
  end

  self:RemoveCycleTimer()
  if #self.mInviteDataCache <= 0 then
    return
  end
  self.mCycleTimer = Timer:NewIns(1, 0)
  self.mCycleTimer:AddListener(TimeArrive)
  self.mCycleTimer:Start()
end

-- Original source @GameTeamInviteViewModel.lua, lines 411-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:ExitGameStage]
GameTeamInviteViewModel.ExitGameStage = function(self)
  self.mInviteDataCache = {}
  self.mDirectRejectCache = {}
  self.mPendingReqNum = 0
  self.mCurIndex = nil
  self.mIsInGameStage = false
  self.mNoReceiveInvite = true
  self:_RefreshPendingHUDState()
  self:RemoveLuaEvent(Server.TeamServer.Events.evtWhenGamingReceiveTeamInvite, self._OnReceiveTeamInvite, self)
  self:RemoveLuaEvent(Module.Chat.Config.evtNoReceiveIngameInvite, self._OnNoReceiveIngameInvite, self)
end

-- Original source @GameTeamInviteViewModel.lua, lines 423-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:EnterameStage]
GameTeamInviteViewModel.EnterameStage = function(self)
  self.mIsInGameStage = true
  self.mNoReceiveInvite = false
  self:AddLuaEvent(Server.TeamServer.Events.evtWhenGamingReceiveTeamInvite, self._OnReceiveTeamInvite, self)
  self:AddLuaEvent(Module.Chat.Config.evtNoReceiveIngameInvite, self._OnNoReceiveIngameInvite, self)
end

-- Original source @GameTeamInviteViewModel.lua, lines 430-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:RemoveCacheData]
GameTeamInviteViewModel.RemoveCacheData = function(self)
  self:RemoveCycleTimer()
  self.mInviteDataCache = {}
  self.mDirectRejectCache = {}
  self.mPendingReqNum = 0
  self.mCurIndex = nil
  self:_RefreshPendingHUDState()
end

-- Original source @GameTeamInviteViewModel.lua, lines 439-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.Data.GameTeamInviteViewModel][string:Clear]
GameTeamInviteViewModel.Clear = function(self)
  self:RemoveAllLuaEvent()
  self:RemoveCacheData()
end

return GameTeamInviteViewModel
