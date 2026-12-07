-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SpeakerListPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SpeakerListPanel = {}

-- Original source @SpeakerListPanel.lua, lines 14-20.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:Ctor]
SpeakerListPanel.gMapCls2DestroyFuncs_Ctor = function(self, owner, uiRoot, viewMaxNum)
  self.owner = owner
  self.uiRoot = uiRoot
  self.dataList = {}
  self.viewList = {}
  self.viewMaxNum = viewMaxNum or 1
end

-- Original source @SpeakerListPanel.lua, lines 22-64.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:SetData]
SpeakerListPanel.gMapCls2DestroyFuncs_SetData = function(self, openId, isSpeaking, roomChannel, identityInfo)
  loginfo("SpeakerContainer:SetData ", openId, isSpeaking, roomChannel)
  local bChange = false
  if isSpeaking then
    local isCamp = roomChannel == EGVoiceRoomChannel.Camp
    local isCommander = isCamp and identityInfo and identityInfo.identity == 3
    if isCommander and self.commanderOpenId and self.commanderOpenId ~= openId then
      loginfo("SpeakerContainer SetData remove old commander", self.commanderOpenId, openId)
      self:RemoveDataImmediately(self.commanderOpenId)
      self.commanderOpenId = openId
    end
    local bFind = false
    for _, data in ipairs(self.dataList) do
      if data.id == openId then
        data.timer = os.time()
        data.bRemove = false
        bFind = true
        break
      end
    end
    if not bFind then
      local data = {
        id = openId,
        roomChannel = roomChannel,
        identityInfo = identityInfo,
        timer = os.time(),
        bRemove = false
      }
      self:AddData(data)
      bChange = true
    end
  else
    self:RemoveData(openId)
  end
  if bChange then
    self:UpdateViews()
  end
end

-- Original source @SpeakerListPanel.lua, lines 66-68.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:AddData]
SpeakerListPanel.gMapCls2DestroyFuncs_AddData = function(self, data)
  table.insert(self.dataList, data)
end

-- Original source @SpeakerListPanel.lua, lines 70-79.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:RemoveData]
SpeakerListPanel.gMapCls2DestroyFuncs_RemoveData = function(self, id)
  for i, data in ipairs(self.dataList) do
    if data.id == id then
      data.bRemove = true
      data.timer = os.time()
      break
    end
  end
end

-- Original source @SpeakerListPanel.lua, lines 81-99.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:RemoveDataByTick]
SpeakerListPanel.gMapCls2DestroyFuncs_RemoveDataByTick = function(self)
  local bRemove = false
  for i = #self.dataList, 1, -1 do
    local data = self.dataList[i]
    local interval = os.time() - data.timer
    local bNeedRemove = 15 < interval or data.bRemove and 1 < interval
    if bNeedRemove then
      local currentTime = os.time()
      if 1 <= currentTime - data.timer then
        table.remove(self.dataList, i)
        bRemove = true
        break
      end
    end
  end
  return bRemove
end

-- Original source @SpeakerListPanel.lua, lines 101-111.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:RemoveDataImmediately]
SpeakerListPanel.gMapCls2DestroyFuncs_RemoveDataImmediately = function(self, id)
  local bRemove = false
  for i, data in ipairs(self.dataList) do
    if data.id == id then
      table.remove(self.dataList, i)
      bRemove = true
      break
    end
  end
  return bRemove
end

-- Original source @SpeakerListPanel.lua, lines 113-158.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:ParseDataList]
SpeakerListPanel.gMapCls2DestroyFuncs_ParseDataList = function(self)
  local newDataList = {}
  local exData, exTeamId, exTeamIdList
  for index, data in ipairs(self.dataList) do
    if index == self.viewMaxNum then
      exData = self:_GenViewData(data)
      if data.identityInfo and data.identityInfo.teamId then
        exTeamIdList = exTeamIdList or {}
        exTeamId = data.identityInfo.teamId
        table.insert(exTeamIdList, exTeamId)
      end
    elseif index > self.viewMaxNum then
      exTeamIdList = exTeamIdList or {}
      if data.identityInfo and data.identityInfo.teamId and not table.contains(exTeamIdList, data.identityInfo.teamId) then
        table.insert(exTeamIdList, data.identityInfo.teamId)
      end
    else
      local newData = self:_GenViewData(data)
      table.insert(newDataList, newData)
    end
  end
  if exTeamIdList and 1 < #exTeamIdList then
    local exNameList = {}
    for _, teamId in ipairs(exTeamIdList) do
      local teamName = self:_GetCampTeamNameByTeamId(teamId)
      if not string.isempty(teamName) then
        table.insert(exNameList, teamName)
      end
    end
    local mergeName = table.concat(exNameList, "、")
    mergeName = Module.GVoice.Config.Loc.GVoiceTeamIdentity_TeamPreName .. mergeName
    exData.name = mergeName
    exData.isCommander = false
  end
  if exData then
    table.insert(newDataList, exData)
  end
  return newDataList
end

