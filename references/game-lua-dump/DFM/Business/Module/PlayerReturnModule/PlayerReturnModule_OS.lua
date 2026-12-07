-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.PlayerReturnModule_OS
-- Debug sources: @PlayerReturnModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnModule_OS = {}

-- Original source @PlayerReturnModule_OS.lua, lines 71-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnModule_OS][string:Install].<upvalue:_InstallV2CountdownFmt>
PlayerReturnModule_OS.Install = function(PlayerReturnModule)
  if not REGION_OVERSEAS then
    return
  end
  local _origGetCountdownText = PlayerReturnModule.GetCountdownText

  function PlayerReturnModule:GetCountdownText(bExcludeMinute)
    if not OverseaHallUITable.IsLoginV2() then
      return _origGetCountdownText(self, bExcludeMinute)
    end
    local loc = PlayerReturnConfig.Localization
    if not loc then
      return _origGetCountdownText(self, bExcludeMinute)
    end
    local orig = loc.CountDownDHFmtStr
    loc.CountDownDHFmtStr = _COUNTDOWN_DH_FMT_V2
    local txt = _origGetCountdownText(self, bExcludeMinute)
    loc.CountDownDHFmtStr = orig
    return txt
  end

  ReflowTrace("Install.v2CountdownFmt")
end

-- Original source @PlayerReturnModule_OS.lua, lines 257-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnModule_OS][string:Install].<upvalue:_InstallReflowTraceWraps>
PlayerReturnModule_OS.Install__L257_307 = function(PlayerReturnModule)
  if PlayerReturnModule_OS._ReflowTraceInstalled then
    return
  end
  PlayerReturnModule_OS._ReflowTraceInstalled = true
  local PlayerReturnEntrance = require("DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnEntrance")
  local _origEntranceOnClicked = PlayerReturnEntrance.OnClicked

  function PlayerReturnEntrance:OnClicked()
    ReflowTraceStack("Entrance.Click")
    return _origEntranceOnClicked(self)
  end

  local MilestonePanel = require("DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestonePanel")
  local _origChooseFinalReward = MilestonePanel._OnChooseFinalReward

  function MilestonePanel:_OnChooseFinalReward()
    ReflowTraceStack("Milestone.ChooseFinalReward")
    return _origChooseFinalReward(self)
  end

  local ActivityFinalRewardView = require("DFM.Business.Module.ActivityModule.UI.Moss.ActivityFinalRewardView")
  local _origPickRewardClick = ActivityFinalRewardView.OnPickRewardButtonClicked

  function ActivityFinalRewardView:OnPickRewardButtonClicked()
    local activityInfo = Server.ActivityServer.AllActivityInfos[self._activityID]
    if activityInfo and activityInfo.return_info and activityInfo.return_info.type > 0 then
      ReflowTraceStack("FinalReward.PickRewardClick", "activityID=" .. tostring(self._activityID))
    end
    return _origPickRewardClick(self)
  end

  local ActivityPickRewardPop = require("DFM.Business.Module.ActivityModule.UI.Milestone.ActivityPickRewardPop")
  local _origPickPopOnShowBegin = ActivityPickRewardPop.OnShowBegin

  function ActivityPickRewardPop:OnShowBegin()
    ReflowTraceStack("PickRewardPop.OnShowBegin", "activityID=" .. tostring(self._activityID))
    return _origPickPopOnShowBegin(self)
  end

  local _origPickPopOnHideBegin = ActivityPickRewardPop.OnHideBegin

  function ActivityPickRewardPop:OnHideBegin()
    ReflowTraceStack("PickRewardPop.OnHideBegin", "activityID=" .. tostring(self._activityID))
    return _origPickPopOnHideBegin(self)
  end

  local _origPickPopOnNavBack = ActivityPickRewardPop.OnNavBack

  function ActivityPickRewardPop:OnNavBack()
    ReflowTraceStack("PickRewardPop.OnNavBack", "activityID=" .. tostring(self._activityID))
    return _origPickPopOnNavBack(self)
  end

  ReflowTrace("Install.ReflowTraceWraps")
