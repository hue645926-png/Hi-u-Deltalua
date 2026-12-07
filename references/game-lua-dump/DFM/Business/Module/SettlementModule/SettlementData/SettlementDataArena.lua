-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena
-- Debug sources: @SettlementDataArena.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementDataArena = {}

-- Original source @SettlementDataArena.lua, lines 7-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:New]
SettlementDataArena.New = function(protoData)
  local success, obj = pcall(function()
    return SettlementDataArena:NewIns(protoData)
  end)
  if success then
    return obj
  end
  logerror("SettlementDataArena.New failed ", obj)
end

-- Original source @SettlementDataArena.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:Cast]
SettlementDataArena.Cast = function(settlementDataAny)
  if not settlementDataAny then
    return
  end
  if settlementDataAny._type == ESettlementNtf.SNTF_Arena then
    return settlementDataAny
  end
end

-- Original source @SettlementDataArena.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:Ctor]
SettlementDataArena.Ctor = function(self, protoData)
  self._type = ESettlementNtf.SNTF_Arena
  self.protoData = protoData
  self._cache = {}
  self:BuildCache()
end

-- Original source @SettlementDataArena.lua, lines 30-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:BuildCache]
SettlementDataArena.BuildCache = function(self)
  self._cache = {}
  local arena_data = self.protoData.arena_data
  self._cache.teamList = arena_data.teams
  self._cache.teamMap_id = Table.IndexMap(arena_data.teams, "team_id")
  self._cache.result = arena_data.result
  local teamInfoList, teamPlayerInfoList = {}, {}
  for _, team in pairs(arena_data.teams) do
    table.insert(teamInfoList, {
      teamID = team.team_id,
      score = team.score,
      bMyTeam = arena_data.my_team_id == team.team_id
    })
    for _, player in pairs(team.players) do
      local row, remainFindEquipment = {}, 3
      row.teamID = team.team_id
      row.bMyTeam = arena_data.my_team_id == team.team_id
      row.basicInfo = player.basic_info
      if player.ai_info and player.ai_info.level and player.ai_info.level ~= 0 then
        row.isAI = true
        row.basicInfo = player.ai_info
      end
      row.playerID = player.basic_info.player_id
      row.platID = Module.Settlement:GetPlatIDByPlayerInfo(player)
      row.bMySelf = Server.AccountServer:GetPlayerId() == player.basic_info.player_id
      row.gameNick = player.basic_info.game_nick
      row.heroID = player.hero.hero_id
      row.accessories = player.hero.accessories
      row.rank = player.rank or 0
      row.killCount = (player.kill_player_count or 0) + (player.kill_ai_count or 0)
      row.deadCount = player.dead_count
      row.assistCount = player.assist_count
      if IsPS5Family() and Module.Settlement:GetPlatIDByPlayerInfo(player) == PlatIDType.Plat_Playstation then
        local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
        local OnlineIdManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
        if OnlineIdManager and player.basic_info.player_id ~= nil then
          local PS5OnlineId = OnlineIdManager:GetPlayerPlatformIdByOpenId(player.basic_info.player_id)
          if not string.isempty(PS5OnlineId) then
            row.gameNick = PS5OnlineId
          end
        end
      end
      for _, finalProp in pairs(player.final_props) do
        for _, loadProp in pairs(finalProp.load_props) do
          if loadProp.position == ESlotType.MainWeaponLeft or loadProp.position == ESlotType.MainWeaponRight or loadProp.position == ESlotType.Pistrol then
            if not row.weapon then
              row.weapon = ItemBase:NewIns(loadProp.id)
              row.weapon:SetRawPropInfo(loadProp)
              remainFindEquipment = remainFindEquipment - 1
            end
          elseif loadProp.position == ESlotType.Helmet then
            if not row.helmet then
              row.helmet = ItemBase:NewIns(loadProp.id)
              row.helmet:SetRawPropInfo(loadProp)
              remainFindEquipment = remainFindEquipment - 1
            end
          elseif loadProp.position == ESlotType.BreastPlate and not row.breastPlate then
            row.breastPlate = ItemBase:NewIns(loadProp.id)
            row.breastPlate:SetRawPropInfo(loadProp)
            remainFindEquipment = remainFindEquipment - 1
          end
          if remainFindEquipment == 0 then
            break
          end
        end
        if remainFindEquipment == 0 then
          break
        end
      end
      table.insert(teamPlayerInfoList, row)
    end
  end
  table.sort(teamInfoList, Sort.ByField("teamID"))
  table.sort(teamPlayerInfoList, Sort.Preferenced({
    Sort.MatchCriteria(function(x)
      return x.rank ~= 0
    end),
    Sort.ByField("rank"),
    Sort.ByField("playerID")
  }))
  for _, player in pairs(teamPlayerInfoList) do
    for key, team in ipairs(teamInfoList) do
      if player.teamID == team.teamID then
        player.teamIdx = key
        break
      end
    end
  end
  self._cache.teamInfoList = teamInfoList
  self._cache.teamPlayerInfoList = teamPlayerInfoList
end

-- Original source @SettlementDataArena.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:GetMatchInfo]
SettlementDataArena.GetMatchInfo = function(self)
  return self.protoData.match_info
end

-- Original source @SettlementDataArena.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:GetMapID]
SettlementDataArena.GetMapID = function(self)
  local matchInfo = self:GetMatchInfo()
  return matchInfo and matchInfo.mode_info and matchInfo.mode_info.map_id
end

-- Original source @SettlementDataArena.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:Result]
SettlementDataArena.Result = function(self)
  return self._cache.result
end

-- Original source @SettlementDataArena.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:TeamList]
SettlementDataArena.TeamList = function(self)
  return self._cache.teamList
end

-- Original source @SettlementDataArena.lua, lines 170-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:TeamPlayerList]
SettlementDataArena.TeamPlayerList = function(self, teamId)
  local team = self._cache.teamMap_id[teamId]
  if not team then
    return
  end
  return team.players
end

-- Original source @SettlementDataArena.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:TeamInfoList]
SettlementDataArena.TeamInfoList = function(self)
  return self._cache.teamInfoList
end

-- Original source @SettlementDataArena.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementData.SettlementDataArena][string:TeamPlayerInfoList]
SettlementDataArena.TeamPlayerInfoList = function(self)
  return self._cache.teamPlayerInfoList
end

return SettlementDataArena
