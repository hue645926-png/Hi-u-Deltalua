-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel
-- Debug sources: @StrategicSelectionSOLMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StrategicSelectionSOLMainPanel = {}

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 21-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:Ctor]
StrategicSelectionSOLMainPanel.Ctor = function(self)
  self._wtSOLActionFile = self:Wnd("WBP_StrategicSelection_SOL_ActionFile", StrategicSelectionSOLActionFile)
  self._wtSOLActionFile:BindClickEvent(1, self.OnLowValueBtnClicked, self)
  self._wtSOLActionFile:BindClickEvent(2, self.OnMiddleValueBtnClicked, self)
  self._wtSOLActionFile:BindClickEvent(3, self.OnHighValueBtnClicked, self)
  self._wtSOLActionFile:BindPrevEvent(self.OnPrevModeClicked, self)
  self._wtSOLActionFile:BindNextEvent(self.OnNextModeClicked, self)
  self._wtSOLActionFile:Visible()
  self._wtModeInstructionTipPanel = nil
  self.showTip = -1
  self.bIsShow = false
  self.Entering = true
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 39-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:Init]
StrategicSelectionSOLMainPanel.Init = function(self)
  loginfo("StrategicSelectionSOLMainPanel:Init")
  self._wtSOLActionFile:Init()
  self:AddLuaEvent(Module.SandBoxMap.Config.evtSOLModeTip, self.OnClickModeTip, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnMapBoardInfoUpdated, self.OnMapBoardInfoUpdated, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtChangeMultiPersonState, self.OnMultiPersonStateChanged, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtCheckSOLTipIsOnOpen, self._CheckSOLTipIsOnOpen, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtLockedQuestLineOpen, self._OnLockedQuestLineOpen, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnSwitchBossType, self.OnBossTypeChanged, self)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:SetDrawLineWidget]
StrategicSelectionSOLMainPanel.SetDrawLineWidget = function(self, widget)
  self._wtSOLActionFile:SetDrawLineWidget(widget)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:UnInit]
StrategicSelectionSOLMainPanel.UnInit = function(self)
  loginfo("StrategicSelectionSOLMainPanel:UnInit")
  self._wtSOLActionFile:UnInit()
  self:RemoveAllLuaEvent()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 60-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnMultiPersonStateChanged]
StrategicSelectionSOLMainPanel.OnMultiPersonStateChanged = function(self, multiType)
  if not self.currentSubMode or not self._worldEntranceCfg then
    return
  end
  local ret, matchMode = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, self.currentSubMode, multiType)
  if matchMode then
    self.curMatchMode = matchMode
    Module.SandBoxMap.Field:SetSelectedMatchMode(self.curMatchMode)
  else
    logerror("[StrategicSelectionSOLMainPanel] OnMultiPersonStateChanged not get MatchMode:", self._worldEntranceCfg.EntranceIdx, self.currentSubMode, multiType)
  end
  local type = 1
  if self.currentSubMode == self._highSubMode then
    type = 3
  elseif self.currentSubMode == self._middleSubMode then
    type = 2
  end
  if self._tabType then
    self:RefreshSelectMode(not Module.SandBoxMap:CheckIsNormal(self._tabType, type), multiType, false)
  else
    self:RefreshSelectMode(self.currentSubMode == self._highSubMode, multiType, false)
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 84-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnBossTypeChanged]
StrategicSelectionSOLMainPanel.OnBossTypeChanged = function(self, bossType, multiType)
  local type = 1
  if self.currentSubMode == self._highSubMode then
    type = 3
  elseif self.currentSubMode == self._middleSubMode then
    type = 2
  end
  if self._tabType then
    self:RefreshSelectMode(not Module.SandBoxMap:CheckIsNormal(self._tabType, type), multiType, false)
  else
    self:RefreshSelectMode(self.currentSubMode == self._highSubMode, multiType, false)
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:IsShow]
StrategicSelectionSOLMainPanel.IsShow = function(self)
  loginfo("StrategicSelectionSOLMainPanel:IsShow", self.bIsShow)
  return self.bIsShow
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 103-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnShow]
StrategicSelectionSOLMainPanel.OnShow = function(self)
  loginfo("StrategicSelectionSOLMainPanel:OnShow")
  self.Entering = true
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnHideBegin]
StrategicSelectionSOLMainPanel.OnHideBegin = function(self)
  loginfo("StrategicSelectionSOLMainPanel:OnHideBegin")
  self:PlayOutAnim()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 113-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnHide]
