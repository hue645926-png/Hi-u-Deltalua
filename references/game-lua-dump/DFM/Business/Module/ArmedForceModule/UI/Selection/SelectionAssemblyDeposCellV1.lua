-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1
-- Debug sources: @SelectionAssemblyDeposCellV1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionAssemblyDeposCellV1 = {}

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 35-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:Ctor]
SelectionAssemblyDeposCellV1.Ctor = function(self)
  self._wtTypeTitle = self:Wnd("DFTextBlock_113", UITextBlock)
  self._wtTitleCanvasPanel = self:Wnd("DFCanvasPanel_71", UIWidgetBase)
  self._wtLimitGroupHB = self:Wnd("DFHorizontalBox_103", UIWidgetBase)
  self._wtLimitGroupText = self:Wnd("DfText", UITextBlock)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowInstruction, self._OnHideInstruction)
  self._position = nil
  self._fOnItemViewdClicked = nil
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemView:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ShopItemView)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtItemView:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
  if not IsHD() then
    self._wtItemView:SetCppValue("bPreciseClick", true)
  end
  self._mergeDataInfo = nil
  self.mouseHandle = nil
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnActivate]
SelectionAssemblyDeposCellV1.OnActivate = function(self)
  self:RegisterEventListeners()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnDeactivate]
SelectionAssemblyDeposCellV1.OnDeactivate = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 71-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnClose]
SelectionAssemblyDeposCellV1.OnClose = function(self)
  if UDFMGameHudDelegates.Get(GetGameInstance()) and UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent and self.mouseHandle ~= nil then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self.mouseHandle)
    self.mouseHandle = nil
  end
  self:RemoveAllLuaEvent()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnShowBegin]
SelectionAssemblyDeposCellV1.OnShowBegin = function(self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOutfitSelectionCellClicked, self.OnSelectionCellClicked, self)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnHideBegin]
SelectionAssemblyDeposCellV1.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.ArmedForce.Config.evtOutfitSelectionCellClicked)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 99-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:RegisterEventListeners]
SelectionAssemblyDeposCellV1.RegisterEventListeners = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes, self._OnCSAuctionGetSaleListBatchRes, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess, self.OnItemInfoUpdate, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtMergeDataInfoChanged, self.OnMergeInfoItemListChange, self)
  if Server.CollectionServer and Server.CollectionServer.Events and Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled then
    self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled, self._OnRandomMeleeSkinPoolToggled, self)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:UnRegisterEventListeners]
SelectionAssemblyDeposCellV1.UnRegisterEventListeners = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtItemMove)
  self:RemoveLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess)
  self:RemoveLuaEvent(Module.ArmedForce.Config.evtMergeDataInfoChanged)
  if Server.CollectionServer and Server.CollectionServer.Events and Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled then
    self:RemoveLuaEvent(Server.CollectionServer.Events.evtCollectionRandomSkinPoolToggled, self._OnRandomMeleeSkinPoolToggled, self)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 121-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_OnRandomMeleeSkinPoolToggled]
SelectionAssemblyDeposCellV1.OnRandomMeleeSkinPoolToggled = function(self)
  if self._mergeDataInfo then
    self:_InitData()
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 127-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:InitSelectionData]
SelectionAssemblyDeposCellV1.InitSelectionData = function(self, mergeDataInfo, position, curProcessSlotGroup, fOnItemViewdClicked)
  self:_ResetSpecialComp()
  self._curProcessSlotGroup = curProcessSlotGroup
  self._position = position
  self._mergeDataInfo = mergeDataInfo
  self._fOnItemViewdClicked = fOnItemViewdClicked
  self:_InitData()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnMergeInfoItemListChange]
SelectionAssemblyDeposCellV1.OnMergeInfoItemListChange = function(self, mergeDataInfo)
  if mergeDataInfo == self._mergeDataInfo then
    self:_InitData()
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetSelected]
SelectionAssemblyDeposCellV1.SetSelected = function(self, bSelected)
  self._wtItemView:EnableComponent(EComp.ItemSelected, bSelected)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 151-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_InitData]
