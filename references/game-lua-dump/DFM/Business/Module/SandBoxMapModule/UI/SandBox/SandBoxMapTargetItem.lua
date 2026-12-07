-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem
-- Debug sources: @SandBoxMapTargetItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapTargetItem = {}

-- Original source @SandBoxMapTargetItem.lua, lines 19-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:Ctor]
SandBoxMapTargetItem.Ctor = function(self)
  self._wtModeCanvas = self:Wnd("DFCanvasPanel_161", UITextBlock)
  self._wtName = self:Wnd("Text_Title", UITextBlock)
  self._wtModeIconPanel = self:Wnd("DFSizeBox_0", UIImage)
  self._wtModeIcon = self:Wnd("DFImage", UIImage)
  self._wtModeIcon:SelfHitTestInvisible()
  self._wtClickBtn = self:Wnd("DFButton_2", UIButton)
  self._wtClickBtn:Event("OnClicked", self.OnClickBtnClick, self)
  if IsHD() then
    self._wtClickBtn:Event("OnHovered", self._OnClickHovered, self)
    self._wtClickBtn:Event("OnUnhovered", self._OnClickUnhovered, self)
  end
  self._wtDownloadRoot = self:Wnd("Panel_Download", UIWidgetBase)
  self._wtLockTipText = self:Wnd("Text_Time", UITextBlock)
  self._wtAnchorIcon = self:Wnd("DFImage_144", UIImage)
  self._wtFloodImage = self:Wnd("MI_UI_StrategicSelection_Scenario_022", UIWidgetBase)
  self._bLocked = true
  self.bNeedUpdateDownload = false
  self._modeType = Module.SandBoxMap.Config.EModeType.None
  self._bNeedHide = false
  if IsHD() then
    self:Event("OnMouseEnterEvent", self._PlayNormalAnimationGamepad, self)
    self:Event("OnMouseLeaveEvent", self._StopNormalAnimationGamepad, self)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:StopSelectedAnim]
SandBoxMapTargetItem.StopSelectedAnim = function(self)
  loginfo("[SandBoxMapTargetItem] StopSelectedAnim!", self._targetIndex)
  if IsHD() then
    self._IsClicked = false
  end
  self:PlaySelectedOutAnim()
end

-- Original source @SandBoxMapTargetItem.lua, lines 65-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlaySelectedAnim]
SandBoxMapTargetItem.PlaySelectedAnim = function(self)
  loginfo("[SandBoxMapTargetItem] PlaySelectedAnim!", self._targetIndex)
  if IsHD() then
    self._IsClicked = true
  end
  if not self:IsLocked() then
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in)
    end
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop)
    end
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    if self._worldEntCfg and self._worldEntCfg.GameRuleType ~= MatchGameRule.SafehouseGameRule then
      self:ShowTOD(true)
    end
  end
  self:ShowAnchorIcon()
end

-- Original source @SandBoxMapTargetItem.lua, lines 89-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlaySelectedOutAnim]
SandBoxMapTargetItem.PlaySelectedOutAnim = function(self)
  local bNeedPlayOut = false
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in) then
    bNeedPlayOut = true
    self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in)
  end
  if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop) then
    bNeedPlayOut = true
    self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop)
  end
  if bNeedPlayOut then
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayHighlightAnim]
SandBoxMapTargetItem.PlayHighlightAnim = function(self)
  if not self._bIsBoss then
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_qh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayGuideAnim]
SandBoxMapTargetItem.PlayGuideAnim = function(self)
  self:PlayAnimation(self.Beginner_Guide_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if WidgetUtil.IsGamepad() then
    Module.SandBoxMap.Config.evtOnPlayGuideAnimChanged:Invoke(true, self._targetIndex)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 118-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:StopGuideAnim]
SandBoxMapTargetItem.StopGuideAnim = function(self)
  if self:IsAnimationPlaying(self.Beginner_Guide_in) then
    self:StopAnimation(self.Beginner_Guide_in)
  end
  if self:IsAnimationPlaying(self.Beginner_Guide_loop) then
    self:StopAnimation(self.Beginner_Guide_loop)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 130-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:Init]
