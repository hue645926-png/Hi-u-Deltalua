-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ReportServer
-- Debug sources: @ReportServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReportServer = {}

-- Original source @ReportServer.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:InitReportConfigTbl].<upvalue:printtable>.<upvalue:log>
ReportServer.InitReportConfigTbl = function(...)
  loginfo("", "[ReportServer]", ...)
end

-- Original source @ReportServer.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:InitReportConfigTbl].<upvalue:printtable>
ReportServer.InitReportConfigTbl__L18_21 = function(t, prefix)
  log(prefix)
  logtable(t)
end

-- Original source @ReportServer.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:Ctor]
ReportServer.Ctor = function(self)
  self.Events = {}
  self._reportConfig = {}
end

-- Original source @ReportServer.lua, lines 29-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnInitServer]
ReportServer.OnInitServer = function(self)
end

-- Original source @ReportServer.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnDestroyServer]
ReportServer.OnDestroyServer = function(self)
  self:RemoveBindDSReportNTF()
end

-- Original source @ReportServer.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnLoadingGame2Frontend]
ReportServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:FetchServerData()
  self.ReqTableList = {}
  self.ReqInfoTableList = {}
end

-- Original source @ReportServer.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:RemoveCacheReportData]
ReportServer.RemoveCacheReportData = function(self)
  self.mCacheReportData = {}
end

-- Original source @ReportServer.lua, lines 56-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:AddSingleCacheReportData]
ReportServer.AddSingleCacheReportData = function(self, mathchId, playerId)
  if not self.mCacheReportData then
    self.mCacheReportData = {}
  end
  if not self.mCacheReportData[mathchId] then
    self.mCacheReportData[mathchId] = {}
  end
  self.mCacheReportData[mathchId][playerId] = 1
end

-- Original source @ReportServer.lua, lines 69-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:CanReportThisPerson]
ReportServer.CanReportThisPerson = function(self, mathchId, playerId)
  if not self.mCacheReportData or not self.mCacheReportData[mathchId] then
    return true
  end
  if self.mCacheReportData[mathchId] == nil or next(self.mCacheReportData[mathchId]) == nil then
    return true
  end
  local isExist = self.mCacheReportData[mathchId][playerId]
  if isExist == nil then
    return true
  end
  return false
end

-- Original source @ReportServer.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:FetchServerData]
ReportServer.FetchServerData = function(self)
  self:FetchReportConfig()
end

-- Original source @ReportServer.lua, lines 91-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:FetchReportConfig]
ReportServer.FetchReportConfig = function(self)
  local function OnCSTssLoadReportConfigRes(res)
    if res.result == 0 then
      self._reportConfig = res.config
      
      printtable(self._reportConfig, "ReportConfig")
      self:InitReportConfigTbl()
    end
  end

  local req = pb.CSTssLoadReportConfigReq:New()
  req:Request(OnCSTssLoadReportConfigRes)
end

-- Original source @ReportServer.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:BindDSReportNTF]
ReportServer.BindDSReportNTF = function(self)
  if not self.mHasBindReportDS and isvalid(UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPlayerReportDataNTFResult) then
    UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPlayerReportDataNTFResult:Add(self.OnPlayerReportDataNTF, self)
    self.mHasBindReportDS = true
  end
end

-- Original source @ReportServer.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:RemoveBindDSReportNTF]
ReportServer.RemoveBindDSReportNTF = function(self)
  if self.mHasBindReportDS and isvalid(UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPlayerReportDataNTFResult) then
    UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPlayerReportDataNTFResult:Remove(self.OnPlayerReportDataNTF, self)
    self.mHasBindReportDS = false
  end
end

-- Original source @ReportServer.lua, lines 124-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnGameFlowChangeEnter]
ReportServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    self:BindDSReportNTF()
  end
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:RemoveBindDSReportNTF()
  end
end

-- Original source @ReportServer.lua, lines 134-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnGameFlowChangeLeave]
ReportServer.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @ReportServer.lua, lines 137-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:GetReportConfigByScene]
ReportServer.GetReportConfigByScene = function(self, scene)
  if self.config == nil then
    logerror("ReportServer:GetReportConfigByScene, self.config == nil")
    return nil
  end
  if scene < 1 or scene > #self.config then
    logerror("ReportServer:GetReportConfigByScene, index out of range, scene=", scene, "list len=", #self.config)
    return nil
  end
  return self.config[scene]
end

-- Original source @ReportServer.lua, lines 150-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:InitReportConfigTbl]
ReportServer.InitReportConfigTbl__L150_165 = function(self)
  self.config = {}
  for _, configInfo in ipairs(self._reportConfig.scene_display_config) do
    local categroyTbl = {}
    for _, value in ipairs(configInfo.category_config) do
      for _, categoryInfo in ipairs(self._reportConfig.category_config) do
        if categoryInfo.report_category == value then
          table.insert(categroyTbl, categoryInfo)
        end
      end
    end
    printtable(categroyTbl, "categroyTbl")
    self.config[configInfo.report_scene] = categroyTbl
  end
  printtable(self.config, "Report_Config")
