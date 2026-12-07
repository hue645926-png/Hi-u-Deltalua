-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS
-- Debug sources: @ModeLobbyLogic_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeLobbyLogic_OS = {}

-- Original source @ModeLobbyLogic_OS.lua, lines 145-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallIconPath].<upvalue:_ModeIconPathTag>
ModeLobbyLogic_OS.GetModeHallIconPath = function(path)
  if not path or path == "" then
    return "nil"
  end
  if string.find(path, "Hall_OS_SOL", 1, true) then
    return "Hall_OS_SOL"
  end
  if string.find(path, "Hall_OS_Battle", 1, true) then
    return "Hall_OS_Battle"
  end
  if string.find(path, "Sp_01", 1, true) then
    return "Sp_01"
  end
  if string.find(path, "Sp_02", 1, true) then
    return "Sp_02"
  end
  return path
end

-- Original source @ModeLobbyLogic_OS.lua, lines 165-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeIconDiag]
ModeLobbyLogic_OS.LogModeIconDiag = function(tag, ...)
  if not REGION_OVERSEAS then
    return
  end
  local n = select("#", ...)
  local parts = {
    "[ModeIconDiag]",
    tostring(tag)
  }
  for i = 1, n do
    parts[#parts + 1] = tostring(select(i, ...))
  end
  local line = table.concat(parts, " ")
  loginfo(line)
  print(line)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 180-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterMode].<upvalue:Trace>
ModeLobbyLogic_OS.EnterMode = function(...)
  local n = select("#", ...)
  local parts = {TRACE_TAG}
  for i = 1, n do
    parts[#parts + 1] = tostring(select(i, ...))
  end
  local line = table.concat(parts, " ")
  logerror(line)
  print(line)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 194-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:DGTrace>
ModeLobbyLogic_OS.CancelActivityDirectGameplay = function(...)
  local n = select("#", ...)
  local parts = {DG_TRACE_TAG}
  for i = 1, n do
    parts[#parts + 1] = tostring(select(i, ...))
  end
  local line = table.concat(parts, " ")
  logerror(line)
  print(line)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 206-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:TraceGotoLobby>
ModeLobbyLogic_OS.GotoLobbyFromModeHall = function(...)
  if ModeLobbyLogic_OS._activityDirectPending then
    DGTrace("GotoLobby", ...)
  else
    Trace("GotoLobby", ...)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 215-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterMode].<upvalue:_LogEnterHallDiag>.<upvalue:_ShouldUseDGTrace>
ModeLobbyLogic_OS.EnterMode__L215_227 = function(tag)
  if not G_ModeHallOS_DirectToGameplay then
    return false
  end
  if ModeLobbyLogic_OS._activityDirectPending then
    return true
  end
  if type(tag) == "string" then
    return tag:find("activity", 1, true) ~= nil or tag:find("EnterActivity", 1, true) ~= nil
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DGTrace]
ModeLobbyLogic_OS.DGTrace = function(...)
  DGTrace(...)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 239-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_GetSwitchModeForCamp>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L239_252 = function(camp)
  local ESwitchMode = Module.GameMode and Module.GameMode.Config and Module.GameMode.Config.ESwitchMode
  if not ESwitchMode then
    return nil
  end
  if camp == MatchGameMode.WorldGameMode then
    return ESwitchMode.SOL
  elseif camp == MatchGameMode.TDMGameMode then
    return ESwitchMode.MP
  elseif camp == MatchGameMode.BlackHawkDown then
    return ESwitchMode.BHD
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 257-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_IsAlreadyOnTargetLobbyCamp>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L257_274 = function(camp)
  local armedForce = Server.ArmedForceServer and Server.ArmedForceServer.GetCurArmedForceMode and Server.ArmedForceServer:GetCurArmedForceMode() or nil
  local route = camp and _CAMP_LOBBY_ROUTE[camp]
  if not route or armedForce ~= route.armedForce then
    return false
  end
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if camp == MatchGameMode.WorldGameMode then
    return Facade.GameFlowManager:CheckMainFlowSOL(flow) and Facade.UIManager:GetCurrentStackUIId() == UIName2ID.IrisWorldEntryMainPanel
  end
  if camp == MatchGameMode.TDMGameMode then
    return flow == EGameFlowStageType.Lobby and Facade.UIManager:GetCurrentStackUIId() == UIName2ID.BattlefieldEntryMainPanel
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 276-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_ApplyGotoLobbyFlowEvt>.<upvalue:_ClearSOL3DEnterFlags>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L276_281 = function()
  IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse = false
  if Module.IrisSafeHouse and Module.IrisSafeHouse.SetForceEnter3DSafeHouse then
    Module.IrisSafeHouse:SetForceEnter3DSafeHouse(false)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 286-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterMode].<upvalue:_LogEnterHallDiag>
ModeLobbyLogic_OS.EnterMode__L286_321 = function(tag, camp)
  local flow = Facade and Facade.GameFlowManager and Facade.GameFlowManager.GetCurrentGameFlow and Facade.GameFlowManager:GetCurrentGameFlow() or "flow_nil"
  local stackId = Facade and Facade.UIManager and Facade.UIManager.GetCurrentStackUIId and Facade.UIManager:GetCurrentStackUIId() or "stack_nil"
  local armedForce = Server.ArmedForceServer and Server.ArmedForceServer.GetCurArmedForceMode and Server.ArmedForceServer:GetCurArmedForceMode() or "armed_nil"
  local bMainSOL = Facade and Facade.GameFlowManager and Facade.GameFlowManager.CheckMainFlowSOL and Facade.GameFlowManager:CheckMainFlowSOL(flow) or false
  local bAlready = camp and _IsAlreadyOnTargetLobbyCamp(camp) or false
  if _ShouldUseDGTrace(tag) then
    DGTrace("DIAG", tag, "camp=", tostring(camp), "armed=", armedForce, "flow=", flow, "mainSOL=", bMainSOL, "stack=", stackId, "stackIsIris=", tostring(stackId == UIName2ID.IrisWorldEntryMainPanel), "stackIsModeHall=", tostring(stackId == UIName2ID.ModeLobbyView_OS), "bShould3D=", tostring(IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse), "bForce3DNext=", tostring(IrisSafeHouseGameFlowLogic.bForceEnter3DSafeHouseNextTime), "alreadyOnHall=", tostring(bAlready))
  else
    Trace("DIAG", tag, "camp=", tostring(camp), "armed=", armedForce, "flow=", flow, "mainSOL=", bMainSOL, "stack=", stackId, "stackIsIris=", tostring(stackId == UIName2ID.IrisWorldEntryMainPanel), "stackIsModeHall=", tostring(stackId == UIName2ID.ModeLobbyView_OS), "bShould3D=", tostring(IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse), "bForce3DNext=", tostring(IrisSafeHouseGameFlowLogic.bForceEnter3DSafeHouseNextTime), "alreadyOnHall=", tostring(bAlready))
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 326-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogEnterHallDiag]
ModeLobbyLogic_OS.LogEnterHallDiag = function(tag, camp)
  _LogEnterHallDiag(tag, camp)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 339-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveModeHallCamp]
ModeLobbyLogic_OS.ResolveModeHallCamp = function(matchModeId, row)
  matchModeId = tonumber(matchModeId)
  if not matchModeId then
    return nil
  end
  if _PERMANENT_MATCH_MODE_IDS[matchModeId] then
    return matchModeId
  end
  local gameMode = -1
  if Module.GameMode and Module.GameMode.GetGameModeByMatchModeId then
    gameMode = Module.GameMode:GetGameModeByMatchModeId(matchModeId) or -1
  end
  if row and row.IsActivityMode then
    local osRow = ModeLobbyLogic_OS.GetOverseaModeRow(matchModeId)
    local typeId = osRow and tonumber(osRow.MatchModeTypeID)
    if typeId == 1 then
      ModeLobbyLogic_OS.LogModeIconDiag("ResolveActivityCamp", "matchModeId=", matchModeId, "via=MatchModeTypeID", "typeId=", typeId, "camp=WorldGameMode")
      return MatchGameMode.WorldGameMode
    end
    if typeId == 2 then
      ModeLobbyLogic_OS.LogModeIconDiag("ResolveActivityCamp", "matchModeId=", matchModeId, "via=MatchModeTypeID", "typeId=", typeId, "camp=TDMGameMode")
      return MatchGameMode.TDMGameMode
    end
    local camp = gameMode == MatchGameMode.WorldGameMode and MatchGameMode.WorldGameMode or MatchGameMode.TDMGameMode
    ModeLobbyLogic_OS.LogModeIconDiag("ResolveActivityCamp", "matchModeId=", matchModeId, "via=fallback", "gameMode=", gameMode, "typeId=", typeId, "camp=", camp, "VideoName=", row.VideoName)
    return camp
  end
  if gameMode and _CAMP_LOBBY_ROUTE[gameMode] then
    return gameMode
  end
  if Module.GameMode and Module.GameMode.GetGameRuleByMatchModeId and Module.GameMode:GetGameRuleByMatchModeId(matchModeId) == MatchGameRule.ArenaGameRule then
    return MatchGameMode.WorldGameMode
  end
  if Server.GameModeServer and type(Server.GameModeServer.GetTDMMapInGroup) == "function" then
    local ok, groupMaps = pcall(Server.GameModeServer.GetTDMMapInGroup, Server.GameModeServer, matchModeId)
    if ok and groupMaps and not table.isempty(groupMaps) then
      return MatchGameMode.TDMGameMode
    end
  end
  if row and row.VideoName then
    if row.VideoName == "ModeHall_HotZone" then
      return MatchGameMode.WorldGameMode
    end
    if row.VideoName == "ModeHall_Overload" then
      return MatchGameMode.TDMGameMode
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 421-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallRowCamp]
ModeLobbyLogic_OS.GetModeHallRowCamp = function(row)
  if not row then
    return nil
  end
  return ModeLobbyLogic_OS.ResolveModeHallCamp(row.MatchModeID, row)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResetReportModeSwitchState]
ModeLobbyLogic_OS.ResetReportModeSwitchState = function()
  ModeLobbyLogic_OS._lastReportedModeSwitch = nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 439-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveReportModeSwitchFromRow]
ModeLobbyLogic_OS.ResolveReportModeSwitchFromRow = function(row)
  if not row then
    return nil, nil
  end
  local gameMode = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
  local clientModeId = tonumber(row.MatchModeID)
  if not (gameMode and gameMode ~= 0 and clientModeId) or clientModeId == 0 then
    return nil, nil
  end
  return gameMode, clientModeId
end

-- Original source @ModeLobbyLogic_OS.lua, lines 459-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:_SendReportModeSwitch]
ModeLobbyLogic_OS.SendReportModeSwitch = function(gameMode, clientModeId, bActivityDual, lobbyClientModeId)
  local last = ModeLobbyLogic_OS._lastReportedModeSwitch
  if last and last.gameMode == gameMode and last.clientModeId == clientModeId then
    return
  end
  if Server.ModeHallServer and Server.ModeHallServer.ReportModeSwitch then
    if bActivityDual then
      Server.ModeHallServer:ReportModeSwitch(gameMode, clientModeId)
      Server.ModeHallServer:ReportModeSwitch(gameMode, lobbyClientModeId)
    else
      Server.ModeHallServer:ReportModeSwitch(gameMode, clientModeId)
    end
  end
  local ok, Tracker = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
  if ok and Tracker and Tracker.ReportModeSwitch and last then
    Tracker.ReportModeSwitch(last.gameMode, gameMode, last.clientModeId, clientModeId)
  end
  ModeLobbyLogic_OS._lastReportedModeSwitch = {gameMode = gameMode, clientModeId = clientModeId}
end

-- Original source @ModeLobbyLogic_OS.lua, lines 485-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ReportModeSwitchFromRow]
ModeLobbyLogic_OS.ReportModeSwitchFromRow = function(row)
  if IsBuildRegionCN() or not REGION_OVERSEAS then
    return
  end
  local gameMode, clientModeId = ModeLobbyLogic_OS.ResolveReportModeSwitchFromRow(row)
  if not gameMode or not clientModeId then
    return
  end
  local lobbyClientModeId = gameMode
  local bActivityDual = row and row.IsActivityMode == true and clientModeId ~= lobbyClientModeId and (ModeLobbyLogic_OS.IsModeHallActivitySOL(row) or ModeLobbyLogic_OS.IsModeHallActivityMP(row))
  ModeLobbyLogic_OS._SendReportModeSwitch(gameMode, clientModeId, bActivityDual, lobbyClientModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 508-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ReportModeSwitchLobbyLevel]
ModeLobbyLogic_OS.ReportModeSwitchLobbyLevel = function(matchModeId)
  if IsBuildRegionCN() or not REGION_OVERSEAS then
    return
  end
  matchModeId = tonumber(matchModeId)
  if not matchModeId or matchModeId == 0 then
    return
  end
  ModeLobbyLogic_OS._SendReportModeSwitch(matchModeId, matchModeId, false, nil)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 556-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallModeIconRefIndex]
ModeLobbyLogic_OS.GetModeHallModeIconRefIndex = function(row, bHotTab)
  local camp = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
  if not camp then
    return nil
  end
  return _MODE_HALL_ITEM_ICON_SYNC_SETMODE[camp]
end

-- Original source @ModeLobbyLogic_OS.lua, lines 566-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallIconSetModeIndex]
ModeLobbyLogic_OS.GetModeHallIconSetModeIndex = function(row)
  local camp = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
  local idx = camp and _MODE_HALL_ITEM_ICON_SETMODE[camp] or nil
  ModeLobbyLogic_OS.LogModeIconDiag("GetModeHallIconSetModeIndex", "title=", row and row.ModeTitle, "matchModeId=", row and row.MatchModeID, "camp=", camp, "setModeIdx=", idx)
  return idx
end

-- Original source @ModeLobbyLogic_OS.lua, lines 580-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallIconSyncSetModeIndex]
ModeLobbyLogic_OS.GetModeHallIconSyncSetModeIndex = function(row)
  local camp = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
  local idx = camp and _MODE_HALL_ITEM_ICON_SYNC_SETMODE[camp] or nil
  ModeLobbyLogic_OS.LogModeIconDiag("GetModeHallIconSyncSetModeIndex", "title=", row and row.ModeTitle, "matchModeId=", row and row.MatchModeID, "camp=", camp, "syncSetModeIdx=", idx)
  return idx
end

-- Original source @ModeLobbyLogic_OS.lua, lines 597-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyModeHallRefImageListIcon]
ModeLobbyLogic_OS.ApplyModeHallRefImageListIcon = function(owner, imageWidget, index)
  if not (owner and imageWidget) or index == nil then
    return false
  end
  index = math.floor(tonumber(index) or -1)
  if index < 0 then
    return false
  end
  local refList = owner.RefImageList or owner.Ref_Image_List or owner.BPRefImageList or owner.SetMode
  if not refList or type(refList.Get) ~= "function" then
    ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=RefImageList missing")
    return false
  end
  local num
  if type(refList.Num) == "function" then
    local ok, n = pcall(function()
      return refList:Num()
    end)
    num = ok and n or nil
  elseif type(refList.Num) == "number" then
    num = refList.Num
  end
  if not num or index >= num then
    ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=index OOR", "idx=", index, "num=", num)
    return false
  end
  local getOk, soft = pcall(function()
    return refList:Get(index)
  end)
  if not getOk then
    ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=Get throw", "idx=", index, "err=", tostring(soft))
    return false
  end
  local path = ""
  if soft then
    local strOk, strOrErr = pcall(FLuaHelper.SoftObjectPtrToString, soft)
    path = strOk and strOrErr or ""
    if not strOk then
      ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=SoftObjectPtrToString throw", "idx=", index, "err=", tostring(strOrErr))
    end
  end
  if path == "" then
    ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=empty soft ptr", "idx=", index)
    return false
  end
  local cpp = imageWidget.__cppinst or imageWidget
  if imageWidget.AsyncSetImagePath then
    imageWidget:AsyncSetImagePath(path, false)
  elseif cpp and cpp.AsyncSetImagePath then
    cpp:AsyncSetImagePath(path, false)
  else
    local clsName = LAI and LAI.GetObjectClassName and cpp and LAI.GetObjectClassName(cpp) or "?"
    ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "fail=no AsyncSetImagePath", "cls=", clsName, "idx=", index)
    return false
  end
  if imageWidget.Visible then
    imageWidget:Visible()
  elseif cpp and cpp.SetVisibility then
    cpp:SetVisibility(ESlateVisibility.Visible)
  end
  ModeLobbyLogic_OS.LogModeIconDiag("ApplyRefImageListIcon", "idx=", index, "path=", path)
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 675-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyModeHallModeIconWidgets]
ModeLobbyLogic_OS.ApplyModeHallModeIconWidgets = function(owner, wtModeIcon, wtModeIcon1, row, bHotTab)
  local idx = ModeLobbyLogic_OS.GetModeHallModeIconRefIndex(row, bHotTab)
  local syncIdx = ModeLobbyLogic_OS.GetModeHallIconSyncSetModeIndex(row)
  if idx == nil and syncIdx == nil then
    return
  end
  bHotTab = bHotTab == true
  local series = "sync"
  ModeLobbyLogic_OS.LogModeIconDiag("ApplyModeIconWidgets", "title=", row and row.ModeTitle, "matchModeId=", row and row.MatchModeID, "bHotTab=", bHotTab, "isHD=", IsHD(), "series=", series, "refIdx=", idx, "syncIdx=", syncIdx)

  local function _applyPath(imageWidget, bForceSync)
    if not imageWidget then
      return
    end
    local camp = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
    if bForceSync then
    end
    local path = ModeLobbyLogic_OS.GetModeHallIconPathByCamp(camp, bHotTab)
    if not path or path == "" then
      return
    end
    imageWidget:AsyncSetImagePath(path, false)
    imageWidget:Visible()
  end

  if not IsHD() then
    _applyPath(wtModeIcon, false)
    _applyPath(wtModeIcon1, true)
    return
  end
  if wtModeIcon and idx ~= nil then
    local setModeOk = pcall(function()
      owner:SetMode(idx)
    end)
    if setModeOk then
      ModeLobbyLogic_OS.LogModeIconDiag("ApplyModeIconWidgets", "via=SetMode", "idx=", idx)
    else
      ModeLobbyLogic_OS.ApplyModeHallRefImageListIcon(owner, wtModeIcon, idx)
    end
  end
  if wtModeIcon1 and syncIdx ~= nil then
    ModeLobbyLogic_OS.ApplyModeHallRefImageListIcon(owner, wtModeIcon1, syncIdx)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 732-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetHallSwitchModeIconIndex]
ModeLobbyLogic_OS.GetHallSwitchModeIconIndex = function(curUIId)
  local idx = curUIId and _HALL_SWITCH_MODE_ICON_INDEX[curUIId] or nil
  ModeLobbyLogic_OS.LogModeIconDiag("GetHallSwitchModeIconIndex", "stackUIId=", curUIId, "setModeIdx=", idx)
  return idx
end

-- Original source @ModeLobbyLogic_OS.lua, lines 746-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallIconPathByCamp]
ModeLobbyLogic_OS.GetModeHallIconPathByCamp = function(camp, bHotTab)
  if not camp then
    return nil
  end
  if not IsHD() or not bHotTab then
    return _OS_MODE_ICON_SYNC[camp]
  end
  return _OS_MODE_ICON_HALL[camp]
end

-- Original source @ModeLobbyLogic_OS.lua, lines 759-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeHallIconPath]
ModeLobbyLogic_OS.GetModeHallIconPath__L759_770 = function(row, bHotTab)
  local camp = ModeLobbyLogic_OS.GetModeHallRowCamp(row)
  local icon = ModeLobbyLogic_OS.GetModeHallIconPathByCamp(camp, bHotTab)
  ModeLobbyLogic_OS.LogModeIconDiag("GetModeHallIconPath", "title=", row and row.ModeTitle, "matchModeId=", row and row.MatchModeID, "camp=", camp, "bHotTab=", bHotTab, "iconTag=", _ModeIconPathTag(icon))
  return icon
end

-- Original source @ModeLobbyLogic_OS.lua, lines 775-777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsModeHallRowCamp]
ModeLobbyLogic_OS.IsModeHallRowCamp = function(row, camp)
  return ModeLobbyLogic_OS.GetModeHallRowCamp(row) == camp
end

-- Original source @ModeLobbyLogic_OS.lua, lines 781-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsModeHallActivitySOL]
ModeLobbyLogic_OS.IsModeHallActivitySOL = function(row)
  return ModeLobbyLogic_OS.IsModeHallRowCamp(row, MatchGameMode.WorldGameMode)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 787-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsModeHallActivityMP]
ModeLobbyLogic_OS.IsModeHallActivityMP = function(row)
  if not row or row.IsActivityMode ~= true then
    return false
  end
  return ModeLobbyLogic_OS.IsModeHallRowCamp(row, MatchGameMode.TDMGameMode)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 796-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsModeHallActivityBHD]
ModeLobbyLogic_OS.IsModeHallActivityBHD = function(row)
  if not row or row.IsActivityMode ~= true then
    return false
  end
  return ModeLobbyLogic_OS.IsModeHallRowCamp(row, MatchGameMode.BlackHawkDown)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 804-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetGameModeList]
ModeLobbyLogic_OS.GetGameModeList = function()
  local gameConfig = Facade.TableManager:GetTable("ModeHallGameConfig")
  local list = {}
  for _, value in pairs(gameConfig) do
    if not value.IsActivityMode then
      local bSkip = false
      if value.MatchModeID == MatchGameMode.BlackHawkDown then
        bSkip = true
      end
      if not bSkip then
        table.insert(list, value)
      end
    end
  end
  local recom = Module.LitePackage and Module.LitePackage.GetModeRecommendation and Module.LitePackage:GetModeRecommendation() or "SOL"

  local function _ModeRank(matchModeId)
    if matchModeId == MatchGameMode.WorldGameMode then
      return recom == "SOL" and 1 or 2
    elseif matchModeId == MatchGameMode.TDMGameMode then
      return recom == "MP" and 1 or 2
    else
      return 3
    end
  end

  table.sort(list, function(a, b)
    return _ModeRank(a.MatchModeID) < _ModeRank(b.MatchModeID)
  end)
  return list
end

-- Original source @ModeLobbyLogic_OS.lua, lines 844-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetOverseaModeRow]
ModeLobbyLogic_OS.GetOverseaModeRow = function(matchModeID)
  if matchModeID == nil then
    return nil
  end
  local cfg = Facade.TableManager:GetTable("ModeHallGameConfig_Oversea")
  if not cfg then
    return nil
  end
  for _, row in pairs(cfg) do
    if row.MatchModeID == matchModeID then
      return row
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 859-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetHotTabDisplayRowForSmallItem]
ModeLobbyLogic_OS.GetHotTabDisplayRowForSmallItem = function(mainRow)
  if not mainRow then
    return nil
  end
  local title = mainRow.ModeTitle
  local detail = mainRow.ModeDetail
  local imagePath = mainRow.ImagePath
  local osRow = ModeLobbyLogic_OS.GetOverseaModeRow(mainRow.MatchModeID)
  if osRow then
    if osRow.ModeTitle and osRow.ModeTitle ~= "" then
      title = osRow.ModeTitle
    end
    if osRow.ModeSubTitle and osRow.ModeSubTitle ~= "" then
      detail = osRow.ModeSubTitle
    elseif osRow.ModeDetail and osRow.ModeDetail ~= "" then
      detail = osRow.ModeDetail
    end
    if osRow.SelectionImagePath and osRow.SelectionImagePath ~= "" then
      imagePath = osRow.SelectionImagePath
    end
  end
  return {
    ID = mainRow.ID,
    MatchModeID = mainRow.MatchModeID,
    JumpId = mainRow.JumpId,
    ModeTitle = title,
    ModeDetail = detail,
    ImagePath = imagePath,
    VideoName = mainRow.VideoName,
    IsActivityMode = mainRow.IsActivityMode,
    IsBossMode = mainRow.IsBossMode
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 897-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeTitleFromConfig]
ModeLobbyLogic_OS.GetModeTitleFromConfig = function(data)
  if not data then
    return ""
  end
  if data.ModeTitle ~= nil and data.ModeTitle ~= "" then
    return data.ModeTitle
  end
  if data.IsActivityMode and Module.GameMode and Module.GameMode.GetModeHallName then
    local name = Module.GameMode:GetModeHallName(data.MatchModeID)
    if name and name ~= "" and name ~= "#" then
      return name
    end
  end
  return ""
end