SandBoxMapTargetItem.Init = function(self, worldEntCfg, targetIndex)
  self._worldEntCfg = worldEntCfg
  self._targetIndex = targetIndex
  self:SetCppValue("Group", targetIndex - 1)
  self._pointState = Module.SandBoxMap.Config.EPointState.Highlight
  self._modeDiffculty = Module.SandBoxMap.Config.EModeDiffculty.Simple
  self._bIsNight = false
  self._bIsFlood = false
  self._bIsPoison = false
  self._bIsBoss = false
  self._bGrey = nil
  local bhasMode = false
  local bHide = Module.SandBoxMap.Field:CheckGroupIsHide(targetIndex - 1)
  if self._worldEntCfg then
    if self._worldEntCfg.GameRuleType == MatchGameRule.SafehouseGameRule then
      self._modeType = Module.SandBoxMap.Config.EModeType.SafeHouse
    elseif self._worldEntCfg.GameRuleType == MatchGameRule.SOLGameRule then
      self._modeType = Module.SandBoxMap.Config.EModeType.SOL
    elseif self._worldEntCfg.GameRuleType == MatchGameRule.RaidGameRule or self._worldEntCfg.GameRuleType == MatchGameRule.PVERaidGameRule then
      self._modeType = Module.SandBoxMap.Config.EModeType.Raid
    end
    bhasMode = Server.GameModeServer:CheckHasModeByEntranceId(worldEntCfg.EntranceIdx)
    self._bNeedHide = not bhasMode and bHide
  else
    self._bNeedHide = true
  end
  if self._bNeedHide then
    if bHide then
      logerror("[SandBoxMapTargetItem] entrance has hide!", targetIndex - 1, worldEntCfg and worldEntCfg.EntranceIdx)
    end
    if not bhasMode then
      logerror("[SandBoxMapTargetItem] entrance has no dada!", targetIndex - 1, worldEntCfg and worldEntCfg.EntranceIdx)
    end
    self:Collapsed()
    return
  else
    self:Visible()
  end
  self:AddLuaEvent(Module.SandBoxMap.Config.evtRefreshTODInfo, self.RefreshTOD, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtMapDownloadStateMaybeChanged, self.RefreshDownloadState, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnSelectSubMode, self.OnSelectMode, self)
  self:ShowTOD(false)
  self:RefreshLockState()
  local mapId = tonumber(worldEntCfg.MapID)
  if not self:IsLocked() then
    if mapId == 19 then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLForrest, self._wtClickBtn)
    elseif mapId == 22 then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLBigBa, self._wtClickBtn)
    elseif mapId == 39 then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLSpaceCenter, self._wtClickBtn)
    end
  end
  self:CheckDownloadInfo()
end

-- Original source @SandBoxMapTargetItem.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckIsHide]
SandBoxMapTargetItem.CheckIsHide = function(self)
  return self._bNeedHide
end

-- Original source @SandBoxMapTargetItem.lua, lines 204-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetMapName]
SandBoxMapTargetItem.SetMapName = function(self)
  local name = self._worldEntCfg.EntranceMainName
  local matchModeId = Server.GameModeServer:GetMatchModeIdByEntranceId(self._worldEntCfg.EntranceIdx)
  if matchModeId ~= 0 then
    name = Module.GameMode:GetShortMapNameByMatchModeId(matchModeId)
  end
  self._wtName:SetText(name)
  self._wtModeIcon:AsyncSetImagePath(Module.SandBoxMap.Config.SandBoxMapTargetIcon, false)
  self:RefreshStyle()
end

