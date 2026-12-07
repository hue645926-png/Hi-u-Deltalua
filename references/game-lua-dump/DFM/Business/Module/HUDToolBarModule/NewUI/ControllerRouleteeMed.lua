-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed
-- Debug sources: @ControllerRouleteeMed.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControllerRouleteeMed = {}

-- Original source @ControllerRouleteeMed.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_RefreshByBatchMedItem].<upvalue:log>
ControllerRouleteeMed.RefreshByBatchMedItem = function(...)
  loginfo("[ControllerRouleteeMed]", ...)
end

-- Original source @ControllerRouleteeMed.lua, lines 31-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:Ctor]
ControllerRouleteeMed.Ctor = function(self)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_VehicleMode_Skill)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ContractAccess)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UnlockingView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_GuidedCruiseMissile)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ObserverMode)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Assassinate)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_WeaponInspect)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_GlobalHideAllHUD)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Controllable_BionicBird)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Controllable_BionicSpy)
  self.rouletteType = HUDToolBarConfig.ERouletteType.Med
  if DFHD_LUA == 1 and UDFMGameplayDelegates ~= nil and self.OnChangeRouletteHUDStateHandler == nil then
    print("[MedRoulette]", "Add OnChangeRouletteHUDStateHandler")
    local fOnChangeRouletteHUDState = CreateCallBack(self.HDTickRoulette, self)
    self.OnChangeRouletteHUDStateHandler = UDFMGameplayDelegates.Get(self.world).OnChangeRouletteHUDState:Add(fOnChangeRouletteHUDState)
  end
  self._wtRouletteMedBtn = self:Wnd("RouletteMedBtn", UIButton)
  self._WatchFightOffset = FVector2D(0, -160)
  if self.BPWatchFightOffset then
    self._WatchFightOffset = self.BPWatchFightOffset
  end
  self._bHasRouletteOpened = false
  self._GamepadFactor = 0
  HUDToolBarLogic.SetRouletteType(HUDToolBarConfig.ERouletteType.Med)
  self.hasConfirmShowSelf = false
end

-- Original source @ControllerRouleteeMed.lua, lines 81-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnDestroy]
ControllerRouleteeMed.OnDestroy = function(self)
  if DFHD_LUA == 1 and UDFMGameplayDelegates ~= nil and self.OnChangeRouletteHUDStateHandler ~= nil then
    print("[MedRoulette]", "Remove OnChangeRouletteHUDStateHandler")
    UDFMGameplayDelegates.Get(self.world).OnChangeRouletteHUDState:Remove(self.OnChangeRouletteHUDStateHandler)
    self.OnChangeRouletteHUDStateHandler = nil
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 93-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnOpen]
ControllerRouleteeMed.OnOpen = function(self)
  ControllerRouleteeBase.OnOpen(self)
  if not self.timerHandle then
    self.timerHandle = Timer.DelayCallSomeTimes(1, 0, self.Update, self)
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:Update]
ControllerRouleteeMed.Update = function(self, t)
end

-- Original source @ControllerRouleteeMed.lua, lines 106-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnClose]
ControllerRouleteeMed.OnClose = function(self)
  ControllerRouleteeBase.OnClose(self)
  if self.timerHandle then
    Timer.CancelDelay(self.timerHandle)
    self.timerHandle = nil
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_GetRootBtn]
ControllerRouleteeMed.GetRootBtn = function(self)
  return self._wtRouletteMedBtn
end