-- Original source @SpeakerListPanel.lua, lines 160-196.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:_GenViewData]
SpeakerListPanel.gMapCls2DestroyFuncs_GenViewData = function(self, data)
  local viewName = Module.GVoice:GetTeamMemberName(data.id) or ""
  local teamName = ""
  local roomChannel = data.roomChannel
  local isCamp = roomChannel == EGVoiceRoomChannel.Camp
  local isCommander = isCamp and data.identityInfo and data.identityInfo.identity == 3
  local innerTeamIndex = -1
  if data.identityInfo then
    innerTeamIndex = data.identityInfo.innerTeamIndex
  end
  if IsPS5Family() then
    local playerOnlineId = self:GetPlatformOnlineId(data.id)
    if playerOnlineId ~= nil then
      viewName = playerOnlineId
    end
  end
  if isCamp then
    loginfo("SpeakerContainer _GenViewData isCamp", data.id, viewName, data.identityInfo.identity, data.identityInfo.teamId, isCommander, roomChannel, innerTeamIndex)
    teamName = self:_GetTeamName(data.identityInfo) or ""
    viewName = teamName .. " · " .. viewName
  else
    loginfo("SpeakerContainer _GenViewData ", data.id, viewName, roomChannel, innerTeamIndex)
  end
  local viewData = {
    name = viewName,
    teamName = teamName,
    roomChannel = roomChannel,
    isCommander = isCommander,
    innerTeamIndex = innerTeamIndex,
    isInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
  }
  return viewData
end

-- Original source @SpeakerListPanel.lua, lines 198-212.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:_GetTeamName]
SpeakerListPanel.gMapCls2DestroyFuncs_GetTeamName = function(self, identityInfo)
  local teamName = ""
  if identityInfo then
    if identityInfo.identity == 1 then
      teamName = Module.GVoice.Config.Loc.GVoiceTeamIdentity_TeamMember
      teamName = teamName .. tostring(self:_GetCampTeamNameByTeamId(identityInfo.teamId))
    elseif identityInfo.identity == 2 then
      teamName = Module.GVoice.Config.Loc.GVoiceTeamIdentity_TeamLeader
      teamName = teamName .. tostring(self:_GetCampTeamNameByTeamId(identityInfo.teamId))
    elseif identityInfo.identity == 3 then
      teamName = Module.GVoice.Config.Loc.GVoiceTeamIdentity_Commander
    end
  end
  return teamName
end

-- Original source @SpeakerListPanel.lua, lines 215-255.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:_GetCampTeamNameByTeamId]
SpeakerListPanel.gMapCls2DestroyFuncs_GetCampTeamNameByTeamId = function(self, teamId)
  local teamName = ""
  teamId = teamId or 0
  if self.teamNameList then
    if self.teamNameList[teamId] then
      teamName = self.teamNameList[teamId]
      return teamName
    end
  else
    self.teamNameList = {}
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    return teamName
  end
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if battleFieldCommanderDataComponent then
    local TeamNameMap = battleFieldCommanderDataComponent.TeamNameMap
    if TeamNameMap then
      if gameState.MatchInfo.MatchType == MatchType.MatchTypeRoom then
        local teamId_Room = teamId % 5 * 2
        teamName = TeamNameMap:Get(teamId_Room)
        loginfo("SpeakerContainer _GetCampTeamNameByTeamId", teamName, teamId_Room, teamId)
      else
        teamName = TeamNameMap:Get(teamId)
        loginfo("SpeakerContainer _GetCampTeamNameByTeamId --", teamName, teamId)
      end
      self.teamNameList[teamId] = teamName
      loginfo("SpeakerContainer _GetCampTeamNameByTeamId", teamName)
    end
  end
  return teamName
end

-- Original source @SpeakerListPanel.lua, lines 257-288.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:UpdateViews]
SpeakerListPanel.gMapCls2DestroyFuncs_UpdateViews = function(self)
  local dataList = self:ParseDataList()
  local dataListNum = #dataList
  local viewListNum = #self.viewList
  while dataListNum > viewListNum do
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.owner, UIName2ID.SpeakerListItem, self.uiRoot)
    local uiIns = getfromweak(weakUIIns)
    local view = {instanceID = instanceID, uiIns = uiIns}
    table.insert(self.viewList, view)
    viewListNum = viewListNum + 1
  end
  while dataListNum < viewListNum do
    local view = table.remove(self.viewList)
    Facade.UIManager:RemoveSubUI(self.owner, UIName2ID.SpeakerListItem, view.instanceID)
    viewListNum = viewListNum - 1
  end
  for index, view in ipairs(self.viewList) do
    if view.uiIns then
      view.uiIns:SetData(dataList[index])
    elseif dataList[index] then
      logwarning("SpeakerListPanel:UpdateViews uiIns is nil", dataList[index].name)
    end
  end
end

-- Original source @SpeakerListPanel.lua, lines 290-294.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:OnTick]
SpeakerListPanel.gMapCls2DestroyFuncs_OnTick = function(self)
  if self:RemoveDataByTick() then
    self:UpdateViews()
  end
end

-- Original source @SpeakerListPanel.lua, lines 297-313.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 0000000117ECD9C0].<key>[string:GetPlatformOnlineId]
SpeakerListPanel.gMapCls2DestroyFuncs_GetPlatformOnlineId = function(self, openId)
  local onlineId
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local OnlineIdManager = UDFMOnlineIdentityManager.Get(GetWorld())
    if OnlineIdManager then
      local numOpenId = ULuautils.GetUInt64StrToInt64(openId)
      local PS5OnlineId = OnlineIdManager:GetPlayerPlatformIdByOpenId(numOpenId)
      if not string.isempty(PS5OnlineId) then
        onlineId = PS5OnlineId
      end
    end
  end
  return onlineId
end

return SpeakerListPanel
