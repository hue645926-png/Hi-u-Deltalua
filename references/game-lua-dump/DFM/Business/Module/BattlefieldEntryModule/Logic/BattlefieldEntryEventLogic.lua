-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic
-- Debug sources: @BattlefieldEntryEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryEventLogic = {}

-- Original source @BattlefieldEntryEventLogic.lua, lines 15-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:AddLobbyListeners]
BattlefieldEntryEventLogic.AddLobbyListeners = function(...)
  Server.MatchServer.Events.evtPrepareJoinMatch:AddListener(BattlefieldEntryEventLogic.OnPrepareJoinMatch_Safe)
  Module.BattlefieldEntry.Config.evtOpenMapViewWindow:AddListener(BattlefieldEntryEventLogic.OnOpenMapViewWindow)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:RemoveLobbyListeners]
BattlefieldEntryEventLogic.RemoveLobbyListeners = function(...)
  Server.MatchServer.Events.evtPrepareJoinMatch:RemoveListener(BattlefieldEntryEventLogic.OnPrepareJoinMatch_Safe)
  Module.BattlefieldEntry.Config.evtOpenMapViewWindow:RemoveListener(BattlefieldEntryEventLogic.OnOpenMapViewWindow)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:OnStartMatch]
BattlefieldEntryEventLogic.OnStartMatch = function()
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:OnPrepareJoinMatch_Safe]
BattlefieldEntryEventLogic.OnPrepareJoinMatch_Safe = function()
  trycall(BattlefieldEntryEventLogic.OnPrepareJoinMatch)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 38-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:OnOpenMapViewWindow]
BattlefieldEntryEventLogic.OnOpenMapViewWindow = function(groupId)
  logerror("BattlefieldEntryEventLogic.OnOpenMapViewWindow", groupId)
  if groupId and Server.GameModeServer:GetIsModeOpen(groupId) then
    Module.BattlefieldEntry:OpenMapViewWindow(groupId)
  else
    Module.CommonTips:ShowSimpleTip("模式未开放", groupId)
  end
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 48-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:OnPrepareJoinMatch]
BattlefieldEntryEventLogic.OnPrepareJoinMatch = function()
  local modes = Server.TeamServer:GetTeamMatchModes()
  if table.nums(modes) == 0 then
    logwarning("[darc] TeamModes is nil, using Module.BattlefieldEntry.Field:GetModeList()")
    modes = Module.BattlefieldEntry.Field:GetModeList()
  else
    local newModes = {}
    for _, mode in ipairs(modes) do
      table.insert(newModes, setdefault(mode.match_mode_id, 0))
    end
    modes = newModes
  end
  local idList = {}
  modes = setdefault(modes, {})
  for _, value in ipairs(modes) do
    if type(value) == "number" then
      table.insert(idList, value)
    elseif type(value) == "table" then
      table.insert(idList, value.match_mode_id)
    end
  end
  LogAnalysisTool.SignMatchMapInfo(idList, Module.BattlefieldEntry.Field:GetGroupId(), 2)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:AddMPEvents]
BattlefieldEntryEventLogic.AddMPEvents = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(BattlefieldEntryEventLogic.OnTopBarBasisViewReady_MP)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:RemoveMPEvents]
BattlefieldEntryEventLogic.RemoveMPEvents = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(BattlefieldEntryEventLogic.OnTopBarBasisViewReady_MP)
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 84-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:OnTopBarBasisViewReady_MP]
BattlefieldEntryEventLogic.OnTopBarBasisViewReady_MP = function(uiIns)
  loginfo("BattlefieldEntryEventLogic fEnterStacks")
  if IsHD() then
    loginfo("DFHD_LUA == 1")
    HDBattlefieldUINavLogic.Init()
    Module.CommonBar:ShowPrimaryTabGroup(1)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.BattlefieldEntryMainPanel)
  end
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 97-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:StartEnterBattlefieldEntry]
BattlefieldEntryEventLogic.StartEnterBattlefieldEntry = function()
  loginfo("BattlefieldEntryEventLogic.StartEnterBattlefieldEntry")

  local function fEnterStacks()
    loginfo("BattlefieldEntryEventLogic fEnterStacks")
    if IsHD() then
      loginfo("DFHD_LUA == 1")
      HDBattlefieldUINavLogic.Init()
      Module.CommonBar:ShowPrimaryTabGroup(1)
      Module.BattlefieldEntry.Config.evtTopBarFinished:Invoke()
    else
      logerror("BattlefieldEntryEventLogic.StartEnterBattlefieldEntry, show BattlefieldEntryMainPanel")
      Facade.UIManager:AsyncShowUI(UIName2ID.BattlefieldEntryMainPanel)
    end
    Facade.UIManager:SetStackBottomKeepMode(true, "BattlefieldEntryEventLogic")
  end

  if DFHD_LUA == 1 then
    Module.CommonBar:ShowBottomBar(function()
    end)
  end
  Module.CommonBar:ShowTopBar(fEnterStacks)
  local _, p = trycall(BattlefieldEntryEventLogic.CheckIsPlayMPVedio)
  return p
end

-- Original source @BattlefieldEntryEventLogic.lua, lines 132-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.BattlefieldEntryEventLogic][string:CheckIsPlayMPVedio]
BattlefieldEntryEventLogic.CheckIsPlayMPVedio = function()
  local p = Promise:NewIns(function()
  end)
  local MPVideoHasPlayed = Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.MPTeachVideoHasPlayed)
  logwarning("MPVideoHasPlayed", MPVideoHasPlayed)
  if not MPVideoHasPlayed then
    local function _onVedioStart()
      Module.Guide:SendGuideSpecLog(Module.Guide.Config.ESpecCommonEventLogId.MpDescVedioBegin)
      
      Module.Guide:StopAllGuide(true)
    end
    
    local function _onVedioEnd()
      Module.Guide:SendGuideSpecLog(Module.Guide.Config.ESpecCommonEventLogId.MpDescVedioEnd)
      Module.BattlefieldEntry.Config.evtMainPanelOpen:Invoke()
      p:Resolve()
      Module.BattlefieldEntry.Field:SetIsPlayingIntro(false)
    end
    
    Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.MPTeachVideoHasPlayed, true)
    Module.BattlefieldEntry.Field:SetIsPlayingIntro(true)
    Module.CommonWidget:ShowFullScreenVideoView("MP_OFFDEF_Teach", false, true, _onVedioEnd, nil, 2, 5, true, nil)
  else
    p:Resolve()
  end
  return p
end

return BattlefieldEntryEventLogic