-- Original source @ControllerRouleteeMed.lua, lines 131-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:HDTickRoulette]
ControllerRouleteeMed.HDTickRoulette = function(self, RouletteType, bOpen, bWannaUseRouletteProps, PressedCountSec)
  if not self.bEnableTick then
    return reply
  end
  if RouletteType ~= 1 then
    return
  end
  if not self:_CheckShouldTriggerRoulette() then
    self:_HandleClickLogic()
    return
  end
  self.ViewportSize = UWidgetLayoutLibrary.GetViewportSize(self.world)
  self.ViewportScale = UWidgetLayoutLibrary.GetViewportScale(self.world)
  self.ScreenCenter = FVector2D(0, 0)
  self.ScreenCenter.X = self.ViewportSize.X // 2
  self.ScreenCenter.Y = self.ViewportSize.Y // 2
  self.MouseLoc = UWidgetLayoutLibrary.GetMousePositionOnViewport(self.world) * self.ViewportScale
  self._innerRadius = math.clamp(self.InnerRadiusPerc, 0, 1) * math.min(self.ViewportSize.X, self.ViewportSize.Y) / 2
  self._outerRadius = math.clamp(self.OuterRadiusPerc, 0, 1) * math.min(self.ViewportSize.X, self.ViewportSize.Y) / 2
  self._outerRadius = math.max(self._outerRadius, self._innerRadius)
  if self.bDebugInEditor and IsInEditor() then
    HUDToolBarLogic.UpdateRoulettePanelDebug(self.MouseLoc / self.ViewportScale, self._innerRadius, self._outerRadius, bOpen)
  end
  local curInputType
  if IsHD() then
    curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
  end
  if bOpen then
    if self._bInDragState then
      self._bHasRouletteOpened = true
      if IsHD() and curInputType == EGPInputType.Gamepad then
        local tolerance = 1.0E-6
        local dirVector = self._roulettleStickOffset:GetSafeNormal(tolerance)
        self._GamepadFactor = 1.0
        HUDToolBarLogic.NotifyPalettePanel(dirVector, self._GamepadFactor)
      else
        local diffVector = self.MouseLoc - self.ScreenCenter
        local distance = diffVector:Size()
        local dirVector = diffVector:GetSafeNormal(1.0E-6)
        local NormalizedCursorPosition = self.ScreenCenter
        if distance > self._outerRadius then
          NormalizedCursorPosition = NormalizedCursorPosition + dirVector * self._outerRadius
          distance = self._outerRadius
        end
        if distance < self._innerRadius then
          NormalizedCursorPosition = NormalizedCursorPosition + dirVector * self._innerRadius
          distance = self._innerRadius
        end
        if NormalizedCursorPosition ~= self.ScreenCenter then
          NormalizedCursorPosition.X = math.floor(NormalizedCursorPosition.X)
          NormalizedCursorPosition.Y = math.floor(NormalizedCursorPosition.Y)
          self.localCtrl:SetMouseLocation(NormalizedCursorPosition.X, NormalizedCursorPosition.Y)
          self.MouseLoc = NormalizedCursorPosition
        end
        HUDToolBarLogic.NotifyPalettePanel(dirVector, distance / self._innerRadius)
      end
    elseif PressedCountSec >= self.TimeNeededPressToShowRoulette then
      self:_PrepareGeometryData()
      self:_ToggleDragState(true)
      local index, dirVector = HUDToolBarLogic.GetPalettePanelCurSelectedIndexHD(HUDToolBarConfig.ERouletteType.Med)
      local ratio = self._outerRadius * self.ShowMouseRatio + self._innerRadius * (1 - self.ShowMouseRatio)
      local CursorPosition = self.ScreenCenter + dirVector * ratio
      CursorPosition.X = math.floor(CursorPosition.X)
      CursorPosition.Y = math.floor(CursorPosition.Y)
      self.localCtrl:SetMouseLocation(CursorPosition.X, CursorPosition.Y)
      self.MouseLoc = CursorPosition
    end
  else
    self:_ToggleDragState(false)
    local bIsPanelNotified = false
    if IsHD() and curInputType == EGPInputType.Gamepad and self._bHasRouletteOpened then
      bIsPanelNotified = true
      if 0 < self._GamepadFactor and bWannaUseRouletteProps then
        HUDToolBarLogic.NotifyPalettePanelSearchDone()
      else
        HUDToolBarLogic.NotifyPanelWithoutUsing()
      end
    end
    if not bIsPanelNotified then
      if bWannaUseRouletteProps then
        HUDToolBarLogic.NotifyPalettePanelSearchDone()
      else
        HUDToolBarLogic.NotifyPanelWithoutUsing()
      end
    end
    self._bHasRouletteOpened = false
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 263-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:Imp_OnStartLocalFocus]
ControllerRouleteeMed.Imp_OnStartLocalFocus = function(self, character)
  local bIsLiveSpectating = UGPBattleFieldSystem.Get(GetWorld()).bIsLiveSpectating
  Module.HUDToolBar.Field.bIsLiveSpectating = bIsLiveSpectating
  if isvalid(self._useItemMgr) and self._OnCurrentRouleteeSelectItemChangeHandle then
    self._useItemMgr.OnRouleteeSelectItemChange:Remove(self._OnCurrentRouleteeSelectItemChangeHandle)
    self._OnCurrentRouleteeSelectItemChangeHandle = nil
  end
  log("ControllerRouleteeMed Imp_OnStartLocalFocus ", bIsLiveSpectating)
  if bIsLiveSpectating and DFHD_LUA == 1 then
    self:InitWithSpectating(character)
    if isvalid(self._wtRouletteMedBtn) and self._wtRouletteMedBtn.SetRenderTranslation then
      self._wtRouletteMedBtn:SetRenderTranslation(self._WatchFightOffset)
    end
    self._cacheChar = character
  else
    if isvalid(self._wtRouletteMedBtn) and self._wtRouletteMedBtn.SetRenderTranslation then
      self._wtRouletteMedBtn:SetRenderTranslation(FVector2D(0, 0))
    end
    if isvalid(self._cacheChar) then
      local useItemMgr = UInventoryUseItemManager.Get(self._cacheChar)
      if useItemMgr and isvalid(self._OnItemHealthRecommendStateChangeHandle) then
        useItemMgr.OnItemHealthRecommendIdChange:Remove(self._OnItemHealthRecommendStateChangeHandle)
        self._OnItemHealthRecommendStateChangeHandle = nil
      end
      Module.HUDToolBar.Field:UnbindCharacterDirtyDelegates()
    end
    self._cacheChar = character
    if character then
      local useItemMgr = UInventoryUseItemManager.Get(character)
      if useItemMgr then
        self._OnItemHealthRecommendStateChangeHandle = useItemMgr.OnItemHealthRecommendIdChange:Add(HUDToolBarLogic._OnItemHealthRecommendStateChange)
      end
      Module.HUDToolBar.Field:BindCharacterDirtyDelegates(character)
    end
    HUDToolBarLogic.OnPlayerItemsFetched()
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 307-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:InitWithSpectating]
ControllerRouleteeMed.InitWithSpectating = function(self, character)
  log("ControllerRouleteeMed InitWithSpectating ")
  if isvalid(character) then
    self._useItemMgr = UInventoryUseItemManager.Get(character)
    if isvalid(self._useItemMgr) then
      log("ControllerRouleteeMed InitWithSpectating ", self._useItemMgr.CurrentRouleteeSelectItemInfo)
      self:OnRouleteeSelectItemChange(self._useItemMgr.CurrentRouleteeSelectItemInfo)
      self._OnCurrentRouleteeSelectItemChangeHandle = self._useItemMgr.OnRouleteeSelectItemChange:Add(CreateCPlusCallBack(self.OnRouleteeSelectItemChange, self))
    end
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 321-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnRouleteeSelectItemChange]
ControllerRouleteeMed.OnRouleteeSelectItemChange = function(self, RepData)
  local medkitItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
  if medkitItemWrap ~= nil and medkitItemWrap.gid == RepData.ItemGid then
    medkitItemWrap:InitByLiveSpectating(RepData)
  else
    local itemWrap = RouleteeItemWrap:NewIns()
    itemWrap:InitByLiveSpectating(RepData)
    medkitItemWrap = itemWrap
  end
  log("OnRouleteeSelectItemChange RepData " .. RepData.ItemGid)
  Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(medkitItemWrap)