-- Original source @SandBoxMapTargetItem.lua, lines 217-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckDownloadInfo]
SandBoxMapTargetItem.CheckDownloadInfo = function(self)
  local mapId = tonumber(self._worldEntCfg.MapID)
  local needDownlaod = false
  if mapId ~= 0 and self:IsLocked() == false and Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(tostring(mapId))
    local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName)
    if bDownloaded == false then
      needDownlaod = true
      self.ModuleKey = moduleName
      self.bNeedUpdateDownload = true
      self:RefreshDownloadState()
    end
  end
  if needDownlaod == true then
    self._wtDownloadRoot:SelfHitTestInvisible()
  else
    self._wtDownloadRoot:Collapsed()
    self:StopDownLoadLoopAnim()
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayEnterAnimation]
SandBoxMapTargetItem.PlayEnterAnimation = function(self)
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapTargetItem.lua, lines 245-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayFloodAnimation]
SandBoxMapTargetItem.PlayFloodAnimation = function(self)
  self._wtFloodImage:SelfHitTestInvisible()
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_flooding, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:BP_SetFlooding(true)
end

-- Original source @SandBoxMapTargetItem.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:StopFloodAnimation]
SandBoxMapTargetItem.StopFloodAnimation = function(self)
  self._wtFloodImage:Collapsed()
  self:BP_SetFlooding(false)
end

-- Original source @SandBoxMapTargetItem.lua, lines 256-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:OnAnimFinished]
SandBoxMapTargetItem.OnAnimFinished = function(self, anim)
  if anim == self.WBP_StrategicSelection_Scenario_Item_Unlock then
    Module.SandBoxMap.Config.evtOnUnlockAnimFinished:Invoke(Module.SandBoxMap.Field:GetNextPlayUnlockAnimId())
    self:CheckDownloadInfo()
  elseif anim == self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in then
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  elseif anim == self.Type0_Type2 then
    self:SetType(2)
  elseif anim == self.Type2_Type0 then
    self:SetType(0)
  elseif anim == self.Type3_Type4 then
    self:SetType(4)
  elseif anim == self.Type4_Type3 then
    self:SetType(3)
  elseif anim == self.Beginner_Guide_in then
    self:PlayAnimation(self.Beginner_Guide_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 277-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayDownLoadLoopAnim]
SandBoxMapTargetItem.PlayDownLoadLoopAnim = function(self)
  if not self:IsAnimationPlaying(self.DownloadLoop) then
    self:PlayAnimation(self.DownloadLoop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 283-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:StopDownLoadLoopAnim]
SandBoxMapTargetItem.StopDownLoadLoopAnim = function(self)
  if self:IsAnimationPlaying(self.DownloadLoop) then
    self:StopAnimation(self.DownloadLoop)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 289-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:PlayUnlockAnim]
SandBoxMapTargetItem.PlayUnlockAnim = function(self)
  loginfo("[SandBoxMapTargetItem] play unlock anim：", self._targetIndex)
  self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_Unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapTargetItem.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:GetEntranceIdx]
SandBoxMapTargetItem.GetEntranceIdx = function(self)
  return self._worldEntCfg.EntranceIdx
end

-- Original source @SandBoxMapTargetItem.lua, lines 303-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:OnDownloadBtnClick]
SandBoxMapTargetItem.OnDownloadBtnClick = function(self)
  loginfo("ClickDownLoad")
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading == true then
    Module.ExpansionPackCoordinator:PauseByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 2, 2)
  else
    Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 2)
  end
  self:RefreshDownloadState()
end

-- Original source @SandBoxMapTargetItem.lua, lines 324-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshDownloadState]
SandBoxMapTargetItem.RefreshDownloadState = function(self)
  if self.ModuleKey == nil then
    self.bNeedUpdateDownload = false
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    self:StopDownLoadLoopAnim()
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading then
    self:PlayDownLoadLoopAnim()
  else
    self:StopDownLoadLoopAnim()
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 346-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:UnInit]
SandBoxMapTargetItem.UnInit = function(self)
  if self._bNeedHide then
    return
  end
  self:Reset()
  self:StopDownLoadLoopAnim()
  local mapId = tonumber(self._worldEntCfg.MapID)
  if mapId == 19 then
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLForrest)
  elseif mapId == 22 then
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLBigBa)
  elseif mapId == 39 then
    Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxySandBoxSOLSpaceCenter)
  end
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtRefreshTODInfo)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtMapDownloadStateMaybeChanged)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnSelectSubMode)
end

