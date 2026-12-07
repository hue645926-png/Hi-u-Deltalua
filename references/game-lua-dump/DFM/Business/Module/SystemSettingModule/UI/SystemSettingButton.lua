-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton
-- Debug sources: @SystemSettingButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingButton = {}

-- Original source @SystemSettingButton.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnClose].<upvalue:log>
SystemSettingButton.OnClose = function(...)
  loginfo("[SystemSettingButton]", ...)
end

-- Original source @SystemSettingButton.lua, lines 25-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:Ctor]
SystemSettingButton.Ctor = function(self)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PrepareTime)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_CutScene)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Operating3DUI)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RescueSomeOne)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLQuestOperation)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_OpenMap)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_CodedLockView)
  if DFHD_LUA == 1 then
    self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Redeploy)
  end
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_KillerMark)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_BattleScoreDetails)
  self._wtBtnSetting = self:Wnd("SettingDragBtn", UIButton)
  self._wtBtnSetting:Event("OnPressed", self._OnSettingBtnClick, self)
  self._wtBtnSetting:Event("OnReleased", self._OnSettingBtnPress, self)
  self._wtBtnSetting:OverLoadSound(DFMAudioRes.UISetting)
  self._wtBtnType = self:Wnd("WBP_ControllerButtonType", UIButton)
end

-- Original source @SystemSettingButton.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:Destroy]
SystemSettingButton.Destroy = function(self)
  self:UnRegisterCppSubSystemDelegate()
end

-- Original source @SystemSettingButton.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:_OnSettingBtnClick]
SystemSettingButton.OnSettingBtnClick = function(self)
  self._wtBtnType:SetCppValue("Type", 1)
  self._wtBtnType:Set_Type()
end

-- Original source @SystemSettingButton.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:_OnSettingBtnPress]
SystemSettingButton.OnSettingBtnPress = function(self)
  self._wtBtnType:SetCppValue("Type", 0)
  self._wtBtnType:Set_Type()
  Module.SystemSetting.ShowSystemSettingMainView()
end

-- Original source @SystemSettingButton.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnOpen]
SystemSettingButton.OnOpen = function(self)
  self._wtBtnType:Set_Type()
  self:RegisterCppSubSystemDelegate()
end

-- Original source @SystemSettingButton.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnShow]
SystemSettingButton.OnShow = function(self)
  self:AddAdaptTimer()
end

-- Original source @SystemSettingButton.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnHide]
SystemSettingButton.OnHide = function(self)
  self:RemoveResidualAdaptTimer()
end

-- Original source @SystemSettingButton.lua, lines 82-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:RemoveResidualAdaptTimer]
SystemSettingButton.RemoveResidualAdaptTimer = function(self)
  if self._mTestAdaptTimer then
    self._mTestAdaptTimer:Stop()
    self._mTestAdaptTimer:Release()
    self._mTestAdaptTimer = nil
  end
end

-- Original source @SystemSettingButton.lua, lines 90-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:AddAdaptTimer]
SystemSettingButton.AddAdaptTimer = function(self)
  self:RemoveResidualAdaptTimer()

  local function TimeArrive()
    self:TestAdapt()
  end

  self._mTestAdaptTimer = Timer:NewIns(0.04, 1)
  self._mTestAdaptTimer:AddListener(TimeArrive)
  self._mTestAdaptTimer:Start()
end

-- Original source @SystemSettingButton.lua, lines 103-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:TestAdapt]
SystemSettingButton.TestAdapt = function(self)
  local dragBtnGeometry = self._wtBtnSetting:GetCachedGeometry()
  if not dragBtnGeometry then
    return
  end
  local dragBtnAbsolutePos = dragBtnGeometry:GetAbsolutePosition()
  local dragBtnSize = dragBtnGeometry:GetAbsoluteSize()
  if dragBtnAbsolutePos.X == 0 and dragBtnAbsolutePos.Y == 0 then
    return
  end
  local viewportSize = UE.WidgetLayoutLibrary.GetViewportSize(GetGameInstance())
  local shouldAdapt = dragBtnAbsolutePos.X + dragBtnSize.X < 0 or dragBtnAbsolutePos.X > viewportSize.X or 0 > dragBtnAbsolutePos.Y + dragBtnSize.Y or dragBtnAbsolutePos.Y > viewportSize.Y
  if shouldAdapt then
    local gameInst = GetGameInstance()
    local CustomInfo = UMobileCustomLayoutDataCenter.Get():GetDefaultLayoutInfoByName("SOLLayout", "SettingDragBtn")
    self._wtBtnSetting:SetAdaptOffset(CustomInfo.Offset)
    self._wtBtnSetting:SetAnchor(CustomInfo.AnchorIndex)
  elseif self:isPartiallyVisible(dragBtnAbsolutePos.X, dragBtnAbsolutePos.Y, dragBtnSize.X, dragBtnSize.Y, viewportSize.X, viewportSize.Y) then
    local gameInst = GetGameInstance()
    local CustomInfo = UMobileCustomLayoutDataCenter.Get():GetDefaultLayoutInfoByName("SOLLayout", "SettingDragBtn")
    self._wtBtnSetting:SetAdaptOffset(CustomInfo.Offset)
    self._wtBtnSetting:SetAnchor(CustomInfo.AnchorIndex)
  end