end

-- Original source @ReportServer.lua, lines 167-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:FetchTssReport]
ReportServer.FetchTssReport = function(self, reportInfo, reportEndCall)
  if not self:CanReportThisPerson(reportInfo.battle_id, reportInfo.reported_player_id) then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReportSuccess)
    return
  end
  if Server.AccountServer:IsPlayerInGame() then
    self:BindDSReportNTF()
  end
  if self.mHasBindReportDS and not ItemOperaTool.bInSettlement then
    local playerCtrl = GameplayStatics.GetPlayerController(GetWorld(), 0)
    if playerCtrl then
      if not self.ReqTableList then
        self.ReqTableList = {}
      end
      if not self.ReqInfoTableList then
        self.ReqInfoTableList = {}
      end
      table.insert(self.ReqTableList, reportEndCall)
      table.insert(self.ReqInfoTableList, reportInfo)
      playerCtrl:PlayerReportData(reportInfo.report_scence, reportInfo.report_category, reportInfo.report_reason, reportInfo.reported_player_id, reportInfo.report_desc, reportInfo.entrance, LocalizeTool.GetReportId())
      if reportInfo.reported_player_id then
        loginfo("FUNC ReportServer:FetchTssReport Trigger playerCtrl:PlayerReportData", reportInfo.reported_player_id)
      end
    end
    return
  end

  local function OnCSTssReportRes(res)
    if res.result == 0 then
      if reportEndCall then
        reportEndCall()
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReportSuccess)
      self:AddSingleCacheReportData(reportInfo.battle_id, reportInfo.reported_player_id)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReportFail)
    end
  end

  local req = pb.CSTssReportReq:New()
  req.report_scence = reportInfo.report_scence
  req.report_category = reportInfo.report_category
  req.report_reason = reportInfo.report_reason
  req.reported_player_id = reportInfo.reported_player_id
  req.battle_id = reportInfo.battle_id
  req.reported_profile_url = reportInfo.reported_profile_url
  req.report_desc = reportInfo.report_desc
  req.report_content = reportInfo.report_content
  req.entrance = reportInfo.entrance
  if self.mHasBindReportDS and ItemOperaTool.bInSettlement and (reportInfo.entrance == ReportEntrance.ReportSettlementPVP or reportInfo.entrance == ReportEntrance.ReportSettlementPVE) then
    req.entrance = ReportEntrance.ReportBattleRecord
  end
  req.nick_name = reportInfo.nick_name
  req.language_id = LocalizeTool.GetReportId()
  req = self:AttachMatchModeAndSubMode(req)
  req:Request(OnCSTssReportRes)
  if req.reported_player_id then
    loginfo("FUNC ReportServer:FetchTssReport Trigger CSTssReportReq", req.reported_player_id)
  end
end

-- Original source @ReportServer.lua, lines 240-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:OnPlayerReportDataNTF]
ReportServer.OnPlayerReportDataNTF = function(self, RequestId, Result)
  logerror("ReportServer:OnPlayerReportDataNTF", Result == 0, Result)
  if Result == 0 then
    if 0 < #self.ReqTableList then
      local reportEndCallInst = table.remove(self.ReqTableList, 1)
      if reportEndCallInst then
        reportEndCallInst()
      end
    end
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReportSuccess)
    if 0 < #self.ReqInfoTableList then
      local InfoInst = table.remove(self.ReqInfoTableList, 1)
      self:AddSingleCacheReportData(InfoInst.battle_id, InfoInst.reported_player_id)
    end
  else
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReportFail)
  end
end

-- Original source @ReportServer.lua, lines 261-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:AttachMatchModeAndSubMode]
ReportServer.AttachMatchModeAndSubMode = function(self, req)
  local gameMode, subMode = self:GetMatchModeAndSubMode()
  req.mode_id = gameMode
  req.sub_mode = subMode
  return req
end

-- Original source @ReportServer.lua, lines 268-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReportServer][string:GetMatchModeAndSubMode]
ReportServer.GetMatchModeAndSubMode = function(self)
  local matchInfo
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow, EMainFlowStageType.SOLChallenge) then
    matchInfo = Server.GameModeServer:GetMatchMode()
  elseif currentGameFlow ~= EGameFlowStageType.SafeHouse then
    matchInfo = Server.MatchServer:GetMatchModeInfo()
  elseif currentGameFlow ~= EGameFlowStageType.Lobby then
    matchInfo = Server.MatchServer:GetMatchModeInfo()
  else
    matchInfo = Server.MatchServer:GetMatchModeInfo()
  end
  if matchInfo and matchInfo.game_mode then
    if matchInfo.sub_mode then
      return matchInfo.game_mode, matchInfo.sub_mode
    end
    return matchInfo.game_mode, nil
  end
  return nil, nil
end

return ReportServer