SelectionAssemblyDeposCellV1.InitData = function(self)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if self._mergeDataInfo.bFirst then
    if armedForceMode == EArmedForceMode.MP then
      self._wtTitleCanvasPanel:Collapsed()
    else
      self._wtTitleCanvasPanel:SelfHitTestInvisible()
    end
    local title = ""
    local tag = AssemblySelectionDataLogic._GetTag(self._mergeDataInfo)
    if tag == Module.ArmedForce.Config.SelectionDataTag.Depos then
      title = Module.ArmedForce.Config.Loc.SelectionDeposTitle
    elseif tag == Module.ArmedForce.Config.SelectionDataTag.CurPlan then
      title = Module.ArmedForce.Config.Loc.SelectionCustomCurPlanTitle
    elseif tag == Module.ArmedForce.Config.SelectionDataTag.OptionalList then
      title = Module.ArmedForce.Config.Loc.SelectionCustomTitle
    elseif tag == Module.ArmedForce.Config.SelectionDataTag.Goods then
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        title = Module.ArmedForce.Config.Loc.SelectionMallTitle
      else
        title = Module.ArmedForce.Config.Loc.SelectionBuyTitle
      end
    elseif tag == Module.ArmedForce.Config.SelectionDataTag.BlackSite then
      title = Module.ArmedForce.Config.Loc.BlackSiteTitle
    elseif tag == Module.ArmedForce.Config.SelectionDataTag.LimitGroup then
      local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
      local groupName = ArmedForceConfig.Loc.SoltType2Name[curSelectedSlot.SlotType]
      title = StringUtil.Key2StrFormat(ArmedForceConfig.Loc.LimitGroupTitle, {slotName = groupName})
      self._wtLimitGroupHB:SelfHitTestInvisible()
      local arenaShopLimitType = self._mergeDataInfo:GetArenaShopLimitType()
      local limitGroupData = Module.ArmedForce.Field:GetlimitGroupDataByType(arenaShopLimitType)
      local usedLimitNum, totalLimitNum = 0, 0
      if limitGroupData then
        usedLimitNum = limitGroupData.usedLimitNum
        totalLimitNum = limitGroupData.totalLimitNum
      end
      self._wtLimitGroupText:SetText(string.format(Module.ArmedForce.Config.Loc.TotalPurchaseLimitStr, usedLimitNum, totalLimitNum))
    elseif self._mergeDataInfo:GetIsBuleprintData() then
      title = Module.ArmedForce.Config.Loc.BluePrintTitle
    end
    self._wtTypeTitle:SetText(title)
    if self._position == 1 then
      self:SetType(0)
    else
      self:SetType(1)
    end
  else
    self._wtTitleCanvasPanel:Collapsed()
  end
  self:RefreshMergeData()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 207-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:RefreshMergeData]
SelectionAssemblyDeposCellV1.RefreshMergeData = function(self)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  if not curSelectedSlot then
    return
  end
  self:SetItemViewOperationLogic()
  self:InitItemView()
  if self._curProcessSlotGroup == ESlotGroup.OutFit or Module.Range:IsRangeSlot(self._curProcessSlotGroup) then
    if self._mergeDataInfo:GetIsCustomData() then
      self:SetCustomData()
    end
  else
    if self._mergeDataInfo:GetIsBuleprintData() then
      self:SetBlueprintData()
    elseif self._mergeDataInfo:GetIsDeposData() then
      self:SetDeposData()
    elseif self._mergeDataInfo:GetIsGoodsData() then
      self:SetGoodsData()
    elseif self._mergeDataInfo:GetIsBlackSiteData() then
      self:SetBlackSiteData()
    elseif self._mergeDataInfo:GetIsCollectionData() then
      self:SetCollectionData()
    end
    self:_FreshCellMaskShow(self._mergeDataInfo)
  end
  if self._mergeDataInfo.isRandom then
    self:_ApplyRandomSkinDecoration()
  end
  self:OnSelectionCellClicked(nil, false)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 242-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_ApplyRandomSkinDecoration]
