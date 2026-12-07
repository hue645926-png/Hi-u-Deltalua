-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile
-- Debug sources: @MedicineRouletteMain_Mobile.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MedicineRouletteMain_Mobile = {}

-- Original source @MedicineRouletteMain_Mobile.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnHide].<upvalue:log>
MedicineRouletteMain_Mobile.OnHide = function(...)
  loginfo("[RouletteMain_Mobile]", ...)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 55-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:Ctor]
MedicineRouletteMain_Mobile.Ctor = function(self)
  log("[Ctor] begin, self=", tostring(self))
  self.rouletteType = HUDToolBarConfig.ERouletteType.Med
  self._itemWrapData = {}
  for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
    local newItemWrap = RouletteItemWrap:NewIns()
    self._itemWrapData[i] = newItemWrap
  end
  self._lastSelectedIndex = -1
  self._curSelectedIndex = -1
  self._lastFrameFactor = 0
  self._wtRotateIcon_1 = self:Wnd("wtRotateIcon_1", UIImage)
  self._wtRouletteRootList = {}
  self._wtRouletteItemBgList = {}
  self._wtRouletteTextList = {}
  local bgPrefix = "wtRouletteItemBg_"
  local textPrefix = "wtRouletteText_"
  local rootPrefix = "wtRouletteText_"
  for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
    self._wtRouletteRootList[i] = self:Wnd(rootPrefix .. tostring(i), UIWidgetBase)
    self._wtRouletteItemBgList[i] = self:Wnd(bgPrefix .. tostring(i), UIWidgetBase)
    local widget = self[textPrefix .. tostring(i)]
    self._wtRouletteTextList[i] = RouletteText:NewOn(widget)
  end
  self._wtCommonRouletteInfo = self:Wnd("WBP_CommonRouletteInfo", UIWidgetBase)
  self._wtCommonRouletteInfo:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtCenterText = self:Wnd("WBP_CommonRouletteInfo", UIWidgetBase):Wnd("CenterText", UITextBlock)
  self._wtSubText = self:Wnd("WBP_CommonRouletteInfo", UIWidgetBase):Wnd("SubText", UITextBlock)
  self._moveIcon = self:Wnd("WBP_CommonRouletteInfo", UIWidgetBase):Wnd("MoveIcon", UIImage)
  self._wtCenterTextOld = self:Wnd("wtCenterText", UITextBlock)
  self._wtSubTextOld = self:Wnd("wtSubText", UITextBlock)
  self._moveIconOld = self:Wnd("wtMoveIcon", UIImage)
  self._wtCenterTextOld:SetVisibility(ESlateVisibility.Collapsed)
  self._wtSubTextOld:SetVisibility(ESlateVisibility.Collapsed)
  self._moveIconOld:SetVisibility(ESlateVisibility.Collapsed)
  Module.HUDToolBar.Field.cachedRouletteMainView = self
  log("[Ctor] end, cachedRouletteMainView set to self")
  if UGPGameplayDelegates ~= nil then
    self._fOnClientSelfDied = CreateCallBack(self.OnClientSelfDied, self)
    self._OnClientSelfDiedHandler = UGPGameplayDelegates.Get(GetWorld()).OnClientSelfDied:Add(self._fOnClientSelfDied)
  end
  if UGPGameplayDelegates ~= nil then
    self._fOnClientSelfReborn = CreateCallBack(self.OnClientSelfReborn, self)
    self._OnClientSelfRebornHandler = UGPGameplayDelegates.Get(GetWorld()).OnClientSelfReborn:Add(self._fOnClientSelfReborn)
  end
  self:_ApplyRouletteStyleIfChanged()
  self:HideSelf()
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnClientSelfDied]
MedicineRouletteMain_Mobile.OnClientSelfDied = function(self)
  log("[OnClientSelfDied]")
  if self.HideSelf then
    self:HideSelf()
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnClientSelfReborn]
MedicineRouletteMain_Mobile.OnClientSelfReborn = function(self)
  log("[OnClientSelfReborn]")
  if self.HideSelf then
    self:HideSelf()
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 136-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:Destroy]
MedicineRouletteMain_Mobile.Destroy = function(self)
  log("[Destroy] begin, self=", tostring(self), " cachedView=", tostring(Module.HUDToolBar.Field.cachedRouletteMainView), " isSelf=", tostring(Module.HUDToolBar.Field.cachedRouletteMainView == self))
  local world = GetWorld()
  if isvalid(world) then
    if self._OnClientSelfDiedHandler then
      UGPGameplayDelegates.Get(world).OnClientSelfDied:Remove(self._OnClientSelfDiedHandler)
      self._OnClientSelfDiedHandler = nil
    end
    if self._OnClientSelfRebornHandler then
      UGPGameplayDelegates.Get(world).OnClientSelfReborn:Remove(self._OnClientSelfRebornHandler)
      self._OnClientSelfRebornHandler = nil
    end
  end
  if Module.HUDToolBar.Field.cachedRouletteMainView == self then
    Module.HUDToolBar.Field.cachedRouletteMainView = nil
  else
    logwarning("[RouletteMain_Mobile] [Destroy] cachedRouletteMainView is not self! cached=", tostring(Module.HUDToolBar.Field.cachedRouletteMainView), " self=", tostring(self))
  end
  LuaHUDView.Destroy(self)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnOpen]