end

-- Original source @SystemSettingButton.lua, lines 138-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:isPartiallyVisible]
SystemSettingButton.isPartiallyVisible = function(self, widgetX, widgetY, widgetWidth, widgetHeight, viewportWidth, viewportHeight)
  local widgetX2 = widgetX + widgetWidth
  local widgetY2 = widgetY + widgetHeight
  local intersectLeft = math.max(widgetX, 0)
  local intersectRight = math.min(widgetX2, viewportWidth)
  local intersectTop = math.max(widgetY, 0)
  local intersectBottom = math.min(widgetY2, viewportHeight)
  if intersectLeft < intersectRight and intersectTop < intersectBottom then
    local isFullyVisible = 0 <= widgetX and 0 <= widgetY and viewportWidth >= widgetX2 and viewportHeight >= widgetY2
    return not isFullyVisible
  end
  return false
end

-- Original source @SystemSettingButton.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:RegisterCppSubSystemDelegate]
SystemSettingButton.RegisterCppSubSystemDelegate = function(self)
  UDFMGameplayDelegates.Get(GetWorld()).OnInHighView:Add(self.OnInHighView, self)
  UDFMGameplayDelegates.Get(GetWorld()).OnShowLandingAc:Add(self.OnShowLandingAc, self)
end

-- Original source @SystemSettingButton.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnInHighView]
SystemSettingButton.OnInHighView = function(self)
  self:ChangePos(true)
end

-- Original source @SystemSettingButton.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnShowLandingAc]
SystemSettingButton.OnShowLandingAc = function(self, AnimDuration)
  self:ChangePos(false)
end

-- Original source @SystemSettingButton.lua, lines 176-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:ChangePos]
SystemSettingButton.ChangePos = function(self, showRedeployType)
  if DFHD_LUA == 1 then
    return
  end
  if showRedeployType then
    if self.MainScreenPos == nil and self.MainScreenAnchor == nil then
      self.MainScreenPos = self._wtBtnSetting.Slot:GetPosition()
      self.MainScreenAnchor = self._wtBtnSetting.Slot:GetAnchors()
      self:SetPositionType(1)
    end
  elseif self.MainScreenPos ~= nil and self.MainScreenAnchor ~= nil then
    self:SetPositionType(0)
    self._wtBtnSetting.Slot:SetPosition(self.MainScreenPos)
    self._wtBtnSetting.Slot:SetAnchors(self.MainScreenAnchor)
    self.MainScreenPos = nil
    self.MainScreenAnchor = nil
  end
end

-- Original source @SystemSettingButton.lua, lines 202-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:UnRegisterCppSubSystemDelegate]
SystemSettingButton.UnRegisterCppSubSystemDelegate = function(self)
  if isvalid(UDFMGameplayDelegates) then
    UDFMGameplayDelegates.Get(GetWorld()).OnInHighView:Remove(self.OnInHighView, self)
    UDFMGameplayDelegates.Get(GetWorld()).OnShowLandingAc:Remove(self.OnShowLandingAc, self)
  end
end

-- Original source @SystemSettingButton.lua, lines 211-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingButton][string:OnClose]
SystemSettingButton.OnClose__L211_219 = function(self)
  self:UnRegisterCppSubSystemDelegate()
  local world = GetWorld()
  if isinvalid(world) then
    log("UnRegisterDelegate isinvalid(world) return")
    return
  end
end

return SystemSettingButton
