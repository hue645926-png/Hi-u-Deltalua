-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TournamentTeamInfoStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentTeamInfoStruct = {}

-- Original source @TournamentTeamInfoStruct.lua, lines 25-39.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:ResolveTeamName].<upvalue:_ResolveTeamName>
TournamentTeamInfoStruct.TournamentTeamInfoStruct_ResolveTeamName = function(teamInfo)
  if not teamInfo then
    return ""
  end
  local teamName = teamInfo.team_name
  if teamName and teamName ~= "" then
    return teamName
  end
  local teamNameEn = teamInfo.team_name_en
  if teamNameEn and teamNameEn ~= "" then
    return teamNameEn
  end
  return ""
end

-- Original source @TournamentTeamInfoStruct.lua, lines 42-44.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:Ctor]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_Ctor = function(self, teamInfo)
  self:_InitStruct(teamInfo)
end

-- Original source @TournamentTeamInfoStruct.lua, lines 46-123.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:_InitStruct]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_InitStruct = function(self, teamInfo)
  if not teamInfo then
    logerror("TournamentTeamInfoStruct Ctor invalid teamInfo. teamInfo: ", teamInfo)
    return
  end
  local teamInfoProto = EsportsHelperTool.GetShopTournamentTeamProto(teamInfo.team_id)
  if not teamInfoProto or not teamInfoProto.TeamID then
    logerror("TournamentTeamInfoStruct Ctor invalid teamInfoProto. team_id: " .. tostring(teamInfo.team_id))
  end
  self.info = teamInfo
  self.teamID = teamInfo.team_id or nil
  self.teamName = _ResolveTeamName(teamInfo)
  self.teamPlayerName = teamInfo.team_player_name or ""
  self.teamPlayerPictures = teamInfo.team_player_pictures or ""
  self.teamPictures = teamInfo.team_pictures or ""
  self.maxSupportNum = tonumber(teamInfo.max_support_num) or 0
  self.supportFirstGainItem = teamInfo.support_first_gain_item or {}
  self.supportNumToGain = tonumber(teamInfo.support_num_to_gain) or 0
  self.supportGainItem = teamInfo.support_gain_item or {}
  self.teamType = tonumber(teamInfo.team_type) or 0
  self.supportBoardBeginTime = tonumber(teamInfo.support_board_begin_time) or 0
  self.supportBoardEndTime = tonumber(teamInfo.support_board_end_time) or 0
  self.upgradeCount = teamInfo.upgrade_count or {}
  self.teamNameEn = teamInfo.team_name_en or ""
  self.teamNameShort = teamInfo.team_name_short or ""
  self.teamLogo = teamInfo.team_logo or ""
  self.logoUrl = teamInfo.team_logo and teamInfo.team_logo ~= "" and "/Resource/ReelBetting/" .. teamInfo.team_logo or ""
  self.teamLogo2 = teamInfo.team_logo_2 or ""
  self.teamLogo3 = teamInfo.team_logo_3 or ""
  self.teamSort = tonumber(teamInfo.team_sort) or 0
  self.teamDesc = nil
  if not VersionUtil.IsShipping() then
    self.teamDesc = teamInfoProto.TeamDesc or "no config:" .. tostring(self.teamID)
  else
    self.teamDesc = teamInfoProto.TeamDesc or ""
  end
  self.supportCountChangedRatio = teamInfoProto.SupportCountChangedRatio or 0
  self._slot2PlayerPicture = self:_BuildSlot2PlayerPicture()
end

-- Original source @TournamentTeamInfoStruct.lua, lines 127-129.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamSupportNum]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamSupportNum = function(self)
  return tonumber(Server.EsportsServer:GetTeamSupportNum(self.teamID)) or 0
end

-- Original source @TournamentTeamInfoStruct.lua, lines 133-135.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamSupportVal]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamSupportVal = function(self)
  return tonumber(Server.EsportsServer:GetTeamSupportVal(self.teamID)) or 0
end

-- Original source @TournamentTeamInfoStruct.lua, lines 139-141.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetGlobalTeamSupportVal]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetGlobalTeamSupportVal = function(self)
  return tonumber(Server.EsportsServer:GetGlobalTeamSupportVal(self.teamID)) or 0
end

-- Original source @TournamentTeamInfoStruct.lua, lines 145-147.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamName]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamName = function(self)
  return self.teamName or ""
end

-- Original source @TournamentTeamInfoStruct.lua, lines 151-153.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamCardLevel]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamCardLevel = function(self)
  return tonumber(Server.EsportsServer:GetTeamCardLevel(self.teamID)) or 1
end

-- Original source @TournamentTeamInfoStruct.lua, lines 155-157.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamCardInfo]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamCardInfo = function(self)
  return Server.EsportsServer:GetTeamCardInfo(self.teamID)
end

