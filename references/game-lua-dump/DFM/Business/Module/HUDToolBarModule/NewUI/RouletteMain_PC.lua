-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC
-- Debug sources: @RouletteMain_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RouletteMain_PC = {}

-- Original source @RouletteMain_PC.lua, lines 63-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:Ctor]
RouletteMain_PC.Ctor = function(self)
  self.rouletteType = HUDToolBarConfig.ERouletteType.None
  self._itemWrapData = {}
  self:InitItemWrapData()
  self._lastSelectedIndex = -1
  self._curSelectedIndex = -1
  self._lastFrameFactor = 0
  if DFHD_LUA == 1 then
    self._curMedSelectedIndex = 0
    self._wtRotateIcon_2 = self:Wnd("wtRotateIcon_2", UIImage)
    self._wtDebugMouseImg = self:Wnd("DFImage_DebugMouse", UIImage)
    self._wtConfimKeyIconBox = self:Wnd("WBP_CommonKeyIconBox_Confirm", UIWidgetBase)
  end
  self._wtRotateIcon_1 = self:Wnd("wtRotateIcon_1", UIImage)
  self._wtRouletteRootList = {}
  self._wtRouletteItemBgList = {}
  self._wtRouletteTextList = {}
  self:InitRouletteSectionsWidgets()
  self._wtCenterText = self:Wnd("wtCenterText", UITextBlock)
  if DFHD_LUA ~= 1 then
    self._wtSubText = self:Wnd("wtSubText", UITextBlock)
    self._moveIcon = self:Wnd("wtMoveIcon", UIImage)
  else
    self._wtSubText = self:Wnd("wtCenterText_1", UITextBlock)
  end
  self._wtCenterText:SetText("")
  self._wtSubText:SetText("")
  self:_InitHUDState()
  self:AddLuaEvent(HUDToolBarConfig.Events.evtOnSelectMedItemWrapChanged, self._SyncMedItemWrapSelected, self)
  if UDFMGameplayDelegates ~= nil then
    self._fOnSOLSettlementFirstUIShow = CreateCallBack(self.OnSOLSettlementFirstUIShow, self)
    self._OnSOLSettlementFirstUIShowHandler = UDFMGameplayDelegates.Get(GetWorld()).OnSOLSettlementFirstUIShow:Add(self._fOnSOLSettlementFirstUIShow)
  end
  if UGPGameplayDelegates ~= nil then
    self._fOnClientSelfDied = CreateCallBack(self.OnClientSelfDied, self)
    self._OnClientSelfDiedHandler = UGPGameplayDelegates.Get(GetWorld()).OnClientSelfDied:Add(self._fOnClientSelfDied)
  end
  if UHUDStateManager ~= nil and self.OnHudStateAddedHandler == nil then
    local fOnHudStateChanged = CreateCallBack(self.OnHudStateAdded, self)
    self.OnHudStateAddedHandler = UHUDStateManager.Get(self).OnGameHUDStateAdded:Add(fOnHudStateChanged)
  end
  self.InvisibleFocusHUDState = {
    GameHUDState.GHS_MarkingRoulette,
    GameHUDState.GHS_CommercializationRoulette,
    GameHUDState.GHS_AmmoRoulette,
    GameHUDState.GHS_MPRankRoulette,
    GameHUDState.GHS_WeaponScopeRoulette,
    GameHUDState.GHS_SkillInspect,
    GameHUDState.GHS_WeaponInspect,
    GameHUDState.GHS_RealOpenBag,
    GameHUDState.GHS_RealOpenLoot,
    GameHUDState.GHS_CutScene,
    GameHUDState.GHS_GlobalHideAllHUD
  }
end

-- Original source @RouletteMain_PC.lua, lines 139-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:InitItemWrapData]
RouletteMain_PC.InitItemWrapData = function(self)
  for i = 1, RouletteMain.MAX_ROULETTE_NUM do
    local newItemWrap = RouletteItemWrap:NewIns()
    self._itemWrapData[i] = newItemWrap
  end
end