-- Original source @ModeLobbyLogic_OS.lua, lines 916-936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeCategoryTitle]
ModeLobbyLogic_OS.GetModeCategoryTitle = function(matchModeId, row)
  matchModeId = tonumber(matchModeId)
  if not matchModeId then
    return ""
  end
  local loc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if not loc then
    return ""
  end
  local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, row)
  if camp == MatchGameMode.WorldGameMode then
    return loc.IrisModeTitle
  end
  if camp == MatchGameMode.TDMGameMode then
    return loc.BFModeTitle
  end
  if camp == MatchGameMode.BlackHawkDown then
    return loc.BlackHawkTitle
  end
  logwarning("[ModeLobbyLogic_OS] GetModeCategoryTitle no camp matchModeId=", matchModeId, "camp=", tostring(camp))
  return ""
end

-- Original source @ModeLobbyLogic_OS.lua, lines 954-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugSetHotTabTraceEnabled]
ModeLobbyLogic_OS.DebugSetHotTabTraceEnabled = function(bEnabled)
  _hotTabTraceEnabled = bEnabled == true
  loginfo("[ModeLobbyLogic_OS] HotTabTrace enabled=", _hotTabTraceEnabled)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 959-969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetActivityModeList].<upvalue:_HotTabTrace>
ModeLobbyLogic_OS.GetActivityModeList = function(...)
  if not _hotTabTraceEnabled then
    return
  end
  local n = select("#", ...)
  local parts = {HOT_TAB_TRACE_TAG}
  for i = 1, n do
    parts[#parts + 1] = tostring(select(i, ...))
  end
  local line = table.concat(parts, " ")
  print(line)
  logerror(line)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 971-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetActivityModeList].<upvalue:_NormMatchModeIdForHotTab>
ModeLobbyLogic_OS.GetActivityModeList__L971_975 = function(id)
  if id == nil then
    return nil
  end
  local n = tonumber(id)
  return n or id
end

-- Original source @ModeLobbyLogic_OS.lua, lines 980-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetV1ActivityModeList].<upvalue:_IsTrunkSolActivityRowVisible>
ModeLobbyLogic_OS.GetV1ActivityModeList = function(value)
  local gameMode = Module.GameMode:GetGameModeByMatchModeId(value.MatchModeID)
  if gameMode ~= MatchGameMode.WorldGameMode then
    return false
  end
  local gameRule = Module.GameMode:GetGameRuleByMatchModeId(value.MatchModeID)
  if gameRule == MatchGameRule.ArenaGameRule then
    return Server.GameModeServer:CheckArenaIsNotLockByTime()
  elseif gameRule == MatchGameRule.SOLChallengeRule then
    return Server.LobbySOLChallengeServer:IsChallengeModeOpen()
  elseif gameRule == MatchGameRule.PeakRanksGameRule then
    return Server.GameModeServer:CheckHasPeakRankMode()
  elseif gameRule == MatchGameRule.SOLGameRule then
    if Module.GameMode:CheckMatchModeIDIsNight(value.MatchModeID) then
      return Server.GameModeServer:CheckHasNightMode()
    elseif Module.GameMode:CheckMatchModeIDIsFlood(value.MatchModeID) then
      return Server.GameModeServer:CheckHasFloodMode()
    elseif Server.GameModeServer:CheckMatchModeIdIsPoisonMode(value.MatchModeID) then
      return Server.GameModeServer:CheckHasPoisonMode()
    elseif value.IsBossMode then
      return Server.GameModeServer:CheckHasBossMode() and Server.GameModeServer:CheckMatchModeIdIsBossMode(value.MatchModeID)
    end
    return true
  elseif gameRule == MatchGameRule.RaidGameRule or gameRule == MatchGameRule.PVERaidGameRule then
    return Server.GameModeServer:CheckHasRaidMode()
  end
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1013-1019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsV1MpHotActivityRow]
ModeLobbyLogic_OS.IsV1MpHotActivityRow = function(value)
  if not value or value.IsActivityMode ~= true then
    return false
  end
  local gameMode = Module.GameMode:GetGameModeByMatchModeId(value.MatchModeID)
  return gameMode ~= MatchGameMode.WorldGameMode
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1023-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetV1ActivityModeList]
ModeLobbyLogic_OS.GetV1ActivityModeList__L1023_1044 = function()
  local gameConfig = Facade.TableManager:GetTable("ModeHallGameConfig")
  if not gameConfig then
    return {}
  end
  local list = {}
  for _, value in pairs(gameConfig) do
    if value.IsActivityMode == true and value.IsActivityOpen == true then
      if ModeLobbyLogic_OS.IsV1MpHotActivityRow(value) then
        table.insert(list, value)
      elseif _IsTrunkSolActivityRowVisible(value) then
        table.insert(list, value)
      end
    end
  end
  if 1 < #list then
    table.sort(list, function(a, b)
      return (a.ActivityPriority or 0) < (b.ActivityPriority or 0)
    end)
  end
  return list
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1054-1151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetActivityModeList]
ModeLobbyLogic_OS.GetActivityModeList__L1054_1151 = function()
  if _cachedActivityModeList then
    return _cachedActivityModeList
  end
  _HotTabTrace("GetActivityModeList BEGIN")
  local overseaCfg = Facade.TableManager:GetTable("ModeHallGameConfig_Oversea")
  if not overseaCfg then
    _HotTabTrace("FAIL overseaCfg=nil GetTable(ModeHallGameConfig_Oversea)", "check DataTableAssetInfo + uasset cook/pak")
    return {}
  end
  local osRowCount = 0
  local osSkipTypeZero = 0
  local acceptMeta = {}
  for _, osRow in pairs(overseaCfg) do
    osRowCount = osRowCount + 1
    local rawId = osRow.MatchModeID
    local matchId = _NormMatchModeIdForHotTab(rawId)
    local typeId = tonumber(osRow.MatchModeTypeID)
    if typeId and typeId ~= 0 then
      acceptMeta[matchId] = {
        rawId = rawId,
        rawType = type(rawId),
        typeId = typeId
      }
      _HotTabTrace("OS accept MatchModeID=", matchId, "raw=", rawId, "rawType=", type(rawId), "MatchModeTypeID=", typeId)
    else
      osSkipTypeZero = osSkipTypeZero + 1
      _HotTabTrace("OS skip MatchModeID=", tostring(rawId), "MatchModeTypeID=", tostring(osRow.MatchModeTypeID), "tonumber=", tostring(typeId), "(hot tab needs MatchModeTypeID!=0)")
    end
  end
  local acceptCount = 0
  for _ in pairs(acceptMeta) do
    acceptCount = acceptCount + 1
  end
  _HotTabTrace("OS summary totalRows=", osRowCount, "skipType0=", osSkipTypeZero, "acceptIDs=", acceptCount)
  if osRowCount == 0 then
    _HotTabTrace("WARN oversea table loaded but 0 rows — uasset empty?")
  end
  local gameConfig = Facade.TableManager:GetTable("ModeHallGameConfig")
  if not gameConfig then
    _HotTabTrace("FAIL gameConfig=nil GetTable(ModeHallGameConfig)")
    return {}
  end
  local mainRowCount = 0
  local mainIdSet = {}
  local list = {}
  for _, value in pairs(gameConfig) do
    mainRowCount = mainRowCount + 1
    local mid = _NormMatchModeIdForHotTab(value.MatchModeID)
    mainIdSet[mid] = true
    local meta = acceptMeta[mid]
    if meta then
      table.insert(list, value)
      _HotTabTrace("MATCH mainRow MatchModeID=", mid, "mainRaw=", value.MatchModeID, "mainRawType=", type(value.MatchModeID), "IsActivityMode=", value.IsActivityMode, "IsActivityOpen=", value.IsActivityOpen, "ActivityPriority=", value.ActivityPriority, "ModeTitle=", tostring(value.ModeTitle))
    end
  end
  _HotTabTrace("main summary totalRows=", mainRowCount, "matched=", #list)
  for mid, meta in pairs(acceptMeta) do
    if not mainIdSet[mid] then
      _HotTabTrace("ORPHAN oversea accept but NO ModeHallGameConfig row MatchModeID=", mid, "overseaRaw=", meta.rawId, "overseaRawType=", meta.rawType, "MatchModeTypeID=", meta.typeId, "— join failed, card will NOT appear")
    end
  end
  if 0 < acceptCount and #list == 0 then
    _HotTabTrace("RESULT empty list but oversea had acceptIDs — check ORPHAN lines above")
  elseif acceptCount == 0 then
    _HotTabTrace("RESULT empty — no oversea row with MatchModeTypeID!=0")
  end
  if 1 < #list then
    table.sort(list, function(a, b)
      return (a.ActivityPriority or 0) < (b.ActivityPriority or 0)
    end)
  end
  _HotTabTrace("GetActivityModeList END finalCount=", #list)
  _cachedActivityModeList = list
  return list
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1156-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetLockState]
ModeLobbyLogic_OS.GetLockState = function(matchModeId)
  if matchModeId == MatchGameMode.WorldGameMode then
    local result = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
    return result == EFirstLockResult.Open, Module.IrisSafeHouse.Config.Loc.SOLLockReasonForOld
  elseif matchModeId == MatchGameMode.TDMGameMode then
    local result = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
    local bUnlocked = result == EFirstLockResult.Open and Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleABTLobbyMP)
    return bUnlocked, Module.IrisSafeHouse.Config.Loc.PleaseWait
  elseif matchModeId == MatchGameMode.BlackHawkDown then
    local result = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD, nil, nil, false)
    return result == EFirstLockResult.Open, Module.IrisSafeHouse.Config.Loc.PleaseWait
  end
  return false, ""
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1172-1198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyLobbyContextForMode].<upvalue:_ApplyModeHallSlotGroupForMP>
ModeLobbyLogic_OS.ApplyLobbyContextForMode = function()
  if REGION_OVERSEAS then
    if Server.ArmedForceServer:CheckIsRentalStatus() then
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
    elseif Module.LobbySOLChallenge and Module.LobbySOLChallenge.CheckInSOLChallengeMode and Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
    else
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
    end
    return
  end
  if Module.BattlefieldEntry and Module.BattlefieldEntry.GetEnableNewHallModule and Module.BattlefieldEntry:GetEnableNewHallModule() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
  elseif Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge and Module.LobbySOLChallenge.CheckInSOLChallengeMode and Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1200-1209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyLobbyContextForMode].<upvalue:_ApplyModeHallSlotGroupForSOL>
ModeLobbyLogic_OS.ApplyLobbyContextForMode__L1200_1209 = function()
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge and Module.LobbySOLChallenge.CheckInSOLChallengeMode and Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1217-1229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyLobbyContextForMode]
ModeLobbyLogic_OS.ApplyLobbyContextForMode__L1217_1229 = function(mode)
  if mode == MatchGameMode.TDMGameMode then
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
    end
    _ApplyModeHallSlotGroupForMP()
  elseif mode == MatchGameMode.WorldGameMode then
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
    end
    _ApplyModeHallSlotGroupForSOL()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1233-1239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_IsInSOL3DSubLobbyContext>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1233_1239 = function()
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(flow) then
    return false
  end
  return Facade.UIManager:GetCurrentStackUIId() ~= UIName2ID.IrisWorldEntryMainPanel
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1243-1266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_ApplyGotoLobbyFlowEvt>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1243_1266 = function(matchModeId)
  if matchModeId == MatchGameMode.TDMGameMode then
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
    end
    Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
    _ApplyModeHallSlotGroupForMP()
  elseif matchModeId == MatchGameMode.WorldGameMode then
    if IsHD() then
      Facade.ConfigManager:SetBoolean("MossCheckTransition", true)
    end
    _ClearSOL3DEnterFlags()
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
    end
    Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
    _ApplyModeHallSlotGroupForSOL()
  elseif matchModeId == MatchGameMode.BlackHawkDown then
    Module.IrisSafeHouse.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1268-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_EnterMPHallWhenArmedAlreadyMP>.<upvalue:_ShowMPDirectTransition>.<upvalue:_HookTransitionChanged>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1268_1283 = function()
  if ModeLobbyLogic_OS._activityDirectTransitionListener then
    return
  end
  if not LuaGlobalEvents or not LuaGlobalEvents.evtOnTransitionChanged then
    return
  end

  function ModeLobbyLogic_OS._activityDirectTransitionListener(bEnter, reason)
    DGTrace("MHTRANS evtChanged bEnter=", tostring(bEnter), "reason=", tostring(reason), "transShown=", tostring(ModeLobbyLogic_OS._mpDirectTransShown or false), "stack=", Facade.UIManager:GetCurrentStackUIId())
  end

  LuaGlobalEvents.evtOnTransitionChanged:AddListener(ModeLobbyLogic_OS._activityDirectTransitionListener)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1285-1292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_HideMPDirectTransition>.<upvalue:_UnhookTransitionChanged>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1285_1292 = function()
  if ModeLobbyLogic_OS._activityDirectTransitionListener and LuaGlobalEvents and LuaGlobalEvents.evtOnTransitionChanged then
    LuaGlobalEvents.evtOnTransitionChanged:RemoveListener(ModeLobbyLogic_OS._activityDirectTransitionListener)
  end
  ModeLobbyLogic_OS._activityDirectTransitionListener = nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1301-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_EnterMPHallWhenArmedAlreadyMP>.<upvalue:_ShowMPDirectTransition>.<upvalue:_ShowMPDirectMask>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1301_1324 = function()
  if ModeLobbyLogic_OS._mpDirectMaskShown then
    return
  end
  if not rawget(UITable, UIName2ID.ModeHallDirectMask_OS) then
    DGTrace("MHTRANS mask skip: not registered")
    return
  end
  ModeLobbyLogic_OS._mpDirectMaskShown = true
  Facade.UIManager:AsyncShowUI(UIName2ID.ModeHallDirectMask_OS, function(uiIns)
    if not ModeLobbyLogic_OS._mpDirectMaskShown then
      if uiIns and not hasdestroy(uiIns) then
        Facade.UIManager:CloseUI(uiIns)
      end
      return
    end
    ModeLobbyLogic_OS._mpDirectMaskIns = uiIns
    DGTrace("MHTRANS mask loadFin ui=", uiIns and uiIns._cname or "nil")
  end)
  DGTrace("MHTRANS mask show req")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1326-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_HideMPDirectTransition>.<upvalue:_HideMPDirectMask>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1326_1340 = function()
  if not ModeLobbyLogic_OS._mpDirectMaskShown then
    return
  end
  ModeLobbyLogic_OS._mpDirectMaskShown = false
  local ins = ModeLobbyLogic_OS._mpDirectMaskIns
  ModeLobbyLogic_OS._mpDirectMaskIns = nil
  if ins and not hasdestroy(ins) then
    Facade.UIManager:CloseUI(ins)
    DGTrace("MHTRANS mask hide")
  else
    DGTrace("MHTRANS mask hide: ins pending (closed on loadFin)")
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1342-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_EnterMPHallWhenArmedAlreadyMP>.<upvalue:_ShowMPDirectTransition>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1342_1366 = function()
  if ModeLobbyLogic_OS._mpDirectTransShown then
    return
  end
  DGTrace("MHTRANS show ENTER jumpRollback=", tostring(Facade.UIManager.GetIsJumpRollbackTransition and Facade.UIManager:GetIsJumpRollbackTransition()), "flow=", Facade.GameFlowManager:GetCurrentGameFlow(), "subStage=", Facade.GameFlowManager:GetCurrentSubStage())
  _HookTransitionChanged()
  Facade.UIManager:CommitTransition(true, 1, 99, ETransitionChangeReason.ProtoWaiting)
  _ShowMPDirectMask()
  ModeLobbyLogic_OS._mpDirectTransShown = true
  if ModeLobbyLogic_OS._mpDirectTransTimeoutHandle then
    Timer.CancelDelay(ModeLobbyLogic_OS._mpDirectTransTimeoutHandle)
  end
  ModeLobbyLogic_OS._mpDirectTransTimeoutHandle = Timer.DelayCall(10, function()
    _HideMPDirectTransition("safety-timeout10s")
  end)
  DGTrace("MHTRANS show ok")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1368-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_HideMPDirectTransition>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1368_1381 = function(reason)
  if not ModeLobbyLogic_OS._mpDirectTransShown then
    return
  end
  ModeLobbyLogic_OS._mpDirectTransShown = false
  Facade.UIManager:CommitTransition(false, 1, nil, ETransitionChangeReason.ProtoWaiting)
  _HideMPDirectMask()
  _UnhookTransitionChanged()
  if ModeLobbyLogic_OS._mpDirectTransTimeoutHandle then
    Timer.CancelDelay(ModeLobbyLogic_OS._mpDirectTransTimeoutHandle)
    ModeLobbyLogic_OS._mpDirectTransTimeoutHandle = nil
  end
  DGTrace("MHTRANS hide", reason)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1385-1421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>.<upvalue:_EnterMPHallWhenArmedAlreadyMP>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1385_1421 = function()
  TraceGotoLobby("BRANCH MP armedAlready skip TrySwitchMode")
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if flow ~= EGameFlowStageType.Lobby and flow ~= EGameFlowStageType.ModeHallToLobby then
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
    end
    _ApplyModeHallSlotGroupForMP()
    IrisSafeHouseGameFlowLogic.EnterBattlefield()
    TraceGotoLobby("BRANCH MP armedAlready EnterBattlefield flow=", flow)
    return
  end
  local p = ModeLobbyLogic_OS._activityDirectPending
  DGTrace("MHTRANS enter p=", p and "ok" or "nil", "camp=", p and p.camp or "?", "flow=", flow, "armed=", Server.ArmedForceServer:GetCurArmedForceMode(), "stack=", Facade.UIManager:GetCurrentStackUIId())
  if p and p.camp == MatchGameMode.TDMGameMode then
    p.mpTabNudged = true
    p.mpTopBarReady = true
    _ShowMPDirectTransition()
  end
  if IsHD() and Module.CommonBar and Module.CommonBar.ShowTopBar then
    Module.CommonBar:ShowTopBar(function()
      if Module.CommonBar.ShowPrimaryTabGroup then
        Module.CommonBar:ShowPrimaryTabGroup(1)
      end
    end)
  else
    if Module.Team and Module.Team.EnterBattlefield then
      Module.Team:EnterBattlefield()
    end
    if Facade.UIManager and Facade.UIManager.PopAllUI and MapPopAllUIReason2Str then
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.SwitchToMPMode)
    end
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1426-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall].<upvalue:_SwitchLobbyFromOverlay>
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1426_1467 = function(matchModeId, currentStage)
  TraceGotoLobby("overlaySwitch stage=", currentStage, "matchModeId=", matchModeId)
  local armed = Server.ArmedForceServer and Server.ArmedForceServer.GetCurArmedForceMode and Server.ArmedForceServer:GetCurArmedForceMode()
  if matchModeId == MatchGameMode.TDMGameMode and armed == EArmedForceMode.MP then
    _EnterMPHallWhenArmedAlreadyMP()
    return
  end
  if matchModeId == MatchGameMode.WorldGameMode and armed == EArmedForceMode.SOL then
    local flow = Facade.GameFlowManager:GetCurrentGameFlow()
    if Facade.GameFlowManager:CheckMainFlowSOL(flow) then
      _ClearSOL3DEnterFlags()
      if Module.IrisSafeHouse and Module.IrisSafeHouse.EnterSafeHouseFlow then
        Module.IrisSafeHouse:EnterSafeHouseFlow(true)
        TraceGotoLobby("BRANCH SOL armedAlready EnterSafeHouseFlow stack!=Iris")
      end
      return
    end
  end
  if matchModeId == MatchGameMode.WorldGameMode and _IsInSOL3DSubLobbyContext() then
    _ClearSOL3DEnterFlags()
    if Module.IrisSafeHouse and Module.IrisSafeHouse.EnterSafeHouseFlow then
      Module.IrisSafeHouse:EnterSafeHouseFlow(true)
      TraceGotoLobby("BRANCH EnterSafeHouseFlow(true) SOL3D")
    end
    return
  end
  local eSwitch = _GetSwitchModeForCamp(matchModeId)
  if eSwitch and Module.GameMode and Module.GameMode.TrySwitchMode then
    Module.GameMode:TrySwitchMode(eSwitch)
    TraceGotoLobby("BRANCH TrySwitchMode eSwitch=", eSwitch, "stage=", currentStage)
    return
  end
  logerror("[ModeLobbyLogic_OS] _SwitchLobbyFromOverlay TrySwitchMode unavailable, fallback flowEvt")
  _ApplyGotoLobbyFlowEvt(matchModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1475-1510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GotoLobbyFromModeHall]
ModeLobbyLogic_OS.GotoLobbyFromModeHall__L1475_1510 = function(matchModeId, reportName)
  matchModeId = tonumber(matchModeId)
  _LogEnterHallDiag("GotoLobby.IN matchModeId=" .. tostring(matchModeId), matchModeId)
  Facade.ConfigManager:SetUserInt("LobbySelectedMode", matchModeId)
  if not matchModeId or not _PERMANENT_MATCH_MODE_IDS[matchModeId] then
    logerror("[ModeLobbyLogic_OS] GotoLobbyFromModeHall unsupported matchModeId=", matchModeId)
    _LogEnterHallDiag("GotoLobby.OUT unsupported", matchModeId)
    return false
  end
  if _IsAlreadyOnTargetLobbyCamp(matchModeId) then
    TraceGotoLobby("BRANCH alreadyOnHall matchModeId=", matchModeId)
    _LogEnterHallDiag("GotoLobby.OUT alreadyOnHall", matchModeId)
  else
    local currentStage = Facade.GameFlowManager:GetCurrentGameFlow()
    if currentStage == EGameFlowStageType.ModeHall then
      _ApplyGotoLobbyFlowEvt(matchModeId)
      TraceGotoLobby("BRANCH flowEvt stage=ModeHall matchModeId=", matchModeId)
    else
      _SwitchLobbyFromOverlay(matchModeId, currentStage)
    end
  end
  local report = reportName or Module.GameMode and Module.GameMode.GetModeHallName and Module.GameMode:GetModeHallName(matchModeId) or ""
  if report ~= "" and Module.GCloudSDK and Module.GCloudSDK.OnModeHallSelectModeReport then
    Module.GCloudSDK:OnModeHallSelectModeReport(report)
  end
  ModeLobbyLogic_OS.ReportModeSwitchLobbyLevel(matchModeId)
  _LogEnterHallDiag("GotoLobby.OUT ok", matchModeId)
  Timer.DelayCall(0.5, function()
    _LogEnterHallDiag("GotoLobby.+0.5s", matchModeId)
  end)
  Timer.DelayCall(2, function()
    _LogEnterHallDiag("GotoLobby.+2s", matchModeId)
  end)
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1514-1521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterTargetLobbyByCamp]
ModeLobbyLogic_OS.EnterTargetLobbyByCamp = function(camp)
  if camp == MatchGameMode.WorldGameMode or camp == MatchGameMode.TDMGameMode or camp == MatchGameMode.BlackHawkDown then
    return ModeLobbyLogic_OS.GotoLobbyFromModeHall(camp)
  end
  logerror("[ModeLobbyLogic_OS] EnterTargetLobbyByCamp unknown camp=", camp)
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1525-1528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterTargetLobby]
ModeLobbyLogic_OS.EnterTargetLobby = function(bSOL)
  return ModeLobbyLogic_OS.GotoLobbyFromModeHall(bSOL and MatchGameMode.WorldGameMode or MatchGameMode.TDMGameMode)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1533-1540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ShouldEscDismissOverlayOnly]
ModeLobbyLogic_OS.ShouldEscDismissOverlayOnly = function()
  local DirectLoginLogic = require("DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  if not DirectLoginLogic.IsV2 or not DirectLoginLogic.IsV2() then
    return false
  end
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  return flow ~= EGameFlowStageType.ModeHall
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1549-1563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterMode]
ModeLobbyLogic_OS.EnterMode__L1549_1563 = function(matchModeId, row)
  matchModeId = tonumber(matchModeId)
  if not matchModeId or not _PERMANENT_MATCH_MODE_IDS[matchModeId] then
    Trace("EnterMode reject non-permanent matchModeId=", matchModeId, "use EnterActivityMode+JumpByID for activities")
    _LogEnterHallDiag("EnterMode.OUT notPermanent", ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, row))
    return false
  end
  local dlRow = row or {MatchModeID = matchModeId}
  if ModeLobbyLogic_OS.TryBlockEnterForLiteDownload(dlRow) then
    _LogEnterHallDiag("EnterMode.OUT liteDownloadBlocked", matchModeId)
    return false
  end
  return ModeLobbyLogic_OS.GotoLobbyFromModeHall(matchModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1594-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>.<upvalue:_ClearPendingJumpIfAny>
ModeLobbyLogic_OS.EnterActivityMode = function()
  local idx = Module.Jump and Module.Jump.Field and Module.Jump.Field.GetCurrentJumpIndex and Module.Jump.Field:GetCurrentJumpIndex() or 0
  if idx and 0 < idx then
    Module.Jump.Field:ClearJumpSingle(idx)
    Module.Jump.Field:SetCurrentJumpIndex(0)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1613-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:InstallJumpCrossLobbyConfirmSuppress].<upvalue:_IsJumpCrossLobbyConfirmTitle>