-- Original source @SandBoxMapTargetItem.lua, lines 366-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshLockState]
SandBoxMapTargetItem.RefreshLockState = function(self)
  if self._bNeedHide then
    return
  end
  if SandBoxMapUtil.IsTargetPointLocked(self._worldEntCfg, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss) then
    self:SetLockState()
  elseif Module.SandBoxMap.Field:CheckHadPlayUnlockAnim(self._worldEntCfg.EntranceIdx) == 1 then
    self:SetUnlockState()
  else
    loginfo("[SandBoxMapTargetItem] need play unlock anim:", self._targetIndex, self._worldEntCfg.EntranceIdx)
    Module.SandBoxMap.Field:AddPlayUnlockAnimList(self._worldEntCfg.EntranceIdx)
    self:SetLockState(true)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 383-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetLockState]
SandBoxMapTargetItem.SetLockState = function(self, bHideLockText)
  loginfo("[SandBoxMapTargetItem] SetLockState:", self._targetIndex)
  bHideLockText = setdefault(bHideLockText, false)
  if bHideLockText then
    self._wtLockTipText:Collapsed()
  else
    self:SetPointLockText()
  end
  self:SetLocked(true)
  self:RefreshType()
end

-- Original source @SandBoxMapTargetItem.lua, lines 395-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetUnlockState]
SandBoxMapTargetItem.SetUnlockState = function(self)
  loginfo("[SandBoxMapTargetItem] SetUnLockState:", self._targetIndex)
  self:SetLocked(false)
  self:RefreshType()
end

-- Original source @SandBoxMapTargetItem.lua, lines 401-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckFirstPlayUnLockAnim]
SandBoxMapTargetItem.CheckFirstPlayUnLockAnim = function(self)
  local tipRecordServer = Server.TipsRecordServer
  local data = tipRecordServer:GetArray(tipRecordServer.keys.StrategicSelectionUnlockAnim)
  if data == nil then
    return 0
  end
  for i, value in pairs(data) do
    if value == self._worldEntCfg.EntranceIdx then
      return 1
    end
  end
  return 0
end

-- Original source @SandBoxMapTargetItem.lua, lines 416-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:OnClickBtnClick]
SandBoxMapTargetItem.OnClickBtnClick = function(self)
  Module.SandBoxMap.Config.evtCheckSOLTipIsOnOpen:Invoke()
  if not Module.SandBoxMap.Field:GetEnableLineTrace() then
    return
  end
  if self._targetIndex - 1 == Module.SandBoxMap.Field:GetSelectGroup() then
    return
  end
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    logerror("SandBoxMapTargetItem:OnClickBtnClick return by is started")
    return
  end
  if self._bNeedHide then
    return
  end
  if self._worldEntCfg.GameRuleType == MatchGameRule.RaidGameRule or self._worldEntCfg.GameRuleType == MatchGameRule.PVERaidGameRule then
    if Server.GameModeServer:CheckRaidIsAllClose() then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
      if Module.SandBoxMap.Field:GetJumpMapId() ~= -1 then
        Module.SandBoxMap.Field:SetJumpMapId(-1)
      end
      return
    end
  elseif self._worldEntCfg.GameRuleType == MatchGameRule.SOLGameRule and not Server.GameModeServer:CheckHasAnyModeByEntranceId(self._worldEntCfg.EntranceIdx, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss) then
    if self:CheckPointHasSOL() then
      self:UpdateModeType(Module.SandBoxMap.Config.EModeType.SOL)
    elseif self:CheckPointHasNight() then
      self:UpdateModeType(Module.SandBoxMap.Config.EModeType.Night)
    elseif self:CheckPointHasFlood() then
      self:UpdateModeType(Module.SandBoxMap.Config.EModeType.Flood)
    elseif self:CheckPointHasPoison() then
      self:UpdateModeType(Module.SandBoxMap.Config.EModeType.Poison)
    elseif self:CheckPointHasBoss() then
      self:UpdateModeType(Module.SandBoxMap.Config.EModeType.Boss)
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
      if Module.SandBoxMap.Field:GetJumpMapId() ~= -1 then
        Module.SandBoxMap.Field:SetJumpMapId(-1)
      end
      return
    end
  end
  Module.SandBoxMap.Config.evtClickSandBoxTarget:Invoke(self._targetIndex)