-- Original source @RouletteMain_PC.lua, lines 146-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:InitRouletteSectionsWidgets]
RouletteMain_PC.InitRouletteSectionsWidgets = function(self)
  if DFHD_LUA == 1 then
    self._wtRouletteItemIconList = {}
  end
  local bgPrefix = "wtRouletteItemBg_"
  local textPrefix = "wtRouletteText_"
  local rootPrefix = "wtRouletteText_"
  if DFHD_LUA == 1 then
    rootPrefix = "wtRouletteItemRoot_"
  end
  for i = 1, RouletteMain.MAX_ROULETTE_NUM do
    self._wtRouletteRootList[i] = self:Wnd(rootPrefix .. tostring(i), UIWidgetBase)
    self._wtRouletteItemBgList[i] = self:Wnd(bgPrefix .. tostring(i), UIWidgetBase)
    if DFHD_LUA == 1 then
      self._wtRouletteTextList[i] = self:Wnd(textPrefix .. tostring(i), RouletteText_PC)
      self._wtRouletteItemIconList[i] = self:Wnd("wtRouletteItemIcon_" .. tostring(i), UIImage)
    else
      local widget = self[textPrefix .. tostring(i)]
      self._wtRouletteTextList[i] = RouletteText:NewOn(widget)
    end
  end
  for i = 1, RouletteMain.MAX_ROULETTE_NUM do
    self:_SetItemWrapAtIndex(i)
  end
end

-- Original source @RouletteMain_PC.lua, lines 175-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnHudStateAdded]
RouletteMain_PC.OnHudStateAdded = function(self, State)
  for _, v in ipairs(self.InvisibleFocusHUDState) do
    if v == State then
      self:Super().Hide(self)
      break
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnSOLSettlementFirstUIShow]
RouletteMain_PC.OnSOLSettlementFirstUIShow = function(self)
  self:Hide()
end

-- Original source @RouletteMain_PC.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnClientSelfDied]
RouletteMain_PC.OnClientSelfDied = function(self)
  print("RouletteMain:OnClientSelfDied()")
  self:Hide()
end

-- Original source @RouletteMain_PC.lua, lines 202-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnDestroy]
RouletteMain_PC.OnDestroy = function(self)
  UDFMGameplayDelegates.Get(GetWorld()).OnSOLSettlementFirstUIShow:Remove(self._OnSOLSettlementFirstUIShowHandler)
  UGPGameplayDelegates.Get(GetWorld()).OnClientSelfDied:Remove(self._OnClientSelfDiedHandler)
end

-- Original source @RouletteMain_PC.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnClose]
RouletteMain_PC.OnClose = function(self)
end

-- Original source @RouletteMain_PC.lua, lines 218-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnShowBegin]
RouletteMain_PC.OnShowBegin = function(self)
  if IsHD() then
    if self._OnNotifyInputTypeChangedHandle == nil then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    end
    self:_OnInputTypeChanged(UGPInputHelper.GetCurrentInputType(GetGameInstance()))
  end
end

-- Original source @RouletteMain_PC.lua, lines 229-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnShow]
RouletteMain_PC.OnShow = function(self)
  local medItemsInOrder = HUDToolBarLogic.GetMedItemsInOrder()
  if #medItemsInOrder <= 0 then
    self:Hide()
    return
  end
  self:_PrepareItemWrapData()
  if self.rouletteType == HUDToolBarConfig.ERouletteType.Med then
    self:_SyncMedItemWrapSelected()
  end
  self:_InternalRefresh()
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if isvalid(hudStateManager) then
    hudStateManager:AddState(EGameHUDState.GHS_MedicRoulette, false)
  end
end

-- Original source @RouletteMain_PC.lua, lines 250-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnHideBegin]
RouletteMain_PC.OnHideBegin = function(self)
  if IsHD() and self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @RouletteMain_PC.lua, lines 260-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnHide]
RouletteMain_PC.OnHide = function(self)
  local localPC = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local inputMgr = localPC.GPInputManager
  inputMgr:OnInputCancelRoulette()
  self._lastSelectedIndex = -1
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if isvalid(hudStateManager) then
    hudStateManager:RemoveState(EGameHUDState.GHS_MedicRoulette, false)
  end
end

-- Original source @RouletteMain_PC.lua, lines 277-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:OnAnimFinished]
RouletteMain_PC.OnAnimFinished = function(self, anim)
  if anim == self.NewAnimation_out then
  end
