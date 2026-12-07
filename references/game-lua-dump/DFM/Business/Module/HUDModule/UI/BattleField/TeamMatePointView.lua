-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView
-- Debug sources: @TeamMatePointView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamMatePointView = {}

-- Original source @TeamMatePointView.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnHide].<upvalue:log>
TeamMatePointView.OnHide = function(...)
  loginfo("[TeamMatePointView]", ...)
end

-- Original source @TeamMatePointView.lua, lines 27-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:Ctor]
TeamMatePointView.Ctor = function(self)
  loginfo("[killydu]", "TeamMatePointView:Ctor")
  self._TIMER_UPDATE_INTERVAL = 1.0
  self:_InitInVisibleGameHudState()
  self:BindWidget()
  self.ConfigBattlingKeepShowTime = 1
  self.BattlingKeepShowTime = 0
end

-- Original source @TeamMatePointView.lua, lines 48-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:BindWidget]
TeamMatePointView.BindWidget = function(self)
  self.canvasPanel = self:Wnd("RootCanvasPanel", UIWidgetBase)
  self.selectButton = self:Wnd("SelectButton", UIButton)
  self.backLight = self:Wnd("WBP_Marker_Map_CouldSelected", UIWidgetBase)
  self.wbpSelect = self:Wnd("WBP_Select", UIWidgetBase)
  self.armsImage = self:Wnd("DFMImage", UIImage)
  if self.wbpSelect then
    self.selectAnim = self.wbpSelect.SelectAnim
    self.unSelectAnim = self.wbpSelect.SelectToUnselect
  end
  self.selectButton:Event("OnClicked", self.OnSelectedPassToDeployPointPanel, self)
end

-- Original source @TeamMatePointView.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnOpen]
TeamMatePointView.OnOpen = function(self)
  self:SetRootZOrder(false)
end

-- Original source @TeamMatePointView.lua, lines 71-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnShow]
TeamMatePointView.OnShow = function(self)
  loginfo("[killydu] OnShow!!! ")
  if self.wbpSelect then
    self.wbpSelect:Hidden()
  end
  if self:CanBeClicked() then
    self.backLight:SelfHitTestInvisible()
  else
    self.backLight:Hidden()
  end
  self.armsImage:Visible()
  self.BattlingKeepShowTime = 0
  self:_InitTimers()
end

-- Original source @TeamMatePointView.lua, lines 92-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoAddSelectQuad]
TeamMatePointView.DoAddSelectQuad = function(self, redeployPointSelectQuad)
  log("DoAddSelectQuad!!! ")
  self.canvasPanel:AddChild(redeployPointSelectQuad)
  redeployPointSelectQuad.Slot:SetZOrder(BreakthroughConfig.ZOrderInsideRedeployMarker.SelectQuad)
  self.RedeployPointSelectQuad = redeployPointSelectQuad
  if redeployPointSelectQuad then
    redeployPointSelectQuad:SetPlayerName(self.TeamPlayerName)
    redeployPointSelectQuad:SetShowType(1)
  end
end

-- Original source @TeamMatePointView.lua, lines 109-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoRemoveSelectQuad]
TeamMatePointView.DoRemoveSelectQuad = function(self, redeployPointSelectQuad)
  log("DoRemoveSelectQuad!!! ")
  if isinvalid(redeployPointSelectQuad) then
    log("DoRemoveSelectQuad redeployPointSelectQuad is invalid!!! ")
    return
  end
  if self.RedeployPointSelectQuad ~= redeployPointSelectQuad then
    log("DoRemoveSelectQuad self.RedeployPointSelectQuad~=redeployPointSelectQuad!!! ")
    return
  end
  self.RedeployPointSelectQuad = nil
  local redeployPointSelectQuad = redeployPointSelectQuad
  if redeployPointSelectQuad then
    log("DoRemoveSelectQuad redeployPointSelectQuad: ", redeployPointSelectQuad)
    redeployPointSelectQuad:SetShowType(0)
  end
  self:SetBeSelected(false)
  if self:CanBeClicked() then
    log("DoRemoveSelectQuad self:CanBeClicked()!!! ")
    self.backLight:SelfHitTestInvisible()
  else
    self.backLight:Hidden()
  end
  self:SetRootZOrder(false)