end

-- Original source @SandBoxMapTargetItem.lua, lines 467-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:_OnClickHovered]
SandBoxMapTargetItem.OnClickHovered = function(self)
  if self._targetIndex - 1 == Module.SandBoxMap.Field:GetSelectGroup() then
    return
  end
  self._wtModeCanvas:SetRenderScale(FVector2D(1.15, 1.15))
end

-- Original source @SandBoxMapTargetItem.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:_OnClickUnhovered]
SandBoxMapTargetItem.OnClickUnhovered = function(self)
  self._wtModeCanvas:SetRenderScale(FVector2D(1, 1))
end

-- Original source @SandBoxMapTargetItem.lua, lines 479-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:Reset]
SandBoxMapTargetItem.Reset = function(self, bCanPlayAnim)
  loginfo("[SandBoxMapTargetItem] Reset!", bCanPlayAnim)
  bCanPlayAnim = setdefault(bCanPlayAnim, true)
  self._IsClicked = false
  if bCanPlayAnim or not WidgetUtil.IsGamepad() then
    self:StopSelectedAnim()
  else
    self:_PlayNormalAnimationGamepad()
  end
  self:SetLocked(SandBoxMapUtil.IsTargetPointLocked(self._worldEntCfg, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss))
  self:SetNormal(true)
  self:RefreshDownloadState()
  self:ShowTOD(false)
  self:ShowAnchorIcon(false)
end

-- Original source @SandBoxMapTargetItem.lua, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetLocked]
SandBoxMapTargetItem.SetLocked = function(self, bLocked)
  self._bLocked = bLocked
end

-- Original source @SandBoxMapTargetItem.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:IsLocked]
SandBoxMapTargetItem.IsLocked = function(self)
  return self._bLocked
end

-- Original source @SandBoxMapTargetItem.lua, lines 503-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:ShowTOD]
SandBoxMapTargetItem.ShowTOD = function(self, bShow)
  self._showTOD = bShow
  if bShow then
  else
    self:SetMapName()
  end
  self:RefreshStyle()
end