end

-- Original source @RouletteMain_PC.lua, lines 290-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:AnimShow]
RouletteMain_PC.AnimShow = function(self)
  self:Show()
  self:PlayWidgetAnim(self.NewAnimation_in)
  HUDToolBarConfig.Events.evtOnRouletteMain_PC_AnimShow:Invoke()
  local localPC = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localPC then
    local inputMgr = localPC.GPInputManager
    if inputMgr and inputMgr.SwitchRouletteInputState then
      inputMgr:SwitchRouletteInputState(true)
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 305-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:AnimHide]
RouletteMain_PC.AnimHide = function(self)
  self:Hide()
  local localPC = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localPC then
    local inputMgr = localPC.GPInputManager
    if inputMgr and inputMgr.SwitchRouletteInputState then
      inputMgr:SwitchRouletteInputState(false)
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:SetType]
RouletteMain_PC.SetType = function(self, type)
  self.rouletteType = type
end

-- Original source @RouletteMain_PC.lua, lines 325-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:SetSelected]
RouletteMain_PC.SetSelected = function(self, index, isOnShow)
  if index == self._curSelectedIndex and not isOnShow then
    return
  end
  self._lastSelectedIndex = self._curSelectedIndex
  self._curSelectedIndex = index
  if DFHD_LUA == 1 then
    self._lastSelectedIndex = self._curMedSelectedIndex
    self._curMedSelectedIndex = index
  end
  self:_SetFullSelectedType(index)
  if index == 0 then
    for i = 1, RouletteMain.MAX_ROULETTE_NUM do
      self:_SetEachBgSelectedType(i, RouletteMain.BgSelectedType.Default)
    end
  else
    for i = 1, RouletteMain.MAX_ROULETTE_NUM do
      if i == index then
        self:_SetEachBgSelectedType(i, RouletteMain.BgSelectedType.Selected)
      else
        self:_SetEachBgSelectedType(i, RouletteMain.BgSelectedType.Default)
      end
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 361-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:SetSelectedByInteraction]
RouletteMain_PC.SetSelectedByInteraction = function(self, dirVector, factor)
  if DFHD_LUA ~= 1 then
    if factor < 1 then
      if 1 <= self._lastFrameFactor then
        self:PlayWidgetAnim(self.Anima_MoveIconShow)
      end
      local r = math.min(factor, 1) * RouletteMain.CENTER_RADIUS
      local translation = FVector2D(dirVector.X * r, -dirVector.Y * r)
      self._moveIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._moveIcon:SetRenderTranslation(translation)
    else
      self._moveIcon:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self._lastFrameFactor = factor
  local bInside = factor < 1
  local targetIndex = 0
  if bInside then
    targetIndex = 0
    if DFHD_LUA == 1 then
      targetIndex = self._curMedSelectedIndex
    end
  else
    local bIsRotateIconProcessed = false
    if DFHD_LUA == 1 then
      local tolerance = 1.0E-6
      local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
      if self.rouletteType == HUDToolBarConfig.ERouletteType.Med and curInputType == EGPInputType.Gamepad and dirVector:IsNearlyZero(tolerance) then
        self:_SetRotateIconAngle((self._curMedSelectedIndex - 1) * RouletteMain.EACH_CELL_DEGREE)
        targetIndex = self._curMedSelectedIndex
        bIsRotateIconProcessed = true
      end
    end
    if not bIsRotateIconProcessed then
      local degree = self:ConvDir2Degree(dirVector)
      self:_SetRotateIconAngle(degree + RouletteMain.INDEX_1_START_IMG_OFFSET)
      targetIndex = self:ConvDegree2Index(degree)
    end
  end
  self:SetSelected(targetIndex, false)
end

-- Original source @RouletteMain_PC.lua, lines 421-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:ConvDir2Degree]
RouletteMain_PC.ConvDir2Degree = function(self, dirVector)
  local cosValue = FVector2D.DotProduct(dirVector, RouletteMain.INDEX_1_START_NORMAL_VECTOR) / dirVector:Size()
  local bInRight = FVector2D.CrossProduct(dirVector, RouletteMain.INDEX_1_START_NORMAL_VECTOR) >= 0
  local degree = math.deg(math.acos(cosValue))
  if bInRight then
    degree = 360 - degree
  end
  return degree