StrategicSelectionSOLMainPanel.OnHide = function(self)
  loginfo("StrategicSelectionSOLMainPanel:OnHide")
  self.bIsShow = false
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 118-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnMapBoardInfoUpdated]
StrategicSelectionSOLMainPanel.OnMapBoardInfoUpdated = function(self)
  loginfo("StrategicSelectionSOLMainPanel:OnMapBoardInfoUpdated()")
  if self.bIsShow then
    self._wtSOLActionFile:OnMapBoardInfoUpdated()
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnClickModeTip]
StrategicSelectionSOLMainPanel.OnClickModeTip = function(self, bChecked)
  if bChecked then
    self.showTip = 1
    Module.SandBoxMap.Field:ClickQuestion()
  else
    self._wtModeInstructionTipPanel = nil
    self.showTip = 0
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:CheckNeedHideTipUI]
StrategicSelectionSOLMainPanel.CheckNeedHideTipUI = function(self, absolutePoint)
  return self._wtSOLActionFile:CheckNeedHideTipUI(absolutePoint)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:CheckTipIsOnOpen]
StrategicSelectionSOLMainPanel.CheckTipIsOnOpen = function(self, bCloseTip)
  return self._wtSOLActionFile:CheckTipIsOnOpen(bCloseTip)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:_CheckSOLTipIsOnOpen]
StrategicSelectionSOLMainPanel.CheckSOLTipIsOnOpen = function(self)
  self._wtSOLActionFile:CheckTipIsOnOpen(true)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:_OnLockedQuestLineOpen]
StrategicSelectionSOLMainPanel.OnLockedQuestLineOpen = function(self)
  if not self.bIsShow then
    return
  end
  local mapId
  if self.curMatchMode then
    mapId = tonumber(self.curMatchMode.map_id)
  end
  self:RefreshQuests(mapId)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:ReturnMainView]
StrategicSelectionSOLMainPanel.ReturnMainView = function(self)
  Module.SandBoxMap.Config.evtOnReturnMainViewClicked:Invoke()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:BindConfirmEvent]
StrategicSelectionSOLMainPanel.BindConfirmEvent = function(self, callback, caller)
  self._wtSOLActionFile:BindConfirmEvent(callback, caller)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:PlayInAnim]