ModeLobbyLogic_OS.InstallJumpCrossLobbyConfirmSuppress = function(title)
  if title == nil then
    return false
  end
  local loc = Module.Jump and Module.Jump.Config and Module.Jump.Config.Loc
  if not loc then
    return false
  end
  return title == loc.CanMPToSOL or title == loc.CanSOLToMP or title == loc.CanMPToBHD or title == loc.CanSOLToBHD
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1627-1646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:InstallJumpCrossLobbyConfirmSuppress]
ModeLobbyLogic_OS.InstallJumpCrossLobbyConfirmSuppress__L1627_1646 = function()
  if _origShowConfirmWindow then
    return
  end
  if not Module.CommonTips or not Module.CommonTips.ShowConfirmWindow then
    logwarning("[ModeLobbyLogic_OS] InstallJumpCrossLobbyConfirmSuppress ShowConfirmWindow missing")
    return
  end
  _origShowConfirmWindow = Module.CommonTips.ShowConfirmWindow

  function Module.CommonTips:ShowConfirmWindow(title, onConfirm, onCancel, ...)
    if ModeLobbyLogic_OS._suppressJumpCrossLobbyConfirm and type(onConfirm) == "function" and _IsJumpCrossLobbyConfirmTitle(title) then
      Trace("SuppressJumpCrossLobbyConfirm title=", tostring(title))
      onConfirm()
      return
    end
    return _origShowConfirmWindow(self, title, onConfirm, onCancel, ...)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1650-1666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:JumpToMpLobbyAndSelectMap].<upvalue:_JumpByIDV1Baseline>.<upvalue:_JumpByIDSuppressingCrossLobbyConfirm>
ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap = function(jumpId)
  jumpId = tonumber(jumpId)
  if not jumpId or jumpId <= 0 then
    return false
  end
  ModeLobbyLogic_OS.InstallJumpCrossLobbyConfirmSuppress()
  ModeLobbyLogic_OS._suppressJumpCrossLobbyConfirm = true
  local ok, err = pcall(function()
    Module.Jump:JumpByID(jumpId)
  end)
  ModeLobbyLogic_OS._suppressJumpCrossLobbyConfirm = false
  if not ok then
    logerror("[ModeLobbyLogic_OS] JumpByID failed jumpId=", jumpId, err)
    return false
  end
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1696-1700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_StopActivityDirectPoll>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1696_1700 = function()
  if ModeLobbyLogic_OS._activityDirectPollTimer then
    ModeLobbyLogic_OS._activityDirectPollTimer:Stop()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1702-1709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_ClearActivityDirectStackListener>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1702_1709 = function()
  if ModeLobbyLogic_OS._activityDirectStackListener and Facade.UIManager.Events.evtStackUIChanged then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListener(ModeLobbyLogic_OS._activityDirectStackListener)
    ModeLobbyLogic_OS._activityDirectStackListener = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1711-1719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_ClearActivityDirectTopBarListener>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1711_1719 = function()
  if ModeLobbyLogic_OS._activityDirectTopBarListener and Module.BattlefieldEntry and Module.BattlefieldEntry.Config and Module.BattlefieldEntry.Config.evtTopBarFinished then
    Module.BattlefieldEntry.Config.evtTopBarFinished:RemoveListener(ModeLobbyLogic_OS._activityDirectTopBarListener)
    ModeLobbyLogic_OS._activityDirectTopBarListener = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1721-1729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_EndActivityDirectBackdropGuard>.<upvalue:_ClearActivityDirectModeSelectorShowListener>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1721_1729 = function()
  if ModeLobbyLogic_OS._activityDirectModeSelectorShowListener and Module.BattlefieldEntry and Module.BattlefieldEntry.Config and Module.BattlefieldEntry.Config.evtModeSelectorOnShowBegin then
    Module.BattlefieldEntry.Config.evtModeSelectorOnShowBegin:RemoveListener(ModeLobbyLogic_OS._activityDirectModeSelectorShowListener)
    ModeLobbyLogic_OS._activityDirectModeSelectorShowListener = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1731-1739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_EndActivityDirectBackdropGuard>.<upvalue:_ClearActivityDirectMainPanelListener>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1731_1739 = function()
  if ModeLobbyLogic_OS._activityDirectMainPanelListener and Module.BattlefieldEntry and Module.BattlefieldEntry.Config and Module.BattlefieldEntry.Config.evtMainPanelShowBegin then
    Module.BattlefieldEntry.Config.evtMainPanelShowBegin:RemoveListener(ModeLobbyLogic_OS._activityDirectMainPanelListener)
    ModeLobbyLogic_OS._activityDirectMainPanelListener = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1741-1748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_EndActivityDirectBackdropGuard>.<upvalue:_ClearActivityDirectSceneLoadedListener>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1741_1748 = function()
  if ModeLobbyLogic_OS._activityDirectSceneLoadedListener and LuaGlobalEvents and LuaGlobalEvents.evtLobbySceneLoaded then
    LuaGlobalEvents.evtLobbySceneLoaded:RemoveListener(ModeLobbyLogic_OS._activityDirectSceneLoadedListener)
    ModeLobbyLogic_OS._activityDirectSceneLoadedListener = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1750-1752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_MaybeApplyMPModeSelectorBackdrop>.<upvalue:_IsModeSelectorOnStack>
ModeLobbyLogic_OS.EnterActivityMode__L1750_1752 = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.BattlefieldModeSelector
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1754-1763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay].<upvalue:_EndActivityDirectBackdropGuard>
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1754_1763 = function(reason)
  if not ModeLobbyLogic_OS._activityDirectBackdropGuardActive then
    return
  end
  ModeLobbyLogic_OS._activityDirectBackdropGuardActive = false
  _ClearActivityDirectModeSelectorShowListener()
  _ClearActivityDirectMainPanelListener()
  _ClearActivityDirectSceneLoadedListener()
  DGTrace("MP BACKDROP guard end reason=", reason or "?")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1765-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelActivityDirectGameplay]
ModeLobbyLogic_OS.CancelActivityDirectGameplay__L1765_1780 = function()
  _HideMPDirectTransition("cancel")
  _StopActivityDirectPoll()
  _ClearActivityDirectStackListener()
  _ClearActivityDirectTopBarListener()
  _EndActivityDirectBackdropGuard("cancel")
  ModeLobbyLogic_OS._activityDirectPending = nil
  ModeLobbyLogic_OS._mpDirectWantGroupId = nil
  if ModeLobbyLogic_OS._mpDirectBoardListener and Server.GameModeServer and Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated then
    Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated:RemoveListener(ModeLobbyLogic_OS._mpDirectBoardListener)
  end
  ModeLobbyLogic_OS._mpDirectBoardListener = nil
  DGTrace("CancelActivityDirectGameplay")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1788-1805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_MaybeApplyMPModeSelectorBackdrop>.<upvalue:_ApplyMPModeSelectorBackdrop>
ModeLobbyLogic_OS.EnterActivityMode__L1788_1805 = function(tag)
  tag = tag or "?"
  local subStage = Facade.GameFlowManager:GetCurrentSubStage()
  local stackId = Facade.UIManager:GetCurrentStackUIId()
  if not Module.LobbyDisplay or not Module.LobbyDisplay.SetSpecialCameraType then
    DGTrace("MP BACKDROP skip LobbyDisplay nil tag=", tag)
    return
  end
  Module.LobbyDisplay:SetSpecialCameraType(ESubStage.MPModeSelector, "Lobby_Match")
  if Module.LobbyDisplay.SetMpScreenMaterial then
    Module.LobbyDisplay:SetMpScreenMaterial(ESubStage.MPModeSelector, "Match")
  end
  DGTrace("MP BACKDROP tag=", tag, "subStage=", subStage, "stack=", stackId, "bfPanel=", UIName2ID.BattlefieldEntryMainPanel, "modeSelStack=", UIName2ID.BattlefieldModeSelector)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1809-1818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_MaybeApplyMPModeSelectorBackdrop>
ModeLobbyLogic_OS.EnterActivityMode__L1809_1818 = function(fromTag)
  if not ModeLobbyLogic_OS._activityDirectBackdropGuardActive then
    return
  end
  if not _IsModeSelectorOnStack() then
    return
  end
  _ApplyMPModeSelectorBackdrop(fromTag)
  _ScheduleMPModeSelectorBackdropRetries(fromTag)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1821-1834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_MaybeApplyMPModeSelectorBackdrop>.<upvalue:_ScheduleMPModeSelectorBackdropRetries>
ModeLobbyLogic_OS.EnterActivityMode__L1821_1834 = function(fromTag)
  local delays = {
    0,
    0.05,
    0.15,
    0.35,
    0.6,
    1.0,
    1.5,
    2.0
  }
  for _, sec in ipairs(delays) do
    Timer.DelayCall(sec, function()
      if not ModeLobbyLogic_OS._activityDirectBackdropGuardActive then
        return
      end
      if not _IsModeSelectorOnStack() then
        return
      end
      _ApplyMPModeSelectorBackdrop(fromTag .. "@+" .. tostring(sec))
    end)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1836-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>
ModeLobbyLogic_OS.EnterActivityMode__L1836_1878 = function()
  if ModeLobbyLogic_OS._activityDirectBackdropGuardActive then
    return
  end
  ModeLobbyLogic_OS._activityDirectBackdropGuardActive = true
  if Module.BattlefieldEntry and Module.BattlefieldEntry.Config then
    local cfg = Module.BattlefieldEntry.Config
    if cfg.evtModeSelectorOnShowBegin and not ModeLobbyLogic_OS._activityDirectModeSelectorShowListener then
      function ModeLobbyLogic_OS._activityDirectModeSelectorShowListener()
        DGTrace("MP BACKDROP evtModeSelectorOnShowBegin")
        
        _MaybeApplyMPModeSelectorBackdrop("evtModeSelectorOnShowBegin")
        _ScheduleMPModeSelectorInitialGroup("evtModeSelectorOnShowBegin")
      end
      
      cfg.evtModeSelectorOnShowBegin:AddListener(ModeLobbyLogic_OS._activityDirectModeSelectorShowListener)
    end
    if cfg.evtMainPanelShowBegin and not ModeLobbyLogic_OS._activityDirectMainPanelListener then
      function ModeLobbyLogic_OS._activityDirectMainPanelListener()
        DGTrace("MP BACKDROP evtMainPanelShowBegin stack=", Facade.UIManager:GetCurrentStackUIId())
        
        _MaybeApplyMPModeSelectorBackdrop("evtMainPanelShowBegin")
      end
      
      cfg.evtMainPanelShowBegin:AddListener(ModeLobbyLogic_OS._activityDirectMainPanelListener)
    end
  end
  if LuaGlobalEvents and LuaGlobalEvents.evtLobbySceneLoaded and not ModeLobbyLogic_OS._activityDirectSceneLoadedListener then
    function ModeLobbyLogic_OS._activityDirectSceneLoadedListener()
      if Facade.GameFlowManager:GetCurrentSubStage() ~= ESubStage.MainFlowLobby then
        return
      end
      DGTrace("MP BACKDROP evtLobbySceneLoaded stack=", Facade.UIManager:GetCurrentStackUIId())
      _MaybeApplyMPModeSelectorBackdrop("evtLobbySceneLoaded")
    end
    
    LuaGlobalEvents.evtLobbySceneLoaded:AddListener(ModeLobbyLogic_OS._activityDirectSceneLoadedListener)
  end
  Timer.DelayCall(8, function()
    _EndActivityDirectBackdropGuard("timeout8s")
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1880-1882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>.<upvalue:_OpenMPModeSelectorForDirectGameplay>.<upvalue:_AsyncShowMPModeSelector>.<upvalue:_EnsureActivityDirectModeSelectorShowListener>
ModeLobbyLogic_OS.EnterActivityMode__L1880_1882 = function()
  _EnsureActivityDirectBackdropGuard()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1885-1908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_IsMPDirectGameplayReady>
ModeLobbyLogic_OS.EnterActivityMode__L1885_1908 = function()
  local armed = Server.ArmedForceServer and Server.ArmedForceServer.GetCurArmedForceMode and Server.ArmedForceServer:GetCurArmedForceMode()
  if armed ~= EArmedForceMode.MP then
    return false
  end
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if flow ~= EGameFlowStageType.Lobby and flow ~= EGameFlowStageType.ModeHallToLobby then
    return false
  end
  if not IsHD() then
    return true
  end
  local p = ModeLobbyLogic_OS._activityDirectPending
  if not p or not p.mpTopBarReady then
    return false
  end
  if Facade.GameFlowManager:GetCurrentSubStage() ~= ESubStage.MainFlowLobby then
    return false
  end
  local stackId = Facade.UIManager:GetCurrentStackUIId()
  return stackId ~= UIName2ID.IrisWorldEntryMainPanel
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1914-1938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupFromJump]
ModeLobbyLogic_OS.ResolveMPGroupFromJump = function(jumpId)
  jumpId = tonumber(jumpId)
  if not jumpId or jumpId <= 0 then
    return nil
  end
  local cfg = Server.JumpServer and Server.JumpServer.GetJumpConfigById and Server.JumpServer:GetJumpConfigById(jumpId)
  if not cfg then
    return nil
  end
  local mpModeSelect = Module.Jump and Module.Jump.Config and Module.Jump.Config.EJumpSecondEnum and Module.Jump.Config.EJumpSecondEnum.MPModeSelect
  if mpModeSelect and cfg.JumpSecendEnum ~= mpModeSelect then
    return nil
  end
  if cfg.JumpThridEnum and cfg.JumpThridEnum ~= 0 then
    return nil
  end
  if not cfg.ExParams or cfg.ExParams == "" then
    return nil
  end
  local arr = string.split(cfg.ExParams, ",")
  return arr[1] and tonumber(arr[1]) or nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1942-1944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard].<upvalue:_NormalizeMPGroupId>
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard = function(groupId)
  return groupId and tonumber(groupId) or nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1949-1969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard].<upvalue:_FindMPGroupOnBoard>
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard__L1949_1969 = function(groupId)
  groupId = _NormalizeMPGroupId(groupId)
  if not groupId or not Server.GameModeServer then
    return nil
  end
  for _, gid in pairs(Server.GameModeServer:GetAvailableTDMGroup() or {}) do
    if _NormalizeMPGroupId(gid) == groupId then
      return gid
    end
  end
  local catList = Server.GameModeServer.GetTDMCategoryIdList and Server.GameModeServer:GetTDMCategoryIdList() or {}
  for _, catId in pairs(catList) do
    for _, gid in pairs(Server.GameModeServer:GetGroupIdsByCategoryId(catId) or {}) do
      if _NormalizeMPGroupId(gid) == groupId then
        return gid
      end
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 1974-1987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_ScheduleMPModeSelectorInitialGroup>.<upvalue:_ApplyMPModeSelectorInitialGroup>.<upvalue:_FindMPGroupCategoryIndex>
ModeLobbyLogic_OS.EnterActivityMode__L1974_1987 = function(groupId)
  groupId = _NormalizeMPGroupId(groupId)
  if not groupId or not Server.GameModeServer then
    return nil, nil
  end
  for catIdx, catId in pairs(Server.GameModeServer:GetTDMCategoryIdList() or {}) do
    for _, gid in pairs(Server.GameModeServer:GetGroupIdsByCategoryId(catId) or {}) do
      if _NormalizeMPGroupId(gid) == groupId then
        return catIdx, gid
      end
    end
  end
  return nil, nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2000-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard].<upvalue:_GetTDMConfigGroupType>
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard__L2000_2017 = function(configGroupId)
  configGroupId = _NormalizeMPGroupId(configGroupId)
  if not configGroupId then
    return nil
  end
  local cfgTable = Module.BattlefieldEntry and Module.BattlefieldEntry.Config and Module.BattlefieldEntry.Config.TDMMapBoardConfig
  if not cfgTable then
    return nil
  end
  for _, row in pairs(cfgTable) do
    if _NormalizeMPGroupId(row.GroupID) == configGroupId and row.GroupType then
      return _NormalizeMPGroupId(row.GroupType)
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2022-2038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard].<upvalue:_ResolveMPBoardFromConfigGroupType>.<upvalue:_FindMPGroupOnBoardByGroupType>
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard__L2022_2038 = function(groupType)
  groupType = _NormalizeMPGroupId(groupType)
  if not groupType or not Server.GameModeServer then
    return nil
  end
  local tdmInfo = Server.GameModeServer._TDMMapInfo
  if not tdmInfo then
    return nil
  end
  for gid, mapInfos in pairs(tdmInfo) do
    local mapInfo = mapInfos and mapInfos[1]
    if mapInfo and _NormalizeMPGroupId(mapInfo.group_type) == groupType then
      return _FindMPGroupOnBoard(gid) or gid
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2043-2057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard].<upvalue:_ResolveMPBoardFromConfigGroupType>
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard__L2043_2057 = function(groupType)
  groupType = _NormalizeMPGroupId(groupType)
  if not groupType then
    return nil
  end
  local byServerType = _FindMPGroupOnBoardByGroupType(groupType)
  if byServerType then
    return byServerType
  end
  if 10000 <= groupType then
    local scaled = math.floor(groupType / 10)
    return _FindMPGroupOnBoard(scaled)
  end
  return _FindMPGroupOnBoard(groupType)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2062-2081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMPGroupOnServerBoard]
ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard__L2062_2081 = function(configGroupId)
  configGroupId = _NormalizeMPGroupId(configGroupId)
  if not configGroupId then
    return nil
  end
  local direct = _FindMPGroupOnBoard(configGroupId)
  if direct then
    return direct
  end
  local groupType = _GetTDMConfigGroupType(configGroupId)
  if groupType then
    local byType = _ResolveMPBoardFromConfigGroupType(groupType)
    if byType then
      DGTrace("ResolveMPGroupOnServerBoard alias config=", configGroupId, "groupType=", groupType, "board=", byType)
      return byType
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2083-2101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>.<upvalue:_OpenMPModeSelectorForDirectGameplay>.<upvalue:_AsyncShowMPModeSelector>.<upvalue:_EnsureMPDirectBoardListener>
ModeLobbyLogic_OS.EnterActivityMode__L2083_2101 = function()
  if ModeLobbyLogic_OS._mpDirectBoardListener then
    return
  end
  if not Server.GameModeServer or not Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated then
    return
  end

  function ModeLobbyLogic_OS._mpDirectBoardListener()
    if not ModeLobbyLogic_OS._mpDirectWantGroupId then
      return
    end
    DGTrace("MP evtOnTDMMapBoardInfoUpdated want=", ModeLobbyLogic_OS._mpDirectWantGroupId, "resolved=", tostring(ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(ModeLobbyLogic_OS._mpDirectWantGroupId)))
    _ScheduleMPModeSelectorInitialGroup("evtOnTDMMapBoardInfoUpdated")
  end

  Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated:AddListener(ModeLobbyLogic_OS._mpDirectBoardListener)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2106-2115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_ResolveMPDirectGameplayGroupId>