-- Original source @TournamentTeamInfoStruct.lua, lines 160-162.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:IsSupportable]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_IsSupportable = function(self)
  return self.maxSupportNum > 0 and 0 < #self.supportGainItem and 0 < #self.supportFirstGainItem
end

-- Original source @TournamentTeamInfoStruct.lua, lines 165-168.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:IsMaxSupported]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_IsMaxSupported = function(self)
  local currentSupportCount = self:GetTeamSupportNum()
  return currentSupportCount >= self.maxSupportNum
end

-- Original source @TournamentTeamInfoStruct.lua, lines 171-177.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:IsSupportableInCount]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_IsSupportableInCount = function(self, count)
  local count = tonumber(count) or 0
  local currentSupportCount = self:GetTeamSupportNum()
  local tempSupportCount = count + currentSupportCount
  local remainSupportCount = self.maxSupportNum - currentSupportCount
  return tempSupportCount <= self.maxSupportNum, remainSupportCount < 0 and 0 or remainSupportCount
end

-- Original source @TournamentTeamInfoStruct.lua, lines 180-184.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:IsGetFirstGainItem]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_IsGetFirstGainItem = function(self)
  local supportNum = self:GetTeamSupportNum()
  if supportNum <= 0 then
    return false
  end
  return supportNum < self.supportNumToGain
end

-- Original source @TournamentTeamInfoStruct.lua, lines 187-191.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:IsGetAllGainItem]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_IsGetAllGainItem = function(self)
  local supportNum = self:GetTeamSupportNum()
  if supportNum <= 0 then
    return false
  end
  return supportNum >= self.supportNumToGain
end

-- Original source @TournamentTeamInfoStruct.lua, lines 200-202.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:ResolveTeamName]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_ResolveTeamName__L200_202 = function(teamInfo)
  return _ResolveTeamName(teamInfo)
end

-- Original source @TournamentTeamInfoStruct.lua, lines 207-212.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetTeamNameByTeamID]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetTeamNameByTeamID = function(teamID)
  if teamID == nil or not Server.EsportsServer then
    return ""
  end
  local teamInfo = Server.EsportsServer.GetServerTeamInfo and Server.EsportsServer:GetServerTeamInfo(teamID) or nil
  return _ResolveTeamName(teamInfo)
end

-- Original source @TournamentTeamInfoStruct.lua, lines 217-223.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:MakeByTeamID]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_MakeByTeamID = function(teamID)
  if teamID == nil or not Server.EsportsServer then
    return nil
  end
  local teamInfo = Server.EsportsServer.GetServerTeamInfo and Server.EsportsServer:GetServerTeamInfo(teamID) or nil
  if not teamInfo then
    return nil
  end
  return TournamentTeamInfoStruct:NewIns(teamInfo)
end

-- Original source @TournamentTeamInfoStruct.lua, lines 228-256.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:MakeAllFromServer]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_MakeAllFromServer = function()
  if not Server.EsportsServer then
    return {}
  end
  local teamInfoMap
  if Server.EsportsServer.GetTeamInfoMap then
    teamInfoMap = Server.EsportsServer:GetTeamInfoMap()
  else
    teamInfoMap = Server.EsportsServer.teamInfoMap
  end
  teamInfoMap = teamInfoMap or {}
  local list = {}
  for _, teamInfo in pairs(teamInfoMap) do
    if teamInfo and teamInfo.team_id then
      list[#list + 1] = TournamentTeamInfoStruct:NewIns(teamInfo)
    end
  end
  table.sort(list, function(a, b)
    local valA = a:GetGlobalTeamSupportVal()
    local valB = b:GetGlobalTeamSupportVal()
    if valA ~= valB then
      return valA > valB
    end
    return (a.teamSort or 0) < (b.teamSort or 0)
  end)
  return list
end

-- Original source @TournamentTeamInfoStruct.lua, lines 258-273.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:_BuildSlot2PlayerPicture]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_BuildSlot2PlayerPicture = function(self)
  local slot2PlayerPicture = {}
  if not self.teamPictures and self.teamPictures == "" then
    return slot2PlayerPicture
  end
  local tempstring = string.sub(self.teamPictures, 2, -2)
  local pictureList = string.split(tempstring or "", ",")
  if pictureList then
    for i, picture in ipairs(pictureList) do
      if picture and picture ~= "" then
        slot2PlayerPicture[i] = "/Resource/ReelBetting/" .. picture
      end
    end
  end
  return slot2PlayerPicture
end

-- Original source @TournamentTeamInfoStruct.lua, lines 277-279.
-- First live path: PRIMARY._G[string:TournamentTeamInfoStruct][string:GetPlayerPicture]
TournamentTeamInfoStruct.TournamentTeamInfoStruct_GetPlayerPicture = function(self, slot)
  return self._slot2PlayerPicture[slot]
end

return TournamentTeamInfoStruct