end

-- Original source @RouletteMain_PC.lua, lines 443-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:ConvDegree2Index]
RouletteMain_PC.ConvDegree2Index = function(self, degree)
  if degree < RouletteMain.INDEX_1_START_DEGREE or degree > 360 - RouletteMain.INDEX_1_START_DEGREE then
    index = 1
    return index
  end
  local index = math.ceil((degree + RouletteMain.INDEX_1_START_DEGREE) / RouletteMain.EACH_CELL_DEGREE)
  return math.clamp(index, 0, RouletteMain.MAX_ROULETTE_NUM)
end

-- Original source @RouletteMain_PC.lua, lines 458-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:ConvIndex2CenterDir]
RouletteMain_PC.ConvIndex2CenterDir = function(self, index)
  local degree = (index - 1) * RouletteMain.EACH_CELL_DEGREE
  local centerDir = FVector2D(0, 0)
  centerDir.X = -math.sin(math.rad(degree))
  centerDir.Y = math.cos(math.rad(degree))
  return centerDir
end

-- Original source @RouletteMain_PC.lua, lines 470-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:UpdateDebugItems]
RouletteMain_PC.UpdateDebugItems = function(self, mouseLoc, innerRadius, outerRadius, bOpen)
  if bOpen then
    self._wtDebugMouseImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtDebugMouseImg.Slot:SetPosition(mouseLoc)
  else
    self._wtDebugMouseImg:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @RouletteMain_PC.lua, lines 479-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:SelectDone]
RouletteMain_PC.SelectDone = function(self)
  if self._curSelectedIndex == 0 then
    if DFHD_LUA == 1 then
      local targetItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
      HUDToolBarLogic.SetSelectMedkitItemWrap(targetItemWrap)
    end
  else
    local targetItemWrap = self:_GetItemWrapAtIndex(self._curSelectedIndex)
    if DFHD_LUA == 1 then
      targetItemWrap = self:_GetItemWrapAtIndex(self._curMedSelectedIndex)
    end
    HUDToolBarLogic.SetSelectMedkitItemWrap(targetItemWrap)
  end
end

-- Original source @RouletteMain_PC.lua, lines 504-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_InitHUDState]
RouletteMain_PC.InitHUDState = function(self)
  self:SetCppValue("bControlByUiState", false)
  self:AddStateToVisibleGameHudState(GameHUDState.GHS_MedicRoulette)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Operating3DUI)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Settlement)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PrepareTime)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RescueSomeOne)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Burden)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_DriveVehicle)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RideVehicle)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_CutScene)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UseHeavyMachineGun)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Reloading)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ForbidFire)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UseTelescope)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Monitor)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PVEQuestPanelOnly)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLQuestOperation)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Dying)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Dead)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_OpenMap)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RedeployView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ObserverMode)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Assassinate)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLCaptureView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UnlockingView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_WeaponInspect)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SkillInspect)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_GlobalHideAllHUD)
end

-- Original source @RouletteMain_PC.lua, lines 536-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_PrepareItemWrapData]
RouletteMain_PC.PrepareItemWrapData = function(self)
  if self.rouletteType == HUDToolBarConfig.ERouletteType.Med then
    self:_PrepareItemWrapData_Med()
  end
  for i = 1, RouletteMain.MAX_ROULETTE_NUM do
    self:_SetItemWrapAtIndex(i)
  end
end

-- Original source @RouletteMain_PC.lua, lines 546-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_PrepareItemWrapData_Med]
RouletteMain_PC.PrepareItemWrapData_Med = function(self)
  local itemWrap
  local medItemsInOrder = HUDToolBarLogic.GetMedItemsInOrder()
  for i = 1, RouletteMain.MAX_ROULETTE_NUM do
    itemWrap = self:_GetItemWrapAtIndex(i)
    if i <= #medItemsInOrder then
      itemWrap:InitFromOther(medItemsInOrder[i])
    else
      itemWrap:InitByEmpty()
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 562-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_InternalRefresh]
RouletteMain_PC.InternalRefresh = function(self)
  if DFHD_LUA == 1 then
    self:SetSelected(self._curMedSelectedIndex, true)
  else
    self:SetSelected(0, true)
  end