SelectionAssemblyDeposCellV1.ApplyRandomSkinDecoration = function(self)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  if iconTextNameComp then
    local randomName = CollectionConfig.Loc.RandomSkinItemFixedTitle
    if iconTextNameComp.SetMainTxtOnly then
      iconTextNameComp:SetMainTxtOnly(randomName)
    elseif iconTextNameComp.SetMainTxt then
      iconTextNameComp:SetMainTxt(randomName)
    end
  end
  local iconComponent = self._wtItemView:GetComponent(EComp.ItemIcon)
  if iconComponent and iconComponent.SetIconFromPath then
    iconComponent:SetIconFromPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/Sp/CommonHall_SP_01.CommonHall_SP_01'")
    self._wtItemView:EnableComponent(EComp.ItemIcon, true)
  end
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtItemView:EnableComponent(EComp.GreyMask, false)
  self._wtItemView:EnableComponent(EComp.RandomSkin, false)
  local bRandomEnabled = CollectionLogic.CheckIsMeleeRandomPoolEnabled()
  if bRandomEnabled then
    self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
    self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
  else
    self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 277-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_FreshCellMaskShow]
SelectionAssemblyDeposCellV1.FreshCellMaskShow = function(self, mergeDataInfo)
  local item = mergeDataInfo:GetRepresentativeItem()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    local bLocked = mergeDataInfo:CheckIsLocked()
    if bLocked then
      local maskStr
      local lockedInfo = Server.InventoryServer:GetMPWeaponLockedInfoById(item.id)
      local itemUnlockPathRegistryItem = Server.ItemUnlockPathServer:GetPreferredItemUnlockPathRegistryItem(armedForceMode, item.id)
      if itemUnlockPathRegistryItem then
        if itemUnlockPathRegistryItem.source == EItemUnlockSources.Activity then
          maskStr = Module.ArmedForce.Config.Loc.NotUnlockSelectionActivity
        elseif itemUnlockPathRegistryItem.source == EItemUnlockSources.Armory then
          maskStr = Module.ArmedForce.Config.Loc.NotUnlockSelectionArmory
        else
          maskStr = Module.ArmedForce.Config.Loc.NotUnlockNoneType
        end
      else
        local lvNum = tonumber(lockedInfo.level or 1)
        if 0 < lvNum then
          maskStr = StringUtil.SequentialFormat(Module.ArmedForce.Config.Loc.NotUnlockSelectionText, lvNum)
        else
          maskStr = Module.ArmedForce.Config.Loc.NotUnlockSelectionDepos
        end
      end
      local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      maskLockComp:SetDescText(maskStr)
      maskLockComp:SetTextActive(true)
      self._wtItemView:EnableComponent(EComp.GreyMask, true)
    else
      local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
      local bHasFoldMask = false
      if curSelectedSlot and ItemHelperTool.IsMpWeaponSlotType(curSelectedSlot.SlotType) then
        local bFitSlot, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(item:GetRawPropInfo(), curSelectedSlot.SlotType)
        bHasFoldMask = not bFitSlot
      end
      if not bHasFoldMask then
        local weaponFeature = item:GetFeature(EFeatureType.Weapon)
        if weaponFeature then
          local bFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(item)
          if bFitArm then
            self._wtItemView:EnableComponent(EComp.GreyMask, false)
          else
            local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
            local str = string.format(Module.ArmedForce.Config.Loc.MatchArmTip, Module.ArmedForce:GetFitArmName(item))
            maskLockComp:SetDescText(str)
            maskLockComp:SetTextActive(true)
            self._wtItemView:EnableComponent(EComp.GreyMask, true)
          end
        else
          self._wtItemView:EnableComponent(EComp.GreyMask, false)
        end
      end
    end
  else
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsMeleeWeapon() then
      local mapMeleeId2SkinInfoList = Module.ArmedForce.Field:GetMapMeleeId2SkinInfoList()
      local skinInfoList = mapMeleeId2SkinInfoList[item.id]
      if skinInfoList and skinInfoList[1] then
        local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
        local bUnlock = skinInfoList[1].bUnlock
        maskLockComp:SetTextActive(false)
        maskLockComp:EnableComponent(not bUnlock)
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 349-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetItemViewOperationLogic]
SelectionAssemblyDeposCellV1.SetItemViewOperationLogic = function(self)
  local item = self._mergeDataInfo:GetRepresentativeItem()

  local function fOnClickCallback()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
    if self._fOnItemViewdClicked and self._position then
      self._fOnItemViewdClicked(self._position)
    end
  end

  local defaultLongPressTriggerDuration = DFMGlobalConst.GetDepositConstNumber("LongPressTriggerDuration", 0.25)
  self._wtItemView:SetCppValue("LongPressInterval", defaultLongPressTriggerDuration)
  self._wtItemView:SetCppValue("bHandleLongPress", true)

  function self._wtItemView.OnLongPressed(uiIns)
    self._wtItemView:SetIsPressedState(true)
  end

  function self._wtItemView.ReleaseLongPress()
    if self._wtItemView._bLongPress then
      self._wtItemView:SetIsPressedState(false)
      self._wtItemView._bLongPress = false
    end
  end

  function self._wtItemView.OnNativeOnTouchEnded(uiIns, inGeometry, inGestureEvent)
    self._wtItemView:SetIsPressedState(false)
  end

  function self._wtItemView._OnHandleMouseButtonUpEvent(uiIns)
    self._wtItemView:SetIsPressedState(false)
  end

  if UDFMGameHudDelegates.Get(GetGameInstance()) and UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent then
    if isvalid(self.mouseHandle) then
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self.mouseHandle)
    end
    self.mouseHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._wtItemView._OnHandleMouseButtonUpEvent, self._wtItemView)
  end
  self._wtItemView:BindCustomOnClicked(fOnClickCallback)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 391-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:InitItemView]