MedicineRouletteMain_Mobile.OnOpen = function(self)
  log("[OnOpen]")
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnClose]
MedicineRouletteMain_Mobile.OnClose = function(self)
  log("[OnClose]")
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 170-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnShow]
MedicineRouletteMain_Mobile.OnShow = function(self)
  log("[OnShow]")
  self:_ApplyRouletteStyleIfChanged()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:AddHudOrState("GHS_RoulettePanel", nil, false)
  end
  self:_PrepareItemWrapData()
  self:_InternalRefresh()
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 183-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnHide]
MedicineRouletteMain_Mobile.OnHide__L183_190 = function(self)
  log("[OnHide]")
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:RemoveHudOrState("GHS_RoulettePanel", false, false)
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 196-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:OnAnimFinished]
MedicineRouletteMain_Mobile.OnAnimFinished = function(self, anim)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 209-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:IsHUDReady]
MedicineRouletteMain_Mobile.IsHUDReady = function(self)
  if not self.BP_SetSelected then
    log("[IsHUDReady] false, BP_SetSelected not found")
    return false
  end
  return true
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 218-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:AnimShow]
MedicineRouletteMain_Mobile.AnimShow = function(self)
  log("[AnimShow]")
  self:ShowSelf()
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 223-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:AnimHide]
MedicineRouletteMain_Mobile.AnimHide = function(self)
  log("[AnimHide]")
  self:HideSelf()
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 228-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:SetType]
MedicineRouletteMain_Mobile.SetType = function(self, type)
  log("[SetType] type=", type)
  self.rouletteType = type
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 238-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:SetSelected]
MedicineRouletteMain_Mobile.SetSelected = function(self, index, isOnShow)
  if index == self._curSelectedIndex and not isOnShow then
    return
  end
  log("[SetSelected] index=", index, " isOnShow=", tostring(isOnShow), " prev _curSelectedIndex=", self._curSelectedIndex)
  self._lastSelectedIndex = self._curSelectedIndex
  self._curSelectedIndex = index
  self:_SetFullSelectedType(index)
  self:_PlayRotateAnim(self._lastSelectedIndex, self._curSelectedIndex)
  if index == 0 then
    for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
      self:_SetEachBgSelectedType(i, MedicineRouletteMain_Mobile.BgSelectedType.Default)
    end
  else
    for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
      if i == index then
        self:_SetEachBgSelectedType(i, MedicineRouletteMain_Mobile.BgSelectedType.Selected)
      else
        self:_SetEachBgSelectedType(i, MedicineRouletteMain_Mobile.BgSelectedType.Default)
      end
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 271-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:SetSelectedByInteraction]
MedicineRouletteMain_Mobile.SetSelectedByInteraction = function(self, dirVector, factor)
  log("[SetSelectedByInteraction] dir=(", string.format("%.3f", dirVector.X), ",", string.format("%.3f", dirVector.Y), ") factor=", string.format("%.3f", factor))
  local r = factor * MedicineRouletteMain_Mobile.CENTER_RADIUS
  local translation = FVector2D(dirVector.X * r, -dirVector.Y * r)
  self._moveIcon:SetRenderTranslation(translation)
  self._moveIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if factor < 1 then
    if 1 <= self._lastFrameFactor then
      self:PlayWidgetAnim(self.Anima_MoveIconShow)
    end
    self._wtCommonRouletteInfo:SetType(1)
  else
    self._wtCommonRouletteInfo:SetType(0)
  end
  self._lastFrameFactor = factor
  local bInside = factor < 1
  local targetIndex = 0
  if bInside then
    targetIndex = 0
  else
    local cosValue = FVector2D.DotProduct(dirVector, MedicineRouletteMain_Mobile.INDEX_1_START_NORMAL_VECTOR) / dirVector:Size()
    local bInRight = 0 <= FVector2D.CrossProduct(dirVector, MedicineRouletteMain_Mobile.INDEX_1_START_NORMAL_VECTOR)
    local degree = math.deg(math.acos(cosValue))
    if not bInRight then
      degree = 360 - degree
    end
    degree = math.max(0, degree)
    degree = math.min(360, degree)
    targetIndex = math.floor(degree / MedicineRouletteMain_Mobile.EACH_CELL_DEGREE) + 1
    targetIndex = math.clamp(targetIndex, 0, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM)
  end
  self:SetSelected(targetIndex)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 327-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:SelectDone].<upvalue:_NotifyServerRouleteeSelect>