ModeLobbyLogic_OS.EnterActivityMode__L2106_2115 = function(p)
  if not p then
    return nil
  end
  local fromJump = ModeLobbyLogic_OS.ResolveMPGroupFromJump(p.jumpId)
  if fromJump then
    return fromJump
  end
  return _NormalizeMPGroupId(p.matchModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2123-2178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_ScheduleMPModeSelectorInitialGroup>.<upvalue:_ApplyMPModeSelectorInitialGroup>
ModeLobbyLogic_OS.EnterActivityMode__L2123_2178 = function(uiIns, wantGroupId, tag)
  tag = tag or "?"
  wantGroupId = _NormalizeMPGroupId(wantGroupId)
  if not uiIns or not wantGroupId then
    return false
  end
  local boardGroupId = ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(wantGroupId)
  if not boardGroupId then
    DGTrace("MP ModeSelector initialGroup pending tag=", tag, "want=", wantGroupId, "cur=", uiIns._selectedGroupId)
    return false
  end
  if _NormalizeMPGroupId(uiIns._selectedGroupId) == _NormalizeMPGroupId(boardGroupId) then
    DGTrace("MP ModeSelector initialGroup ok tag=", tag, "want=", wantGroupId, "board=", boardGroupId)
    return true
  end
  DGTrace("MP ModeSelector initialGroup reselect tag=", tag, "want=", wantGroupId, "board=", boardGroupId, "was=", uiIns._selectedGroupId)
  uiIns._selectedGroupId = boardGroupId
  local catIdx = _FindMPGroupCategoryIndex(boardGroupId)
  if (not catIdx or catIdx < 1) and uiIns.GetCategoryIndexByGroupId then
    catIdx = uiIns:GetCategoryIndexByGroupId(boardGroupId) or 1
  end
  catIdx = catIdx or 1
  if IsHD() and Module.CommonBar and Module.CommonBar.CheckTopTabGroup then
    Module.CommonBar:CheckTopTabGroup(catIdx, false, 2)
  end
  if uiIns.RefreshModeGroupItems then
    uiIns:RefreshModeGroupItems()
  end
  if uiIns.RefreshSelectedMapView then
    uiIns:RefreshSelectedMapView(boardGroupId)
  end
  Timer.DelayCall(0.1, function()
    if not uiIns or not uiIns.GetModeGroupItemByIndex then
      return
    end
    local modeGroupItem = uiIns:GetModeGroupItemByIndex(IsHD() and catIdx or 1)
    if modeGroupItem then
      if modeGroupItem.ScrollToItemByGroupId then
        modeGroupItem:ScrollToItemByGroupId(boardGroupId)
      end
      local modeItem = modeGroupItem.GetModeItemByGroupId and modeGroupItem:GetModeItemByGroupId(boardGroupId)
      if modeItem and modeItem.SetDefaultSelected then
        modeItem:SetDefaultSelected(true)
      end
      if modeItem and WidgetUtil and WidgetUtil.SetUserFocusToWidget then
        WidgetUtil.SetUserFocusToWidget(modeItem, false)
      end
    end
    uiIns._hasInitialFocused = true
  end)
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2182-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectBackdropGuard>.<upvalue:_ScheduleMPModeSelectorInitialGroup>
ModeLobbyLogic_OS.EnterActivityMode__L2182_2217 = function(tag)
  local wantGroupId = ModeLobbyLogic_OS._mpDirectWantGroupId
  if not wantGroupId then
    return
  end

  local function tryApply(attemptTag, attempt)
    if not ModeLobbyLogic_OS._mpDirectWantGroupId then
      return
    end
    if not _IsModeSelectorOnStack() then
      return
    end
    local uiIns = Facade.UIManager.GetStackUIByUINavId and Facade.UIManager:GetStackUIByUINavId(UIName2ID.BattlefieldModeSelector)
    if not uiIns then
      if attempt < 8 then
        Timer.DelayCall(0.1, function()
          tryApply(attemptTag, attempt + 1)
        end)
      end
      return
    end
    if _ApplyMPModeSelectorInitialGroup(uiIns, wantGroupId, attemptTag) then
      ModeLobbyLogic_OS._mpDirectWantGroupId = nil
      return
    end
    if attempt < 8 then
      Timer.DelayCall(0.15, function()
        tryApply(attemptTag .. ".r" .. tostring(attempt + 1), attempt + 1)
      end)
    end
  end

  Timer.DelayCall(0.05, function()
    tryApply(tag or "schedule", 1)
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2222-2329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>.<upvalue:_OpenMPModeSelectorForDirectGameplay>.<upvalue:_AsyncShowMPModeSelector>
ModeLobbyLogic_OS.EnterActivityMode__L2222_2329 = function(groupId)
  groupId = _NormalizeMPGroupId(groupId)
  _EnsureActivityDirectModeSelectorShowListener()
  _EnsureMPDirectBoardListener()
  local bDispatched = false

  local function showDirect(tag)
    if bDispatched then
      return
    end
    bDispatched = true
    ModeLobbyLogic_OS._mpDirectWantGroupId = groupId
    local boardGroupId = ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(groupId)
    local extraGroupId = boardGroupId or groupId
    if extraGroupId and Module.BattlefieldEntry then
      if Module.BattlefieldEntry.Field and Module.BattlefieldEntry.Field.SetGroupId then
        Module.BattlefieldEntry.Field:SetGroupId(extraGroupId)
      end
      if Module.BattlefieldEntry.ChangeTDMMapGroup then
        Module.BattlefieldEntry:ChangeTDMMapGroup(extraGroupId, false)
      end
    end
    _ApplyMPModeSelectorBackdrop("beforeAsyncShowUI." .. tag)
    _ScheduleMPModeSelectorBackdropRetries("afterAsyncShowUI." .. tag)
    DGTrace("MP AsyncShowUI ModeSelector", tag, "want=", groupId, "board=", tostring(boardGroupId), "extra=", extraGroupId, "stack=", Facade.UIManager:GetCurrentStackUIId(), "subStage=", Facade.GameFlowManager:GetCurrentSubStage())
    Facade.UIManager:AsyncShowUI(UIName2ID.BattlefieldModeSelector, function(uiIns)
      DGTrace("MP ModeSelector loadFin ui=", uiIns and uiIns._cname or "nil", "selected=", uiIns and uiIns._selectedGroupId, "want=", groupId, "board=", tostring(boardGroupId), "stack=", Facade.UIManager:GetCurrentStackUIId())
      _ScheduleMPModeSelectorInitialGroup("loadFin." .. tag)
      _ScheduleMPModeSelectorBackdropRetries("loadFin")
      local ctrl = Facade.HallSceneManager and Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
      if ctrl and ctrl.OnScreenMaterialLoadComplete then
        local matLoadHandle
        
        local function _OnMatLoadedHideTrans()
          if not matLoadHandle then
            return
          end
          ctrl.OnScreenMaterialLoadComplete:Remove(matLoadHandle)
          matLoadHandle = nil
          _ApplyMPModeSelectorBackdrop("matLoadComplete")
          Timer.DelayCall(0, function()
            _ApplyMPModeSelectorBackdrop("matLoadComplete+1f")
            _HideMPDirectTransition("matLoadComplete+1f")
          end)
        end
        
        matLoadHandle = ctrl.OnScreenMaterialLoadComplete:Add(_OnMatLoadedHideTrans, ModeLobbyLogic_OS)
        _ApplyMPModeSelectorBackdrop("loadFin")
        Timer.DelayCall(1.5, function()
          if not matLoadHandle then
            return
          end
          ctrl.OnScreenMaterialLoadComplete:Remove(matLoadHandle)
          matLoadHandle = nil
          _ApplyMPModeSelectorBackdrop("fallback1.5s")
          _HideMPDirectTransition("loadFin-fallback1.5s")
        end)
      else
        _ApplyMPModeSelectorBackdrop("loadFin-noCtrl")
        _HideMPDirectTransition("loadFin-noCtrl")
      end
      Timer.DelayCall(2.5, function()
        _EndActivityDirectBackdropGuard("loadFin+2.5s")
      end)
    end, nil, extraGroupId, true)
  end

  local groups = Server.GameModeServer and Server.GameModeServer.GetAvailableTDMGroup and Server.GameModeServer:GetAvailableTDMGroup() or {}
  local bHasTargetGroup = not groupId or ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(groupId) ~= nil
  if groups and 0 < #groups and bHasTargetGroup then
    showDirect("cachedTDMMapBoard")
    return
  end
  DGTrace("MP RequestTDMMapBoard before ModeSelector want=", groupId, "cachedGroups=", #groups, "hasTarget=", tostring(bHasTargetGroup), "groupType=", tostring(_GetTDMConfigGroupType(groupId)))
  Server.GameModeServer:RequestTDMMapBoard(function()
    local afterGroups = Server.GameModeServer:GetAvailableTDMGroup() or {}
    DGTrace("MP RequestTDMMapBoard done want=", groupId, "boardGroups=", #afterGroups, "resolved=", tostring(ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(groupId)))
    showDirect("afterRequestTDMMapBoard")
  end)
  Timer.DelayCall(5, function()
    if not bDispatched then
      logwarning("[OS_ModeHall_DG] MP RequestTDMMapBoard timeout, force AsyncShowUI")
      showDirect("requestTimeoutFallback")
    end
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2333-2352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>.<upvalue:_OpenMPModeSelectorForDirectGameplay>
ModeLobbyLogic_OS.EnterActivityMode__L2333_2352 = function(groupId)
  local function doOpen()
    _AsyncShowMPModeSelector(groupId)
  end

  if not IsHD() then
    Timer.DelayCall(_ACTIVITY_MP_OPEN_SELECTOR_DELAY_SEC, doOpen)
    return
  end
  local stackId = Facade.UIManager:GetCurrentStackUIId()
  if stackId == UIName2ID.IrisWorldEntryMainPanel then
    DGTrace("MP clear Iris stack before modeselect")
    if Module.CommonBar and Module.CommonBar.OnCloseAllPopUIAndStackUI then
      Module.CommonBar:OnCloseAllPopUIAndStackUI(false, true)
    elseif Facade.UIManager.PopAllUI and MapPopAllUIReason2Str then
      Facade.UIManager:PopAllUI(false, true, MapPopAllUIReason2Str.SwitchToMPMode)
    end
  end
  Timer.DelayCall(_ACTIVITY_MP_OPEN_SELECTOR_DELAY_SEC, doOpen)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2356-2403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_TryNudgeMPHallForHD>
ModeLobbyLogic_OS.EnterActivityMode__L2356_2403 = function(p)
  if not p or p.camp ~= MatchGameMode.TDMGameMode or p.mpTabNudged then
    return
  end
  if not IsHD() then
    return
  end
  if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
    return
  end
  if _IsMPDirectGameplayReady() then
    return
  end
  p.mpTabNudged = true
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if flow == EGameFlowStageType.Lobby and Facade.UIManager:GetCurrentStackUIId() == UIName2ID.IrisWorldEntryMainPanel then
    if Module.CommonBar and Module.CommonBar.OnCloseAllPopUIAndStackUI then
      Module.CommonBar:OnCloseAllPopUIAndStackUI(false, true)
    end
    if Module.CommonBar and Module.CommonBar.ShowPrimaryTabGroup then
      Module.CommonBar:ShowPrimaryTabGroup(1)
    end
    DGTrace("MP nudge pop Iris before modeselect")
    return
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(flow) then
    if Module.LobbyDisplay and Module.LobbyDisplay.SetCameraType then
      Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
    end
    _ApplyModeHallSlotGroupForMP()
    IrisSafeHouseGameFlowLogic.EnterBattlefield()
    DGTrace("MP nudge EnterBattlefield flow=", flow)
    return
  end

  local function showMpStartTab()
    if Module.CommonBar and Module.CommonBar.ShowPrimaryTabGroup then
      Module.CommonBar:ShowPrimaryTabGroup(1)
      DGTrace("MP nudge ShowPrimaryTabGroup(1)")
    end
  end

  if Module.CommonBar and Module.CommonBar.ShowTopBar then
    Module.CommonBar:ShowTopBar(showMpStartTab)
    DGTrace("MP nudge ShowTopBar+Tab1")
  else
    showMpStartTab()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2405-2423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>
ModeLobbyLogic_OS.EnterActivityMode__L2405_2423 = function()
  if ModeLobbyLogic_OS._activityDirectTopBarListener then
    return
  end
  if not (Module.BattlefieldEntry and Module.BattlefieldEntry.Config) or not Module.BattlefieldEntry.Config.evtTopBarFinished then
    return
  end

  function ModeLobbyLogic_OS._activityDirectTopBarListener()
    local p = ModeLobbyLogic_OS._activityDirectPending
    if p then
      p.mpTopBarReady = true
    end
    DGTrace("MP evtTopBarFinished mpTopBarReady=true")
    _TryFinishActivityDirectGameplay()
  end

  Module.BattlefieldEntry.Config.evtTopBarFinished:AddListener(ModeLobbyLogic_OS._activityDirectTopBarListener)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2425-2446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_StartActivityDirectPoll>.<upvalue:_OnActivityDirectPollTick>.<upvalue:_LogActivityDirectMPDiag>
ModeLobbyLogic_OS.EnterActivityMode__L2425_2446 = function(tag)
  local p = ModeLobbyLogic_OS._activityDirectPending
  if not p or p.camp ~= MatchGameMode.TDMGameMode then
    return
  end
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  local armed = Server.ArmedForceServer:GetCurArmedForceMode()
  local stackId = Facade.UIManager:GetCurrentStackUIId()
  local bInMpLobby = Module.BattlefieldEntry and Module.BattlefieldEntry.IsInMPLobby and Module.BattlefieldEntry:IsInMPLobby() or false
  DGTrace("MHTRANS DIAG", tag, "flow=", flow, "armed=", armed, "stack=", stackId, "stackOk=", tostring(stackId == UIName2ID.BattlefieldEntryMainPanel), "nudged=", tostring(p.mpTabNudged or false), "topBarReady=", tostring(p.mpTopBarReady or false), "transShown=", tostring(ModeLobbyLogic_OS._mpDirectTransShown or false), "subStage=", Facade.GameFlowManager:GetCurrentSubStage(), "ready=", tostring(_IsMPDirectGameplayReady()), "elapsed=", p.elapsed)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2448-2455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_IsSOLDirectGameplayReady>
ModeLobbyLogic_OS.EnterActivityMode__L2448_2455 = function()
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(flow) then
    return false
  end
  return Module.SandBoxMap and Module.SandBoxMap.CheckCanOpenSandBox and Module.SandBoxMap:CheckCanOpenSandBox()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2457-2459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_IsOnSOLHallStack>
ModeLobbyLogic_OS.EnterActivityMode__L2457_2459 = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.IrisWorldEntryMainPanel
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2463-2505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>.<upvalue:_ApplyActivityDirectGameplay>
ModeLobbyLogic_OS.EnterActivityMode__L2463_2505 = function(p)
  if p.camp == MatchGameMode.TDMGameMode then
    local flow = Facade.GameFlowManager:GetCurrentGameFlow()
    if flow ~= EGameFlowStageType.Lobby then
      DGTrace("MP apply skip flow!=Lobby flow=", flow)
      return false
    end
    if not Module.BattlefieldEntry or not Module.BattlefieldEntry.OpenModeSelector then
      logerror("[ModeLobbyLogic_OS] DirectGameplay MP OpenModeSelector nil")
      return false
    end
    local groupId = _ResolveMPDirectGameplayGroupId(p)
    if not groupId then
      logerror("[ModeLobbyLogic_OS] DirectGameplay MP groupId nil jumpId=", p.jumpId, "matchModeId=", p.matchModeId)
      return false
    end
    DGTrace("MP apply resolved group=", groupId, "jumpId=", p.jumpId, "matchModeId=", p.matchModeId)
    _OpenMPModeSelectorForDirectGameplay(groupId)
    return true
  end
  if p.camp == MatchGameMode.WorldGameMode then
    _ClearPendingJumpIfAny()
    if Module.SandBoxMap and Module.SandBoxMap.EnterSandBoxMap then
      local gameRule = Module.GameMode and Module.GameMode.GetGameRuleByMatchModeId and Module.GameMode:GetGameRuleByMatchModeId(p.matchModeId) or nil
      Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, gameRule, p.matchModeId)
      DGTrace("SOL EnterSandBoxMap PrepareFlow gameRule=", gameRule, "matchModeId=", p.matchModeId)
      return true
    end
    if p.jumpId and Module.Jump and Module.Jump.JumpByID then
      _JumpByIDSuppressingCrossLobbyConfirm(p.jumpId)
      DGTrace("SOL JumpByID fallback=", p.jumpId)
      return true
    end
    logerror("[ModeLobbyLogic_OS] DirectGameplay SOL jumpId nil")
    return false
  end
  logerror("[ModeLobbyLogic_OS] DirectGameplay unsupported camp=", p.camp)
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2507-2560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_EnsureActivityDirectTopBarListener>.<upvalue:_TryFinishActivityDirectGameplay>
ModeLobbyLogic_OS.EnterActivityMode__L2507_2560 = function()
  local p = ModeLobbyLogic_OS._activityDirectPending
  if not p then
    return
  end
  local ready = false
  if p.camp == MatchGameMode.TDMGameMode then
    _TryNudgeMPHallForHD(p)
    ready = _IsMPDirectGameplayReady()
    if not ready and (p.elapsed or 0) >= 1 and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
      local flow = Facade.GameFlowManager:GetCurrentGameFlow()
      if flow ~= EGameFlowStageType.Lobby and Facade.GameFlowManager:CheckMainFlowSOL(flow) then
        IrisSafeHouseGameFlowLogic.EnterBattlefield()
        DGTrace("MP retry EnterBattlefield flow=", flow)
      elseif flow == EGameFlowStageType.Lobby and Facade.UIManager:GetCurrentStackUIId() == UIName2ID.IrisWorldEntryMainPanel then
        if Module.CommonBar and Module.CommonBar.OnCloseAllPopUIAndStackUI then
          Module.CommonBar:OnCloseAllPopUIAndStackUI(false, true)
        end
        if Module.CommonBar and Module.CommonBar.ShowPrimaryTabGroup then
          Module.CommonBar:ShowPrimaryTabGroup(1)
        end
        DGTrace("MP retry pop Iris before modeselect")
      end
    end
  elseif p.camp == MatchGameMode.WorldGameMode then
    ready = _IsSOLDirectGameplayReady() and _IsOnSOLHallStack()
  end
  if not ready then
    return
  end
  if p.camp == MatchGameMode.TDMGameMode then
    DGTrace("MHTRANS ready elapsed=", p.elapsed, "topBarReady=", tostring(p.mpTopBarReady or false), "transShown=", tostring(ModeLobbyLogic_OS._mpDirectTransShown or false), "flow=", Facade.GameFlowManager:GetCurrentGameFlow(), "subStage=", Facade.GameFlowManager:GetCurrentSubStage(), "stack=", Facade.UIManager:GetCurrentStackUIId())
  end
  if _ApplyActivityDirectGameplay(p) then
    if p.camp == MatchGameMode.TDMGameMode then
      _StopActivityDirectPoll()
      _ClearActivityDirectStackListener()
      _ClearActivityDirectTopBarListener()
      ModeLobbyLogic_OS._activityDirectPending = nil
    else
      ModeLobbyLogic_OS.CancelActivityDirectGameplay()
    end
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2562-2585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_StartActivityDirectPoll>.<upvalue:_OnActivityDirectPollTick>
ModeLobbyLogic_OS.EnterActivityMode__L2562_2585 = function()
  local p = ModeLobbyLogic_OS._activityDirectPending
  if not p then
    _StopActivityDirectPoll()
    return
  end
  p.elapsed = (p.elapsed or 0) + _ACTIVITY_DIRECT_POLL_INTERVAL
  if p.elapsed >= _ACTIVITY_DIRECT_TIMEOUT_SEC then
    if p.camp == MatchGameMode.TDMGameMode then
      _LogActivityDirectMPDiag("timeout")
    end
    DGTrace("timeout camp=", p.camp, "jumpId=", p.jumpId)
    ModeLobbyLogic_OS.CancelActivityDirectGameplay()
    return
  end
  if p.camp == MatchGameMode.TDMGameMode then
    local lastDiag = p.lastDiagElapsed or -1
    if p.elapsed - lastDiag >= _ACTIVITY_DIRECT_DIAG_INTERVAL then
      p.lastDiagElapsed = p.elapsed
      _LogActivityDirectMPDiag("poll")
    end
  end
  _TryFinishActivityDirectGameplay()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2587-2596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_StartActivityDirectPoll>.<upvalue:_EnsureActivityDirectStackListener>
ModeLobbyLogic_OS.EnterActivityMode__L2587_2596 = function()
  if ModeLobbyLogic_OS._activityDirectStackListener then
    return
  end

  function ModeLobbyLogic_OS._activityDirectStackListener()
    _TryFinishActivityDirectGameplay()
  end

  Facade.UIManager.Events.evtStackUIChanged:AddListener(ModeLobbyLogic_OS._activityDirectStackListener)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2598-2610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>.<upvalue:_StartActivityDirectPoll>
ModeLobbyLogic_OS.EnterActivityMode__L2598_2610 = function()
  _ClearActivityDirectStackListener()
  _ClearActivityDirectTopBarListener()
  _EnsureActivityDirectStackListener()
  _EnsureActivityDirectTopBarListener()
  _StopActivityDirectPoll()
  if not ModeLobbyLogic_OS._activityDirectPollTimer then
    ModeLobbyLogic_OS._activityDirectPollTimer = Timer:NewIns(_ACTIVITY_DIRECT_POLL_INTERVAL, 0)
    ModeLobbyLogic_OS._activityDirectPollTimer:AddListener(_OnActivityDirectPollTick)
  end
  ModeLobbyLogic_OS._activityDirectPollTimer:Start()
  Timer.DelayCall(0, _TryFinishActivityDirectGameplay)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2616-2675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode].<upvalue:_BeginActivityDirectGameplay>
ModeLobbyLogic_OS.EnterActivityMode__L2616_2675 = function(data, rowCamp)
  if Server.MatchServer and Server.MatchServer.GetIsMatching and Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.InMatching)
    return false
  end
  local jumpId = tonumber(data.JumpId)
  if rowCamp == MatchGameMode.TDMGameMode and ModeLobbyLogic_OS._mpDirectTransShown then
    local p = ModeLobbyLogic_OS._activityDirectPending
    if p then
      p.matchModeId = data.MatchModeID
      p.jumpId = jumpId
      p.elapsed = 0
    else
      ModeLobbyLogic_OS._activityDirectPending = {
        camp = rowCamp,
        matchModeId = data.MatchModeID,
        jumpId = jumpId,
        elapsed = 0
      }
    end
    ModeLobbyLogic_OS._mpDirectWantGroupId = _ResolveMPDirectGameplayGroupId(ModeLobbyLogic_OS._activityDirectPending)
    DGTrace("MHTRANS dup begin refresh pending matchModeId=", data.MatchModeID, "wantGroup=", tostring(ModeLobbyLogic_OS._mpDirectWantGroupId))
    return true
  end
  if rowCamp == MatchGameMode.WorldGameMode and jumpId and 0 < jumpId and Module.Jump and Module.Jump.CheckCanJumpByID and not Module.Jump:CheckCanJumpByID(jumpId, nil, true) then
    DGTrace("Begin CheckCanJumpByID false jumpId=", jumpId)
    return false
  end
  ModeLobbyLogic_OS.CancelActivityDirectGameplay()
  ModeLobbyLogic_OS._activityDirectPending = {
    camp = rowCamp,
    matchModeId = data.MatchModeID,
    jumpId = jumpId,
    elapsed = 0
  }
  DGTrace("Begin camp=", rowCamp, "matchModeId=", data.MatchModeID, "jumpId=", jumpId)
  if rowCamp == MatchGameMode.TDMGameMode then
    _EnsureActivityDirectBackdropGuard()
  end
  _EnsureActivityDirectTopBarListener()
  local needSwitch = rowCamp and _PERMANENT_MATCH_MODE_IDS[rowCamp] and not _IsAlreadyOnTargetLobbyCamp(rowCamp)
  if needSwitch and not ModeLobbyLogic_OS.GotoLobbyFromModeHall(rowCamp) then
    ModeLobbyLogic_OS.CancelActivityDirectGameplay()
    return false
  end
  _StartActivityDirectPoll()
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2680-2696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:JumpToMpLobbyAndSelectMap].<upvalue:_JumpByIDV1Baseline>
ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap__L2680_2696 = function(jumpId)
  jumpId = tonumber(jumpId)
  if not jumpId or jumpId <= 0 then
    return false
  end
  if Server.MatchServer and Server.MatchServer.GetIsMatching and Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.InMatching)
    return false
  end
  if Module.Jump and Module.Jump.CheckCanJumpByID and not Module.Jump:CheckCanJumpByID(jumpId, nil, true) then
    Trace("_JumpByIDV1Baseline CheckCanJumpByID false jumpId=", jumpId)
    return false
  end
  local ok = _JumpByIDSuppressingCrossLobbyConfirm(jumpId)
  Trace("_JumpByIDV1Baseline JumpByID ok=", ok, "jumpId=", jumpId)
  return ok
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2743-2754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsTDMMapBoardUninitialized]
ModeLobbyLogic_OS.IsTDMMapBoardUninitialized = function()
  if not Server.GameModeServer then
    return true
  end
  if Server.GameModeServer.GetAvailableTDMGroup then
    local groups = Server.GameModeServer:GetAvailableTDMGroup()
    if groups and 0 < #groups then
      return false
    end
  end
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2759-2769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnsureTDMMapBoardForHotTab]
ModeLobbyLogic_OS.EnsureTDMMapBoardForHotTab = function()
  if _tdmMapBoardRequestedForHotTab then
    return
  end
  _tdmMapBoardRequestedForHotTab = true
  if Server.GameModeServer and Server.GameModeServer.RequestTDMMapBoard then
    DGTrace("EnsureTDMMapBoardForHotTab RequestTDMMapBoard", "boardInit=", ModeLobbyLogic_OS.IsTDMMapBoardUninitialized())
    Server.GameModeServer:RequestTDMMapBoard()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2777-2796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetHotTabMPActivitySelectable].<upvalue:_ShouldDeferMPActivitySelectableCheck>
ModeLobbyLogic_OS.GetHotTabMPActivitySelectable = function(groupId, bIsUnLock, lockTip)
  if bIsUnLock then
    return false
  end
  local notOpenTip = Module.BattlefieldEntry and Module.BattlefieldEntry.Config and Module.BattlefieldEntry.Config.Loc and Module.BattlefieldEntry.Config.Loc.NotOpen
  if lockTip and lockTip ~= "" and lockTip ~= notOpenTip then
    return false
  end
  if ModeLobbyLogic_OS.IsTDMMapBoardUninitialized() then
    return true
  end
  if Server.GameModeServer and Server.GameModeServer.GetTDMMapInGroup then
    local maps = Server.GameModeServer:GetTDMMapInGroup(groupId)
    if not maps or table.isempty(maps) then
      return true
    end
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2801-2806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsHotTabMPActivityRow]
ModeLobbyLogic_OS.IsHotTabMPActivityRow = function(data)
  if not data or data.IsActivityMode ~= true then
    return false
  end
  return ModeLobbyLogic_OS.GetModeHallRowCamp(data) == MatchGameMode.TDMGameMode
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2812-2818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetHotTabMPActivitySelectable]
ModeLobbyLogic_OS.GetHotTabMPActivitySelectable__L2812_2818 = function(groupId)
  local bIsUnLock, lockTip = Module.BattlefieldEntry:GetIsModeSelectable(groupId)
  if _ShouldDeferMPActivitySelectableCheck(groupId, bIsUnLock, lockTip) then
    return true, nil
  end
  return bIsUnLock, lockTip
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2828-2844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMpHotBoardGroup].<upvalue:_ResolveMpHotBoardGroup>.<upvalue:_ParseMpHotGroupIdFromJumpExParams>
ModeLobbyLogic_OS.ResolveMpHotBoardGroup = function(jumpId)
  local fromStrict = ModeLobbyLogic_OS.ResolveMPGroupFromJump(jumpId)
  if fromStrict then
    return fromStrict
  end
  jumpId = tonumber(jumpId)
  if not jumpId or jumpId <= 0 then
    return nil
  end
  local cfg = Server.JumpServer and Server.JumpServer.GetJumpConfigById and Server.JumpServer:GetJumpConfigById(jumpId)
  if not (cfg and cfg.ExParams) or cfg.ExParams == "" then
    return nil
  end
  local arr = string.split(cfg.ExParams, ",")
  return arr[1] and tonumber(arr[1]) or nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2853-2871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMpHotBoardGroup].<upvalue:_ResolveMpHotBoardGroup>.<upvalue:_CandidateToBoardGroup>
ModeLobbyLogic_OS.ResolveMpHotBoardGroup__L2853_2871 = function(id)
  id = _NormalizeMPGroupId(id)
  if not id or not Server.GameModeServer then
    return nil
  end
  if Server.GameModeServer.GetTDMMapInGroup then
    local direct = Server.GameModeServer:GetTDMMapInGroup(id)
    if direct and 0 < #direct then
      return id
    end
  end
  if Server.GameModeServer.GetTDMMapInfo then
    local info = Server.GameModeServer:GetTDMMapInfo(id)
    if info and info.group_id then
      return info.group_id
    end
  end
  return ModeLobbyLogic_OS.ResolveMPGroupOnServerBoard(id)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2880-2894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMpHotBoardGroup].<upvalue:_ResolveMpHotBoardGroup>