end

-- Original source @TeamMatePointView.lua, lines 143-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoReturnInfoInQuadList]
TeamMatePointView.DoReturnInfoInQuadList = function(self)
  local armIconPath = UBattleFieldUtil.GetArmsIcon(GetWorld(), self.PlayerIndex)
  local infoInQuadList = {
    ReDeployPointPanel = self.DeployPointPanel,
    MarkerWidget = self,
    IconType = 7,
    IconPath = nil,
    SecondIconPath = armIconPath,
    Name = self.TeamPlayerName,
    Selected = false
  }
  return infoInQuadList
end

-- Original source @TeamMatePointView.lua, lines 160-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoReturnCanBeClick]
TeamMatePointView.DoReturnCanBeClick = function(self)
  log("DoReturnCanBeClick!!! ")
  if not self:CanBeClicked() then
    log("DoReturnCanBeClick not self:CanBeClicked()!!! ")
    return false
  end
  if true == self.BeSelected then
    log("DoReturnCanBeClick seclected!!! ")
    return false
  end
  log("DoReturnCanBeClick 1")
  return true
end

-- Original source @TeamMatePointView.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoReturnRedeployMarkerType]
TeamMatePointView.DoReturnRedeployMarkerType = function(self)
  return BreakthroughConfig.RedeployMarkerType.TeammatePoint
end

-- Original source @TeamMatePointView.lua, lines 184-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:DoReturnReDeployAutoSelectPriority]
TeamMatePointView.DoReturnReDeployAutoSelectPriority = function(self)
  log("[captainchen] DoReturnReDeployAutoSelectPriority ")
  return BreakthroughConfig.RedeployAutoSelectPriority.TeammatePoint
end

-- Original source @TeamMatePointView.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnClose]
TeamMatePointView.OnClose = function(self)
  loginfo("[killydu] TeamMatePointView OnClose!!! ")
end

-- Original source @TeamMatePointView.lua, lines 196-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:MarkPanelCheckCanSelect]
TeamMatePointView.MarkPanelCheckCanSelect = function(self)
  log("MarkPanelCheckCanSelect!!! ")
  if not self:CanBeClicked() then
    log("MarkPanelCheckCanSelect not self:CanBeClicked()!!! ")
    return false
  end
  if true == self.BeSelected then
    log("MarkPanelCheckCanSelect seclected!!! ")
    return false
  end
  log("MarkPanelCheckCanSelect 1")
  return true
end

-- Original source @TeamMatePointView.lua, lines 213-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnSelectedPassToDeployPointPanel]
TeamMatePointView.OnSelectedPassToDeployPointPanel = function(self)
  log("TeamMatePointView TeamMatePointView:OnSelectedPassToDeployPointPanel")
  self.DeployPointPanel:MarkerBeClicked(self)
end