end

-- Original source @ControllerRouleteeMed.lua, lines 334-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_InitLuaEvents]
ControllerRouleteeMed.InitLuaEvents = function(self)
  ControllerRouleteeBase._InitLuaEvents(self)
  self:AddLuaEvent(HUDToolBarConfig.Events.evtOnSelectMedItemWrapChanged, self._InternalRefresh, self)
  self:AddLuaEvent(HUDToolBarConfig.Events.evtOnRefreshMedItemWrap, self._InternalRefresh, self)
end

-- Original source @ControllerRouleteeMed.lua, lines 342-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnShowBegin]
ControllerRouleteeMed.OnShowBegin = function(self)
  if DFHD_LUA == 1 then
    if UDFMGameplayDelegates ~= nil then
      if self.OnProcessMedRouletteOperationXHandler == nil then
        local fOnRouletteStickOffsetX = CreateCallBack(self._HandleProcessMedRouletteOperationX, self)
        self.OnProcessMedRouletteOperationXHandler = UDFMGameplayDelegates.Get(self.world).OnProcessMedRouletteOperationX:Add(fOnRouletteStickOffsetX)
      end
      if self.OnProcessMedRouletteOperationYHandler == nil then
        local fOnRouletteStickOffsetY = CreateCallBack(self._HandleProcessMedRouletteOperationY, self)
        UDFMGameplayDelegates.Get(self.world).OnProcessMedRouletteOperationY:Add(fOnRouletteStickOffsetY)
      end
    end
    self._roulettleStickOffset = FVector2D(0, 0)
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 358-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnHideBegin]
ControllerRouleteeMed.OnHideBegin = function(self)
  if DFHD_LUA == 1 and UDFMGameplayDelegates ~= nil then
    if self.OnProcessMedRouletteOperationXHandler ~= nil then
      UDFMGameplayDelegates.Get(self.world).OnProcessMedRouletteOperationX:Remove(self.OnProcessMedRouletteOperationXHandler)
      self.OnProcessMedRouletteOperationXHandler = nil
    end
    if self.OnProcessMedRouletteOperationYHandler ~= nil then
      UDFMGameplayDelegates.Get(self.world).OnProcessMedRouletteOperationY:Remove(self.OnProcessMedRouletteOperationYHandler)
      self.OnProcessMedRouletteOperationYHandler = nil
    end
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 377-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:OnShow]
ControllerRouleteeMed.OnShow = function(self)
  log("ControllerRouleteeMed OnShow")
  local bIsLiveSpectating = UGPBattleFieldSystem.Get(GetWorld()).bIsLiveSpectating
  log("ControllerRouleteeMed OnShow ", bIsLiveSpectating)
  if bIsLiveSpectating and DFHD_LUA == 1 then
    self:InitWithSpectating(self._cacheChar)
    if isvalid(self._wtRouletteMedBtn) and self._wtRouletteMedBtn.SetRenderTranslation then
      self._wtRouletteMedBtn:SetRenderTranslation(self._WatchFightOffset)
    end
  elseif isvalid(self._wtRouletteMedBtn) and self._wtRouletteMedBtn.SetRenderTranslation then
    self._wtRouletteMedBtn:SetRenderTranslation(FVector2D(0, 0))
  end
  ControllerRouleteeBase.OnShow(self)
  if self.hasConfirmShowSelf == false then
    self.hasConfirmShowSelf = true
    Timer.DelayCall(2, function()
      self:HideSelf()
      self:ShowSelf()
    end, self)
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 405-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_InternalRefresh]
ControllerRouleteeMed.InternalRefresh = function(self)
  ControllerRouleteeBase._InternalRefresh(self)
  log("ControllerRouleteeMed _InternalRefresh")
  local medkitItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
  if medkitItemWrap then
    local bValid = medkitItemWrap:CheckIsValid()
    log("ControllerRouleteeMed _InternalRefresh ,current ", medkitItemWrap.id, " ", bValid)
  end
  if medkitItemWrap and medkitItemWrap:CheckIsValid() then
    if medkitItemWrap:IsEmpty() then
      log("ControllerRouleteeMed _RefreshEmpty1")
      self:_RefreshEmpty()
    elseif medkitItemWrap:IsNormalItem() then
      log("ControllerRouleteeMed RefreshByMedItem")
      self:_RefreshByMedItem(medkitItemWrap:GetNormalItem())
    elseif medkitItemWrap:IsBatchItem() then
      self:_RefreshByBatchMedItem(medkitItemWrap)
    else
      log("ControllerRouleteeMed _RefreshEmpty3")
      self:_RefreshEmpty()
    end
  else
    log("ControllerRouleteeMed _RefreshEmpty4")
    self:_RefreshEmpty()
  end
  self:PlayWidgetAnim(self.WBP_ControllerRouletteMed_in)
  self:PlayWidgetAnim(self.WBP_ControllerRouletteMed_use, 0, EUMGSequencePlayMode.Forward, 1, true)