-- Original source @SandBoxMapTargetItem.lua, lines 514-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshTOD]
SandBoxMapTargetItem.RefreshTOD = function(self, entranceIdx, submode, multiType)
  if self._worldEntCfg.EntranceIdx ~= entranceIdx then
    return
  end
  self.multiType = multiType
  self.currentSubMode = submode
  local bLocked = SandBoxMapUtil.CheckTargetModeIsLocked(self._worldEntCfg, submode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  self._matchModeInfo = Server.GameModeServer:GetMatchModeInfoByIDAndSubMode(self._worldEntCfg.EntranceIdx, submode, multiType, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if self._matchModeInfo then
    local todId = self._matchModeInfo.tod_info.tod_id
    todId = todId == 0 and 2 or todId
    todId = tostring(todId)
    self.todCfg = Facade.TableManager:GetRowByKey("TODConfig", todId)
    if self.todCfg then
      self._wtModeIcon:AsyncSetImagePath(string.format("PaperSprite'%s'", tostring(self.todCfg.WeatherIconPath)), false)
    else
      logerror(string.format("[SandBoxMapTargetItem]todcfg not exist,id=%s,submode=%s,multiType=%s,todid=%s", self._worldEntCfg.EntranceIdx, submode, multiType, todId))
    end
    self:UpdateTOD()
  else
    logerror(string.format("[SandBoxMapTargetItem]_matchModeInfo not exist,id=%s,submode=%s,multiType=%s", self._worldEntCfg.EntranceIdx, submode, multiType))
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 548-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:UpdateTOD]
SandBoxMapTargetItem.UpdateTOD = function(self)
  if not self.todCfg then
    return
  end
  if not self._matchModeInfo then
    return
  end
  if self._matchModeInfo.tod_info.tod_id ~= 0 and Facade.ClockManager:GetLocalTimestamp() > self._matchModeInfo.tod_info.tod_end_timestamp then
    Server.GameModeServer:SendPrepareMapBoard()
  end
  if self._showTOD then
    local timeMin = self._matchModeInfo.hour * 60 + self._matchModeInfo.min
    local timePassSec = math.floor(Facade.ClockManager:GetLocalTimestamp() - self._matchModeInfo.cur_timestamp)
    local timePassMin = timePassSec * self._matchModeInfo.time_rate // 60
    timeMin = timeMin + timePassMin
    timeMin = timeMin % 1440
    local hour = timeMin // 60
    local min = timeMin % 60
    self._wtName:SetText(string.format("%02d:%02d", hour, min))
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 577-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetOpacity]
SandBoxMapTargetItem.SetOpacity = function(self, bOpacity)
  if self:IsLocked() then
    return
  end
  if bOpacity then
    self:SetRenderOpacity(1)
  else
    self:SetRenderOpacity(0.7)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 589-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshTODTip]
SandBoxMapTargetItem.RefreshTODTip = function(self)
  if self._worldEntCfg and self.currentSubMode then
    self:RefreshTOD(self._worldEntCfg.EntranceIdx, self.currentSubMode, self.multiType)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 595-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetPointLockText]
SandBoxMapTargetItem.SetPointLockText = function(self)
  local lockReason = SandBoxMapUtil.GetTargetPointLockReasonWithoutSubmode(self._worldEntCfg, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
  if lockReason == MapBoardLockReason.MapLockByLevel then
    local level = SandBoxMapUtil.GetPointUnlockLevelWithoutSubmode(self._worldEntCfg, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
    self._wtLockTipText:SetText(string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, level))
  elseif lockReason == MapBoardLockReason.MapLockByOpenTime then
    local startTime = Server.GameModeServer:GetUnlockTimeStringByPointId(self._worldEntCfg.EntranceIdx, self._bIsNight, self._bIsFlood, self._bIsPoison, self._bIsBoss)
    self._wtLockTipText:SetText(startTime)
  else
    self._wtLockTipText:SetText(Module.SandBoxMap.Config.Loc.MapNotOpen)
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 610-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:UpdateDownloadInfo]
SandBoxMapTargetItem.UpdateDownloadInfo = function(self, dt)
  if self.bNeedUpdateDownload == false then
    return
  end
  if self._bNeedHide then
    return
  end
  self:RefreshDownloadState()
end

-- Original source @SandBoxMapTargetItem.lua, lines 622-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:GetModeType]
SandBoxMapTargetItem.GetModeType = function(self)
  return self._modeType
end

-- Original source @SandBoxMapTargetItem.lua, lines 626-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:UpdateModeType]
SandBoxMapTargetItem.UpdateModeType = function(self, modeType)
  self._modeType = modeType
  if modeType == Module.SandBoxMap.Config.EModeType.Night then
    self._bIsNight = true
  else
    self._bIsNight = false
  end
  if modeType == Module.SandBoxMap.Config.EModeType.Flood then
    self._bIsFlood = true
  else
    self._bIsFlood = false
  end
  if modeType == Module.SandBoxMap.Config.EModeType.Poison then
    self._bIsPoison = true
  else
    self._bIsPoison = false
  end
  self._bIsBoss = modeType == Module.SandBoxMap.Config.EModeType.Boss
  self:RefreshLockState()
end