end

-- Original source @PlayerReturnModule_OS.lua, lines 311-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.PlayerReturnModule_OS][string:Install]
PlayerReturnModule_OS.Install__L311_399 = function(PlayerReturnModule)
  ReflowTrace("Install.begin", "v2=", OverseaHallUITable.IsLoginV2(), "hd=", IsHD())
  _InstallV2CountdownFmt(PlayerReturnModule)
  _InstallReflowTraceWraps(PlayerReturnModule)
  PlayerReturnModule.RefreshLobbyEntrance = PlayerReturnModule_OS.RefreshLobbyEntrance
  local _origCloseLobbyPopup = PlayerReturnModule.CloseLobbyPopup

  function PlayerReturnModule:CloseLobbyPopup()
    ReflowTraceStack("CloseLobbyPopup")
    _origCloseLobbyPopup(self)
    self:RefreshLobbyEntrance()
  end

  local _origCloseMainPanel = PlayerReturnModule.CloseMainPanel

  function PlayerReturnModule:CloseMainPanel(opt_bClearSavedSubPanelSelection)
    ReflowTraceStack("CloseMainPanel", "clearSubPanelSel=" .. tostring(opt_bClearSavedSubPanelSelection))
    return _origCloseMainPanel(self, opt_bClearSavedSubPanelSelection)
  end

  function PlayerReturnModule:ShowMainPanel(bIsFromLobbyEntrance, enterPanel)
    local field = self.Field
    local existing = field._mainPanelUiIns
    local existingVisible = existing and not hasdestroy(existing) and existing.IsVisible and existing:IsVisible()
    if existingVisible then
      if existing._RebindBackHandlersIfNeeded then
        existing:_RebindBackHandlersIfNeeded("ShowMainPanel dedup")
      end
      ReflowTraceStack("ShowMainPanel.DEDUP", "enter=" .. SubTypeLabel(enterPanel) .. " fromLobby=" .. tostring(bIsFromLobbyEntrance))
      return
    end
    local stackCount, topName = StackSnapshot()
    ReflowTrace("ShowMainPanel.PUSH", "enter=", SubTypeLabel(enterPanel), "fromLobby=", bIsFromLobbyEntrance, "stack=", stackCount, "top=", topName, "\n", debug.traceback_lite and debug.traceback_lite() or "(no traceback_lite)")
    if not self:IsActive() then
      ReflowTrace("ShowMainPanel.SKIP", "reason=notActive")
      return
    end
    Server.ActivityServer:InitActivityInfo(nil, nil)
    Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnMainPanel, function(ins)
      field._mainPanelUiIns = ins
      ReflowTraceStack("ShowMainPanel.LOADED", "enter=" .. SubTypeLabel(enterPanel) .. " curr=" .. SubTypeLabel(ins._currPanelSubType) .. " pending=" .. SubTypeLabel(ins._enterPanelSubType))
    end, nil, enterPanel, bIsFromLobbyEntrance)
    if bIsFromLobbyEntrance then
      PlayerReturnStatistics:TrackEnteredActivityFromLobbyEntrance()
    end
  end

  local okPatch, errPatch = pcall(_InstallMainPanelBackPatchesDeferred)
  if not okPatch then
    logwarning("[ReflowTrace] Install.MainPanelBackPatch defer err=", tostring(errPatch))
  end
  local trunkOnInitModule = PlayerReturnModule.OnInitModule

  function PlayerReturnModule:OnInitModule()
    trunkOnInitModule(self)
    _InstallMainPanelBackPatchesDeferred()
    ReflowTrace("Install.OnInitModule.done")
  end

  ReflowTrace("Install.done")
end

return PlayerReturnModule_OS