StrategicSelectionSOLMainPanel.PlayInAnim = function(self)
  loginfo("[StrategicSelectionSOLMainPanel] PlayInAnim")
  if not self.bIsShow then
    self.bIsShow = true
    self:Init()
    self._wtSOLActionFile:PlayFirstEnterAnim()
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:PlayOutAnim]
StrategicSelectionSOLMainPanel.PlayOutAnim = function(self)
  loginfo("[StrategicSelectionSOLMainPanel] PlayOutAnim")
  if self.bIsShow then
    self.bIsShow = false
    self._wtSOLActionFile:PlayOutAnim()
    self.curSelectMode = 0
    self:UnInit()
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 186-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnAnimFinished]
StrategicSelectionSOLMainPanel.OnAnimFinished = function(self, anim)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 189-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:Refresh]
StrategicSelectionSOLMainPanel.Refresh = function(self, worldEntranceCfg, group, needDownload, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  logerror("[StrategicSelectionSOLMainPanel] refresh group", group, bIsNight, bIsFlood, bIsPoison, bIsBoss, worldEntranceCfg and worldEntranceCfg.EntranceIdx or -1)
  if not worldEntranceCfg or not worldEntranceCfg.EntranceIdx then
    logerror("[StrategicSelectionSOLMainPanel] refresh group worldEntranceCfg is nil")
    return
  end
  self._bIsNight = bIsNight
  self._bIsFlood = bIsFlood
  self._bIsPoison = bIsPoison
  self._bIsBoss = bIsBoss
  local highSubMode = MatchSubMode.ExtremeHighYieldSOLPMC
  local middleSubMode = MatchSubMode.HighYieldSOLPMC
  local lowSubMode = MatchSubMode.SOLPMC
  if bIsNight then
    highSubMode = MatchSubMode.ExtremeHighYieldSOLNight
    if Server.GameModeServer:CheckNightHasVeryHighMode(worldEntranceCfg.EntranceIdx) then
      middleSubMode = MatchSubMode.VeryHighYieldSOLNight
    else
      middleSubMode = MatchSubMode.HighYieldSOLNight
    end
    lowSubMode = MatchSubMode.SOLNight
  elseif bIsFlood then
    lowSubMode = MatchSubMode.InvalidSubMode
    middleSubMode = MatchSubMode.HighYieldSOLFlood
    highSubMode = MatchSubMode.InvalidSubMode
  end
  local multiType = Module.SandBoxMap.Field:GetCachedMultiType()
  logerror("[StrategicSelectionSOLMainPanel] refresh group type", group, multiType, highSubMode, middleSubMode, lowSubMode)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLMainPanelRefresh:Invoke(worldEntranceCfg, group, multiType, bIsNight or bIsFlood or bIsPoison or bIsBoss)
  self.curSelectMode = 0
  self._group = group
  local sameEntrance = false
  local entrance = Module.SandBoxMap.Field:GetEntranceInfo()
  if entrance and entrance.EntranceIdx == worldEntranceCfg.EntranceIdx then
    sameEntrance = true
  else
    sameEntrance = false
  end
  self._worldEntranceCfg = worldEntranceCfg
  self._wtSOLActionFile:Refresh(self._worldEntranceCfg, self._group)
  Module.SandBoxMap.Field:SetEntranceInfo(worldEntranceCfg)
  local hasHighValueMode = Server.GameModeServer:CheckWorldntranceHasHighValueMode(worldEntranceCfg.EntranceIdx, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local hasMidValueMode = Server.GameModeServer:CheckWorldntranceHasMiddleValueMode(worldEntranceCfg.EntranceIdx, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local hasLowValueMode = Server.GameModeServer:CheckWorldEntranceHasLowValueMode(worldEntranceCfg.EntranceIdx, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local ret = 0
  local ETabType = Module.SandBoxMap.Config.ESOLTabType
  local tabType = ETabType.None
  self.highMatchModeInfo = nil
  self.highMatchModeInfoSingle = nil
  self.middleMatchModeInfo = nil
  self.middleMatchModeInfoSingle = nil
  self.lowMatchModeInfo = nil
  self.lowMatchModeInfoSingle = nil
  self._lowSubMode = lowSubMode
  self._middleSubMode = middleSubMode
  self._highSubMode = highSubMode
  if hasHighValueMode then
    ret, self.highMatchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, highSubMode, 3, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    ret, self.highMatchModeInfoSingle = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, highSubMode, 1, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  end
  if hasMidValueMode then
    ret, self.middleMatchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, middleSubMode, 3, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    ret, self.middleMatchModeInfoSingle = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, middleSubMode, 1, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  end
  if hasLowValueMode then
    ret, self.lowMatchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, lowSubMode, 3, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    ret, self.lowMatchModeInfoSingle = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(self._worldEntranceCfg.EntranceIdx, lowSubMode, 1, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  end
  if hasHighValueMode then
    if hasMidValueMode then
      if hasLowValueMode then
        tabType = ETabType.All
      else
        tabType = ETabType.MidAndHigh
      end
    elseif hasLowValueMode then
      tabType = ETabType.LowAndHigh
    else
      tabType = ETabType.HighOnly
    end
  elseif hasMidValueMode then
    tabType = ETabType.MidOnly
    if hasLowValueMode then
      tabType = ETabType.LowAndMid
    end
  elseif hasLowValueMode then
    tabType = ETabType.LowOnly
  else
    logerror("[StrategicSelectionSOLMainPanel] get mode failed")
  end
  self._tabType = tabType
  self._wtSOLActionFile:RefreshTabTitle(tabType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if tabType <= ETabType.HighOnly then
    Module.SandBoxMap.Field:SetJumpMapId(-1)
    if tabType == ETabType.LowOnly then
      self:_selectLowValueMode(needDownload)
    elseif tabType == ETabType.MidOnly then
      self:_selectMiddleValueMode(needDownload)
    else
      self:_selectHighValueMode(needDownload)
    end
    return
  else
    local jumpMapId = Module.SandBoxMap.Field:GetJumpMapId()
    if jumpMapId ~= -1 then
      Module.SandBoxMap.Field:SetJumpMapId(-1)
      if self.lowMatchModeInfo and self.lowMatchModeInfo.map_id == jumpMapId or self.lowMatchModeInfoSingle and self.lowMatchModeInfoSingle.map_id == jumpMapId then
        self:_selectLowValueMode(needDownload)
      elseif self.middleMatchModeInfo and self.middleMatchModeInfo.map_id == jumpMapId or self.middleMatchModeInfoSingle and self.middleMatchModeInfoSingle.map_id == jumpMapId then
        self:_selectMiddleValueMode(needDownload)
      elseif self.highMatchModeInfo and self.highMatchModeInfo.map_id == jumpMapId or self.highMatchModeInfoSingle and self.highMatchModeInfoSingle.map_id == jumpMapId then
        self:_selectHighValueMode(needDownload)
      else
        logerror("[StrategicSelectionSOLMainPanel] get mode jumptargetMap failed", jumpMapId)
        self:_selectLowValueMode(needDownload)
      end
      return
    end
  end
  local GameModeSvr = Server.GameModeServer
  local curMatchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
  if table.isempty(curMatchMode) or sameEntrance == false then
    if hasLowValueMode then
      self:_selectLowValueMode()
    elseif hasMidValueMode then
      self:_selectMiddleValueMode()
    else
      self:_selectHighValueMode()
    end
    return
  end
  if self.lowMatchModeInfo and GameModeSvr:CheckSameMatchMode(curMatchMode, self.lowMatchModeInfo) or self.lowMatchModeInfoSingle and GameModeSvr:CheckSameMatchMode(curMatchMode, self.lowMatchModeInfoSingle) then
    self:_selectLowValueMode()
  elseif self.middleMatchModeInfo and GameModeSvr:CheckSameMatchMode(curMatchMode, self.middleMatchModeInfo) or self.middleMatchModeInfoSingle and GameModeSvr:CheckSameMatchMode(curMatchMode, self.middleMatchModeInfoSingle) then
    self:_selectMiddleValueMode()
  elseif self.highMatchModeInfo and GameModeSvr:CheckSameMatchMode(curMatchMode, self.highMatchModeInfo) or self.highMatchModeInfoSingle and GameModeSvr:CheckSameMatchMode(curMatchMode, self.highMatchModeInfoSingle) then
    self:_selectHighValueMode()
  elseif hasLowValueMode then
    self:_selectLowValueMode()
  elseif hasMidValueMode then
    self:_selectMiddleValueMode()
  else
    self:_selectHighValueMode()
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 356-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:_selectLowValueMode]
StrategicSelectionSOLMainPanel.selectLowValueMode = function(self, needDownload)
  if not self.lowMatchModeInfo and not self.lowMatchModeInfoSingle then
    logerror("[SandBoxMapSOLMainPanel] not exist low matchModeInfo!")
    return
  end
  if self.curSelectMode == 1 then
    return
  end
  self.curSelectMode = 1
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_SOL_ClickLowValue)
  Field.idleTime = 0
  if self.Entering == false then
    if self._bIsNight then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(8, 1)
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(3, 3)
    end
  end
  self.Entering = false
  local multiType = 0
  if self.lowMatchModeInfo and self.lowMatchModeInfoSingle then
    multiType = Module.SandBoxMap.Field:GetCachedMultiType()
    if multiType == 0 or multiType == 3 then
      self.curMatchMode = self.lowMatchModeInfo
    else
      self.curMatchMode = self.lowMatchModeInfoSingle
    end
  elseif self.lowMatchModeInfo then
    self.curMatchMode = self.lowMatchModeInfo
    multiType = 3
  else
    self.curMatchMode = self.lowMatchModeInfoSingle
    multiType = 1
  end
  self._wtSOLActionFile:SetHighValue(1)
  if self.curMatchMode and self.curMatchMode.sub_mode == MatchSubMode.HighYieldSOLFlood then
    self._wtSOLActionFile:SetDrawRedLine(false)
  end
  self.currentSubMode = self._lowSubMode
  self:RefreshSelectMode(false, multiType, needDownload)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLSubModeChange:Invoke(false, self.currentSubMode)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 399-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:_selectMiddleValueMode]
StrategicSelectionSOLMainPanel.selectMiddleValueMode = function(self, needDownload)
  if not self.middleMatchModeInfo and not self.middleMatchModeInfoSingle then
    logerror("[SandBoxMapSOLMainPanel] not exist middle matchModeInfo!")
    return
  end
  if self.curSelectMode == 2 then
    return
  end
  self.curSelectMode = 2
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_SOL_ClickLowValue)
  Field.idleTime = 0
  if self.Entering == false then
    if self._worldEntranceCfg.EntranceIdx == 1 then
      if self._bIsNight then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(8, 2)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(3, 1)
      end
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(3, 2)
    end
  end
  self.Entering = false
  local multiType = 0
  if self.middleMatchModeInfo and self.middleMatchModeInfoSingle then
    multiType = Module.SandBoxMap.Field:GetCachedMultiType()
    if multiType == 0 or multiType == 3 then
      self.curMatchMode = self.middleMatchModeInfo
    else
      self.curMatchMode = self.middleMatchModeInfoSingle
    end
  elseif self.middleMatchModeInfo then
    self.curMatchMode = self.middleMatchModeInfo
    multiType = 3
  else
    self.curMatchMode = self.middleMatchModeInfoSingle
    multiType = 1
  end
  self._wtSOLActionFile:SetHighValue(2)
  if self.curMatchMode and self.curMatchMode.sub_mode == MatchSubMode.HighYieldSOLFlood then
    self._wtSOLActionFile:SetDrawRedLine(false)
  end
  self.currentSubMode = self._middleSubMode
  self:RefreshSelectMode(not Module.SandBoxMap:CheckIsNormal(self._tabType, 2), multiType, needDownload)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLSubModeChange:Invoke(true, self.currentSubMode)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 446-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:_selectHighValueMode]
StrategicSelectionSOLMainPanel.selectHighValueMode = function(self, needDownload)
  if not self.highMatchModeInfo and not self.highMatchModeInfoSingle then
    logerror("[SandBoxMapSOLMainPanel] not exist high matchModeInfo!")
    return
  end
  if self.curSelectMode == 3 then
    return
  end
  self.curSelectMode = 3
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_SOL_ClickHighValue)
  Field.idleTime = 0
  if self.Entering == false then
    if self._worldEntranceCfg.EntranceIdx == 1 then
      if self._bIsNight then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(8, 2)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(3, 1)
      end
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(3, 2)
    end
  end
  self.Entering = false
  local multiType = 0
  if self.highMatchModeInfo and self.highMatchModeInfoSingle then
    multiType = Module.SandBoxMap.Field:GetCachedMultiType()
    if multiType == 0 or multiType == 3 then
      self.curMatchMode = self.highMatchModeInfo
    else
      self.curMatchMode = self.highMatchModeInfoSingle
    end
  elseif self.highMatchModeInfo then
    self.curMatchMode = self.highMatchModeInfo
    multiType = 3
  else
    self.curMatchMode = self.highMatchModeInfoSingle
    multiType = 1
  end
  self._wtSOLActionFile:SetHighValue(3)
  if self.curMatchMode and self.curMatchMode.sub_mode == MatchSubMode.HighYieldSOLFlood then
    self._wtSOLActionFile:SetDrawRedLine(false)
  end
  self.currentSubMode = self._highSubMode
  self:RefreshSelectMode(true, multiType, needDownload)
  Module.SandBoxMap.Config.evtStrategicSelectionSOLSubModeChange:Invoke(true, self.currentSubMode)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 493-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:RefreshSelectMode]