MedicineRouletteMain_Mobile.SelectDone = function(targetItemWrap)
  local character = Facade.GameFlowManager:GetCharacter()
  if not character then
    log("[SelectDone] _NotifyServerRouleteeSelect: no character, skip RPC")
    return
  end
  local useItemMgr = UInventoryUseItemManager.Get(character)
  if not useItemMgr then
    log("[SelectDone] _NotifyServerRouleteeSelect: no useItemMgr, skip RPC")
    return
  end
  local gid = targetItemWrap and targetItemWrap.gid or 0
  local id = targetItemWrap and targetItemWrap.id or 0
  log("[SelectDone] RPC RouleteeSelectItem gid=", gid, " id=", id)
  useItemMgr:RouleteeSelectItem(gid, id)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 344-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:SelectDone]
MedicineRouletteMain_Mobile.SelectDone__L344_371 = function(self)
  log("[SelectDone] _curSelectedIndex=", self._curSelectedIndex, " rouletteType=", self.rouletteType)
  if self._curSelectedIndex == 0 then
    log("[SelectDone] branch=SelectNothing")
    _NotifyServerRouleteeSelect(nil)
  else
    log("[SelectDone] branch=SelectSomething")
    local targetItemWrap = self:_GetItemWrapAtIndex(self._curSelectedIndex)
    log("[SelectDone] Med target id=", targetItemWrap and targetItemWrap.id or "nil")
    _NotifyServerRouleteeSelect(targetItemWrap)
    if targetItemWrap and not HUDToolBarLogic.IsItemLocked(targetItemWrap) then
      log("[SelectDone] Med, call DoUseItemWrap")
      HUDToolBarLogic.DoUseItemWrap(targetItemWrap)
    else
      log("[SelectDone] Med, SKIP DoUseItemWrap (nil or locked)")
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 380-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_InitHUDState]
MedicineRouletteMain_Mobile.InitHUDState = function(self)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 384-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_PrepareItemWrapData]
MedicineRouletteMain_Mobile.PrepareItemWrapData = function(self)
  log("[_PrepareItemWrapData] rouletteType=", self.rouletteType)
  if self.rouletteType == HUDToolBarConfig.ERouletteType.Med then
    self:_PrepareItemWrapData_Med()
  else
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 393-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_PrepareItemWrapData_Med]
MedicineRouletteMain_Mobile.PrepareItemWrapData_Med = function(self)
  local itemWrap
  local medItemsInOrder = HUDToolBarLogic.GetMedItemsInOrder()
  for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
    itemWrap = self:_GetItemWrapAtIndex(i)
    if i <= #medItemsInOrder then
      itemWrap:InitFromOther(medItemsInOrder[i])
    else
      itemWrap:InitByEmpty()
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 413-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_InternalRefresh]
MedicineRouletteMain_Mobile.InternalRefresh = function(self)
  log("[_InternalRefresh]")
  for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
    self:_SetItemWrapAtIndex(i)
  end
  self:SetSelected(0, true)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 423-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_SetItemWrapAtIndex]