ModeLobbyLogic_OS.ResolveMpHotBoardGroup__L2880_2894 = function(jumpId, matchModeId)
  local tried = {}

  local function attempt(id, src)
    if not id then
      return nil
    end
    local board = _CandidateToBoardGroup(id)
    tried[#tried + 1] = src .. "=" .. tostring(id) .. "->" .. tostring(board)
    return board
  end

  local board = attempt(matchModeId, "matchMode") or attempt(ModeLobbyLogic_OS.ResolveMPGroupFromJump(jumpId), "jumpStrict") or attempt(_ParseMpHotGroupIdFromJumpExParams(jumpId), "jumpLoose")
  return board, table.concat(tried, " ")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2901-2903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveMpHotBoardGroup]
ModeLobbyLogic_OS.ResolveMpHotBoardGroup__L2901_2903 = function(jumpId, matchModeId)
  return (_ResolveMpHotBoardGroup(jumpId, matchModeId))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2905-2909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:JumpToMpLobbyAndSelectMap].<upvalue:_IsAlreadyInMpLobbyFlow>.<upvalue:_IsLobbyFlowForMpHotReapply>
ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap__L2905_2909 = function()
  local flow = Facade.GameFlowManager:GetCurrentGameFlow()
  return flow == EGameFlowStageType.Lobby or flow == EGameFlowStageType.ModeHallToLobby
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2913-2920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:JumpToMpLobbyAndSelectMap].<upvalue:_IsAlreadyInMpLobbyFlow>
ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap__L2913_2920 = function()
  if not _IsLobbyFlowForMpHotReapply() then
    return false
  end
  return Server.ArmedForceServer and Server.ArmedForceServer.GetCurArmedForceMode and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2923-2925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsAlreadyInMpLobbyFlow]
ModeLobbyLogic_OS.IsAlreadyInMpLobbyFlow = function()
  return _IsAlreadyInMpLobbyFlow()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2948-2973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:JumpToMpLobbyAndSelectMap]
ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap__L2948_2973 = function(jumpId, configGroupId)
  if ModeLobbyLogic_OS.IsTDMMapBoardUninitialized() then
    ModeLobbyLogic_OS.EnsureTDMMapBoardForHotTab()
  end
  local field = Module.BattlefieldEntry and Module.BattlefieldEntry.Field
  if field then
    field._osEntryReq = nil
  end
  local ok = _JumpByIDV1Baseline(jumpId)
  if ok and field and (jumpId or configGroupId) then
    field._osEntryReq = {jumpId = jumpId, matchModeId = configGroupId}
    Trace("JumpToMpLobbyAndSelectMap set entryReq jumpId=", jumpId, "matchMode=", configGroupId)
    if _IsAlreadyInMpLobbyFlow() and field.ResetToDefaultMaps then
      Trace("JumpToMpLobbyAndSelectMap sameLobby consume entryReq now")
      field:ResetToDefaultMaps()
    end
  end
  Trace("JumpToMpLobbyAndSelectMap jumpId=", jumpId, "matchMode=", configGroupId, "ok=", ok)
  return ok
end

-- Original source @ModeLobbyLogic_OS.lua, lines 2979-3014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryEnterMpHotActivity]
ModeLobbyLogic_OS.TryEnterMpHotActivity = function(data, wrapConflict)
  if not data then
    return false
  end
  if ModeLobbyLogic_OS.TryBlockEnterForLiteDownload(data) then
    return false
  end
  local groupId = data.MatchModeID
  local bIsUnLock, lockTip = ModeLobbyLogic_OS.GetHotTabMPActivitySelectable(groupId)
  if not bIsUnLock then
    if lockTip and lockTip ~= "" and Module.CommonTips and Module.CommonTips.ShowSimpleTip then
      Module.CommonTips:ShowSimpleTip(lockTip, 3)
    end
    return false
  end

  local function doJump()
    local groupData = Module.BattlefieldEntry:GetModeDataByGroupId(groupId)
    local name = data.ModeTitle or ""
    if groupData and not table.isempty(groupData) then
      name = groupData.ModeName
    end
    Module.GCloudSDK:OnModeHallSelectModeReport(name)
    ModeLobbyLogic_OS.ReportModeSwitchFromRow(data)
    if Facade.SoundManager and Facade.SoundManager.PlayUIAudioEvent and DFMAudioRes then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIModeConfirm)
    end
    ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap(data.JumpId, data.MatchModeID)
  end

  if wrapConflict then
    wrapConflict(doJump)
  else
    doJump()
  end
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3019-3150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:EnterActivityMode]
ModeLobbyLogic_OS.EnterActivityMode__L3019_3150 = function(data)
  if not data then
    logerror("[ModeLobbyLogic_OS] EnterActivityMode data nil")
    return false
  end
  local matchModeId = data.MatchModeID
  local rowCamp = ModeLobbyLogic_OS.GetModeHallRowCamp(data)
  local cfg = Module.IrisSafeHouse.Config
  if not rowCamp then
    logerror("[ModeLobbyLogic_OS] EnterActivityMode unknown camp matchModeId=", matchModeId)
    return false
  end
  if ModeLobbyLogic_OS.TryBlockEnterForLiteDownload(data) then
    _LogEnterHallDiag("EnterActivityMode.OUT liteDownloadBlocked", rowCamp)
    return false
  end

  local function _DoJump(reportName)
    Module.GCloudSDK:OnModeHallSelectModeReport(reportName)
    ModeLobbyLogic_OS.ReportModeSwitchFromRow(data)
    _LogEnterHallDiag("EnterActivityMode._DoJump IN JumpId=" .. tostring(data.JumpId), rowCamp)
    local ok
    if G_ModeHallOS_DirectToGameplay then
      ok = _BeginActivityDirectGameplay(data, rowCamp)
      DGTrace("EnterActivity ok=", ok)
    elseif rowCamp == MatchGameMode.TDMGameMode then
      ok = ModeLobbyLogic_OS.JumpToMpLobbyAndSelectMap(data.JumpId, data.MatchModeID)
      Trace("EnterActivityMode _DoJump MpHot ok=", ok)
    else
      ok = _JumpByIDV1Baseline(data.JumpId)
      Trace("EnterActivityMode _DoJump v1 JumpByID ok=", ok)
    end
    _LogEnterHallDiag("EnterActivityMode._DoJump.OUT", rowCamp)
    return ok
  end

  if rowCamp == MatchGameMode.WorldGameMode then
    if not Module.Guide:IsNewPlayerMatchFinish() then
      Module.CommonTips:ShowSimpleTip(cfg.Loc.ArenaNotCompleteNewPlayer, 3)
      return false
    end
    local gameRule = Module.GameMode:GetGameRuleByMatchModeId(matchModeId)
    if gameRule == MatchGameRule.ArenaGameRule then
      if Server.GameModeServer:CheckArenaIsOnOpen() then
        return _DoJump(Module.GameMode:GetModeHallName(matchModeId))
      else
        Module.CommonTips:ShowSimpleTip(cfg.Loc.PleaseWait, 3)
        return false
      end
    elseif gameRule == MatchGameRule.SOLChallengeRule then
      if Server.LobbySOLChallengeServer:IsChallengeModeOpen() then
        local bIsUnlock, lockTip = Module.LobbySOLChallenge:GetSOLChallengeUnLockState()
        if bIsUnlock then
          return _DoJump(Module.SandBoxMap.Config.Loc.SOLChallengeModeText)
        else
          Module.CommonTips:ShowSimpleTip(lockTip, 3)
          return false
        end
      else
        Module.CommonTips:ShowSimpleTip(cfg.Loc.PleaseWait, 3)
        return false
      end
    elseif gameRule == MatchGameRule.PeakRanksGameRule then
      if Server.GameModeServer:CheckHasPeakRankMode() then
        local bIsUnlock, lockTip = Module.GameMode:GetMatchModeIdLockState(matchModeId, data.IsBossMode)
        if bIsUnlock then
          return _DoJump(Module.SandBoxMap.Config.Loc.SOLPeakRankModeText)
        else
          Module.CommonTips:ShowSimpleTip(lockTip, 3)
          return false
        end
      else
        Module.CommonTips:ShowSimpleTip(cfg.Loc.PleaseWait, 3)
        return false
      end
    else
      local bIsUnLock, lockTip = Module.GameMode:GetMatchModeIdLockState(matchModeId, data.IsBossMode)
      if bIsUnLock then
        return _DoJump(Module.GameMode:GetModeHallName(matchModeId))
      else
        Module.CommonTips:ShowSimpleTip(lockTip, 3)
        return false
      end
    end
  elseif rowCamp == MatchGameMode.TDMGameMode then
    local bIsUnLock, lockTip = Module.BattlefieldEntry:GetIsModeSelectable(matchModeId)
    if _ShouldDeferMPActivitySelectableCheck(matchModeId, bIsUnLock, lockTip) then
      DGTrace("EnterActivity MP defer selectable check group=", matchModeId, "lockTip=", tostring(lockTip), "boardInit=", ModeLobbyLogic_OS.IsTDMMapBoardUninitialized())
      ModeLobbyLogic_OS.EnsureTDMMapBoardForHotTab()
      bIsUnLock = true
    end
    if bIsUnLock then
      local groupData = Module.BattlefieldEntry:GetModeDataByGroupId(matchModeId)
      local name = data.ModeTitle or ""
      if groupData and not table.isempty(groupData) then
        name = groupData.ModeName
      end
      return _DoJump(name)
    end
    DGTrace("EnterActivity MP blocked group=", matchModeId, "lockTip=", tostring(lockTip))
    Module.CommonTips:ShowSimpleTip(lockTip, 3)
    return false
  elseif rowCamp == MatchGameMode.BlackHawkDown then
    local bUnlocked, lockTip = ModeLobbyLogic_OS.GetLockState(matchModeId)
    if bUnlocked then
      return _DoJump(data.ModeTitle or Module.GameMode:GetModeHallName(matchModeId))
    elseif lockTip and lockTip ~= "" then
      Module.CommonTips:ShowSimpleTip(lockTip, 3)
    end
    return false
  else
    logerror("[ModeLobbyLogic_OS] EnterActivityMode unsupported camp=", rowCamp)
    return false
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3157-3160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:BeginEnterSession]
ModeLobbyLogic_OS.BeginEnterSession = function()
  _enterSessionSeq = _enterSessionSeq + 1
  return _enterSessionSeq
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3163-3165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CancelPendingEnterSession]
ModeLobbyLogic_OS.CancelPendingEnterSession = function()
  _enterSessionSeq = _enterSessionSeq + 1
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3169-3171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsEnterSessionCurrent]
ModeLobbyLogic_OS.IsEnterSessionCurrent = function(enterSeq)
  return enterSeq ~= nil and enterSeq == _enterSessionSeq
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3185-3204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CheckRoomOrTeamConflict]
ModeLobbyLogic_OS.CheckRoomOrTeamConflict = function(targetGameMode, fEnterCallback)
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatchMode() then
    local teamMode = Server.TeamServer:GetTeamMatchMode().game_mode
    if teamMode and targetGameMode ~= teamMode then
      Trace("CheckRoomOrTeamConflict auto ExitTeam target=", targetGameMode, "team=", teamMode)
      Server.TeamServer:ExitTeam(fEnterCallback)
      return
    end
  end
  if Server.RoomServer:GetIsInRoom() and Server.RoomServer:GetRoomMode() then
    local roomMode = Server.RoomServer:GetRoomMode().game_mode
    if roomMode and targetGameMode ~= roomMode then
      Trace("CheckRoomOrTeamConflict auto ReqQuitRoom target=", targetGameMode, "room=", roomMode)
      Server.RoomServer:ReqQuitRoom(fEnterCallback)
      return
    end
  end
  if fEnterCallback then
    fEnterCallback()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3209-3227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingByGameMode].<upvalue:_MergeFriendPlayingIntoEntry>
ModeLobbyLogic_OS.GetFriendPlayingByGameMode = function(entry, item)
  entry = entry or {
    total = 0,
    ids = {},
    sampleId = 0
  }
  local cnt = item.display_count or 0
  local fid = tonumber(item.sample_friend_id) or 0
  if cnt > entry.total then
    entry.total = cnt
    if fid ~= 0 then
      entry.sampleId = fid
    end
  end
  if fid ~= 0 then
    table.insert(entry.ids, fid)
    if (entry.sampleId or 0) == 0 then
      entry.sampleId = fid
    end
  end
  return entry
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3231-3243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingByGameMode]
ModeLobbyLogic_OS.GetFriendPlayingByGameMode__L3231_3243 = function()
  local result = {}
  if not Server.ModeHallServer or not Server.ModeHallServer.GetFriendPlayingList then
    return result
  end
  local list = Server.ModeHallServer:GetFriendPlayingList() or {}
  for _, item in ipairs(list) do
    if item and item.game_mode and (item.client_mode_id or 0) == 0 then
      result[item.game_mode] = _MergeFriendPlayingIntoEntry(result[item.game_mode], item)
    end
  end
  return result
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3258-3279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingEntryForMatchMode]
ModeLobbyLogic_OS.GetFriendPlayingEntryForMatchMode = function(matchModeId, row)
  if not matchModeId then
    return nil
  end
  matchModeId = tonumber(matchModeId)
  if not Server.ModeHallServer or not Server.ModeHallServer.GetFriendPlayingList then
    return nil
  end
  local list = Server.ModeHallServer:GetFriendPlayingList() or {}
  local exactEntry
  for _, item in ipairs(list) do
    if item and item.game_mode then
      local cid = item.client_mode_id or 0
      local gm = item.game_mode
      if cid == matchModeId or gm == matchModeId then
        exactEntry = _MergeFriendPlayingIntoEntry(exactEntry, item)
      end
    end
  end
  return exactEntry
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3283-3333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugResolveFriendPlayingForMatchMode]
ModeLobbyLogic_OS.DebugResolveFriendPlayingForMatchMode = function(matchModeId, row)
  if not matchModeId then
    return {
      total = 0,
      ids = {},
      sampleId = 0,
      matchSource = "none"
    }
  end
  matchModeId = tonumber(matchModeId)
  local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, row)
  if not Server.ModeHallServer or not Server.ModeHallServer.GetFriendPlayingList then
    return {
      total = 0,
      ids = {},
      sampleId = 0,
      matchSource = "none"
    }
  end
  local list = Server.ModeHallServer:GetFriendPlayingList() or {}
  local exactEntry
  for _, item in ipairs(list) do
    if item and item.game_mode then
      local cid = item.client_mode_id or 0
      local gm = item.game_mode
      if cid == matchModeId or gm == matchModeId then
        exactEntry = _MergeFriendPlayingIntoEntry(exactEntry, item)
      end
    end
  end
  if exactEntry and exactEntry.total > 0 then
    exactEntry.matchSource = "exact"
    return exactEntry
  end
  if camp and 0 < camp then
    local fallbackEntry
    for _, item in ipairs(list) do
      if item and item.game_mode == camp then
        local cid = item.client_mode_id or 0
        if cid == 0 or cid == camp then
          fallbackEntry = _MergeFriendPlayingIntoEntry(fallbackEntry, item)
        end
      end
    end
    if fallbackEntry and fallbackEntry.total > 0 then
      fallbackEntry.matchSource = "fallback-disabled"
      return fallbackEntry
    end
  end
  if exactEntry then
    exactEntry.matchSource = "empty"
    return exactEntry
  end
  return {
    total = 0,
    ids = {},
    sampleId = 0,
    matchSource = "none"
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3335-3349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendPlayingInspectInfo].<upvalue:_DebugFriendPlayingRowLabel>
ModeLobbyLogic_OS.DebugGetFriendPlayingInspectInfo = function(row)
  if not row then
    return "?"
  end
  local id = row.MatchModeID
  local title = row.ModeTitle or row.ModeName or ""
  if title == "" and id ~= nil then
    local osRow = ModeLobbyLogic_OS.GetOverseaModeRow(id)
    if osRow and osRow.ModeTitle and osRow.ModeTitle ~= "" then
      title = osRow.ModeTitle
    end
  end
  if title ~= "" then
    return string.format("%s (%s)", tostring(id), title)
  end
  return tostring(id)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3353-3412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendPlayingInspectInfo]
ModeLobbyLogic_OS.DebugGetFriendPlayingInspectInfo__L3353_3412 = function()
  local fetched = false
  local rawList = {}
  if Server.ModeHallServer then
    if Server.ModeHallServer.IsModeDataFetched then
      fetched = Server.ModeHallServer:IsModeDataFetched()
    end
    if Server.ModeHallServer.GetFriendPlayingList then
      rawList = Server.ModeHallServer:GetFriendPlayingList() or {}
    end
  end
  local rawRows = {}
  for i, item in ipairs(rawList) do
    if item then
      local nick, picUrl = ModeLobbyLogic_OS.DebugGetFriendNickPic(item.sample_friend_id)
      rawRows[#rawRows + 1] = {
        idx = i,
        game_mode = item.game_mode,
        client_mode_id = item.client_mode_id or 0,
        display_count = item.display_count or 0,
        sample_friend_id = item.sample_friend_id,
        nick = nick,
        picUrl = picUrl
      }
    end
  end

  local function buildCardRows(modeList, tabName)
    local rows = {}
    for _, row in ipairs(modeList or {}) do
      local matchModeId = row and row.MatchModeID
      local resolved = ModeLobbyLogic_OS.DebugResolveFriendPlayingForMatchMode(matchModeId, row)
      local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, row)
      local nick, picUrl = ModeLobbyLogic_OS.DebugGetFriendNickPic(resolved.sampleId)
      rows[#rows + 1] = {
        tab = tabName,
        label = _DebugFriendPlayingRowLabel(row),
        matchModeId = matchModeId,
        camp = camp,
        isActivity = row and row.IsActivityMode == true,
        total = resolved.total or 0,
        sampleId = resolved.sampleId or 0,
        nick = nick,
        picUrl = picUrl,
        idsCount = resolved.ids and #resolved.ids or 0,
        matchSource = resolved.matchSource or "none"
      }
    end
    return rows
  end

  return {
    fetched = fetched,
    rawCount = #rawRows,
    rawRows = rawRows,
    permanentRows = buildCardRows(ModeLobbyLogic_OS.GetGameModeList(), "perm"),
    hotRows = buildCardRows(ModeLobbyLogic_OS.GetActivityModeList(), "hot")
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3414-3417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendPlayingSampleOverrideInfo].<upvalue:_IsValidFriendPlayerId>
ModeLobbyLogic_OS.DebugGetFriendPlayingSampleOverrideInfo = function(playerId)
  local id = tonumber(playerId)
  return id ~= nil and id ~= 0
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3419-3425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendProfileByPlayerId].<upvalue:_NormalizeFriendPlayerId>
ModeLobbyLogic_OS.GetFriendProfileByPlayerId = function(playerId)
  local id = tonumber(playerId) or 0
  if id == 0 then
    return 0, ""
  end
  return id, tostring(id)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3427-3442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendProfileByPlayerId].<upvalue:_LookupFriendInfoByPlayerId>.<upvalue:_TryFindFriendInfoInHash>
ModeLobbyLogic_OS.GetFriendProfileByPlayerId__L3427_3442 = function(hash, idStr)
  if not hash then
    return nil
  end
  local id = tonumber(idStr) or 0
  local info = hash[id] or hash[idStr]
  if info then
    return info
  end
  for _, finfo in pairs(hash) do
    if finfo and tostring(finfo.player_id) == idStr then
      return finfo
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3446-3477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendProfileByPlayerId].<upvalue:_LookupFriendInfoByPlayerId>
ModeLobbyLogic_OS.GetFriendProfileByPlayerId__L3446_3477 = function(playerId)
  local _, idStr = _NormalizeFriendPlayerId(playerId)
  if idStr == "" then
    return nil
  end
  local fs = Server.FriendServer
  if not fs then
    return nil
  end
  local info = _TryFindFriendInfoInHash(fs.GetFriendList and fs:GetFriendList(), idStr)
  if info then
    return info
  end
  info = _TryFindFriendInfoInHash(fs.gameFriendIdHash, idStr)
  if info then
    return info
  end
  info = _TryFindFriendInfoInHash(fs.openFriendIdHash, idStr)
  if info then
    return info
  end
  info = _TryFindFriendInfoInHash(fs.discordFriendIdHash, idStr)
  if info then
    return info
  end
  for _, listName in ipairs({
    "GameFriendList",
    "FriendList",
    "OpenFriendList"
  }) do
    local list = fs[listName]
    if list then
      for _, finfo in ipairs(list) do
        if finfo and tostring(finfo.player_id) == idStr then
          return finfo
        end
      end
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3481-3500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendProfileByPlayerId]
ModeLobbyLogic_OS.GetFriendProfileByPlayerId__L3481_3500 = function(playerId)
  local id, idStr = _NormalizeFriendPlayerId(playerId)
  if id == 0 then
    return nil
  end
  local friendInfo = _LookupFriendInfoByPlayerId(id)
  if friendInfo then
    return {
      player_id = friendInfo.player_id or id,
      nick_name = friendInfo.nick_name or "",
      pic_url = friendInfo.pic_url or "",
      level = friendInfo.level or 0,
      gender = friendInfo.gender or 0
    }
  end
  logerror("[ModeLobbyLogic_OS] GetFriendProfile miss sampleId=", idStr)
  return {
    player_id = id,
    nick_name = "",
    pic_url = "",
    level = 0,
    gender = 0
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3506-3516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendNickPic]
ModeLobbyLogic_OS.DebugGetFriendNickPic = function(playerId)
  local id = tonumber(playerId) or 0
  if id == 0 then
    return "", ""
  end
  local friendInfo = _LookupFriendInfoByPlayerId(id)
  if not friendInfo then
    return "", ""
  end
  return tostring(friendInfo.nick_name or ""), tostring(friendInfo.pic_url or "")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3520-3526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingNick]
ModeLobbyLogic_OS.GetFriendPlayingNick = function(playerId)
  local profile = ModeLobbyLogic_OS.GetFriendProfileByPlayerId(playerId)
  if profile and profile.nick_name and profile.nick_name ~= "" then
    return profile.nick_name
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3531-3557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendPlayingSampleOverrideInfo].<upvalue:_GetFirstGameFriendPlayerId>
ModeLobbyLogic_OS.DebugGetFriendPlayingSampleOverrideInfo__L3531_3557 = function()
  local fs = Server.FriendServer
  if not fs then
    return 0
  end
  for _, listName in ipairs({
    "GameFriendList",
    "FriendList",
    "OpenFriendList"
  }) do
    local list = fs[listName]
    if list and list[1] and list[1].player_id then
      local id = tonumber(list[1].player_id) or 0
      if id ~= 0 then
        return id
      end
    end
  end
  local hash = fs.GetFriendList and fs:GetFriendList()
  if hash then
    for _, finfo in pairs(hash) do
      if finfo and finfo.player_id then
        local id = tonumber(finfo.player_id) or 0
        if id ~= 0 then
          return id
        end
      end
    end
  end
  return 0
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3563-3592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:PickFriendPlayingSampleId]
ModeLobbyLogic_OS.PickFriendPlayingSampleId = function(ids, preferredId)
  if _debugForceFirstFriendSample then
    local firstId = _GetFirstGameFriendPlayerId()
    if _IsValidFriendPlayerId(firstId) then
      return firstId
    end
  end
  preferredId = tonumber(preferredId) or 0
  if _IsValidFriendPlayerId(preferredId) and ModeLobbyLogic_OS.GetFriendPlayingNick(preferredId) then
    return preferredId
  end
  if ids then
    for _, raw in ipairs(ids) do
      local id = tonumber(raw) or 0
      if _IsValidFriendPlayerId(id) and ModeLobbyLogic_OS.GetFriendPlayingNick(id) then
        return id
      end
    end
    if _IsValidFriendPlayerId(preferredId) then
      return preferredId
    end
    for _, raw in ipairs(ids) do
      local id = tonumber(raw) or 0
      if _IsValidFriendPlayerId(id) then
        return id
      end
    end
  end
  return _IsValidFriendPlayerId(preferredId) and preferredId or 0
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3597-3600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:CanShowFriendPlayingNickLine]
ModeLobbyLogic_OS.CanShowFriendPlayingNickLine = function(ids, preferredId)
  local sampleId = ModeLobbyLogic_OS.PickFriendPlayingSampleId(ids, preferredId)
  return _IsValidFriendPlayerId(sampleId) and ModeLobbyLogic_OS.GetFriendPlayingNick(sampleId) ~= nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3605-3607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingCountPlaceholder]