end

-- Original source @ControllerRouleteeMed.lua, lines 436-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_RefreshByMedItem]
ControllerRouleteeMed.RefreshByMedItem = function(self, item)
  if self.id ~= item.id then
    if self.id ~= nil and self.id ~= 0 then
      self:StartItemRecommendGuide()
    end
    self.id = item.id
    self._wtItemIcon:SelfHitTestInvisible()
    RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  end
  if DFHD_LUA == 1 then
    self._wtNoItemIcon:Collapsed()
  end
  self:_RefreshCommonInfo(item)
end

-- Original source @ControllerRouleteeMed.lua, lines 453-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_RefreshByBatchMedItem]
ControllerRouleteeMed.RefreshByBatchMedItem__L453_477 = function(self, itemWrap)
  local allMatchItems = itemWrap:GetAllMatchItems()
  if #allMatchItems == 0 then
    if DFHD_LUA == 1 then
      self._wtNoItemIcon:SelfHitTestInvisible()
    end
    self._wtItemIcon:Collapsed()
    self._wtItemInfoPanel:Collapsed()
    self._wtMaxNum:Collapsed()
    log("ControllerRouleteeMed _RefreshByBatchMedItem _wtItemIcon Collapsed")
  else
    if DFHD_LUA == 1 then
      self._wtNoItemIcon:Collapsed()
    end
    self._wtItemInfoPanel:SelfHitTestInvisible()
    self._wtItemIcon:SelfHitTestInvisible()
    local item = allMatchItems[1]
    RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
    self:StartItemRecommendGuide()
    self._wtCurNum:SetText(tostring(itemWrap.num))
    self._wtMaxNum:Collapsed()
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 480-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_RefreshCommonInfo]
ControllerRouleteeMed.RefreshCommonInfo = function(self, item)
  log("ControllerRouleteeMed _RefreshCommonInfo")
  local num = item.num
  local bIsDurabilityItem = false
  local curDurability, maxDurability = 0, 0
  local helathFeature = item:GetFeature(EFeatureType.Health)
  if helathFeature then
    curDurability = helathFeature:GetDurabilityCurValue()
    maxDurability = helathFeature:GetDurabilityMaxValue()
    bIsDurabilityItem = helathFeature.isDurabilityItem
  end
  self._wtItemIcon:SelfHitTestInvisible()
  if bIsDurabilityItem then
    self._wtItemInfoPanel:SelfHitTestInvisible()
    self._wtCurNum:SetText(tostring(curDurability))
    self._wtMaxNum:Collapsed()
  elseif 0 < num then
    self._wtMaxNum:Collapsed()
    self._wtCurNum:SetText(tostring(num))
  else
    self._wtItemInfoPanel:Collapsed()
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 507-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_HandleClickLogic]
ControllerRouleteeMed.HandleClickLogic = function(self)
  log("_HandleClickLogic")
  if self.bCanClickRouletee == true then
    local medkitItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
    HUDToolBarLogic.DoUseItemWrap(medkitItemWrap)
  end
end

-- Original source @ControllerRouleteeMed.lua, lines 517-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:StartItemRecommendGuide]
ControllerRouleteeMed.StartItemRecommendGuide = function(self)
  if InGameController:Get():IsMPMode() then
    return
  end
  self:BP_PlayHintAnim()
end

-- Original source @ControllerRouleteeMed.lua, lines 542-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_HandleProcessMedRouletteOperationX]
ControllerRouleteeMed.HandleProcessMedRouletteOperationX = function(self, offsetValue)
  self._roulettleStickOffset.X = offsetValue
end

-- Original source @ControllerRouleteeMed.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeMed][string:_HandleProcessMedRouletteOperationY]
ControllerRouleteeMed.HandleProcessMedRouletteOperationY = function(self, offsetValue)
  self._roulettleStickOffset.Y = offsetValue
end

return ControllerRouleteeMed