StrategicSelectionSOLMainPanel.RefreshSelectMode = function(self, bIsHigh, multiType, needDownload)
  local bLocked = SandBoxMapUtil.CheckTargetModeIsLocked(self._worldEntranceCfg, self.currentSubMode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  local mapId = 0
  if self.curMatchMode then
    mapId = tonumber(self.curMatchMode.map_id)
    if not mapId or mapId == 0 then
      logerror("[SandBoxMapSOLMainPanel] RefreshSelectMode mapId=", mapId)
    end
  end
  if self._bIsBoss then
    Server.GameModeServer:FixMatchModeEquipPrice(self.curMatchMode, Module.SandBoxMap.Field:GetBossType())
  end
  Module.SandBoxMap.Field:SetSelectedMatchMode(self.curMatchMode)
  self:RefreshActionfileDetail(self.curMatchMode, bLocked, bIsHigh, mapId)
  self._wtSOLActionFile:RefreshOpentime(self.currentSubMode, multiType)
  self:RefreshQuests(mapId, self._bIsBoss)
  Module.SandBoxMap.Config.evtUnlockLevelTip:Invoke(self._worldEntranceCfg, self.currentSubMode, multiType, needDownload)
  Module.SandBoxMap.Config.evtRefreshTODInfo:Invoke(self._worldEntranceCfg.EntranceIdx, self.currentSubMode, multiType)
  Module.SandBoxMap.Config.evtOnSelectSubMode:Invoke(self._worldEntranceCfg.EntranceIdx, not bIsHigh, bLocked)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 520-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:RefreshQuests]