-- Original source @TeamMatePointView.lua, lines 221-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnMarkPanelDispatchSelected]
TeamMatePointView.OnMarkPanelDispatchSelected = function(self)
  logerror("[killydu] TeamMatePointView OnMarkPanelDispatchSelected!!! ")
  if not self:CanBeClicked() then
    logerror("[killydu] TeamMatePointView  not self:CanBeClicked()!!! ")
    return false
  end
  if true == self.BeSelected then
    logerror("[killydu] seclected!!! ")
    return false
  end
  self:SetBeSelected(true)
  if self.wbpSelect then
    self.wbpSelect:Visible()
  end
  self.backLight:Hidden()
  logerror("[killydu] TeamMatePointView OnMarkPanelDispatchSelected!!! ")
  if self.wbpSelect then
    self.wbpSelect:StopAllAnimations()
    self.wbpSelect:PlayAnimation(self.selectAnim, 0.0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self:Selected(self)
  self:SetRootZOrder(true)
  return true
end

-- Original source @TeamMatePointView.lua, lines 249-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:_InitInVisibleGameHudState]
TeamMatePointView.InitInVisibleGameHudState = function(self)
  loginfo("[killydu]", "TeamMatePointView:_InitInVisibleGameHudState")
  local invisibleStates = {
    EGameHUDState.GHS_OpenMap,
    EGameHUDState.GHS_Dying,
    EGameHUDState.GHS_PrepareTime,
    EGameHUDState.GHS_DriveVehicle,
    EGameHUDState.GHS_CutScene,
    EGameHUDState.GHS_RescueSomeOne,
    EGameHUDState.GHS_OB,
    EGameHUDState.GHS_UseTelescope
  }
  for Key = 1, #invisibleStates do
    self:AddStateToInVisibleGameHudState(invisibleStates[Key])
  end
  self:AddStateToVisibleGameHudState(EGameHUDState.GHS_RedeployView)
end

-- Original source @TeamMatePointView.lua, lines 269-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:_InitTimers]
TeamMatePointView.InitTimers = function(self)
  log("TeamMatePointView:_InitTimers!!! ")
  self:_RemoveTimers()
  self._timerHandle_UpdateTime = Timer:NewIns(self._TIMER_UPDATE_INTERVAL, 0)
  self._timerHandle_UpdateTime:AddListener(self.RefreshTime, self)
  self._timerHandle_UpdateTime:Start()
end

-- Original source @TeamMatePointView.lua, lines 278-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:_RemoveTimers]
TeamMatePointView.RemoveTimers = function(self)
  log("TeamMatePointView:_RemoveTimers!!! ")
  if self._timerHandle_UpdateTime then
    self._timerHandle_UpdateTime:Release()
    self._timerHandle_UpdateTime = nil
  end
end

-- Original source @TeamMatePointView.lua, lines 287-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:RefreshTime]
TeamMatePointView.RefreshTime = function(self)
  local IsBattling = self.IsBattling
  log("RefreshTime IsBattling: ", IsBattling)
  if IsBattling then
    self.BattlingKeepShowTime = self.ConfigBattlingKeepShowTime
  else
    self.BattlingKeepShowTime = self.BattlingKeepShowTime - self._TIMER_UPDATE_INTERVAL
    if self.BattlingKeepShowTime > 0 then
      IsBattling = true
    end
  end
  if self.RedeployPointSelectQuad then
    log("RefreshTime self.RedeployPointSelectQuad: ", self.RedeployPointSelectQuad)
    self.RedeployPointSelectQuad:SetInBattle(IsBattling)
    local zOrder = self.RedeployPointSelectQuad.Slot:GetZOrder()
    if IsBattling then
      if zOrder ~= BreakthroughConfig.ZOrderInsideRedeployMarker.Top then
        self.RedeployPointSelectQuad.Slot:SetZOrder(BreakthroughConfig.ZOrderInsideRedeployMarker.Top)
      end
    elseif zOrder ~= BreakthroughConfig.ZOrderInsideRedeployMarker.SelectQuad then
      self.RedeployPointSelectQuad.Slot:SetZOrder(BreakthroughConfig.ZOrderInsideRedeployMarker.SelectQuad)
    end
    self.backLight:Hidden()
    BattlefieldConfig.Event.evtRedeployTeammatePointIsBattling:Invoke(IsBattling)
  else
    log("RefreshTime self.RedeployPointSelectQuad is nil!!! ")
    if self:CanBeClicked() and IsBattling == false then
      self.backLight:SelfHitTestInvisible()
    else
      self.backLight:Hidden()
    end
  end
end

-- Original source @TeamMatePointView.lua, lines 333-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.BattleField.TeamMatePointView][string:OnHide]
TeamMatePointView.OnHide__L333_337 = function(self)
  log("TeamMatePointView OnHide!!! ")
  self:SetBeSelected(false)
  self:_RemoveTimers()
end

return TeamMatePointView