end

-- Original source @RouletteMain_PC.lua, lines 572-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_SetItemWrapAtIndex]
RouletteMain_PC.SetItemWrapAtIndex = function(self, index)
  local itemWrap = self:_GetItemWrapAtIndex(index)
  local itemType = itemWrap.type
  local root = self._wtRouletteRootList[index]
  local text = self._wtRouletteTextList[index]
  if not itemWrap:CheckIsValid() or itemType == RouletteItemWrap.Type.Empty then
    root:Collapsed()
  elseif itemType == RouletteItemWrap.Type.NormalItem then
    root:SelfHitTestInvisible()
    if DFHD_LUA == 1 then
      RuntimeIconTool.SetItemIcon(itemWrap:GetNormalItem(), self._wtRouletteItemIconList[index])
    end
  elseif itemType == RouletteItemWrap.Type.BatchItem then
    local allMatchItems = itemWrap:GetAllMatchItems()
    if #allMatchItems == 0 then
      root:Collapsed()
    else
      root:SelfHitTestInvisible()
      if DFHD_LUA == 1 then
        RuntimeIconTool.SetItemIcon(allMatchItems[1], self._wtRouletteItemIconList[index])
      end
    end
  elseif itemType == RouletteItemWrap.Type.MedicineListEntry then
    root:SelfHitTestInvisible()
  end
  if text then
    text:InitByItemWrap(itemWrap)
  end
end

-- Original source @RouletteMain_PC.lua, lines 610-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_GetItemWrapAtIndex]
RouletteMain_PC.GetItemWrapAtIndex = function(self, index)
  return self._itemWrapData[index]
end

-- Original source @RouletteMain_PC.lua, lines 614-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_SetFullSelectedType]
RouletteMain_PC.SetFullSelectedType = function(self, index)
  if index == 0 then
    self:BP_SetSelected(false)
    self._wtCenterText:SetRenderTranslation(RouletteMain.CENTER_TEXT_DEFAULT_OFFSET)
    self._wtCenterText:SetText(HUDToolBarConfig.Loc.RouletteCancelText)
    self._wtSubText:Collapsed()
  else
    self:BP_SetSelected(true)
    local itemWrap = self:_GetItemWrapAtIndex(index)
    if itemWrap.type == RouletteItemWrap.Type.NormalItem or itemWrap.type == RouletteItemWrap.Type.BatchItem then
      local healthConfig = ItemConfigTool.GetHealthInfoById(itemWrap.id)
      if healthConfig then
        self._wtCenterText:SetRenderTranslation(RouletteMain.CENTER_TEXT_UP_OFFSET)
        self._wtSubText:SelfHitTestInvisible()
        self._wtSubText:SetText(healthConfig.FunctionDes)
      else
        self._wtCenterText:SetRenderTranslation(RouletteMain.CENTER_TEXT_DEFAULT_OFFSET)
        self._wtSubText:Collapsed()
      end
    else
      self._wtCenterText:SetRenderTranslation(RouletteMain.CENTER_TEXT_DEFAULT_OFFSET)
      self._wtSubText:Collapsed()
    end
    local reasonableName = itemWrap:GetReasonableName()
    self._wtCenterText:SetText(reasonableName)
  end
end