SelectionAssemblyDeposCellV1.InitItemView = function(self)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local item = self._mergeDataInfo:GetRepresentativeItem()
  self._wtItemView:InitItem(item)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  iconTextNameComp:RefreshComponent()
  if item:IsMPHeroItemSkin() then
    iconTextNameComp:SetBaseWeaponName(true)
    iconTextNameComp:SetMainTxtOnly(item.name)
  end
  self._wtItemView:SetAnchorIfOverFlow()
  local downloadComp = self._wtItemView:FindOrAdd(EComp.TopRightDownload, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight)
  downloadComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.WeaponDownload)
  downloadComp:BindItem(item)
  local bIsEquipped = false
  local inSlot = item.InSlot
  if inSlot and inSlot:IsEquipableSlot() then
    bIsEquipped = true
  end
  self._wtItemView:EnableComponent(EComp.TopRightDownload, not bIsEquipped)
  downloadComp:RefreshComponent()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 437-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetCollectionData]
SelectionAssemblyDeposCellV1.SetCollectionData = function(self)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 449-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetBlueprintData]
SelectionAssemblyDeposCellV1.SetBlueprintData = function(self)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local skinName = ItemConfigTool.GetItemConfigById(item.id).Name
  iconTextNameComp:ShowTextOnly(skinName)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 461-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetCustomData]
SelectionAssemblyDeposCellV1.SetCustomData = function(self)
  local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local id = item.id
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local equipItem = curSelectedSlot:GetEquipItem()
  local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  if equipItem and equipItem.id == id then
    if curSelectedSlot:IsWeaponSlot() then
      if curSelectedSlot:IsSOLMeleeWeaponSlot() or curSelectedSlot:IsMpMeleeWeaponSlot() then
        if equipItem and equipItem.id == item.id then
          self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
        else
          self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
        end
      elseif self._mergeDataInfo.bCurPlan then
        self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
      else
        self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
      end
    else
      local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
    end
  else
    self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 518-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetDeposData]