ModeLobbyLogic_OS.GetFriendPlayingCountPlaceholder = function()
  return "0"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3612-3618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:FormatFriendPlayingCountParam]
ModeLobbyLogic_OS.FormatFriendPlayingCountParam = function(count)
  count = count or 0
  if count > _FRIEND_PLAYING_COUNT_CAP then
    return tostring(_FRIEND_PLAYING_COUNT_CAP) .. "+"
  end
  return tostring(count)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3620-3623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetFriendPlayingDefaultIconPath]
ModeLobbyLogic_OS.GetFriendPlayingDefaultIconPath = function()
  local cfg = Module.IrisSafeHouse and Module.IrisSafeHouse.Config
  return cfg and cfg.ModeHallFriendDefaultIconPath or ""
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3625-3629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsModeHallFriendDataFetched]
ModeLobbyLogic_OS.IsModeHallFriendDataFetched = function()
  return Server.ModeHallServer and Server.ModeHallServer.IsModeDataFetched and Server.ModeHallServer:IsModeDataFetched()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3632-3637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ShouldShowFriendPlayingBadge]
ModeLobbyLogic_OS.ShouldShowFriendPlayingBadge = function(total)
  if not ModeLobbyLogic_OS.IsModeHallFriendDataFetched() then
    return true
  end
  return 0 < (total or 0)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3641-3646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ApplyFriendPlayingAvatarFromProfile>.<upvalue:_GetSocialAvatarTable>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar = function()
  if _socialAvatarTblCache == nil then
    _socialAvatarTblCache = Facade.TableManager:GetTable("SocialAvatarDataTable")
  end
  return _socialAvatarTblCache
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3648-3659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ApplyFriendPlayingAvatarFromProfile>.<upvalue:_ApplyImagePathToWidget>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3648_3659 = function(widget, path)
  if not (widget and path) or path == "" then
    return false
  end
  if widget.SetHeadImageByPath then
    widget:SetHeadImageByPath(path)
    return true
  end
  if widget.AsyncSetImagePath then
    widget:AsyncSetImagePath(path, false)
    return true
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3663-3671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_RestoreFriendIconBpDefault>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3663_3671 = function(widget)
  if not widget then
    return
  end
  if widget.Set_Brush_NorePic then
    pcall(function()
      widget:Set_Brush_NorePic()
    end)
    loginfo("[ModeLobbyLogic_OS] FriendAvatar restore BP default (Set_Brush_NorePic)")
    return
  end
  loginfo("[ModeLobbyLogic_OS] FriendAvatar keep UMG BP default brush")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3673-3687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ApplyFriendPlayingAvatarFromProfile>.<upvalue:_ApplyPortraitBrushToWidget>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3673_3687 = function(widget, profileImg)
  if not widget or not profileImg then
    return false
  end
  if ResConvertUtil and ResConvertUtil.IsEmptyImage and ResConvertUtil.IsEmptyImage(profileImg) then
    return false
  end
  if widget.SetHeadImageByProfile then
    widget:SetHeadImageByProfile(profileImg)
    return true
  end
  if widget.SetBrush and profileImg.Brush then
    widget:SetBrush(profileImg.Brush)
    return true
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3690-3695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ForceHideCommonHeadIconLevel>.<upvalue:_SafeSetHideAllLevel>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3690_3695 = function(widget)
  if not widget then
    return
  end
  pcall(function()
    widget.hideAllLevel = true
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3698-3710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ForceHideCommonHeadIconLevel>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3698_3710 = function(widget)
  if not widget then
    return
  end
  _SafeSetHideAllLevel(widget)
  pcall(function()
    widget:CollapsedAllLevel()
  end)
  pcall(function()
    widget:CollapsedLevel()
  end)
  pcall(function()
    if not widget.Wnd then
      return
    end
    local lv = widget:Wnd("TextBlock_65", UITextBlock)
    local lvb = widget:Wnd("TextBlock_LvBord", UITextBlock)
    if lv and lv.Collapsed then
      lv:Collapsed()
    end
    if lvb and lvb.Collapsed then
      lvb:Collapsed()
    end
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3713-3758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_DisableCommonHeadIconHover>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3713_3758 = function(widget)
  if not widget then
    return
  end
  pcall(function()
    if widget.StopWidgetAnim then
      if widget.HoverAni then
        widget:StopWidgetAnim(widget.HoverAni)
      end
      if widget.RecoverHoverAni then
        widget:StopWidgetAnim(widget.RecoverHoverAni)
      end
    end
    if widget.StopAnimation then
      if widget.HoverAni then
        widget:StopAnimation(widget.HoverAni)
      end
      if widget.RecoverHoverAni then
        widget:StopAnimation(widget.RecoverHoverAni)
      end
    end
  end)
  pcall(function()
    if not widget.Wnd then
      return
    end
    local hover = widget:Wnd("WBP_CommonHover", UIWidgetBase)
    if hover and hover.Collapsed then
      hover:Collapsed()
    end
    local pressedBg = widget:Wnd("DFImage_PressedBg", UIWidgetBase)
    if pressedBg and pressedBg.Collapsed then
      pressedBg:Collapsed()
    end
  end)
  pcall(function()
    if widget.SetBtnClickable then
      widget:SetBtnClickable(false)
    end
    if not widget.Wnd then
      return
    end
    local btn = widget:Wnd("DFMButton_6", UIButton)
    if not btn or not btn.Event then
      return
    end
    if btn.SelfHitTestInvisible then
      btn:SelfHitTestInvisible()
    end
    
    local function _suppressHover()
      if widget.StopWidgetAnim then
        if widget.HoverAni then
          widget:StopWidgetAnim(widget.HoverAni)
        end
        if widget.RecoverHoverAni then
          widget:StopWidgetAnim(widget.RecoverHoverAni)
        end
      end
      if widget.Wnd then
        local hover = widget:Wnd("WBP_CommonHover", UIWidgetBase)
        if hover and hover.Collapsed then
          hover:Collapsed()
        end
      end
    end
    
    btn:RemoveEvent("OnHovered")
    btn:RemoveEvent("OnUnhovered")
    btn:Event("OnHovered", _suppressHover)
    btn:Event("OnUnhovered", _suppressHover)
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3761-3820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar].<upvalue:_ApplyFriendPlayingAvatarFromProfile>
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3761_3820 = function(widget, sampleFriendId)
  _ForceHideCommonHeadIconLevel(widget)
  sampleFriendId = tonumber(sampleFriendId) or 0
  if not _IsValidFriendPlayerId(sampleFriendId) then
    _RestoreFriendIconBpDefault(widget)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  local friendInfo = _LookupFriendInfoByPlayerId(sampleFriendId)
  if not friendInfo then
    loginfo("[ModeLobbyLogic_OS] FriendAvatar miss friendInfo sampleId=", sampleFriendId)
    _RestoreFriendIconBpDefault(widget)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  loginfo("[ModeLobbyLogic_OS] FriendAvatar hit sampleId=", sampleFriendId, "nick=", tostring(friendInfo.nick_name), "pic_url=", tostring(friendInfo.pic_url))
  if widget.InitPortrait then
    if widget.CollapsedAllLevel then
      widget:CollapsedAllLevel()
    end
    widget:InitPortrait(friendInfo, HeadIconType.HeadNore, nil)
    _DisableCommonHeadIconHover(widget)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  local url = friendInfo.pic_url or ""
  if url == "" or url == 0 then
    _RestoreFriendIconBpDefault(widget)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  local iconRow = _GetSocialAvatarTable() and _GetSocialAvatarTable()[url]
  if iconRow and iconRow.ResourceName and iconRow.ResourceName ~= "" then
    _ApplyImagePathToWidget(widget, iconRow.ResourceName)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  if Module.Social and Module.Social.SetProfileFromUrl then
    local weakWidget = makeweak(widget)
    Module.Social:SetProfileFromUrl(url, function(profileImg, reqUrl)
      local w = weakWidget and getfromweak(weakWidget)
      if not w or hasdestroy(w) then
        return
      end
      if reqUrl and reqUrl ~= url then
        return
      end
      if not _ApplyPortraitBrushToWidget(w, profileImg) then
        _RestoreFriendIconBpDefault(w)
      end
      _ForceHideCommonHeadIconLevel(w)
    end, true, true)
    _ForceHideCommonHeadIconLevel(widget)
    return
  end
  _RestoreFriendIconBpDefault(widget)
  _ForceHideCommonHeadIconLevel(widget)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3825-3837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ApplyFriendPlayingAvatar]
ModeLobbyLogic_OS.ApplyFriendPlayingAvatar__L3825_3837 = function(widget, bHasData, sampleFriendId)
  if not widget then
    return
  end
  _DisableCommonHeadIconHover(widget)
  if bHasData then
    _ApplyFriendPlayingAvatarFromProfile(widget, sampleFriendId)
    return
  end
  _RestoreFriendIconBpDefault(widget)
  _ForceHideCommonHeadIconLevel(widget)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3845-3867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:FormatFriendPlayingLine]
ModeLobbyLogic_OS.FormatFriendPlayingLine = function(bHasServerData, total, sampleFriendId)
  local loc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if not loc then
    return ""
  end
  if not bHasServerData or (total or 0) <= 0 then
    return StringUtil.SequentialFormat(loc.ModeHallFriendPlayingNoData, ModeLobbyLogic_OS.GetFriendPlayingCountPlaceholder())
  end
  total = total or 0
  if total <= 1 then
    return ModeLobbyLogic_OS.FormatFriendPlayingCountLine(bHasServerData, total)
  end
  sampleFriendId = tonumber(sampleFriendId) or 0
  local nick = _IsValidFriendPlayerId(sampleFriendId) and ModeLobbyLogic_OS.GetFriendPlayingNick(sampleFriendId)
  if not nick then
    return ModeLobbyLogic_OS.FormatFriendPlayingCountLine(bHasServerData, total)
  end
  local others = total - 1
  local countParam = ModeLobbyLogic_OS.FormatFriendPlayingCountParam(others)
  return StringUtil.SequentialFormat(loc.ModeHallFriendPlayingWithNick, nick, countParam)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3873-3881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:FormatFriendPlayingCountLine]
ModeLobbyLogic_OS.FormatFriendPlayingCountLine = function(bHasServerData, total)
  local loc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if not loc then
    return ""
  end
  local count = bHasServerData and total and 0 < total and total or 0
  return StringUtil.SequentialFormat(loc.ModeHallFriendPlayingNoData, ModeLobbyLogic_OS.FormatFriendPlayingCountParam(count))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3903-3910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeSelectDownloadEnvOnce].<upvalue:_LogModeSelectDownload>
ModeLobbyLogic_OS.LogModeSelectDownloadEnvOnce = function(...)
  local n = select("#", ...)
  local parts = {_DL_TRACE}
  for i = 1, n do
    parts[#parts + 1] = tostring(select(i, ...))
  end
  loginfo(table.concat(parts, " "))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3914-3920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:SetEditorDownloadIconPreview]
ModeLobbyLogic_OS.SetEditorDownloadIconPreview = function(bEnable)
  if _WITH_EDITOR ~= 1 then
    return
  end
  _bEditorDlIconPreview = bEnable ~= false
  _LogModeSelectDownload("DL_PREVIEW", _bEditorDlIconPreview and "ON" or "OFF")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3922-3924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsEditorDownloadIconPreview]
ModeLobbyLogic_OS.IsEditorDownloadIconPreview = function()
  return _WITH_EDITOR == 1 and _bEditorDlIconPreview
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3926-3948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogDownloadWidgetVis].<upvalue:_DlVisStr>
ModeLobbyLogic_OS.LogDownloadWidgetVis = function(w)
  if not w then
    return "nil"
  end
  local parts = {}
  if w.GetVisibility then
    local ok, vis = pcall(function()
      return w:GetVisibility()
    end)
    parts[#parts + 1] = ok and "vis=" .. tostring(vis) or "vis=err"
  else
    parts[#parts + 1] = "noGetVis"
  end
  if w.GetRenderOpacity then
    local ok, op = pcall(function()
      return w:GetRenderOpacity()
    end)
    if ok then
      parts[#parts + 1] = "op=" .. tostring(op)
    end
  end
  return table.concat(parts, " ")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3950-3966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogDownloadWidgetVis].<upvalue:_DlZOrderStr>
ModeLobbyLogic_OS.LogDownloadWidgetVis__L3950_3966 = function(w)
  if not w then
    return "nil"
  end
  if w.Slot and w.Slot.GetZOrder then
    return "z=" .. tostring(w.Slot:GetZOrder())
  end
  if w.GetZOrder then
    local ok, z = pcall(function()
      return w:GetZOrder()
    end)
    if ok then
      return "z=" .. tostring(z)
    end
  end
  return "z=?"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3968-3985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogDownloadWidgetVis].<upvalue:_DlGeomStr>
ModeLobbyLogic_OS.LogDownloadWidgetVis__L3968_3985 = function(w)
  if not w or not w.GetCachedGeometry then
    return ""
  end
  local ok, geo = pcall(function()
    return w:GetCachedGeometry()
  end)
  if not (ok and geo) or not geo.GetLocalSize then
    return " sz=?"
  end
  local ok2, sz = pcall(function()
    return geo:GetLocalSize()
  end)
  if ok2 and sz then
    return string.format(" sz=%.0fx%.0f", sz.X or 0, sz.Y or 0)
  end
  return " sz=?"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 3987-4004.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogDownloadWidgetVis].<upvalue:_DlSlotDiagStr>
ModeLobbyLogic_OS.LogDownloadWidgetVis__L3987_4004 = function(w)
  if not w then
    return "slot=nil"
  end
  if not w.Slot then
    return "slot=0"
  end
  local z = "?"
  if w.Slot.GetZOrder then
    local ok, v = pcall(function()
      return w.Slot:GetZOrder()
    end)
    if ok then
      z = tostring(v)
    end
  end
  return "slot=1 z=" .. z .. " setZ=" .. tostring(w.Slot.SetZOrder ~= nil)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4006-4025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_RaiseDownloadWidgetZOrder>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge = function(w, zOrder)
  if not w then
    return false, "nilWidget"
  end
  zOrder = zOrder or _DL_SLOTCOMP_ZORDER
  if w.Slot and w.Slot.SetZOrder then
    w.Slot:SetZOrder(zOrder)
    return true, "Slot:SetZOrder(" .. zOrder .. ")"
  end
  if w.SetZOrder then
    local ok, err = pcall(function()
      w:SetZOrder(zOrder)
    end)
    if ok then
      return true, "SetZOrder(" .. zOrder .. ")"
    end
    return false, "SetZOrder err=" .. tostring(err)
  end
  return false, "noSlot"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4027-4035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus].<upvalue:_DlVisNum>
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus = function(w)
  if not w or not w.GetVisibility then
    return "?"
  end
  local ok, vis = pcall(function()
    return w:GetVisibility()
  end)
  return ok and tostring(vis) or "?"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4037-4054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus].<upvalue:_DlSizePair>
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus__L4037_4054 = function(w)
  if not w or not w.GetCachedGeometry then
    return "?"
  end
  local ok, geo = pcall(function()
    return w:GetCachedGeometry()
  end)
  if not (ok and geo) or not geo.GetLocalSize then
    return "?"
  end
  local ok2, sz = pcall(function()
    return geo:GetLocalSize()
  end)
  if ok2 and sz then
    return string.format("%.0fx%.0f", sz.X or 0, sz.Y or 0)
  end
  return "?"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4056-4064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogEditorDlFinalSnap].<upvalue:_LogDlSnap>.<upvalue:_DlZNum>
ModeLobbyLogic_OS.LogEditorDlFinalSnap = function(w)
  if not (w and w.Slot) or not w.Slot.GetZOrder then
    return "?"
  end
  local ok, z = pcall(function()
    return w.Slot:GetZOrder()
  end)
  return ok and tostring(z) or "?"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4066-4074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>.<upvalue:_ForceWidgetVisible>.<upvalue:_GetDownloadWidgetCpp>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4066_4074 = function(w)
  if w and w.__cppinst and isvalid and isvalid(w.__cppinst) then
    return w.__cppinst
  end
  if w and w.__cppinst then
    return w.__cppinst
  end
  return w
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4076-4092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>.<upvalue:_ForceWidgetVisible>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4076_4092 = function(w)
  if not w then
    return
  end
  local cpp = _GetDownloadWidgetCpp(w)
  if cpp and cpp.SetVisibility then
    cpp:SetVisibility(ESlateVisibility.Visible)
  elseif w.SetVisibility then
    w:SetVisibility(ESlateVisibility.Visible)
  end
  if w.Visible then
    w:Visible()
  elseif w.SelfHitTestInvisible then
    w:SelfHitTestInvisible()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4094-4108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus].<upvalue:_GetDownloadContentPanel>.<upvalue:_DlFindChild>
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus__L4094_4108 = function(downloadRoot, names)
  if not downloadRoot or not downloadRoot.Wnd then
    return nil
  end
  if type(names) == "string" then
    names = {names}
  end
  for _, name in ipairs(names) do
    local w = downloadRoot:Wnd(name, UIWidgetBase)
    if w then
      return w
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4111-4126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus].<upvalue:_GetDownloadContentPanel>
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus__L4111_4126 = function(root, item)
  if item and item._wtDownloadContentPanel then
    return item._wtDownloadContentPanel
  end
  if not root then
    return nil
  end
  local panel = _DlFindChild(root, {
    "DFCanvasPanel_100",
    "DFCanvas Panel_100"
  })
  if item and panel then
    item._wtDownloadContentPanel = panel
  end
  return panel
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4128-4136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>.<upvalue:_ShowDownloadContentPanel>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4128_4136 = function(root, item)
  local panel = _GetDownloadContentPanel(root, item)
  if not panel then
    return nil
  end
  _ForceWidgetVisible(panel)
  _RaiseDownloadWidgetZOrder(panel, _DL_SLOTCOMP_ZORDER)
  return panel
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4139-4153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogEditorDlFinalSnap].<upvalue:_LogDlSnap>
ModeLobbyLogic_OS.LogEditorDlFinalSnap__L4139_4153 = function(item, action, matchModeId, moduleKey, uiState, extra)
  local root = item and item._wtDownloadRoot
  local canvas = root and _GetDownloadContentPanel(root, item)
  local arrow = item and (item._wtDownloadArrow or item._wtDownloadWait)
  _LogModeSelectDownload(string.format("DL_SNAP %s id=%s key=%s ui=%s root=%s/%s/z%s canvas=%s/%s/z%s arrow=%s/%s/z%s%s", action, tostring(matchModeId), tostring(moduleKey or "-"), tostring(uiState or "-"), _DlVisNum(root), _DlSizePair(root), _DlZNum(root), _DlVisNum(canvas), _DlSizePair(canvas), _DlZNum(canvas), _DlVisNum(arrow), _DlSizePair(arrow), _DlZNum(arrow), extra and " " .. extra or ""))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4157-4175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogEditorDlFinalSnap]
ModeLobbyLogic_OS.LogEditorDlFinalSnap__L4157_4175 = function(mainPanel)
  if not ModeLobbyLogic_OS.IsEditorDownloadIconPreview() then
    return
  end
  if not (mainPanel and mainPanel._modeList) or not mainPanel._GetCardByIndex then
    return
  end
  for i = 1, #mainPanel._modeList do
    local data = mainPanel._modeList[i]
    if data and tonumber(data.MatchModeID) == MatchGameMode.WorldGameMode then
      local card = mainPanel:_GetCardByIndex(i)
      if card then
        _LogDlSnap(card, "final", data.MatchModeID, card._downloadModuleKey or "SOLOnly", "wait", "layout=done")
      end
      break
    end
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4180-4199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogDownloadWidgetVis]
ModeLobbyLogic_OS.LogDownloadWidgetVis__L4180_4199 = function(item, tag, matchModeId)
  if not _DL_VERBOSE then
    return
  end
  if not item then
    _LogModeSelectDownload("Vis", tag, "matchModeId=", matchModeId, "item=nil")
    return
  end
  _LogModeSelectDownload("Vis", tag, "matchModeId=", matchModeId, "root=", _DlVisStr(item._wtDownloadRoot), _DlZOrderStr(item._wtDownloadRoot), _DlGeomStr(item._wtDownloadRoot), _DlSlotDiagStr(item._wtDownloadRoot), "arrow=", _DlVisStr(item._wtDownloadArrow or item._wtDownloadWait), _DlZOrderStr(item._wtDownloadArrow or item._wtDownloadWait), _DlGeomStr(item._wtDownloadArrow or item._wtDownloadWait), "progress=", _DlVisStr(item._wtDownloadProgressWrap), "radial=", _DlVisStr(item._wtDownloadRadial), "text=", _DlVisStr(item._wtDownloadPercentText))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4201-4207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeSelectDownloadEnvOnce].<upvalue:_CollectModuleDiag>.<upvalue:_ModuleStateName>
ModeLobbyLogic_OS.LogModeSelectDownloadEnvOnce__L4201_4207 = function(state)
  if state == 0 then
    return "NeedCheck"
  elseif state == 1 then
    return "Ready"
  elseif state == 2 then
    return "NotReady"
  end
  return tostring(state)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4211-4236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeSelectDownloadEnvOnce].<upvalue:_CollectModuleDiag>
ModeLobbyLogic_OS.LogModeSelectDownloadEnvOnce__L4211_4236 = function(moduleKey)
  local coord = Module.ExpansionPackCoordinator
  local liteState = LiteDownloadManager:GetModuleStateByModuleName(moduleKey)
  local liteDl = LiteDownloadManager:IsDownloadedByModuleName(moduleKey)
  local coordDl = coord and coord:IsDownloadedByModuleName(moduleKey) or nil
  local coordState = coord and coord.GetModuleStateByModuleName and coord:GetModuleStateByModuleName(moduleKey) or nil
  local remain = coord and coord.GetRemainderSizeByModuleName and coord:GetRemainderSizeByModuleName(moduleKey) or nil
  return {
    moduleKey = moduleKey,
    liteDl = liteDl,
    liteState = liteState,
    liteStateName = _ModuleStateName(liteState),
    coordDl = coordDl,
    coordState = coordState,
    coordStateName = coordState and _ModuleStateName(coordState) or "nil",
    remain = remain,
    dlMismatch = coordDl ~= nil and liteDl ~= coordDl,
    stateMismatch = coordState ~= nil and liteState ~= coordState,
    state = liteState,
    stateName = _ModuleStateName(liteState),
    mismatch = coordDl ~= nil and liteDl ~= coordDl
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4239-4266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeSelectDownloadEnvOnce].<upvalue:_LogLoginSnapshotDiff>
ModeLobbyLogic_OS.LogModeSelectDownloadEnvOnce__L4239_4266 = function(solDiag, mpDiag)
  local ok, DirectLoginLogic = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  if not (ok and DirectLoginLogic) or not DirectLoginLogic.GetLoginResourceSnapshot then
    _LogModeSelectDownload("LoginSnapDiff no DirectLoginLogic snapshot")
    return
  end
  local loginSnap = DirectLoginLogic.GetLoginResourceSnapshot()
  if not loginSnap then
    _LogModeSelectDownload("LoginSnapDiff login snapshot nil (not via v2 ResolveAndEnter?)")
    return
  end
  _LogModeSelectDownload("LoginSnapDiff loginTag=", loginSnap.tag, "loginSolDl=", loginSnap.liteSolDl, "nowSolLite=", solDiag.liteDl, "nowSolCoord=", solDiag.coordDl, "loginSolState=", loginSnap.solStateName, "nowSolState=", solDiag.stateName, "loginMpDl=", loginSnap.liteMpDl, "nowMpLite=", mpDiag.liteDl, "nowMpCoord=", mpDiag.coordDl, "loginMpState=", loginSnap.mpStateName, "nowMpState=", mpDiag.stateName, "loginQuestIds=", loginSnap.questIdsStr)
  if loginSnap.liteSolDl ~= solDiag.liteDl or loginSnap.coordSolDl ~= solDiag.coordDl then
    _LogModeSelectDownload("LoginSnapDiff SOL flipped", "loginLite=", loginSnap.liteSolDl, "nowLite=", solDiag.liteDl, "loginCoord=", loginSnap.coordSolDl, "nowCoord=", solDiag.coordDl, "loginState=", loginSnap.solStateName, "nowState=", solDiag.stateName)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4269-4305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:LogModeSelectDownloadEnvOnce]