MedicineRouletteMain_Mobile.SetItemWrapAtIndex = function(self, index)
  local itemWrap = self:_GetItemWrapAtIndex(index)
  local itemType = itemWrap.type
  local text = self._wtRouletteTextList[index]
  if not itemWrap:CheckIsValid() or itemType == RouletteItemWrap.Type.Empty then
  elseif itemType == RouletteItemWrap.Type.NormalItem then
  elseif itemType == RouletteItemWrap.Type.BatchItem then
    local allMatchItems = itemWrap:GetAllMatchItems()
    if #allMatchItems == 0 then
    else
      root:SelfHitTestInvisible()
    end
  end
  text:InitByItemWrap(itemWrap)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_GetItemWrapAtIndex]
MedicineRouletteMain_Mobile.GetItemWrapAtIndex = function(self, index)
  return self._itemWrapData[index]
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 456-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_SetFullSelectedType]
MedicineRouletteMain_Mobile.SetFullSelectedType = function(self, index)
  if index == 0 then
    self:BP_SetSelected(false)
    self._wtCenterText:SetRenderTranslation(MedicineRouletteMain_Mobile.CENTER_TEXT_DEFAULT_OFFSET)
    self._wtCenterText:SetText(HUDToolBarConfig.Loc.RouletteCancelText)
    self._wtSubText:Collapsed()
  else
    self:BP_SetSelected(true)
    local itemWrap = self:_GetItemWrapAtIndex(index)
    if itemWrap.type == RouletteItemWrap.Type.NormalItem or itemWrap.type == RouletteItemWrap.Type.BatchItem then
      local healthConfig = ItemConfigTool.GetHealthInfoById(itemWrap.id)
      if healthConfig then
        self._wtCenterText:SetRenderTranslation(MedicineRouletteMain_Mobile.CENTER_TEXT_UP_OFFSET)
        self._wtSubText:SelfHitTestInvisible()
        self._wtSubText:SetText(healthConfig.FunctionDes)
      else
        self._wtCenterText:SetRenderTranslation(MedicineRouletteMain_Mobile.CENTER_TEXT_DEFAULT_OFFSET)
        self._wtSubText:Collapsed()
      end
    else
      self._wtCenterText:SetRenderTranslation(MedicineRouletteMain_Mobile.CENTER_TEXT_DEFAULT_OFFSET)
      self._wtSubText:Collapsed()
    end
    local reasonableName = itemWrap:GetShortName()
    self._wtCenterText:SetText(reasonableName)
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 492-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_SetEachBgSelectedType]
MedicineRouletteMain_Mobile.SetEachBgSelectedType = function(self, index, type)
  local itemWrap = self:_GetItemWrapAtIndex(index)
  local bLocked = HUDToolBarLogic.IsItemLocked(itemWrap)
  local rouletteBg = self._wtRouletteItemBgList[index]
  if rouletteBg then
    if bLocked then
      rouletteBg:BP_SetSelectedType(MedicineRouletteMain_Mobile.BgSelectedType.Default)
    elseif type == MedicineRouletteMain_Mobile.BgSelectedType.Selected then
      rouletteBg:BP_SetSelectedType(MedicineRouletteMain_Mobile.BgSelectedType.Selected)
    else
      rouletteBg:BP_SetSelectedType(MedicineRouletteMain_Mobile.BgSelectedType.Default)
    end
  end
  local rouletteTxt = self._wtRouletteTextList[index]
  if rouletteTxt then
    rouletteTxt:SetDisable(bLocked)
    if not bLocked then
      if type == MedicineRouletteMain_Mobile.BgSelectedType.Selected then
        rouletteTxt:SetSelect(true)
      else
        rouletteTxt:SetSelect(false)
      end
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 520-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_PlayRotateAnim]
MedicineRouletteMain_Mobile.PlayRotateAnim = function(self, fromIndex, toIndex)
  if toIndex == 0 then
  elseif fromIndex == -1 or fromIndex == 0 then
    local toAngle = MedicineRouletteMain_Mobile.INDEX_1_START_DEGREE + (toIndex - 1) * MedicineRouletteMain_Mobile.EACH_CELL_DEGREE
    self:_SetRotateIconAngle(toAngle)
  elseif fromIndex ~= toIndex then
    if fromIndex == 1 and toIndex == MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM then
      toIndex = 0
    elseif fromIndex == MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM and toIndex == 1 then
      fromIndex = 0
    end
    local fromAngle = MedicineRouletteMain_Mobile.INDEX_1_START_DEGREE + (fromIndex - 1) * MedicineRouletteMain_Mobile.EACH_CELL_DEGREE
    local toAngle = MedicineRouletteMain_Mobile.INDEX_1_START_DEGREE + (toIndex - 1) * MedicineRouletteMain_Mobile.EACH_CELL_DEGREE
    log(fromAngle, toAngle)
    self:StopWidgetAnim(self.Anima_RotateRight)
    self:StopWidgetAnim(self.Anima_RotateLeft)
    self:_SetRotateIconAngle(fromAngle)
    if toIndex > fromIndex then
      self:PlayWidgetAnim(self.Anima_RotateRight)
    elseif toIndex < fromIndex then
      self:PlayWidgetAnim(self.Anima_RotateLeft)
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 549-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_UpdateRotateIconAngle]
MedicineRouletteMain_Mobile.UpdateRotateIconAngle = function(self, tween)
  local angle = tween.subject.angle
  self:_SetRotateIconAngle(angle)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_SetRotateIconAngle]