SelectionAssemblyDeposCellV1.SetDeposData = function(self)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.SOL then
    if ArmedForceExpiredLogic.CheckExpired(item) or ArmedForceExpiredLogic.CheckIsTimeLimited(item) then
      self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
    else
      local bottomLeftIconTextComp = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      bottomLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Binding)
      self._wtItemView:EnableComponent(EComp.BottomLeftIconText, true)
      bottomLeftIconTextComp:RefreshComponent()
    end
  end
  local expireIconComp = self._wtItemView:GetComponent(EComp.BottomLeftExpireIcon)
  if expireIconComp and expireIconComp:IsVisible() then
    expireIconComp:SetRenderTranslation(FVector2D(0, -6))
  end
  local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  local equipment = item:GetFeature(EFeatureType.Equipment)
  if item:IsBullet() then
    iconTextPriceComp:ShowTextOnly(self._mergeDataInfo:GetInventoryTotalNum())
    iconTextPriceComp:SetCornerStyle()
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, true)
  else
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  end
  local skinid = Server.InventoryServer:GetWeaponSkinID(item.gid)
  if skinid and skinid ~= 0 then
    local blueprintData = ItemConfigTool.GetItemConfigById(skinid)
    if blueprintData then
      local skinName = ItemConfigTool.GetItemConfigById(skinid).Name
      iconTextNameComp:SetMainTxt(skinName)
    end
  end
  local inSlot = item.InSlot
  if item:IsAdapterInGun() or inSlot and inSlot:IsEquipableSlot() then
    local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
    self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
  else
    if ItemHelperTool.GetMainTypeById(item.id) == EItemType.Receiver and ItemHelperTool.GetSubTypeById(item.id) == ItemConfig.EWeaponItemType.Melee then
      local meleeSlotType = curSelectedSlot and curSelectedSlot:IsMpMeleeWeaponSlot() and ESlotType.MP_MeleeWeapon or ESlotType.MeleeWeapon
      local secondarySlot = Server.InventoryServer:GetSlot(meleeSlotType, Server.ArmedForceServer:GetCurSlotGroupId())
      local meleeItem = secondarySlot and secondarySlot:GetEquipItem() or nil
      local bMeleeRandomEnabled = CollectionLogic.CheckIsMeleeRandomPoolEnabled()
      if meleeItem and meleeItem.id == item.id and not bMeleeRandomEnabled then
        local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
        self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
      else
        self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
      end
      local meleeSkinId = WeaponAssemblyTool.GetSkinIDFromPropinfo(item:GetRawPropInfo())
      local bShowRandomTag = bMeleeRandomEnabled and meleeSkinId and meleeSkinId ~= 0 and CollectionLogic.CheckIsMeleeSkinInRandomPool(meleeSkinId)
      self._wtItemView:FindOrAdd(EComp.RandomSkin, UIName2ID.IVRandomSkinComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      self._wtItemView:EnableComponent(EComp.RandomSkin, bShowRandomTag)
      self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
    else
    end
  end
  if ItemHelperTool.IsSOLWeaponSlotType(curSelectedSlot.SlotType) then
    local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    local bFitSlot, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(item:GetRawPropInfo(), curSelectedSlot.SlotType)
    maskLockComp:IsShowLockIcon(false)
    maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.ContainsNonFoldableParts)
    maskLockComp:EnableComponent(not bFitSlot)
  else
    if ItemHelperTool.IsMpWeaponSlotType(curSelectedSlot.SlotType) then
      local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
      local bFitSlot, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(item:GetRawPropInfo(), curSelectedSlot.SlotType)
      maskLockComp:IsShowLockIcon(false)
      maskLockComp:SetDescText(Module.ArmedForce.Config.Loc.ContainsNonFoldableParts)
      maskLockComp:EnableComponent(not bFitSlot)
    else
    end
  end
  if equipment then
    if equipment:IsBreastPlate() or equipment:IsHelmet() then
      if equipment:IsHelmet() or equipment:IsBreastPlate() then
        local component = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText2, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order2)
        self._wtItemView:EnableComponent(EComp.BottomLeftIconText2, true)
        component:SetStyle(CommonWidgetConfig.EIVIconTextStyle.DamagedMark)
        component:RefreshComponent()
        self._wtItemView:EnableComponent(EComp.BottomRightIconText, true)
        iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Durability)
        iconTextPriceComp:RefreshComponent()
      else
        self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
      end
    else
      self._wtItemView:EnableComponent(EComp.BottomLeftIconText2, false)
      self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
    end
  else
    self._wtItemView:EnableComponent(EComp.BottomLeftIconText2, false)
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 636-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetGoodsData]
SelectionAssemblyDeposCellV1.SetGoodsData = function(self)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  local cheapBuyChannel, minPrice, currencyClientType = self._mergeDataInfo:GetGoods():GetMinPrice()
  local priceStr = "--"
  if 0 < minPrice then
    iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
    priceStr = CurrencyHelperTool.GetCurrencyNumFormatStr(minPrice, CurrencyHelperTool.EKMThousandsType.None)
    local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
    iconTextPriceComp:ShowIconAndText(iconPath, priceStr)
    iconTextPriceComp:SetCornerStyle()
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, true)
    iconTextPriceComp:RefreshComponent()
  else
    self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  end
  local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
  maskLockComp:BindGoods(self._mergeDataInfo:GetGoods())
  if item:IsBullet() then
    local bulletItem = Server.InventoryServer:GetSlot(curSelectedSlot.SlotType):GetEquipItem()
    if bulletItem and bulletItem.id == item.id then
      local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
    end
    local inventoryNum = self._mergeDataInfo:GetInventoryTotalNum()
    local inventoryComponent = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
    local inventoryIconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0002.CommonHall_SafeRoom3D_Icon_0002'"
    inventoryComponent:ShowIconAndText(inventoryIconPath, inventoryNum)
    inventoryComponent:SetCornerStyle()
    self._wtItemView:EnableComponent(EComp.BottomLeftIconText, true)
    if self._mergeDataInfo:GetRepresentativeItem():IsBullet() and self._mergeDataInfo:GetGoods() then
      local inventoryTotalNum = self._mergeDataInfo:GetGoods():GetInventoryTotalNum()
      if 0 < inventoryTotalNum then
        self._wtItemView:EnableComponent(EComp.GreyMask, false)
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 686-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnInventoryNumChanged]
SelectionAssemblyDeposCellV1.OnInventoryNumChanged = function(self, id, inventoryNum)
  if self._mergeDataInfo:GetRepresentativeItem():IsBullet() then
    if self._mergeDataInfo.itemId == id then
      local inventoryComponent = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      local inventoryIconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0002.CommonHall_SafeRoom3D_Icon_0002'"
      inventoryComponent:ShowIconAndText(inventoryIconPath, inventoryNum)
    else
      local inventoryComponent = self._wtItemView:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      local inventoryIconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0002.CommonHall_SafeRoom3D_Icon_0002'"
      inventoryComponent:ShowIconAndText(inventoryIconPath, self._mergeDataInfo:GetInventoryTotalNum())
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 704-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_ResetSpecialComp]
SelectionAssemblyDeposCellV1.ResetSpecialComp = function(self)
  local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
  self._wtItemView:EnableComponent(EComp.ItemSelected, false)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
  self._wtItemView:EnableComponent(EComp.GreyMask, false)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText2, false)
  self._wtItemView:EnableComponent(EComp.RandomSkin, false)
  self._wtLimitGroupHB:Collapsed()
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 717-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnSelectionCellClicked]
SelectionAssemblyDeposCellV1.OnSelectionCellClicked = function(self, clickItem, bPlayAnim)
  bPlayAnim = setdefault(bPlayAnim, true)
  local posIdx = Module.ArmedForce.Field:GetCurOperaAssemblySelectionDataIdx()
  if posIdx == self._position then
    self._wtItemView:EnableComponent(EComp.ItemSelected, true)
    if bPlayAnim then
      local selectedComponent = self._wtItemView:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
      if selectedComponent then
        selectedComponent:PlayAnim()
      end
      local mainIconComp = self._wtItemView:GetComponent(EComp.ItemIcon)
      if mainIconComp.PlaySelectedAnim then
        mainIconComp:PlaySelectedAnim()
      end
    end
    if DFHD_LUA == 1 then
      self._wtItemView:SetCppValue("bHandleClick", false)
      self._wtItemView:SetCppValue("bPreciseClick", false)
    end
  else
    self._wtItemView:EnableComponent(EComp.ItemSelected, false)
    if DFHD_LUA == 1 then
      self._wtItemView:SetCppValue("bPreciseClick", true)
      self._wtItemView:SetCppValue("bHandleClick", true)
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 746-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_OnCSAuctionGetSaleListBatchRes]
SelectionAssemblyDeposCellV1.OnCSAuctionGetSaleListBatchRes = function(self, res)
  if self._mergeDataInfo and self._mergeDataInfo:GetIsGoodsData() and self._curProcessSlotGroup ~= ESlotGroup.OutFit then
    local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
    local cheapBuyChannel, minPrice, currencyClientType = self._mergeDataInfo:GetGoods():GetMinPrice()
    local priceStr = "--"
    if 0 < minPrice then
      priceStr = CurrencyHelperTool.GetCurrencyNumFormatStr(minPrice, CurrencyHelperTool.EKMThousandsType.None)
      local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
      iconTextPriceComp:ShowIconAndText(iconPath, priceStr)
      iconTextPriceComp:SetCornerStyle()
      self._wtItemView:EnableComponent(EComp.BottomRightIconText, true)
    else
      self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
    end
    local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    maskLockComp:BindGoods(self._mergeDataInfo:GetGoods())
    if self._mergeDataInfo:GetRepresentativeItem():IsBullet() and self._mergeDataInfo:GetGoods() then
      local inventoryTotalNum = self._mergeDataInfo:GetGoods():GetInventoryTotalNum()
      if 0 < inventoryTotalNum then
        self._wtItemView:EnableComponent(EComp.GreyMask, false)
      end
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 775-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:SetBlackSiteData]
SelectionAssemblyDeposCellV1.SetBlackSiteData = function(self)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local iconTextPriceComp = self._wtItemView:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
  self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
  maskLockComp:BindProduct(item)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 790-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:OnItemInfoUpdate]