StrategicSelectionSOLMainPanel.RefreshQuests = function(self, mapId, bIsBoss)
  local questList = Server.QuestServer:GetSOLTrackingQuestByMapId(mapId, bIsBoss)
  local weeklyList = Server.QuestServer:GetRebirthTrackingWeeklyTaskByMapId(mapId)
  Module.SandBoxMap.Config.evtOnSOLValueModeSelected:Invoke(#questList ~= 0 or weeklyList and #weeklyList ~= 0 and bIsBoss, questList, mapId, bIsBoss, weeklyList)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 526-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:RefreshActionfileDetail]
StrategicSelectionSOLMainPanel.RefreshActionfileDetail = function(self, matchMode, bLocked, bHighValue, mapId)
  local mapName = ""
  if matchMode then
    if self._bIsPoison then
      mapName = StringUtil.SequentialFormat(Module.GameMode.Config.Loc.NameFormat, Module.GameMode:GetShortMapNameByMatchModeId(matchMode.match_mode_id), Module.SandBoxMap.Config.Loc.PoisonSubModeText)
    else
      mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchMode.match_mode_id)
    end
    if self._bIsBoss then
      self._wtSOLActionFile:SetBossType(matchMode.reborn_boss_type)
    end
  end
  if SOLMapValueDetailConfig then
    if matchMode then
      local detail
      for k, v in pairs(SOLMapValueDetailConfig) do
        if v.MapID == matchMode.map_id then
          detail = v
          break
        end
      end
      if detail then
        self._wtSOLActionFile:SetRewardInfo(detail.MapDetail, detail.ItemList, detail.DropRate)
        self._wtSOLActionFile:SetMapName(bLocked, matchMode.sub_mode, mapName, detail.MapSubTitle, detail.MapDiffculty, detail.ActionLevel, detail.MapResource, true)
      else
        self._wtSOLActionFile:SetRewardInfo(nil, nil)
        self._wtSOLActionFile:SetMapName(bLocked, matchMode.sub_mode, mapName)
      end
    end
  else
    self._wtSOLActionFile:SetRewardInfo(nil, nil)
    self._wtSOLActionFile:SetMapName(bLocked, matchMode.sub_mode, mapName)
  end
  if self._bIsBoss then
    self._wtSOLActionFile:RefreshBossState()
  end
  local mapCfg = Facade.TableManager:GetRowByKey("MapConfig", tostring(mapId))
  local timeLimit = 100
  if not mapCfg then
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MapNotExist, mapId))
    logerror(StringUtil.SequentialFormat("[SandBoxMap] mapid:{0} not exist in MapConfig!", mapId))
  else
    timeLimit = mapCfg.MaxMatchDuration
  end
  local timeStr = TimeUtil.GetSecondsFormatMMSSStr(timeLimit)
  local level = Server.GameModeServer:GetUnlockLevelByMatchMode(matchMode)
  local costMoney = Server.GameModeServer:GetCostMoneyByMatchMode(matchMode, Module.SandBoxMap.Field:GetBossType())
  local skuItemId = Server.GameModeServer:GetSkuItemIdByMatchMode(matchMode, Module.SandBoxMap.Field:GetBossType())
  local equipPrice, equipPriceMax = Server.GameModeServer:GetMapEquipPrice(matchMode, Module.SandBoxMap.Field:GetBossType())
  self._wtSOLActionFile:RefreshInfo(bHighValue, equipPrice, timeStr, level, matchMode.add_member_type, costMoney, skuItemId, equipPriceMax)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 581-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:DrawLine]