-- Original source @SandBoxMapTargetItem.lua, lines 647-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckPointHasSOL]
SandBoxMapTargetItem.CheckPointHasSOL = function(self)
  return self._worldEntCfg and Server.GameModeServer:CheckHasNormalSOLModeByEntranceId(self._worldEntCfg.EntranceIdx) or false
end

-- Original source @SandBoxMapTargetItem.lua, lines 651-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckPointHasNight]
SandBoxMapTargetItem.CheckPointHasNight = function(self)
  return self._worldEntCfg and Server.GameModeServer:CheckHasNightModeByEntranceId(self._worldEntCfg.EntranceIdx) or false
end

-- Original source @SandBoxMapTargetItem.lua, lines 655-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckPointHasFlood]
SandBoxMapTargetItem.CheckPointHasFlood = function(self)
  return self._worldEntCfg and Server.GameModeServer:CheckHasFloodModeByEntranceId(self._worldEntCfg.EntranceIdx) or false
end

-- Original source @SandBoxMapTargetItem.lua, lines 659-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckPointHasPoison]
SandBoxMapTargetItem.CheckPointHasPoison = function(self)
  return self._worldEntCfg and Server.GameModeServer:CheckHasPoisonModeByEntranceId(self._worldEntCfg.EntranceIdx) or false
end

-- Original source @SandBoxMapTargetItem.lua, lines 663-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:CheckPointHasBoss]
SandBoxMapTargetItem.CheckPointHasBoss = function(self)
  return self._worldEntCfg and Server.GameModeServer:CheckHasBossModeByEntranceId(self._worldEntCfg.EntranceIdx) or false
end

-- Original source @SandBoxMapTargetItem.lua, lines 670-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetGrey]
SandBoxMapTargetItem.SetGrey = function(self, bGrey, bPlayHighlightAnim)
  bPlayHighlightAnim = setdefault(bPlayHighlightAnim, false)
  local bPlayFadeAnim = false
  local config = Module.SandBoxMap.Config
  if self._bGrey == bGrey then
    bPlayFadeAnim = false
  else
    bPlayFadeAnim = true
  end
  self._bGrey = bGrey
  if bGrey then
    self._pointState = config.EPointState.Grey
  else
    self._pointState = config.EPointState.Highlight
    if bPlayHighlightAnim then
      self:PlayHighlightAnim()
    end
  end
  self:RefreshType(bPlayFadeAnim)
end

-- Original source @SandBoxMapTargetItem.lua, lines 692-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SelectSubMode]
SandBoxMapTargetItem.SelectSubMode = function(self, subMode)
  local config = Module.SandBoxMap.Config
  if self:GetModeType() == config.EModeType.SOL then
    if subMode == MatchSubMode.SOLPMC then
      self._modeDiffculty = config.EModeDiffculty.Simple
    elseif subMode == MatchSubMode.HighYieldSOLPMC then
      self._modeDiffculty = config.EModeDiffculty.Normal
    else
      self._modeDiffculty = config.EModeDiffculty.Hard
    end
  elseif self:GetModeType() == config.EModeType.Raid then
    if subMode == MatchSubMode.RaidSimple then
      self._modeDiffculty = config.EModeDiffculty.Simple
    elseif subMode == MatchSubMode.RaidNormal then
      self._modeDiffculty = config.EModeDiffculty.Normal
    else
      self._modeDiffculty = config.EModeDiffculty.Hard
    end
  end
  self:RefreshType()
end