SelectionAssemblyDeposCellV1.OnItemInfoUpdate = function(self, item)
  local myItem = self._mergeDataInfo:GetRepresentativeItem()
  if item and self._mergeDataInfo:GetIsDeposData() and myItem and myItem.gid == item.gid then
    self:SetDeposData()
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 797-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_OnItemMove]
SelectionAssemblyDeposCellV1.OnItemMove = function(self, itemMoveInfo)
  if self._mergeDataInfo and self._mergeDataInfo:GetIsDeposData() then
    local item = itemMoveInfo.item
    local myItem = self._mergeDataInfo:GetRepresentativeItem()
    if myItem.gid == item.gid then
      self:_InitData()
    end
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 807-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_OnShowInstruction]
SelectionAssemblyDeposCellV1.OnShowInstruction = function(self)
  local tag = AssemblySelectionDataLogic._GetTag(self._mergeDataInfo)
  if tag == Module.ArmedForce.Config.SelectionDataTag.LimitGroup then
    local datas = {}
    table.insert(datas, {
      textContent = Module.ArmedForce.Config.Loc.PurchaseLimitGroupTips,
      styleRowId = "C001"
    })
    self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtDFTipsAnchor)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 819-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionAssemblyDeposCellV1][string:_OnHideInstruction]
SelectionAssemblyDeposCellV1.OnHideInstruction = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

return SelectionAssemblyDeposCellV1
