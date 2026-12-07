-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SeasonServer
-- Debug sources: @SeasonServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SeasonServer = {}

-- Original source @SeasonServer.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonLevelUnlockInfo].<upvalue:log>
SeasonServer.GetSeasonLevelUnlockInfo = function(...)
  print("", "[SeasonServer]", ...)
end

-- Original source @SeasonServer.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:SetSeasonChangeInfo].<upvalue:xxwwerror>
SeasonServer.SetSeasonChangeInfo = function(...)
  loginfo("[xxww] @error@", ...)
end

-- Original source @SeasonServer.lua, lines 26-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:Ctor]
SeasonServer.Ctor = function(self)
  log("SeasonServer:Ctor")
  self.Events = {}
  self.MAX_SEASON_LEVEL = 50
  self.SeasonData = {}
  self.SeasonLevel = 1
  self.SeasonExp = 0
  self.PreSeasonLevel = 1
  self.PreSeasonExp = 0
  self.SeasonTable = {}
  self:InitSeasonTable()
end

-- Original source @SeasonServer.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonLevel]
SeasonServer.GetSeasonLevel = function(self)
  return self.SeasonLevel
end

-- Original source @SeasonServer.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:OnInitServer]
SeasonServer.OnInitServer = function(self, ...)
  log("SeasonServer:OnInitServer")
  Facade.ProtoManager:AddNtfListener("CSAccountExpChangeNtf", self.OnAccountExpChangeNtf, self)
  self:InitSeasonTable()
end

-- Original source @SeasonServer.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:OnDestroyServer]
SeasonServer.OnDestroyServer = function(self, ...)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @SeasonServer.lua, lines 61-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:SetSeasonChangeInfo]
SeasonServer.SetSeasonChangeInfo__L61_73 = function(self, info)
  if info then
    self.SeasonLevel = info.level
    self.SeasonExp = info.exp
    self.SeasonDisExp = info.next_level_exp
    self.PreSeasonLevel = info.old_level
    self.PreSeasonExp = info.old_exp
    self.PreSeasonDisExp = info.old_next_level_exp
    self.DeltaExp = info.delta_exp
  else
    xxwwerror("SeasonServer:SetSeasonChangeInfo info is nil!")
  end
end

-- Original source @SeasonServer.lua, lines 75-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:OnAccountExpChangeNtf]
SeasonServer.OnAccountExpChangeNtf = function(self, ntf)
  log("SeasonServer:OnAccountExpChangeNtf")
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    log("warning 局内的经验变化不显示", Facade.GameFlowManager:CheckIsInFrontEnd())
    return
  end
  if ntf.source == ExpNtfChangeSource.season then
    local Change = ntf.change
    self:SetSeasonChangeInfo(Change)
  end
end

-- Original source @SeasonServer.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetIsLevelUp]
SeasonServer.GetIsLevelUp = function(self)
  return self.SeasonLevel > self.PreSeasonLevel
end

-- Original source @SeasonServer.lua, lines 95-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetPlayerProfileSeasonInfo]
SeasonServer.GetPlayerProfileSeasonInfo = function(self, fCallback)
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.player_id = Server.AccountServer:GetPlayerId()
  req.client_flag = 0
  req:Request(function(res)
    loginfo("OnCSAccountGetPlayerProfileRes")
    logtable(res)
    if res.result == 0 then
      local Profile = res.season_info
      Server.AccountServer:SetProfilePicUrl(res.pic_url)
      self.SeasonLevel = Profile.level
      self.SeasonExp = Profile.exp
      self.SeasonDisExp = Profile.next_level_exp
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.GetSeasonExpFailed)
      local Profile = {
        level = 1,
        exp = 0,
        next_level_exp = 1
      }
      self.SeasonLevel = Profile.level
      self.SeasonExp = Profile.exp
      self.SeasonDisExp = Profile.next_level_exp
    end
    if fCallback then
      fCallback()
    end
  end)
end

-- Original source @SeasonServer.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:FetchSeasonData]
SeasonServer.FetchSeasonData = function(self)
  log("SeasonServer:FetchSeasonData")
end

-- Original source @SeasonServer.lua, lines 127-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:InitSeasonTable]
SeasonServer.InitSeasonTable = function(self)
  log("SeasonServer:InitSeasonTable")
  local PlayerProfileExpTab = Facade.TableManager:GetTable("SeasonLevel") or {}
  local tab = {}
  for i, v in pairs(PlayerProfileExpTab) do
    local Level = tonumber(v.Level)
    local Exp = tonumber(v.Experience)
    local LevelPrize = v.LevelPrize
    local Unlock1 = v.Unlock1
    local Unlock2 = v.Unlock2
    tab[Level] = {
      Exp = Exp,
      LevelPrize = LevelPrize,
      Level = Level,
      Unlock1 = Unlock1,
      Unlock2 = Unlock2
    }
  end
  self.SeasonTable = tab
  return tab
end

-- Original source @SeasonServer.lua, lines 144-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonLevelTable]
SeasonServer.GetSeasonLevelTable = function(self, Level)
  log("SeasonServer:GetSeasonLevelTable", Level, type(Level))
  if type(Level) == "string" then
    log("error", "SeasonServer:GetSeasonLevelTable Level type is string")
    Level = tonumber(Level)
  end
  if 50 < Level then
    return {}
  end
  local str = self.SeasonTable[Level].LevelPrize or ""
  local arr = string.split(str, ";")
  local t = {}
  for i, v in ipairs(arr) do
    local tmp = string.split(v, ":")
    t[tmp[1]] = tmp[2]
  end
  return t
end

-- Original source @SeasonServer.lua, lines 165-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonExp]
SeasonServer.GetSeasonExp = function(self, Level)
  log("SeasonServer:GetSeasonExp")
  if 70 < Level then
    return 99999999
  else
    return self.SeasonTable[Level] and self.SeasonTable[Level].Exp or 99999999
  end
end

-- Original source @SeasonServer.lua, lines 175-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonLevelPrizeItems]
SeasonServer.GetSeasonLevelPrizeItems = function(self, Level)
  log("SeasonServer:GetSeasonLevelPrizeItems", Level, type(Level))
  if type(Level) == "string" then
    log("error", "SeasonServer:GetSeasonLevelPrizeItems Level type is string")
    Level = tonumber(Level)
  end
  if Level >= self.MAX_SEASON_LEVEL then
    return {}
  end
  self.SeasonTable = self.SeasonTable or self:InitSeasonTable()
  local str = self.SeasonTable[Level].LevelPrize or ""
  local arr = string.split(str, ";")
  local t = {}
  for i, v in ipairs(arr) do
    local tmp = string.split(v, ":")
    t[tmp[1]] = tmp[2]
  end
  return t
end

-- Original source @SeasonServer.lua, lines 196-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SeasonServer][string:GetSeasonLevelUnlockInfo]
SeasonServer.GetSeasonLevelUnlockInfo__L196_208 = function(self, Level)
  log("SeasonServer:GetSeasonLevelUnlockInfo", Level, type(Level))
  if type(Level) == "string" then
    log("error", "SeasonServer:GetSeasonLevelUnlockInfo Level type is string")
    Level = tonumber(Level)
  end
  if Level >= self.MAX_SEASON_LEVEL then
    return {}
  end
  local Unlock1 = self.SeasonTable[Level].Unlock1
  local Unlock2 = self.SeasonTable[Level].Unlock2
  return {Unlock1, Unlock2}
end

return SeasonServer
