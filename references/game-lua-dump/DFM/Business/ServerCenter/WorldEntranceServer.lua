-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.WorldEntranceServer
-- Debug sources: @WorldEntranceServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WorldEntranceServer = {}

-- Original source @WorldEntranceServer.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:Ctor]
WorldEntranceServer.Ctor = function(self)
  self:InitEvent()
  self:InitData()
end

-- Original source @WorldEntranceServer.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:OnDestroyServer]
WorldEntranceServer.OnDestroyServer = function(self)
end

-- Original source @WorldEntranceServer.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:InitEvent]
WorldEntranceServer.InitEvent = function(self)
  self.evtUnlockSOLMaps = LuaEvent:NewIns("evtUnlockSOLMaps")
end

-- Original source @WorldEntranceServer.lua, lines 27-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:InitData]
WorldEntranceServer.InitData = function(self)
  local worldEntCfgDataTable = Facade.TableManager:GetTable("WorldEntranceConfig")
  self._worldEntInfos = {}
  if worldEntCfgDataTable then
    for _, v in pairs(worldEntCfgDataTable) do
      local mapID = tonumber(v.MapID)
      if Server.GameModeServer:IsValidMapID(mapID) then
        self._worldEntInfos[mapID] = {
          MapID = mapID,
          EntranceIdx = tonumber(v.EntranceIdx),
          EntranceMainName = v.EntranceMainName,
          EntranceSubName = v.EntranceSubName,
          EntranceOrientation = v.EntranceOrientation,
          EntranceDesc = v.EntranceDesc,
          EntranceThumbnail = v.EntranceThumbnail,
          IsDefault = false
        }
      elseif mapID == -1 then
        self._defaultWorldEntInfo = {
          MapID = -1,
          EntranceIdx = -1,
          EntranceMainName = v.EntranceMainName,
          EntranceSubName = v.EntranceSubName,
          EntranceOrientation = v.EntranceOrientation,
          EntranceDesc = v.EntranceDesc,
          EntranceThumbnail = v.EntranceThumbnail,
          IsDefault = true
        }
      end
    end
  end
end

-- Original source @WorldEntranceServer.lua, lines 63-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:UnlockSOLMaps]
WorldEntranceServer.UnlockSOLMaps = function(self)
  local req = pb.CSSOLOMatchModeReq:New()
  req:Request(function(res)
    logtable(res, true)
    if res.result == 0 then
      self.evtUnlockSOLMaps:Invoke(res.MapList)
      self:UpdateMaxTeamPlayerNum(res.MapList)
      Server.ScavServer:UpdateSCAVCharacters()
    elseif res.result == -1 then
      return self:UnlockSOLMaps()
    end
  end)
end

-- Original source @WorldEntranceServer.lua, lines 77-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:UpdateMaxTeamPlayerNum]
WorldEntranceServer.UpdateMaxTeamPlayerNum = function(self, mapList)
  if not mapList then
    return
  end
  for _, v in pairs(mapList) do
    local mapID = tonumber(v.MapID)
    local worldEntInfo = self:GetWorldEntInfoByMapID(mapID)
    for _, V2 in pairs(v.SubModeList) do
      local maxTeamPlayerNum = self:_FindMaxTeamPlayerNum(V2.SubModeList)
      if not worldEntInfo.IsDefault then
        worldEntInfo.MaxTeamPlayerNum = maxTeamPlayerNum
      end
    end
  end
  loginfo("UpdateMaxTeamPlayerNum")
  logtable(self._worldEntInfos, true)
end

-- Original source @WorldEntranceServer.lua, lines 97-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:_FindMaxTeamPlayerNum]
WorldEntranceServer.FindMaxTeamPlayerNum = function(self, subModeList)
  local maxTeamPlayerNum = 0
  for _, v in pairs(subModeList) do
    if v > maxTeamPlayerNum then
      maxTeamPlayerNum = v
    end
  end
  return maxTeamPlayerNum
end

-- Original source @WorldEntranceServer.lua, lines 107-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:GetWorldEntInfoByMapID]
WorldEntranceServer.GetWorldEntInfoByMapID = function(self, mapID)
  mapID = tonumber(mapID)
  for _, v in pairs(self._worldEntInfos) do
    if v.MapID == mapID then
      return v
    end
  end
  logerror(string.format("非法的地图ID（%d）: 没有在MapConfig里找到这个地图ID", mapID))
  return self._defaultWorldEntInfo
end

-- Original source @WorldEntranceServer.lua, lines 118-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:GetWorldEntInfoByMapIDAndSubMode]
WorldEntranceServer.GetWorldEntInfoByMapIDAndSubMode = function(self, mapID, subMode)
  mapID = tonumber(mapID)
  subMode = tonumber(subMode)
  local worldEntCfgDataTable = Facade.TableManager:GetTable("WorldEntranceConfig")
  for _, v in pairs(worldEntCfgDataTable) do
    if tonumber(v.MapID) == mapID and v.EntranceIdx == subMode then
      return v
    end
  end
  logerror(string.format("非法的地图ID（%d）: 没有在MapConfig里找到这个地图ID", mapID))
  return self._defaultWorldEntInfo
end

-- Original source @WorldEntranceServer.lua, lines 131-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:GetWorldEntInfoByIdx]
WorldEntranceServer.GetWorldEntInfoByIdx = function(self, entranceIdx)
  entranceIdx = tonumber(entranceIdx)
  for _, v in pairs(self._worldEntInfos) do
    if v.EntranceIdx == entranceIdx then
      return v
    end
  end
  return self._defaultWorldEntInfo
end

-- Original source @WorldEntranceServer.lua, lines 141-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:GetPMCInfos]
WorldEntranceServer.GetPMCInfos = function(self)
  local PMCInfos = {
    CampHeroId = Server.HeroServer:GetCurUsedHeroId(),
    HeroNameState = 0
  }
  return PMCInfos
end

-- Original source @WorldEntranceServer.lua, lines 150-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.WorldEntranceServer][string:GetSCAVInfos]
WorldEntranceServer.GetSCAVInfos = function(self)
  local SCAVInfos = {
    CampHeroId = Server.ScavServer:GetSelectedHeroId(),
    HeroNameState = 0,
    IsSCAV = true
  }
  loginfo("GetSCAVInfos", Server.ScavServer:GetSelectedHeroId())
  return SCAVInfos
end

return WorldEntranceServer
