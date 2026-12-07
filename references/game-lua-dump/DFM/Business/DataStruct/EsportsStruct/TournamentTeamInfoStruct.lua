-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.EsportsStruct.TournamentTeamInfoStruct
-- Debug source: @TournamentTeamInfoStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/EsportsStruct/TournamentTeamInfoStruct.lua
-- Native chunk: module_bytecode/000047_TournamentTeamInfoStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

TournamentTeamInfoStruct = class("TournamentTeamInfoStruct", LuaObject)
local EsportsHelperTool = require("DFM.StandaloneLua.BusinessTool.EsportsHelperTool")
local UClientSettingHelperHD = import("ClientSettingHelperHD")

local function _ResolveTeamName(teamInfo)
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

function TournamentTeamInfoStruct:Ctor(teamInfo)
  self:_InitStruct(teamInfo)
end

function TournamentTeamInfoStruct:_InitStruct(teamInfo)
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

function TournamentTeamInfoStruct:GetTeamSupportNum()
  return tonumber(Server.EsportsServer:GetTeamSupportNum(self.teamID)) or 0
end

function TournamentTeamInfoStruct:GetTeamSupportVal()
  return tonumber(Server.EsportsServer:GetTeamSupportVal(self.teamID)) or 0
end

function TournamentTeamInfoStruct:GetGlobalTeamSupportVal()
  return tonumber(Server.EsportsServer:GetGlobalTeamSupportVal(self.teamID)) or 0
end

function TournamentTeamInfoStruct:GetTeamName()
  return self.teamName or ""
end

function TournamentTeamInfoStruct:GetTeamCardLevel()
  return tonumber(Server.EsportsServer:GetTeamCardLevel(self.teamID)) or 1
end

function TournamentTeamInfoStruct:GetTeamCardInfo()
  return Server.EsportsServer:GetTeamCardInfo(self.teamID)
end

function TournamentTeamInfoStruct:IsSupportable()
  return self.maxSupportNum > 0 and 0 < #self.supportGainItem and 0 < #self.supportFirstGainItem
end

function TournamentTeamInfoStruct:IsMaxSupported()
  local currentSupportCount = self:GetTeamSupportNum()
  return currentSupportCount >= self.maxSupportNum
end

function TournamentTeamInfoStruct:IsSupportableInCount(count)
  local count = tonumber(count) or 0
  local currentSupportCount = self:GetTeamSupportNum()
  local tempSupportCount = count + currentSupportCount
  local remainSupportCount = self.maxSupportNum - currentSupportCount
  return tempSupportCount <= self.maxSupportNum, remainSupportCount < 0 and 0 or remainSupportCount
end

function TournamentTeamInfoStruct:IsGetFirstGainItem()
  local supportNum = self:GetTeamSupportNum()
  if supportNum <= 0 then
    return false
  end
  return supportNum < self.supportNumToGain
end

function TournamentTeamInfoStruct:IsGetAllGainItem()
  local supportNum = self:GetTeamSupportNum()
  if supportNum <= 0 then
    return false
  end
  return supportNum >= self.supportNumToGain
end

function TournamentTeamInfoStruct.ResolveTeamName(teamInfo)
  return _ResolveTeamName(teamInfo)
end

function TournamentTeamInfoStruct.GetTeamNameByTeamID(teamID)
  if teamID == nil or not Server.EsportsServer then
    return ""
  end
  local teamInfo = Server.EsportsServer.GetServerTeamInfo and Server.EsportsServer:GetServerTeamInfo(teamID) or nil
  return _ResolveTeamName(teamInfo)
end

function TournamentTeamInfoStruct.MakeByTeamID(teamID)
  if teamID == nil or not Server.EsportsServer then
    return nil
  end
  local teamInfo = Server.EsportsServer.GetServerTeamInfo and Server.EsportsServer:GetServerTeamInfo(teamID) or nil
  if not teamInfo then
    return nil
  end
  return TournamentTeamInfoStruct:NewIns(teamInfo)
end

function TournamentTeamInfoStruct.MakeAllFromServer()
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

function TournamentTeamInfoStruct:_BuildSlot2PlayerPicture()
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

function TournamentTeamInfoStruct:GetPlayerPicture(slot)
  return self._slot2PlayerPicture[slot]
end

return TournamentTeamInfoStruct
