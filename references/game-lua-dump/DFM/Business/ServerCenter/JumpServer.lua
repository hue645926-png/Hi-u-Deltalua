-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.JumpServer
-- Debug sources: @JumpServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpServer = {}

-- Original source @JumpServer.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:Ctor]
JumpServer.Ctor = function(self)
  loginfo("JumpServer:Ctor")
  self._JumpInfo = {}
  self.Events = {
    evtGetJumpInfo = LuaEvent:NewIns("JumpServer.evtGetJumpInfo")
  }
end

-- Original source @JumpServer.lua, lines 35-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:OnDestroyServer]
JumpServer.OnDestroyServer = function(self)
end

-- Original source @JumpServer.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:OnInitServer]
JumpServer.OnInitServer = function(self)
  self:_InitData()
end

-- Original source @JumpServer.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:FetchServerData]
JumpServer.FetchServerData = function(self)
  self:FetchJumpInfoData()
end

-- Original source @JumpServer.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:OnLoadingLogin2Frontend]
JumpServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @JumpServer.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:OnLoadingGame2Frontend]
JumpServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:_InitData()
  self:FetchServerData()
end

-- Original source @JumpServer.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:OnLoadingFrontend2Game]
JumpServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._JumpInfo = {}
end

-- Original source @JumpServer.lua, lines 63-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:_InitData]
JumpServer.InitData = function(self)
  local jumpTable = Facade.TableManager:GetTable("Module/JumpConfig")
  for _, info in jumpTable:LessGCPairs() do
    if not self._JumpInfo[info.JumpId] then
      local newJumpInfo = JumpInfoDefine:new()
      newJumpInfo.JumpId = info.JumpId
      newJumpInfo.JumpFirstEnum = info.JumpFirstEnum
      newJumpInfo.JumpSecendEnum = info.JumpSecendEnum
      newJumpInfo.JumpThridEnum = info.JumpThridEnum
      newJumpInfo.JumpFourthEnum = info.JumpFourthEnum
      newJumpInfo.ExParams = info.ExParams
      newJumpInfo.StartTime = info.StartTime ~= "" and TimeUtil.GetTimeStame(info.StartTime) or 0
      newJumpInfo.EndTime = info.EndTime ~= "" and TimeUtil.GetTimeStame(info.EndTime) or 0
      newJumpInfo.Deeplink = info.Deeplink or ""
      self._JumpInfo[info.JumpId] = newJumpInfo
    end
  end
end

-- Original source @JumpServer.lua, lines 84-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:GetJumpConfigById]
JumpServer.GetJumpConfigById = function(self, JumpId)
  if JumpId == nil then
    return nil
  end
  local info = self._JumpInfo[JumpId]
  if info then
    return info
  end
  return nil
end

-- Original source @JumpServer.lua, lines 95-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:GetJumpIdByDeepline]
JumpServer.GetJumpIdByDeepline = function(self, deeplink)
  local jumpId = 0
  for key, value in pairs(self._JumpInfo) do
    if value.Deeplink == deeplink then
      jumpId = key
      break
    end
  end
  return jumpId
end

-- Original source @JumpServer.lua, lines 106-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.JumpServer][string:FetchJumpInfoData]
JumpServer.FetchJumpInfoData = function(self)
  local function fOnPlayerGetJumpConfigDataRes(res)
    if res.result == 0 then
      local Infos = res.jump_config_datas
      
      for index, info in ipairs(Infos) do
        local jumpInfo = self._JumpInfo[info.jump_id]
        if jumpInfo then
          jumpInfo.JumpId = info.jump_id
          jumpInfo.JumpFirstEnum = info.jump_first_enum
          jumpInfo.JumpSecendEnum = info.jump_secend_enum
          jumpInfo.JumpThridEnum = info.jump_thrid_enum
          jumpInfo.JumpFourthEnum = info.jump_fourth_enum
          if not string.isempty(info.ex_params) then
            jumpInfo.ExParams = info.ex_params
          end
          jumpInfo.StartTime = 0
          jumpInfo.EndTime = 0
          if info.parsed_start_time and 0 < info.parsed_start_time then
            jumpInfo.StartTime = info.parsed_start_time
          end
          if info.parsed_end_time and 0 < info.parsed_end_time then
            jumpInfo.EndTime = info.parsed_end_time
          end
          jumpInfo.Deeplink = info.deeplink
        else
          local newJumpInfo = JumpInfoDefine:new()
          newJumpInfo.JumpId = info.jump_id
          newJumpInfo.JumpFirstEnum = info.jump_first_enum
          newJumpInfo.JumpSecendEnum = info.jump_secend_enum
          newJumpInfo.JumpThridEnum = info.jump_thrid_enum
          newJumpInfo.JumpFourthEnum = info.jump_fourth_enum
          newJumpInfo.ExParams = info.ex_params
          newJumpInfo.StartTime = 0
          newJumpInfo.EndTime = 0
          newJumpInfo.Deeplink = info.deeplink
          self._JumpInfo[info.jump_id] = newJumpInfo
          if info.parsed_start_time and 0 < info.parsed_start_time then
            self._JumpInfo[info.jump_id].StartTime = info.parsed_start_time
          end
          if info.parsed_end_time and 0 < info.parsed_end_time then
            self._JumpInfo[info.jump_id].EndTime = info.parsed_end_time
          end
        end
      end
      self.Events.evtGetJumpInfo:Invoke()
    end
  end

  local req = pb.CSPlayerGetJumpConfigDataReq:New()
  req:Request(fOnPlayerGetJumpConfigDataRes)
end

return JumpServer