MedicineRouletteMain_Mobile.SetRotateIconAngle = function(self, angle)
  self._wtRotateIcon_1:SetRenderTransformAngle(angle + 180 - MedicineRouletteMain_Mobile.EACH_CELL_DEGREE / 2)
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 567-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:RefreshBackpackItemsVisual]
MedicineRouletteMain_Mobile.RefreshBackpackItemsVisual = function(self)
  log("[RefreshBackpackItemsVisual]")
  for i = 1, MedicineRouletteMain_Mobile.MAX_ROULETTE_NUM do
    local itemWrap = self:_GetItemWrapAtIndex(i)
    if itemWrap and (itemWrap.bFromBackpack or itemWrap.bFromVault) then
      local selectedIndex = self._curSelectedIndex
      if i == selectedIndex then
        self:_SetEachBgSelectedType(i, MedicineRouletteMain_Mobile.BgSelectedType.Selected)
      else
        self:_SetEachBgSelectedType(i, MedicineRouletteMain_Mobile.BgSelectedType.Default)
      end
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 583-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_GetIndexByGid]
MedicineRouletteMain_Mobile.GetIndexByGid = function(self, gid)
  for i, wrap in ipairs(self._itemWrapData) do
    if wrap.gid == gid then
      return i
    end
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 590-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:StartSlotLockProgress]
MedicineRouletteMain_Mobile.StartSlotLockProgress = function(self, gid, duration)
  local index = self:_GetIndexByGid(gid)
  if not index then
    return
  end
  local rouletteTxt = self._wtRouletteTextList[index]
  if rouletteTxt then
    rouletteTxt:StartLockCountdown(duration)
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 600-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:StopSlotLockProgress]
MedicineRouletteMain_Mobile.StopSlotLockProgress = function(self, gid)
  local index = self:_GetIndexByGid(gid)
  if not index then
    return
  end
  local rouletteTxt = self._wtRouletteTextList[index]
  if rouletteTxt then
    rouletteTxt:StopLockCountdown()
  end
end

-- Original source @MedicineRouletteMain_Mobile.lua, lines 609-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.MedicineRouletteMain_Mobile][string:_ApplyRouletteStyleIfChanged]
MedicineRouletteMain_Mobile.ApplyRouletteStyleIfChanged = function(self)
  local clientDisplaySetting = UClientDisplaySetting.Get(GetWorld())
  if clientDisplaySetting then
    local newStyle = clientDisplaySetting.SOLMarkingRouletteStyle
    if self._cachedRouletteStyle ~= newStyle then
      if self.SetBGType then
        self:SetBGType(newStyle)
      end
      self._cachedRouletteStyle = newStyle
    end
  end
end

return MedicineRouletteMain_Mobile