StrategicSelectionSOLMainPanel.DrawLine = function(self, context, pointWiget)
  self._wtSOLActionFile:DrawLine(context, pointWiget)
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 585-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnLowValueBtnClicked]
StrategicSelectionSOLMainPanel.OnLowValueBtnClicked = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if self.curSelectMode == 1 then
    return
  end
  self:_selectLowValueMode()
  self:PlayChangeAnim()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 597-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnMiddleValueBtnClicked]
StrategicSelectionSOLMainPanel.OnMiddleValueBtnClicked = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if self.curSelectMode == 2 then
    return
  end
  self:_selectMiddleValueMode()
  self:PlayChangeAnim()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 609-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnHighValueBtnClicked]
StrategicSelectionSOLMainPanel.OnHighValueBtnClicked = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if self.curSelectMode == 3 then
    return
  end
  self:_selectHighValueMode()
  self:PlayChangeAnim()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 621-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:PlayChangeAnim]
StrategicSelectionSOLMainPanel.PlayChangeAnim = function(self)
  self._wtSOLActionFile:PlayChangeAnim()
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 626-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnPrevModeClicked]
StrategicSelectionSOLMainPanel.OnPrevModeClicked = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if self.currentSubMode == self._lowSubMode then
    return
  elseif self.currentSubMode == self._middleSubMode then
    if self.lowMatchModeInfo == nil and self.lowMatchModeInfoSingle == nil then
      return
    else
      self:_selectLowValueMode()
      self:PlayChangeAnim()
    end
  elseif self.currentSubMode == self._highSubMode then
    if self.middleMatchModeInfo == nil and self.middleMatchModeInfoSingle == nil then
      if self.lowMatchModeInfo == nil and self.lowMatchModeInfoSingle == nil then
        return
      else
        self:_selectLowValueMode()
        self:PlayChangeAnim()
      end
    else
      self:_selectMiddleValueMode()
      self:PlayChangeAnim()
    end
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 655-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:OnNextModeClicked]
StrategicSelectionSOLMainPanel.OnNextModeClicked = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if self.currentSubMode == self._highSubMode then
    return
  elseif self.currentSubMode == self._middleSubMode then
    if self.highMatchModeInfo == nil and self.highMatchModeInfoSingle == nil then
      return
    else
      self:_selectHighValueMode()
      self:PlayChangeAnim()
    end
  elseif self.currentSubMode == self._lowSubMode then
    if self.middleMatchModeInfo == nil and self.middleMatchModeInfoSingle == nil then
      if self.highMatchModeInfo == nil and self.highMatchModeInfoSingle == nil then
        return
      else
        self:_selectHighValueMode()
        self:PlayChangeAnim()
      end
    else
      self:_selectMiddleValueMode()
      self:PlayChangeAnim()
    end
  end
end

-- Original source @StrategicSelectionSOLMainPanel.lua, lines 685-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLMainPanel][string:FocusPanel]
StrategicSelectionSOLMainPanel.FocusPanel = function(self, bFocus)
  if not IsHD() then
    return
  end
  if self._wtSOLActionFile then
    self._wtSOLActionFile:FocusPanel(bFocus)
  end
end

return StrategicSelectionSOLMainPanel