ModeLobbyLogic_OS.LogModeSelectDownloadEnvOnce__L4269_4305 = function()
  if ModeLobbyLogic_OS._bLoggedModeSelectDlEnv then
    return
  end
  ModeLobbyLogic_OS._bLoggedModeSelectDlEnv = true
  local coord = Module.ExpansionPackCoordinator
  local bLite = coord and coord.IsSupportLitePackage and coord:IsSupportLitePackage()
  local solKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  local mpKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  local solDiag = solKey and _CollectModuleDiag(solKey) or nil
  local mpDiag = mpKey and _CollectModuleDiag(mpKey) or nil
  _LogModeSelectDownload(string.format("DL_ENV lite=%s full=%s sim=%s editor=%s sol=%s mp=%s", tostring(bLite), tostring(LiteDownloadManager:IsMobileFullPackage()), tostring(LiteDownloadManager:IsSimulateLitePack()), tostring(_WITH_EDITOR == 1), solDiag and solDiag.stateName or "?", mpDiag and mpDiag.stateName or "?"))
  if _DL_VERBOSE then
    _LogModeSelectDownload("EnvOnce lite=", bLite, "fullPack=", LiteDownloadManager:IsMobileFullPackage(), "simulateLite=", LiteDownloadManager:IsSimulateLitePack(), "SOLOnly=", solKey, "SOLOnlyReady=", solDiag and solDiag.coordDl, "SOLOnlyLite=", solDiag and solDiag.liteDl, "solState=", solDiag and solDiag.stateName, "MPOnly=", mpKey, "MPOnlyReady=", mpDiag and mpDiag.coordDl, "MPOnlyLite=", mpDiag and mpDiag.liteDl, "mpState=", mpDiag and mpDiag.stateName, "solMismatch=", solDiag and solDiag.mismatch, "mpMismatch=", mpDiag and mpDiag.mismatch)
    if solDiag and mpDiag then
      _LogLoginSnapshotDiff(solDiag, mpDiag)
    end
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4309-4334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolveDownloadModuleKey]
ModeLobbyLogic_OS.ResolveDownloadModuleKey = function(data)
  if not data then
    return nil
  end
  if not (Module.ExpansionPackCoordinator and Module.ExpansionPackCoordinator.IsSupportLitePackage) or not Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    return nil
  end
  local matchModeId = tonumber(data.MatchModeID)
  if matchModeId == MatchGameMode.WorldGameMode then
    return LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  end
  if matchModeId == MatchGameMode.TDMGameMode then
    return LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  end
  if data.IsActivityMode then
    local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, data)
    if camp == MatchGameMode.WorldGameMode then
      return LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
    end
    if camp == MatchGameMode.TDMGameMode then
      return LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4338-4352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetModeDownloadResourceName]
ModeLobbyLogic_OS.GetModeDownloadResourceName = function(data)
  if not data then
    return ""
  end
  local osRow = ModeLobbyLogic_OS.GetOverseaModeRow(data.MatchModeID)
  local title = osRow and osRow.ModeTitle or ""
  if title == "" then
    title = ModeLobbyLogic_OS.GetModeTitleFromConfig(data)
  end
  if title == "" then
    title = data.ModeTitle or ""
  end
  if title == "" then
    title = ModeLobbyLogic_OS.GetModeCategoryTitle(data.MatchModeID, data)
  end
  return tostring(title)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4357-4385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ResolvePlayableModeForDownloadBadge]
ModeLobbyLogic_OS.ResolvePlayableModeForDownloadBadge = function(data, moduleKey)
  if data then
    local matchModeId = tonumber(data.MatchModeID)
    if matchModeId == MatchGameMode.WorldGameMode then
      return MatchGameMode.WorldGameMode
    end
    if matchModeId == MatchGameMode.TDMGameMode then
      return MatchGameMode.TDMGameMode
    end
    if data.IsActivityMode then
      local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, data)
      if camp == MatchGameMode.WorldGameMode or camp == MatchGameMode.TDMGameMode then
        return camp
      end
    end
  end
  if not moduleKey or moduleKey == "" or moduleKey == "None" then
    return nil
  end
  local solKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  local mpKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  if moduleKey == solKey then
    return MatchGameMode.WorldGameMode
  end
  if moduleKey == mpKey then
    return MatchGameMode.TDMGameMode
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4391-4397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsDownloadModuleKeyReady]
ModeLobbyLogic_OS.IsDownloadModuleKeyReady = function(moduleKey, data)
  if not moduleKey or moduleKey == "" or moduleKey == "None" then
    return true
  end
  local diag = _CollectModuleDiag(moduleKey)
  return diag.liteState == _MODULE_STATE_READY
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4401-4406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:IsDownloadModuleKeyActive]
ModeLobbyLogic_OS.IsDownloadModuleKeyActive = function(moduleKey)
  if not moduleKey then
    return false
  end
  local coord = Module.ExpansionPackCoordinator
  return coord:IsDownloadingByModuleName(moduleKey) or coord:IsWaitingByModuleName(moduleKey)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4408-4413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatLiteSizeMB>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick = function(byteSize)
  if byteSize == nil or byteSize < 0 then
    return "-MB"
  end
  return string.format("%.1fMB", byteSize / _LITE_MB)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4415-4432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:RefreshModeItemDownloadBadge].<upvalue:_LogModuleResourceDiag>
ModeLobbyLogic_OS.RefreshModeItemDownloadBadge = function(tag, matchModeId, moduleKey, bReady)
  if not moduleKey then
    return
  end
  local diag = _CollectModuleDiag(moduleKey)
  _LogModeSelectDownload("ResDiag", tag, "matchModeId=", matchModeId, "moduleKey=", moduleKey, "liteDl=", diag.liteDl, "liteState=", diag.liteStateName, "raw=", diag.liteState, "coordDl=", diag.coordDl, "coordState=", diag.coordStateName, "raw=", diag.coordState or "nil", "remain=", _FormatLiteSizeMB(diag.remain), "dlMismatch=", diag.dlMismatch, "stateMismatch=", diag.stateMismatch, "ready=", bReady)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4434-4437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>.<upvalue:_ShowDownloadRootWidget>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4434_4437 = function(downloadRoot)
  _ForceWidgetVisible(downloadRoot)
  _RaiseDownloadWidgetZOrder(downloadRoot, _DL_SLOTCOMP_ZORDER)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4439-4443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>.<upvalue:_CollapseDownloadWidget>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4439_4443 = function(w)
  if w and w.Collapsed then
    w:Collapsed()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4451-4489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotCompVis>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4451_4489 = function(item, uiState, pct)
  local root = item and item._wtDownloadRoot
  if not root then
    return
  end
  _ShowDownloadContentPanel(root, item)
  local arrow = item._wtDownloadArrow or _DlFindChild(root, "DFImage_42")
  local expBar = item._wtDownloadExpBar or item._wtDownloadProgressWrap or _DlFindChild(root, "wtExpBar")
  local radial = item._wtDownloadRadial or _DlFindChild(root, "DFRadialImage_18")
  local text = item._wtDownloadPercentText or _DlFindChild(root, "DFTextBlock_34")
  local img258 = _DlFindChild(root, "DFImage_258")
  local img = _DlFindChild(root, "DFImage")
  if uiState == "downloading" then
    _CollapseDownloadWidget(arrow)
    _CollapseDownloadWidget(img)
    _CollapseDownloadWidget(img258)
    _ShowDownloadRootWidget(expBar)
    _ShowDownloadRootWidget(radial)
    _ShowDownloadRootWidget(text)
    local progress01 = (pct or 0) / 100
    if radial and radial.SetPercent then
      radial:SetPercent(progress01)
    end
    if text and text.SetText then
      text:SetText(string.format("%d%%", math.floor(pct or 0)))
    end
  else
    _ForceWidgetVisible(img)
    _RaiseDownloadWidgetZOrder(img, _DL_SLOTCOMP_ZORDER)
    _ForceWidgetVisible(arrow)
    _RaiseDownloadWidgetZOrder(arrow, _DL_SLOTCOMP_ZORDER + 1)
    _CollapseDownloadWidget(expBar)
    _CollapseDownloadWidget(radial)
    _CollapseDownloadWidget(text)
    _CollapseDownloadWidget(img258)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4493-4505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotType>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4493_4505 = function(downloadRoot, dlType)
  if not downloadRoot then
    return false, "nilRoot"
  end
  local ok, err = pcall(function()
    downloadRoot:SetCppValue("Type", dlType)
    downloadRoot:Set_Type()
  end)
  if ok then
    return true, "Set_Type(" .. tostring(dlType) .. ")"
  end
  return false, tostring(err)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4510-4527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>.<upvalue:_ApplyDownloadSlotProgress>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4510_4527 = function(item, pct)
  pct = math.max(0, math.min(100, tonumber(pct) or 0))
  local progress01 = pct / 100
  local radial = item._wtDownloadRadial
  local text = item._wtDownloadPercentText
  if not radial and item._wtDownloadRoot then
    radial = _DlFindChild(item._wtDownloadRoot, "DFRadialImage_18")
  end
  if not text and item._wtDownloadRoot then
    text = _DlFindChild(item._wtDownloadRoot, "DFTextBlock_34")
  end
  if radial and radial.SetPercent then
    radial:SetPercent(progress01)
  end
  if text and text.SetText then
    text:SetText(string.format("%d%%", math.floor(pct)))
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4533-4545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:RefreshModeItemDownloadBadge].<upvalue:_ResolveDownloadSlotType>
ModeLobbyLogic_OS.RefreshModeItemDownloadBadge__L4533_4545 = function(coord, moduleKey)
  if not coord or not moduleKey then
    return 0, 0
  end
  if coord:IsDownloadingByModuleName(moduleKey) then
    local info = coord:GetDownloadProgressInfoByModuleName(moduleKey)
    return 1, info and (info.PercentValue or 0) or 0
  end
  if coord:IsWaitingByModuleName(moduleKey) then
    return 2, 0
  end
  return 0, 0
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4552-4572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge].<upvalue:_ShowDownloadSlotComp>
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4552_4572 = function(item, dlType, pct)
  local root = item._wtDownloadRoot
  if not root then
    return false, "nilRoot"
  end
  if root.Visible then
    root:Visible()
  elseif root.SelfHitTestInvisible then
    root:SelfHitTestInvisible()
  end
  _RaiseDownloadWidgetZOrder(root, _DL_SLOTCOMP_ZORDER)
  local bOk, method = _ApplyDownloadSlotType(root, dlType)
  if not bOk then
    local uiState = dlType == 1 and "downloading" or "wait"
    _ApplyDownloadSlotCompVis(item, uiState, pct or 0)
    method = "lua_fallback:" .. tostring(method)
  elseif dlType == 1 then
    _ApplyDownloadSlotProgress(item, pct or 0)
  end
  return bOk, method
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4577-4678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:RefreshModeItemDownloadBadge]
ModeLobbyLogic_OS.RefreshModeItemDownloadBadge__L4577_4678 = function(item, data)
  if not _bLoggedDlLuaRev then
    _bLoggedDlLuaRev = true
    _LogModeSelectDownload("DL_REV", _DL_LUA_REV)
  end
  local matchModeId = data and data.MatchModeID or "nil"
  local bLite = Module.ExpansionPackCoordinator and Module.ExpansionPackCoordinator.IsSupportLitePackage and Module.ExpansionPackCoordinator:IsSupportLitePackage()
  if not item then
    if bLite then
      _LogModeSelectDownload("Badge skip item=nil matchModeId=", matchModeId)
    end
    return
  end
  if not item._wtDownloadRoot then
    if not item._bLoggedDownloadRootMissing then
      item._bLoggedDownloadRootMissing = true
      _LogModeSelectDownload("Badge skip WBP_SlotComp_Downloading_OS missing matchModeId=", matchModeId, "lite=", bLite)
    end
    return
  end
  local moduleKey = ModeLobbyLogic_OS.ResolveDownloadModuleKey(data)
  local bEditorIconPreview = ModeLobbyLogic_OS.IsEditorDownloadIconPreview()
  if bEditorIconPreview and tonumber(matchModeId) == MatchGameMode.WorldGameMode and not moduleKey then
    moduleKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  end
  item._downloadModuleKey = moduleKey
  if moduleKey and ModeLobbyLogic_OS._downloadCompleteHideKeys and ModeLobbyLogic_OS._downloadCompleteHideKeys[moduleKey] then
    item._wtDownloadRoot:Collapsed()
    return
  end
  local bReady = true
  if moduleKey then
    bReady = ModeLobbyLogic_OS.IsDownloadModuleKeyReady(moduleKey, data)
  end
  if bEditorIconPreview and tonumber(matchModeId) == MatchGameMode.WorldGameMode then
    bReady = false
  end
  if not moduleKey or bReady then
    item._wtDownloadRoot:Collapsed()
    local sig = string.format("hide|%s|%s", tostring(matchModeId), tostring(moduleKey))
    local bLogSnap = bEditorIconPreview or bLite and tonumber(matchModeId) == MatchGameMode.WorldGameMode
    if bLogSnap and item._dlDbgSig ~= sig then
      item._dlDbgSig = sig
      if _DL_VERBOSE then
        _LogModuleResourceDiag("hide", matchModeId, moduleKey, bReady)
      end
      _LogDlSnap(item, "hide", matchModeId, moduleKey, "-", not moduleKey and "reason=noKey" or "reason=ready")
    end
    return
  end
  local coord = Module.ExpansionPackCoordinator
  local dlType, pct = _ResolveDownloadSlotType(coord, moduleKey)
  if dlType == 1 and 100 <= pct then
    ModeLobbyLogic_OS.MarkDownloadBadgeHiddenOnComplete(moduleKey)
    if ModeLobbyLogic_OS._pendingLiteDownloadModuleKey == moduleKey then
      ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100(moduleKey, "badgePct100")
    end
    item._wtDownloadRoot:Collapsed()
    return
  end
  local uiState = dlType == 1 and "downloading" or dlType == 2 and "waiting" or "wait"
  local bBpTypeApplied, bpTypeMethod = _ShowDownloadSlotComp(item, dlType, pct)
  if item._wtSelectedPanel and item._wtSelectedPanel.Slot and item._wtSelectedPanel.Slot.GetZOrder then
    local ok, selZ = pcall(function()
      return item._wtSelectedPanel.Slot:GetZOrder()
    end)
    if ok then
      item._dlSelPanelZ = selZ
    end
  end
  local sig = string.format("show|%s|%s|%s|%s", tostring(matchModeId), tostring(moduleKey), tostring(dlType), tostring(math.floor(pct)))
  local bLogSnap = bEditorIconPreview or bLite
  if bLogSnap and item._dlDbgSig ~= sig then
    item._dlDbgSig = sig
    if _DL_VERBOSE then
      _LogModuleResourceDiag("show", matchModeId, moduleKey, bReady)
    end
    local extra = string.format("pct=%d type=%d method=%s selZ=%s", math.floor(pct), dlType, tostring(bpTypeMethod or "?"), tostring(item._dlSelPanelZ or "?"))
    if bEditorIconPreview then
      extra = extra .. " preview=1"
    end
    _LogDlSnap(item, "show", matchModeId, moduleKey, uiState, extra)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4680-4705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugRefreshFriendPlayingUI].<upvalue:_ResolveStackPanelByNavId>
ModeLobbyLogic_OS.DebugRefreshFriendPlayingUI = function(navId)
  if not (navId and Facade) or not Facade.UIManager then
    return nil
  end
  if Facade.UIManager.GetStackUIByUINavId then
    local weakIns = Facade.UIManager:GetStackUIByUINavId(navId, true)
    local panel = weakIns and getfromweak(weakIns)
    if panel and not hasdestroy(panel) then
      return panel
    end
  end
  if Facade.UIManager.GetLayerUIList then
    for _, layerID in pairs(EUILayer) do
      local list = Facade.UIManager:GetLayerUIList(layerID) or {}
      for _, uiIns in pairs(list) do
        if uiIns and not hasdestroy(uiIns) then
          local settings = uiIns.GetUISettings and uiIns:GetUISettings()
          if settings and settings.UINavID == navId then
            return uiIns
          end
        end
      end
    end
  end
  return nil
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4707-4726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus].<upvalue:_FindModeSelectSolCard>
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus__L4707_4726 = function()
  local navId = rawget(UIName2ID, "ModeSelectMainPanel_OS") and UIName2ID.ModeSelectMainPanel_OS
  if not navId then
    return nil, nil, "noNavId"
  end
  local panel = _ResolveStackPanelByNavId(navId)
  if not panel then
    return nil, nil, "panelNotOpen"
  end
  if not panel._modeList or not panel._GetCardByIndex then
    return nil, panel, "panelNoList"
  end
  for i = 1, #panel._modeList do
    local data = panel._modeList[i]
    if data and tonumber(data.MatchModeID) == MatchGameMode.WorldGameMode then
      return panel:_GetCardByIndex(i), data, nil
    end
  end
  return nil, panel, "noSolCard"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4733-4760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugApplySolDownloadBadge]
ModeLobbyLogic_OS.DebugApplySolDownloadBadge__L4733_4760 = function(uiState, pct)
  local card, data, err = _FindModeSelectSolCard()
  if not card then
    return false, err or "noCard"
  end
  if not card._wtDownloadRoot then
    return false, "noSlotComp"
  end
  uiState = uiState or "wait"
  pct = math.max(0, math.min(100, math.floor(tonumber(pct) or 0)))
  if uiState == "hidden" then
    card._wtDownloadRoot:Collapsed()
    card._dlDbgSig = nil
    _LogDlSnap(card, "dbg", data.MatchModeID, "SOLOnly", "hide", "panel=1")
    return true, "hidden"
  end
  local dlType = uiState == "downloading" and 1 or 0
  local bOk, method = _ShowDownloadSlotComp(card, dlType, pct)
  card._dlDbgSig = nil
  _LogDlSnap(card, "dbg", data.MatchModeID, "SOLOnly", uiState, string.format("pct=%d type=%d method=%s", pct, dlType, tostring(method)))
  if not bOk then
    return false, method or "Set_Type failed"
  end
  return true, uiState .. "@" .. tostring(pct) .. "%"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4765-4768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugSetFriendPlayingForceFirstFriend]
ModeLobbyLogic_OS.DebugSetFriendPlayingForceFirstFriend = function(bForce)
  _debugForceFirstFriendSample = bForce == true
  loginfo("[ModeLobbyLogic_OS] Debug friend sample forceFirst=", _debugForceFirstFriendSample)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4770-4772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugIsFriendPlayingForceFirstFriend]
ModeLobbyLogic_OS.DebugIsFriendPlayingForceFirstFriend = function()
  return _debugForceFirstFriendSample
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4775-4796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetFriendPlayingSampleOverrideInfo]
ModeLobbyLogic_OS.DebugGetFriendPlayingSampleOverrideInfo__L4775_4796 = function()
  local firstId = _GetFirstGameFriendPlayerId()
  local nick, hasPic = "", false
  if _IsValidFriendPlayerId(firstId) then
    local profile = ModeLobbyLogic_OS.GetFriendProfileByPlayerId(firstId)
    if profile then
      nick = profile.nick_name or ""
      hasPic = profile.pic_url ~= nil and profile.pic_url ~= ""
    end
  end
  local friendCount = 0
  if Server.FriendServer and Server.FriendServer.GameFriendList then
    friendCount = #Server.FriendServer.GameFriendList
  end
  return {
    forceFirstFriend = _debugForceFirstFriendSample,
    firstFriendId = firstId,
    nick = nick,
    hasPic = hasPic,
    friendListCount = friendCount
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4800-4818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugRefreshFriendPlayingUI]
ModeLobbyLogic_OS.DebugRefreshFriendPlayingUI__L4800_4818 = function()
  local refreshed = 0
  local targets = {
    {
      "ModeLobbyView_OS",
      "_RefreshFriendPlaying"
    },
    {
      "ModeSelectMainPanel_OS",
      "_RefreshFriendPlaying"
    }
  }
  for _, t in ipairs(targets) do
    local navId = rawget(UIName2ID, t[1]) and UIName2ID[t[1]]
    if navId then
      local panel = _ResolveStackPanelByNavId(navId)
      local fn = panel and panel[t[2]]
      if fn then
        fn(panel)
        refreshed = refreshed + 1
      end
    end
  end
  return refreshed
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4820-4841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetSolDownloadBadgeStatus]
ModeLobbyLogic_OS.DebugGetSolDownloadBadgeStatus__L4820_4841 = function()
  local card, data, err = _FindModeSelectSolCard()
  if not card then
    return {
      ok = false,
      err = err or "noCard"
    }
  end
  local arrow = card._wtDownloadArrow or card._wtDownloadWait
  local canvas = card._wtDownloadRoot and _GetDownloadContentPanel(card._wtDownloadRoot, card)
  return {
    ok = true,
    matchModeId = data and data.MatchModeID,
    hasRoot = card._wtDownloadRoot ~= nil,
    hasCanvas = canvas ~= nil,
    hasArrow = arrow ~= nil,
    rootVis = _DlVisNum(card._wtDownloadRoot),
    rootSz = _DlSizePair(card._wtDownloadRoot),
    canvasVis = _DlVisNum(canvas),
    canvasSz = _DlSizePair(canvas),
    arrowVis = _DlVisNum(arrow),
    arrowSz = _DlSizePair(arrow)
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4852-4859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_GetModeSelectDlgCancelText>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4852_4859 = function()
  local irisLoc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if irisLoc and irisLoc.Cancel then
    return irisLoc.Cancel
  end
  local cwLoc = Module.CommonWidget and Module.CommonWidget.Config and Module.CommonWidget.Config.Loc
  return cwLoc and cwLoc.CancelTextDefault or "取消"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4861-4868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_GetModeSelectDlgConfirmText>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4861_4868 = function()
  local irisLoc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if irisLoc and irisLoc.Confirm then
    return irisLoc.Confirm
  end
  local cwLoc = Module.CommonWidget and Module.CommonWidget.Config and Module.CommonWidget.Config.Loc
  return cwLoc and cwLoc.ConfirmTextDefault or "确认"
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4873-4884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_ApplyModeSelectDownloadDlgButtons>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4873_4884 = function(popIns, cancelText, confirmText)
  if not popIns or not popIns._wtCommonPopWindow then
    return
  end
  local win = popIns._wtCommonPopWindow
  if cancelText and win.SetCancelText then
    win:SetCancelText(cancelText)
  end
  if confirmText and win.SetConfirmText then
    win:SetConfirmText(confirmText)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4889-4891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetModeSelectDownloadTipPreview].<upvalue:_GetModeSelectDownloadModeName>
ModeLobbyLogic_OS.DebugGetModeSelectDownloadTipPreview = function(matchModeId, row)
  return ModeLobbyLogic_OS.GetModeCategoryTitle(matchModeId, row)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4895-4909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetModeSelectDownloadTipPreview].<upvalue:_IsLocResolveMissing>