-- Original source @SandBoxMapTargetItem.lua, lines 714-750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:OnSelectMode]
SandBoxMapTargetItem.OnSelectMode = function(self, entranceIdx, bNormal, bLocked, bCanPlayAnim)
  if self._worldEntCfg.EntranceIdx ~= entranceIdx then
    return
  end
  loginfo("[SandBoxMapTargetItem] OnSelectMode!", bNormal)
  bCanPlayAnim = setdefault(bCanPlayAnim, true)
  if bLocked ~= nil then
    self:SetLocked(bLocked)
  end
  local config = Module.SandBoxMap.Config
  if self:GetModeType() == config.EModeType.Flood then
    bNormal = true
  end
  self:SetNormal(bNormal)
  if bNormal then
    if bCanPlayAnim then
      if not self:IsLocked() then
        self:PlaySelectedAnim()
      elseif not WidgetUtil.IsGamepad() then
        self:StopSelectedAnim()
      end
    end
  elseif bCanPlayAnim then
    if not self:IsLocked() then
      self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_hong, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      self:PlaySelectedAnim()
    elseif not WidgetUtil.IsGamepad() then
      self:StopSelectedAnim()
    end
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 753-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:SetNormal]
SandBoxMapTargetItem.SetNormal = function(self, bNormal)
  local config = Module.SandBoxMap.Config
  if bNormal then
    self._modeDiffculty = config.EModeDiffculty.Simple
  else
    self._modeDiffculty = config.EModeDiffculty.Normal
  end
  self:RefreshType()
end

-- Original source @SandBoxMapTargetItem.lua, lines 763-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshType]
SandBoxMapTargetItem.RefreshType = function(self, bPlayAnim)
  bPlayAnim = setdefault(bPlayAnim, false)
  local config = Module.SandBoxMap.Config
  if self:IsLocked() then
    if self._pointState == config.EPointState.Highlight then
      if bPlayAnim then
        self:PlayAnimation(self.Type4_Type3, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      else
        self:SetType(3)
      end
    elseif bPlayAnim then
      self:PlayAnimation(self.Type3_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:SetType(4)
    end
  elseif self._pointState == config.EPointState.Highlight then
    if self._modeDiffculty == config.EModeDiffculty.Simple then
      if bPlayAnim then
        self:PlayAnimation(self.Type2_Type0, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      else
        self:SetType(0)
      end
    else
      self:SetType(1)
    end
  elseif bPlayAnim then
    self:PlayAnimation(self.Type0_Type2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:SetType(2)
  end
  self:RefreshStyle()
end

-- Original source @SandBoxMapTargetItem.lua, lines 800-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:RefreshStyle]
SandBoxMapTargetItem.RefreshStyle = function(self)
  if self._showTOD then
    self._wtModeIconPanel:SelfHitTestInvisible()
    self._wtDownloadRoot:Collapsed()
  else
    self._wtModeIconPanel:Collapsed()
    if not self:IsLocked() and self.bNeedUpdateDownload then
      self._wtDownloadRoot:SelfHitTestInvisible()
    else
      self._wtDownloadRoot:Collapsed()
    end
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 833-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:GetAnchorIcon]
SandBoxMapTargetItem.GetAnchorIcon = function(self)
  return self._wtAnchorIcon
end

-- Original source @SandBoxMapTargetItem.lua, lines 837-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:ShowAnchorIcon]
SandBoxMapTargetItem.ShowAnchorIcon = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtAnchorIcon:SelfHitTestInvisible()
  else
    self._wtAnchorIcon:Collapsed()
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 847-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:_PlayNormalAnimationGamepad]
SandBoxMapTargetItem.PlayNormalAnimationGamepad = function(self)
  if not IsHD() then
    return
  end
  if WidgetUtil.IsGamepad() then
    loginfo("[SandBoxMapTargetItem] _PlayNormalAnimationGamepad!", self._targetIndex)
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in)
    end
    if self:IsAnimationPlaying(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop) then
      self:StopAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_loop)
    end
    self:PlayAnimation(self.WBP_StrategicSelection_Scenario_Item_xuanzhong_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self:_OnClickHovered()
  end
end

-- Original source @SandBoxMapTargetItem.lua, lines 865-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTargetItem][string:_StopNormalAnimationGamepad]
SandBoxMapTargetItem.StopNormalAnimationGamepad = function(self)
  if not IsHD() then
    return
  end
  if not self._IsClicked then
    loginfo("[SandBoxMapTargetItem] _StopNormalAnimationGamepad!", self._targetIndex)
    self:StopSelectedAnim()
    self:_OnClickUnhovered()
  end
end

return SandBoxMapTargetItem