-- Original source @RouletteMain_PC.lua, lines 649-698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_SetEachBgSelectedType]
RouletteMain_PC.SetEachBgSelectedType = function(self, index, type)
  local itemWrap = self:_GetItemWrapAtIndex(index)
  local bValid = false
  if itemWrap and itemWrap:CheckIsValid() and not itemWrap:IsEmpty() then
    bValid = true
  end
  local rouletteBg = self._wtRouletteItemBgList[index]
  if rouletteBg then
    if DFHD_LUA == 1 then
      if not bValid then
        rouletteBg:BP_SetSelectedType(2)
        self:BP_SetImageSelected(index, 90, false)
      elseif type == RouletteMain.BgSelectedType.Selected then
        rouletteBg:BP_SetSelectedType(1)
        self:BP_SetImageSelected(index, 165, false)
        self:PlayScaleAnimationByIndex(index, true)
      else
        local lastSelectedType = rouletteBg:BP_GetSelectedType()
        rouletteBg:BP_SetSelectedType(0)
        self:BP_SetImageSelected(index, 90, false)
        if UGPInputHelper.GetCurrentInputType(GetGameInstance()) == EGPInputType.Gamepad then
          if lastSelectedType == 1 then
            self:PlayScaleAnimationByIndex(self._lastSelectedIndex, false)
          end
        elseif self._lastSelectedIndex ~= -1 then
          self:PlayScaleAnimationByIndex(self._lastSelectedIndex, false)
        end
      end
    else
      rouletteBg:BP_SetSelectedType(type)
    end
  end
  local rouletteTxt = self._wtRouletteTextList[index]
  if rouletteTxt then
    if type == RouletteMain.BgSelectedType.Selected then
      rouletteTxt:SetSelect(true)
    else
      rouletteTxt:SetSelect(false)
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 700-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_UpdateRotateIconAngle]
RouletteMain_PC.UpdateRotateIconAngle = function(self, tween)
  local angle = tween.subject.angle
  self:_SetRotateIconAngle(angle)
end

-- Original source @RouletteMain_PC.lua, lines 710-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_SetRotateIconAngle]
RouletteMain_PC.SetRotateIconAngle = function(self, angle)
  self._wtRotateIcon_1:SetRenderTransformAngle(angle)
  if DFHD_LUA == 1 then
    self._wtRotateIcon_2:SetRenderTransformAngle(angle)
  end
end

-- Original source @RouletteMain_PC.lua, lines 720-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:SelectDoneWithoutUsing]
RouletteMain_PC.SelectDoneWithoutUsing = function(self)
  if self._curSelectedIndex == 0 then
  else
    local targetItemWrap = self:_GetItemWrapAtIndex(self._curMedSelectedIndex)
    HUDToolBarLogic.SetSelectItemWrapWithoutUsing(targetItemWrap, self.rouletteType)
  end
end

-- Original source @RouletteMain_PC.lua, lines 731-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:InitRouletteSelectedIndex]
RouletteMain_PC.InitRouletteSelectedIndex = function(self, index)
  self._curSelectedIndex = index
  self._lastSelectedIndex = self._curMedSelectedIndex
  self._curMedSelectedIndex = index
end

-- Original source @RouletteMain_PC.lua, lines 737-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_SyncMedItemWrapSelected]
RouletteMain_PC.SyncMedItemWrapSelected = function(self)
  local medkitItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
  if medkitItemWrap and medkitItemWrap:CheckIsValid() then
    local rouletteSelectedItemWrap = self:_GetItemWrapAtIndex(self._curMedSelectedIndex)
    if rouletteSelectedItemWrap == nil or rouletteSelectedItemWrap.gid ~= medkitItemWrap.gid then
      for index, value in ipairs(self._itemWrapData) do
        if value.gid == medkitItemWrap.gid then
          self._curMedSelectedIndex = index
          break
        end
      end
    end
  end
end

-- Original source @RouletteMain_PC.lua, lines 754-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:GetCurSelectedIndexByTypeHD]
RouletteMain_PC.GetCurSelectedIndexByTypeHD = function(self, rouletteType)
  return self._curMedSelectedIndex, self:ConvIndex2CenterDir(self._curMedSelectedIndex)
end

-- Original source @RouletteMain_PC.lua, lines 758-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteMain_PC][string:_OnInputTypeChanged]
RouletteMain_PC.OnInputTypeChanged = function(self, InputType)
  if InputType == EGPInputType.Gamepad then
    if isvalid(self._wtConfimKeyIconBox) then
      self._wtConfimKeyIconBox:InitByActionOrAxisName("UseCurrentRouletteItem_Gamepad", 0.0, true, -1, false)
    end
  elseif isvalid(self._wtConfimKeyIconBox) then
    self._wtConfimKeyIconBox:InitByActionOrAxisName("RouletteLeft", 0.0, true, -1, false)
  end
end

return RouletteMain_PC