ModeLobbyLogic_OS.DebugGetModeSelectDownloadTipPreview__L4895_4909 = function(text)
  if text == nil then
    return true
  end
  local s = tostring(text)
  if s == "" then
    return true
  end
  for _, marker in ipairs(_LOC_MISSING_MARKERS) do
    if string.find(s, marker, 1, true) then
      return true
    end
  end
  return false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4911-4916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatModeSelectCancelDownloadTip>.<upvalue:_FormatModeSelectDownloadTip>.<upvalue:_GetLocDebugKey>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4911_4916 = function(locEntry, locKeyName)
  if IsLuaLoc and IsLuaLoc(locEntry) and locEntry.GetTextKey then
    return locEntry:GetTextKey() or locKeyName
  end
  return locKeyName
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4919-4925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatModeSelectCancelDownloadTip>.<upvalue:_FormatModeSelectDownloadTip>.<upvalue:_ApplyLocTemplate>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4919_4925 = function(template, ...)
  local result = template
  for i, arg in ipairs({
    ...
  }) do
    result = string.gsub(result, "{" .. i - 1 .. "}", tostring(arg), 1)
  end
  return result
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4927-4932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_ClearCancelDlgRemainTicker>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4927_4932 = function()
  if _activeCancelDlgTicker then
    LuaTickController:Get():RemoveTick(_activeCancelDlgTicker)
    _activeCancelDlgTicker = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4940-4957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatModeSelectCancelDownloadTip>.<upvalue:_FormatModeSelectDownloadTip>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4940_4957 = function(loc, tipKey, defaultTemplate, modeName, remainStr)
  if modeName == nil or modeName == "" then
    return ""
  end
  local entry = loc and loc[tipKey]
  if entry then
    local formatted = StringUtil.SequentialFormat(entry, modeName, remainStr)
    if not _IsLocResolveMissing(formatted) then
      return tostring(formatted)
    end
    logwarning("[OS_ModeSelect_DL] tip missing after SequentialFormat key=", tipKey, "modeKey=", _GetLocDebugKey(modeName, "IrisModeTitle/BFModeTitle"))
  else
    logwarning("[OS_ModeSelect_DL] tip entry nil key=", tipKey)
  end
  return _ApplyLocTemplate(defaultTemplate, tostring(modeName), remainStr)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4964-4975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatModeSelectStartDownloadTip>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4964_4975 = function(loc, matchModeId, row, remainBytes)
  local modeName = _GetModeSelectDownloadModeName(matchModeId, row)
  if modeName == nil or modeName == "" then
    return ""
  end
  return _FormatModeSelectDownloadTip(loc, "ModeSelectStartDownloadTip", _MODE_SELECT_DL_DEFAULTS.ModeSelectStartDownloadTip, modeName, _FormatLiteSizeMB(remainBytes or 0))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 4983-4994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_FormatModeSelectCancelDownloadTip>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L4983_4994 = function(loc, matchModeId, row, moduleKey, coord)
  local modeName = _GetModeSelectDownloadModeName(matchModeId, row)
  if modeName == nil or modeName == "" then
    return ""
  end
  return _FormatModeSelectDownloadTip(loc, "ModeSelectCancelDownloadTip", _MODE_SELECT_DL_DEFAULTS.ModeSelectCancelDownloadTip, modeName, _FormatLiteSizeMB(coord:GetRemainderSizeByModuleName(moduleKey)))
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5003-5032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick].<upvalue:_StartCancelDlgRemainRefresh>
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L5003_5032 = function(popIns, matchModeId, row, moduleKey, coord, loc)
  _ClearCancelDlgRemainTicker()
  local ticker = {
    _pop = popIns,
    _matchModeId = matchModeId,
    _row = row,
    _moduleKey = moduleKey,
    _coord = coord,
    _loc = loc,
    _acc = 0
  }

  function ticker:Update(dt)
    if not isvalid(self._pop) then
      _ClearCancelDlgRemainTicker()
      return
    end
    self._acc = self._acc + dt
    if self._acc < 0.3 then
      return
    end
    self._acc = 0
    local text = _FormatModeSelectCancelDownloadTip(self._loc, self._matchModeId, self._row, self._moduleKey, self._coord)
    if self._pop._wtNeedText and self._pop._wtNeedText.SetText then
      self._pop._wtNeedText:SetText(text)
    end
  end

  _activeCancelDlgTicker = ticker
  LuaTickController:Get():RegisterTick(ticker)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5045-5050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryEnterLobbyAfterDownloadComplete].<upvalue:_CancelPendingLobbyEnterTimer>
ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete = function()
  if ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer then
    Timer.CancelDelay(ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer)
    ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer = nil
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5052-5061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryEnterLobbyAfterDownloadComplete].<upvalue:_ResolvePendingLobbyMatchModeId>
ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete__L5052_5061 = function(moduleKey)
  local lobbyMatchModeId = tonumber(ModeLobbyLogic_OS._pendingLiteDownloadMatchModeId)
  if not lobbyMatchModeId or lobbyMatchModeId ~= MatchGameMode.WorldGameMode and lobbyMatchModeId ~= MatchGameMode.TDMGameMode and lobbyMatchModeId ~= MatchGameMode.BlackHawkDown then
    lobbyMatchModeId = ModeLobbyLogic_OS.ResolvePlayableModeForDownloadBadge(nil, moduleKey)
  end
  return lobbyMatchModeId
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5063-5073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryTriggerPendingDownloadUIAt100].<upvalue:_SchedulePendingLobbyEnterAfterTip>
ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100 = function()
  if ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer then
    return
  end
  ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer = Timer.DelayCall(_DL_FINISHED_TIP_DURATION, function()
    ModeLobbyLogic_OS._pendingLiteLobbyEnterTimer = nil
    ModeLobbyLogic_OS._pendingLiteLobbyEnterAllowed = true
    _LogModeSelectDownload("TipDismissed tryEnterLobby")
    ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete("tipDismiss")
  end)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5077-5091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:GetDownloadModulePercent]
ModeLobbyLogic_OS.GetDownloadModulePercent = function(moduleKey)
  if not moduleKey then
    return 0
  end
  local coord = Module.ExpansionPackCoordinator
  if not coord or not coord.IsDownloadingByModuleName then
    return 0
  end
  if not coord:IsDownloadingByModuleName(moduleKey) then
    return 0
  end
  local info = coord.GetDownloadProgressInfoByModuleName and coord:GetDownloadProgressInfoByModuleName(moduleKey)
  return info and (info.PercentValue or 0) or 0
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5095-5100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:MarkDownloadBadgeHiddenOnComplete]
ModeLobbyLogic_OS.MarkDownloadBadgeHiddenOnComplete = function(moduleKey)
  if not moduleKey or moduleKey == "" then
    return
  end
  ModeLobbyLogic_OS._downloadCompleteHideKeys[moduleKey] = true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5102-5111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:RefreshAllOpenModeSelectDownloadBadges]
ModeLobbyLogic_OS.RefreshAllOpenModeSelectDownloadBadges = function()
  local navId = rawget(UIName2ID, "ModeSelectMainPanel_OS") and UIName2ID.ModeSelectMainPanel_OS
  if not navId then
    return
  end
  local panel = _ResolveStackPanelByNavId(navId)
  if panel and panel._RefreshAllCardDownloadBadges then
    panel:_RefreshAllCardDownloadBadges()
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5114-5117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:OnLiteModuleDownloadSuccess]
ModeLobbyLogic_OS.OnLiteModuleDownloadSuccess = function(moduleKey)
  ModeLobbyLogic_OS.MarkDownloadBadgeHiddenOnComplete(moduleKey)
  ModeLobbyLogic_OS.RefreshAllOpenModeSelectDownloadBadges()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5122-5138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:RegisterPendingLiteDownload]
ModeLobbyLogic_OS.RegisterPendingLiteDownload = function(moduleKey, matchModeId, row)
  local lobbyMatchModeId = ModeLobbyLogic_OS.ResolvePlayableModeForDownloadBadge(row or matchModeId and {MatchModeID = matchModeId}, moduleKey)
  _CancelPendingLobbyEnterTimer()
  ModeLobbyLogic_OS._pendingLiteDownloadTipShown = false
  ModeLobbyLogic_OS._pendingLiteLobbyEnterAllowed = false
  if moduleKey then
    ModeLobbyLogic_OS._downloadCompleteHideKeys[moduleKey] = nil
  end
  ModeLobbyLogic_OS._pendingLiteDownloadModuleKey = moduleKey
  ModeLobbyLogic_OS._pendingLiteDownloadMatchModeId = lobbyMatchModeId or matchModeId
  _LogModeSelectDownload("RegisterPending moduleKey=", moduleKey, "cardMatchModeId=", matchModeId, "lobbyMatchModeId=", ModeLobbyLogic_OS._pendingLiteDownloadMatchModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5141-5154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ClearPendingLiteDownload]
ModeLobbyLogic_OS.ClearPendingLiteDownload = function(reason)
  if not ModeLobbyLogic_OS._pendingLiteDownloadModuleKey then
    return
  end
  _LogModeSelectDownload("ClearPending reason=", reason or "nil", "moduleKey=", ModeLobbyLogic_OS._pendingLiteDownloadModuleKey, "matchModeId=", tostring(ModeLobbyLogic_OS._pendingLiteDownloadMatchModeId))
  _CancelPendingLobbyEnterTimer()
  ModeLobbyLogic_OS._pendingLiteDownloadModuleKey = nil
  ModeLobbyLogic_OS._pendingLiteDownloadMatchModeId = nil
  ModeLobbyLogic_OS._pendingLiteDownloadTipShown = false
  ModeLobbyLogic_OS._pendingLiteLobbyEnterAllowed = false
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5159-5182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryTriggerPendingDownloadUIAt100]
ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100__L5159_5182 = function(moduleKey, reason)
  if IsHD() then
    return
  end
  if ModeLobbyLogic_OS._pendingLiteDownloadModuleKey ~= moduleKey then
    return
  end
  ModeLobbyLogic_OS.MarkDownloadBadgeHiddenOnComplete(moduleKey)
  ModeLobbyLogic_OS.RefreshAllOpenModeSelectDownloadBadges()
  if ModeLobbyLogic_OS._pendingLiteDownloadTipShown then
    return
  end
  local lobbyMatchModeId = _ResolvePendingLobbyMatchModeId(moduleKey)
  if not lobbyMatchModeId then
    return
  end
  ModeLobbyLogic_OS._pendingLiteDownloadTipShown = true
  _LogModeSelectDownload("TriggerAt100 reason=", reason or "nil", "moduleKey=", moduleKey, "lobbyMatchModeId=", lobbyMatchModeId, "pct=", ModeLobbyLogic_OS.GetDownloadModulePercent(moduleKey))
  ModeLobbyLogic_OS.ShowModeSelectDownloadFinishedTip(lobbyMatchModeId, _DL_FINISHED_TIP_DURATION)
  _SchedulePendingLobbyEnterAfterTip()
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5186-5209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:ShowModeSelectDownloadFinishedTip]
ModeLobbyLogic_OS.ShowModeSelectDownloadFinishedTip = function(matchModeId, duration)
  local modeName = _GetModeSelectDownloadModeName(matchModeId)
  if modeName == nil or modeName == "" then
    return
  end
  local irisLoc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if not irisLoc or not irisLoc.ResourceDownloadFinished then
    return
  end
  if not Module.CommonTips or not Module.CommonTips.ShowSimpleTip then
    return
  end
  local tipText = StringUtil.SequentialFormat(irisLoc.ResourceDownloadFinished, modeName)
  if _IsLocResolveMissing(tipText) then
    return
  end
  tipText = tostring(tipText)
  duration = duration or _DL_FINISHED_TIP_DURATION
  _LogModeSelectDownload("DownloadFinishedTip matchModeId=", matchModeId, "modeName=", tostring(modeName), "tip=", tipText, "duration=", duration)
  Module.CommonTips:ShowSimpleTip(tipText, duration)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5211-5220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryEnterLobbyAfterDownloadComplete].<upvalue:_CloseModeSelectPanelIfOpen>
ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete__L5211_5220 = function()
  local navId = rawget(UIName2ID, "ModeSelectMainPanel_OS") and UIName2ID.ModeSelectMainPanel_OS
  if not navId or not Facade.UIManager.GetUIInsByID then
    return
  end
  local ins = Facade.UIManager:GetUIInsByID(navId)
  if ins and isvalid(ins) and Facade.UIManager.CloseUI then
    Facade.UIManager:CloseUI(ins)
  end
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5224-5256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryEnterLobbyAfterDownloadComplete]
ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete__L5224_5256 = function(reason)
  if IsHD() then
    return
  end
  local moduleKey = ModeLobbyLogic_OS._pendingLiteDownloadModuleKey
  if not moduleKey then
    return
  end
  if not ModeLobbyLogic_OS._pendingLiteLobbyEnterAllowed then
    if ModeLobbyLogic_OS.IsDownloadModuleKeyReady(moduleKey) and not ModeLobbyLogic_OS._pendingLiteDownloadTipShown then
      ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100(moduleKey, "readyNoTip")
    end
    return
  end
  if not ModeLobbyLogic_OS.IsDownloadModuleKeyReady(moduleKey) then
    return
  end
  local lobbyMatchModeId = _ResolvePendingLobbyMatchModeId(moduleKey)
  if not lobbyMatchModeId then
    ModeLobbyLogic_OS.ClearPendingLiteDownload("noLobbyMatchModeId")
    return
  end
  _CancelPendingLobbyEnterTimer()
  ModeLobbyLogic_OS.ClearPendingLiteDownload("consumed")
  _LogModeSelectDownload("AutoEnterLobby reason=", reason or "nil", "lobbyMatchModeId=", lobbyMatchModeId, "moduleKey=", moduleKey)
  _CloseModeSelectPanelIfOpen()
  ModeLobbyLogic_OS.GotoLobbyFromModeHall(lobbyMatchModeId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5260-5272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryConsumePendingLiteDownload]
ModeLobbyLogic_OS.TryConsumePendingLiteDownload = function(reason)
  if IsHD() then
    return
  end
  local moduleKey = ModeLobbyLogic_OS._pendingLiteDownloadModuleKey
  if not moduleKey then
    return
  end
  if ModeLobbyLogic_OS.GetDownloadModulePercent(moduleKey) >= 100 then
    ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100(moduleKey, reason or "consume")
  end
  ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete(reason)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5274-5293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:InstallLiteDownloadAutoEnterListener].<upvalue:_OnGlobalLiteModuleDownloadResult>
ModeLobbyLogic_OS.InstallLiteDownloadAutoEnterListener = function(moduleKey, bDownloaded, errorCode)
  _LogModeSelectDownload("GlobalDownloadResult moduleKey=", tostring(moduleKey), "ok=", bDownloaded, "err=", tostring(errorCode), "pending=", tostring(ModeLobbyLogic_OS._pendingLiteDownloadModuleKey))
  if bDownloaded and (not errorCode or errorCode == 0) then
    ModeLobbyLogic_OS.OnLiteModuleDownloadSuccess(moduleKey)
    ModeLobbyLogic_OS.TryTriggerPendingDownloadUIAt100(moduleKey, "event")
  end
  if ModeLobbyLogic_OS._pendingLiteDownloadModuleKey ~= moduleKey then
    return
  end
  if errorCode and errorCode ~= 0 then
    ModeLobbyLogic_OS.ClearPendingLiteDownload("downloadError")
    return
  end
  ModeLobbyLogic_OS.TryEnterLobbyAfterDownloadComplete("event")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5295-5312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:InstallLiteDownloadAutoEnterListener]
ModeLobbyLogic_OS.InstallLiteDownloadAutoEnterListener__L5295_5312 = function()
  if ModeLobbyLogic_OS._bLiteDownloadListenerInstalled then
    return
  end
  if IsHD() then
    return
  end
  local evt = Module.LitePackage and Module.LitePackage.Config and Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult
  if not evt then
    logwarning("[ModeLobbyLogic_OS] InstallLiteDownloadAutoEnterListener evt missing")
    return
  end
  ModeLobbyLogic_OS._bLiteDownloadListenerInstalled = true
  _liteDownloadResultListener = _OnGlobalLiteModuleDownloadResult
  evt:AddListener(_liteDownloadResultListener)
  loginfo("[ModeLobbyLogic_OS] InstallLiteDownloadAutoEnterListener ok")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5317-5325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryBlockEnterForLiteDownload]
ModeLobbyLogic_OS.TryBlockEnterForLiteDownload = function(data)
  if IsHD() or not data then
    return false
  end
  if not LiteDownloadManager:IsSupportLitePackage() then
    return false
  end
  return ModeLobbyLogic_OS.TryHandleModeItemDownloadClick(data) == true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5332-5401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:TryHandleModeItemDownloadClick]
ModeLobbyLogic_OS.TryHandleModeItemDownloadClick__L5332_5401 = function(data, onConfirmStartDownload, onConfirmPauseDownload)
  local matchModeId = data and data.MatchModeID or "nil"
  local moduleKey = ModeLobbyLogic_OS.ResolveDownloadModuleKey(data)
  if not moduleKey then
    _LogModeSelectDownload("Click pass matchModeId=", matchModeId, "reason=noModuleKey lite=", Module.ExpansionPackCoordinator and Module.ExpansionPackCoordinator:IsSupportLitePackage())
    return false
  end
  if ModeLobbyLogic_OS.IsDownloadModuleKeyReady(moduleKey, data) then
    _LogModeSelectDownload("Click pass matchModeId=", matchModeId, "moduleKey=", moduleKey, "reason=ready")
    return false
  end
  local coord = Module.ExpansionPackCoordinator
  local irisLoc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  if ModeLobbyLogic_OS.IsDownloadModuleKeyActive(moduleKey) then
    local mainTitle = _FormatModeSelectCancelDownloadTip(irisLoc, data.MatchModeID, data, moduleKey, coord)
    _LogModeSelectDownload("Click cancelDlg matchModeId=", matchModeId, "moduleKey=", moduleKey, "main=", tostring(mainTitle))
    
    local function fOnCreate(popIns)
      _ApplyModeSelectDownloadDlgButtons(popIns, _GetModeSelectDlgCancelText(), _GetModeSelectDlgConfirmText())
      _StartCancelDlgRemainRefresh(popIns, data.MatchModeID, data, moduleKey, coord, irisLoc)
    end
    
    local function fConfirm()
      _ClearCancelDlgRemainTicker()
      _LogModeSelectDownload("Click cancelConfirm moduleKey=", moduleKey)
      coord:PauseByModuleName(moduleKey)
      if onConfirmPauseDownload then
        onConfirmPauseDownload(moduleKey)
      end
    end
    
    local function fClose()
      _ClearCancelDlgRemainTicker()
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, fOnCreate, nil, mainTitle, "", false, fConfirm, nil, fClose)
    return true
  end
  local remainBytes = coord:GetRemainderSizeByModuleName(moduleKey)
  local remainStr = _FormatLiteSizeMB(remainBytes)
  local mainTitle = _FormatModeSelectStartDownloadTip(irisLoc, data.MatchModeID, data, remainBytes)
  _LogModeSelectDownload("Click startDlg matchModeId=", matchModeId, "moduleKey=", moduleKey, "remain=", remainStr, "main=", tostring(mainTitle))

  local function fOnCreate(popIns)
    _ApplyModeSelectDownloadDlgButtons(popIns, _GetModeSelectDlgCancelText(), _GetModeSelectDlgConfirmText())
  end

  local function fConfirm()
    _LogModeSelectDownload("Click startConfirm moduleKey=", moduleKey)
    coord:DownloadByModuleName(moduleKey)
    if onConfirmStartDownload then
      onConfirmStartDownload(moduleKey)
    end
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, fOnCreate, nil, mainTitle, "", false, fConfirm)
  return true
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5406-5470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:DebugGetModeSelectDownloadTipPreview]
ModeLobbyLogic_OS.DebugGetModeSelectDownloadTipPreview__L5406_5470 = function(matchModeId)
  matchModeId = tonumber(matchModeId) or MatchGameMode.WorldGameMode
  local data
  local cfg = Facade.TableManager:GetTable("ModeHallGameConfig")
  if cfg then
    for _, row in pairs(cfg) do
      if row.MatchModeID == matchModeId then
        data = row
        break
      end
    end
  end
  data = data or {MatchModeID = matchModeId}
  local irisLoc = Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.Loc
  local coord = Module.ExpansionPackCoordinator
  local moduleKey = ModeLobbyLogic_OS.ResolveDownloadModuleKey(data)
  local modeName = _GetModeSelectDownloadModeName(matchModeId, data)
  local modeNameStr = tostring(modeName or "")
  local camp = ModeLobbyLogic_OS.ResolveModeHallCamp(matchModeId, data)
  local locCamp = camp == MatchGameMode.TDMGameMode and "mp" or camp == MatchGameMode.WorldGameMode and "sol" or ""
  local modeNameResource = tostring(ModeLobbyLogic_OS.GetModeDownloadResourceName(data) or "")
  local remainBytes = 0
  if coord and moduleKey then
    remainBytes = coord:GetRemainderSizeByModuleName(moduleKey) or 0
  end
  if remainBytes <= 0 then
    remainBytes = math.floor(1313.8 * _LITE_MB)
  end
  local startTip = _FormatModeSelectStartDownloadTip(irisLoc, matchModeId, data, remainBytes)
  local cancelTip = ""
  if coord and moduleKey then
    cancelTip = _FormatModeSelectCancelDownloadTip(irisLoc, matchModeId, data, moduleKey, coord)
  end
  local finishedTip = ""
  if irisLoc and irisLoc.ResourceDownloadFinished and modeName then
    local ft = StringUtil.SequentialFormat(irisLoc.ResourceDownloadFinished, modeName)
    if not _IsLocResolveMissing(ft) then
      finishedTip = tostring(ft)
    end
  end
  local confirmBtn = tostring(_GetModeSelectDlgConfirmText())
  local cancelBtn = tostring(_GetModeSelectDlgCancelText())
  return {
    matchModeId = matchModeId,
    moduleKey = moduleKey or "",
    locCamp = locCamp,
    modeNameUsed = modeNameStr,
    modeNameCategory = modeNameStr,
    modeNameResource = modeNameResource,
    remainBytes = remainBytes,
    remainStr = _FormatLiteSizeMB(remainBytes),
    startDownloadTip = startTip,
    cancelDownloadTip = cancelTip,
    finishedDownloadTip = finishedTip,
    confirmBtn = confirmBtn,
    cancelBtn = cancelBtn
  }
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5476-5522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:InstallLobbyGamepadSidebarRestoreListener]
ModeLobbyLogic_OS.InstallLobbyGamepadSidebarRestoreListener = function()
  if ModeLobbyLogic_OS._bLobbySidebarRestoreListenerInstalled then
    return
  end
  if not IsHD() then
    return
  end
  if not (Facade and Facade.UIManager and Facade.UIManager.Events) or not Facade.UIManager.Events.evtStackUIChanged then
    logwarning("[ModeLobbyLogic_OS] InstallLobbyGamepadSidebarRestoreListener evtStackUIChanged missing")
    return
  end
  ModeLobbyLogic_OS._bLobbySidebarRestoreListenerInstalled = true
  local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
  local LOBBY_STACK_UI_IDS = {
    [UIName2ID.IrisWorldEntryMainPanel] = true,
    [UIName2ID.BattlefieldEntryMainPanel] = true
  }

  local function _RefreshLobbyGamepadSidebar()
    if not IsHD() or not WidgetUtil.IsGamepad() then
      return
    end
    local stackId = Facade.UIManager:GetCurrentStackUIId()
    if not LOBBY_STACK_UI_IDS[stackId] then
      return
    end
    local stackWeak = Facade.UIManager:GetCurrentStackUI()
    local lobbyInst = stackWeak and getfromweak(stackWeak)
    if not lobbyInst or hasdestroy(lobbyInst) or not lobbyInst._EnableGamepadFeature then
      return
    end
    if stackId == UIName2ID.BattlefieldEntryMainPanel then
      lobbyInst:_EnableGamepadFeature(true)
    else
      lobbyInst:_EnableGamepadFeature()
    end
    loginfo("[ModeLobbyLogic_OS] RefreshLobbyGamepadSidebar stackId=", stackId)
  end

  function ModeLobbyLogic_OS._lobbySidebarRestoreListener()
    Timer.DelayCall(0, _RefreshLobbyGamepadSidebar)
  end

  Facade.UIManager.Events.evtStackUIChanged:AddListener(ModeLobbyLogic_OS._lobbySidebarRestoreListener)
  loginfo("[ModeLobbyLogic_OS] InstallLobbyGamepadSidebarRestoreListener ok")
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5496-5515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:_lobbySidebarRestoreListener].<upvalue:_RefreshLobbyGamepadSidebar>
ModeLobbyLogic_OS.lobbySidebarRestoreListener = function()
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  local stackId = Facade.UIManager:GetCurrentStackUIId()
  if not LOBBY_STACK_UI_IDS[stackId] then
    return
  end
  local stackWeak = Facade.UIManager:GetCurrentStackUI()
  local lobbyInst = stackWeak and getfromweak(stackWeak)
  if not lobbyInst or hasdestroy(lobbyInst) or not lobbyInst._EnableGamepadFeature then
    return
  end
  if stackId == UIName2ID.BattlefieldEntryMainPanel then
    lobbyInst:_EnableGamepadFeature(true)
  else
    lobbyInst:_EnableGamepadFeature()
  end
  loginfo("[ModeLobbyLogic_OS] RefreshLobbyGamepadSidebar stackId=", stackId)
end

-- Original source @ModeLobbyLogic_OS.lua, lines 5517-5519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS][string:_lobbySidebarRestoreListener]
ModeLobbyLogic_OS.lobbySidebarRestoreListener__L5517_5519 = function()
  Timer.DelayCall(0, _RefreshLobbyGamepadSidebar)
end

return ModeLobbyLogic_OS
