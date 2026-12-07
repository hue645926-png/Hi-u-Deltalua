-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent
-- Debug sources: @ItemDetailContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContent = {}

-- Original source @ItemDetailContent.lua, lines 42-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:Ctor]
ItemDetailContent.Ctor = function(self)
  self._wtRealContentSlot = self:Wnd("_wRealContentSlot", UIWidgetBase)
  if self._wtContentSlotTop then
    self._wtContentSlotTop:Collapsed()
  end
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  self._wtUsePlaceInGame = self:Wnd("_wtUsePlaceInGame", UIWidgetBase)
  if self._wtUsePlaceInGame then
    self._wtUsePlaceTextInGame = self._wtUsePlaceInGame:Wnd("_wtUsePlaceText", UITextBlock)
  end
  self._wtBtnPanel = self:Wnd("WBP_ItemDetailPanelBtn", UIWidgetBase)
  self._wtBtnWrapBox = self._wtBtnPanel:Wnd("DFWrapBox_91", UIWidgetBase)
  self._wtBtnLine = self:Wnd("Line_20", UIImage)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnWrapBox)
  self._wtBtnPanel2 = self:Wnd("WBP_ItemDetailPanelBtn_82", UIWidgetBase)
  if self._wtBtnPanel2 then
    self._wtBtnWrapBox2 = self._wtBtnPanel2:Wnd("DFWrapBox_91", UIWidgetBase)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnWrapBox2)
  end
  self._wtVerticalBox = self:Wnd("DFVerticalBox_0", UIWidgetBase)
  self._wtWeaponRack = self:Wnd("WBP_WeaponRack", ItemDetailContentRack)
  self._itemInfo = nil
  self._asyncCreateUIBatchId = {}
  self._asyncCreateUIInst = 0
  self._asyncCreateBtnNum = 0
  self._weaponAttrOffset = nil
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._fUnEquipWeaponBulletCallback = nil
  self._bCanDragAdapter = false
  self._bAdjustBtnPosWhenIconHide = true
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._allSourceInfo = {}
  self._allUsePlaceInfo = {}
  self._allAdapter = {}
  self._sourceBtnMap = {}
  self._afterSourceBtnLoadCallback = nil
  self._curSubContentWeakUiIns = nil
  self._lastSubContentUIName = nil
  self._funcAfterContentFinish = {}
  self._onContentScrollCallback = nil
  self._bigTipsAlignWidget = nil
  self._bSourceVisible = true
  self._bUsePlaceVisible = true
  self._otherBtnList = nil
end

-- Original source @ItemDetailContent.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:Destroy]
ItemDetailContent.Destroy = function(self)
  self._otherBtnList = nil
end

-- Original source @ItemDetailContent.lua, lines 127-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnClose]
ItemDetailContent.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtRealContentSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBtnWrapBox)
  if self._wtBtnWrapBox2 then
    Facade.UIManager:ClearSubUIByParent(self, self._wtBtnWrapBox2)
  end
  Facade.UIManager:ClearSubUIByParent(self, self._wContentSlotTop)
  self._ItemDetaiLView = nil
  if self._OnNotifyInputTypeChangedHandle and IsHD() then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self._otherBtnList = nil
end

-- Original source @ItemDetailContent.lua, lines 145-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnShowBegin]
ItemDetailContent.OnShowBegin = function(self)
end

-- Original source @ItemDetailContent.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnShow]
ItemDetailContent.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContent.lua, lines 158-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnHideBegin]
ItemDetailContent.OnHideBegin = function(self)
  if IsHD() then
    self:EnableSubUINavigation(false)
  end
end

-- Original source @ItemDetailContent.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnHide]
ItemDetailContent.OnHide = function(self)
  self:_RemoveEventListener()
  self:_ClearTimerDelayShowSourceAndUsePlace()
  self:_ClearTimerDelayShowOtherBtnList()
end

-- Original source @ItemDetailContent.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnProtectedPartBtnClicked]
ItemDetailContent.OnProtectedPartBtnClicked = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemProtectionBodyPanel, nil, nil, self._itemInfo)
end

-- Original source @ItemDetailContent.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnContainerPerviewBtnClick]
ItemDetailContent.OnContainerPerviewBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.ContainerPreviewPanel, nil, nil, self._itemInfo)
end

-- Original source @ItemDetailContent.lua, lines 183-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnBuffBtnClick]
ItemDetailContent.OnBuffBtnClick = function(self)
  local healthFeature = self._itemInfo:GetFeature(EFeatureType.Health)
  if healthFeature then
    Facade.UIManager:AsyncShowUI(UIName2ID.ItemBuffDescPanel, nil, nil, healthFeature.addBuffs)
  end
end

-- Original source @ItemDetailContent.lua, lines 191-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetItemComponentsList]
ItemDetailContent.SetItemComponentsList = function(self, compParentWidget, compWidget)
  if self._itemInfo.components and #self._itemInfo.components > 0 then
    compParentWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    Facade.UIManager:RemoveSubUIByParent(compParentWidget, compWidget)
    for _, componentData in ipairs(self._itemInfo.components) do
      local info = componentData.prop_data
      local componentItem = ItemBase:New(info.id, info.num, info.gid)
      componentItem:SetRawPropInfo(info)
      
      local function OnCreateItemViewFinished(itemView)
        itemView:SetSize()
      end
      
      Module.Inventory:CreateItemView(componentItem, false, OnCreateItemViewFinished, compParentWidget, compWidget)
    end
  else
    compParentWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContent.lua, lines 209-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_CreatrCollectableUsageByName]
ItemDetailContent.CreatrCollectableUsageByName = function(self, name)
end

-- Original source @ItemDetailContent.lua, lines 218-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnItemRepaireSuccess]
ItemDetailContent.OnItemRepaireSuccess = function(self, itemInfo)
end

-- Original source @ItemDetailContent.lua, lines 224-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnItemMove]
ItemDetailContent.OnItemMove = function(self, itemMoveCmd)
  if self._itemInfo == nil then
    return
  end
  local item = itemMoveCmd.item
  if item and item.gid == self._itemInfo.gid then
    local uiIns = getfromweak(self._curSubContentWeakUiIns)
    if uiIns and uiIns.SetItem then
      uiIns:SetItem(item)
      ItemDetailConfig.evtItemDetailPanelNoBtn:Invoke(self)
    end
  end
end

-- Original source @ItemDetailContent.lua, lines 245-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_AddEventListener]
ItemDetailContent.AddEventListener = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtOnSellOrSplitOpenClicked, self._OnSellOrSplitOpenClicked, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtOnSellOrSplitCloseClicked, self._OnSellOrSplitCloseClicked, self)
  if IsHD() and not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
end

-- Original source @ItemDetailContent.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_RemoveEventListener]
ItemDetailContent.RemoveEventListener = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContent.lua, lines 263-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_CommonSetContentSubUI]
ItemDetailContent.CommonSetContentSubUI = function(self, uiId, setFinishCallback, bIsNoToStart)
  bIsNoToStart = setdefault(bIsNoToStart, false)
  self._wtRealContentSlot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)

  local function fLoadFinLogic(bManual)
    if not bManual then
      self:SubAsyncFrameUINum()
    end
    Facade.UIManager:RemoveSubUIByParent(self, self._wtRealContentSlot)
    local weakUiIns = Facade.UIManager:AddSubUI(self, uiId, self._wtRealContentSlot, nil)
    local uiIns = getfromweak(weakUiIns)
    if uiIns then
      if self._wtVerticalBox and self._wtVerticalBox.InvalidateLayoutAndVolatility then
        self._wtVerticalBox:InvalidateLayoutAndVolatility()
      else
        logerror("self._wtVerticalBox error ", debug.traceback())
      end
      if uiIns.Reset then
        uiIns:Reset()
      end
      local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
      if slot then
        local commonAnchor = FAnchors()
        commonAnchor.Minimum = FVector2D(0, 0)
        commonAnchor.Maximum = FVector2D(1, 0)
        slot:SetOffsets(FMargin(0, 0, 0, 0))
        slot:SetAnchors(commonAnchor)
        slot:SetAutoSize(true)
      end
      self._asyncCreateUIInst = self._asyncCreateUIInst - 1
      self._curSubContentWeakUiIns = weakUiIns
      if not bIsNoToStart and self._ItemDetaiLView and self._ItemDetaiLView._wtScrollBoxContent and self._ItemDetaiLView._wtScrollBoxContent.ScrollToStart then
        self._ItemDetaiLView._wtScrollBoxContent:ScrollToStart()
      end
      if setFinishCallback then
        setFinishCallback(uiIns)
      end
    else
      logerror("ItemDetailContent:_CommonSetContentSubUI:UIManager:AddSubUI: weakUiIns is nil!")
    end
  end

  local function fLoadFinCallback(mapPath2ResIns)
    fLoadFinLogic()
  end

  self._asyncCreateUIInst = self._asyncCreateUIInst + 1
  if Facade.UIManager:CheckUIHasBeenLoaded(uiId) then
    fLoadFinLogic(true)
  else
    self:AddAsyncFrameUINum()
    local uiBatchId = Facade.UIManager:AsyncLoadUIResOnly(uiId, fLoadFinCallback, nil)
    table.insert(self._asyncCreateUIBatchId, uiBatchId)
  end
end

-- Original source @ItemDetailContent.lua, lines 331-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetWeaponDetail]
ItemDetailContent.SetWeaponDetail = function(self, bIsNoToStart)
  bIsNoToStart = setdefault(bIsNoToStart, false)

  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    exArgs.bCanDragAdapter = self._bCanDragAdapter
    exArgs.bAdapterCanFastUnequip = self._bAdapterCanFastUnequip
    exArgs.bAdapterTipsShowBtton = self._bAdapterTipsShowBtton
    exArgs.weaponShowState = self._weaponShowState
    exArgs.fUnEquipWeaponBulletCallback = self._fUnEquipWeaponBulletCallback
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
    if itemIns.bShowBtn then
      itemIns.btnTypeCfg.btnGroupType = ItemDetailConfig.EBtnGroupType.Item
      self:AddBtnType(itemIns.btnTypeCfg)
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentWeapon, OnCreateSubUIFinished, bIsNoToStart)
end

-- Original source @ItemDetailContent.lua, lines 351-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetBulletDetail]
ItemDetailContent.SetBulletDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentBullet, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 360-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_AfterLoadContentUI]
ItemDetailContent.AfterLoadContentUI = function(self)
  if IsHD() then
    self:EnableSubUINavigation(true)
  end
  if self._asyncCreateUIInst > 0 then
    return
  end
  for _, delayFuncInfo in ipairs(self._funcAfterContentFinish) do
    delayFuncInfo.func(self, unpack(delayFuncInfo.args))
  end
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailContent.lua, lines 377-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetAirbrushDetail]
ItemDetailContent.SetAirbrushDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentAirbrush, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 386-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetMedicineAndFoodDetail]
ItemDetailContent.SetMedicineAndFoodDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentMedicineAndFood, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 396-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetDeployVehicleDetail]
ItemDetailContent.SetDeployVehicleDetail = function(self)
  self._bDeployVehicleDetail = true

  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {bDeployVehicle = true}
    itemIns:SetItem(self._itemInfo, exArgs)
    if self._wtUsePlaceInGame then
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.Collapsed)
    end
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentMedicineAndFood, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 411-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetPokerBoxDetail]
ItemDetailContent.SetPokerBoxDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    if itemIns and self._itemInfo then
      local exArgs = {}
      
      itemIns:SetItem(self._itemInfo, exArgs)
    end
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentPokerBox, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 422-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetContainerDetail]
ItemDetailContent.SetContainerDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo, exArgs)
    
    self:_AfterLoadContentUI()
  end

  local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
  self:_CommonSetContentSubUI(bInGame and UIName2ID.ItemDetailContentContainerInGame or UIName2ID.ItemDetailContentContainer, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 436-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetBagAndChestDetail]
ItemDetailContent.SetBagAndChestDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo, exArgs)
    
    self:_AfterLoadContentUI()
  end

  local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentBagAndChest, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 447-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetDepotDetailNew]
ItemDetailContent.SetDepotDetailNew = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo, exArgs)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentContainer, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 458-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetArmorDetail]
ItemDetailContent.SetArmorDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentArmor, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 467-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetHelmetDetail]
ItemDetailContent.SetHelmetDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentHelmet, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 476-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetAdapterDetail]
ItemDetailContent.SetAdapterDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    exArgs.bCanDragAdapter = self._bCanDragAdapter
    exArgs.bAdapterCanFastUnequip = self._bAdapterCanFastUnequip
    exArgs.bAdapterTipsShowBtton = self._bAdapterTipsShowBtton
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentAdapter, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 488-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_GetKeyInfoData]
ItemDetailContent.GetKeyInfoData = function(self, itemId)
  if Module.ItemDetail.Config.KeyInfoConfig == nil then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyInfoConfigFail)
    return
  end
  local keyInfoData = Module.ItemDetail.Config.KeyInfoConfig[tostring(itemId)]
  if keyInfoData then
    return keyInfoData
  else
  end
end

-- Original source @ItemDetailContent.lua, lines 502-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetKeyDetail]
ItemDetailContent.SetKeyDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
    if itemIns.bShowBtn then
      itemIns.btnTypeCfg.btnGroupType = ItemDetailConfig.EBtnGroupType.Item
      self:AddBtnType(itemIns.btnTypeCfg)
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentKey, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 515-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetGiftDetail]
ItemDetailContent.SetGiftDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {detailContent = self}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentGift, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 524-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetCollectableDetail]
ItemDetailContent.SetCollectableDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentCollectable, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 533-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetKeyCaseDetail]
ItemDetailContent.SetKeyCaseDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
    if itemIns.bShowBtn then
      itemIns.btnTypeCfg.btnGroupType = ItemDetailConfig.EBtnGroupType.Item
      self:AddBtnType(itemIns.btnTypeCfg)
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentKeyCase, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 546-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetKeyCaseUnlockDetail]
ItemDetailContent.SetKeyCaseUnlockDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentKeyCaseUnlock, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 555-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetArmedForceItemDetail]
ItemDetailContent.SetArmedForceItemDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentArmedForceItem, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 565-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetCommercializeDetail]
ItemDetailContent.SetCommercializeDetail = function(self)
  local _, defaultTypeText = ItemDetailLogic.IsCommercializeItem(self._itemInfo)
  local typeText = defaultTypeText
  local levelText
  local badgeCheckItemId = ItemDetailLogic.GetBadgeCheckItemId(self._itemInfo)
  local bIsUpgradableBadge = ItemDetailLogic.IsUpgradableBadgeItem(badgeCheckItemId)
  if bIsUpgradableBadge then
    typeText = ItemDetailConfig.Loc.UpgradableBadge
    local badgeLevel = ItemDetailLogic.GetBadgeLevelByBadgeId(badgeCheckItemId)
    if badgeLevel then
      levelText = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.BadgeLevelFormat, {Level = badgeLevel})
    else
      logwarning("Commercialize:_SetCommercializeDetail upgradable badge level is nil, itemId =", self._itemInfo and self._itemInfo.id, "badgeId =", badgeCheckItemId)
    end
    self:AddBtnType({
      btnGroupType = ItemDetailConfig.EBtnGroupType.Item,
      fOnClick = ItemDetailLogic.OnBadgeUpgradePreviewBtnClicked,
      txt = ItemDetailConfig.Loc.BadgeUpgradePreview,
      pcRightIcon = ItemDetailConfig.pcRightIconList.Source
    })
    loginfo("Commercialize:_SetCommercializeDetail AddBtnType BadgeUpgradePreview, itemId =", self._itemInfo and self._itemInfo.id, "badgeCheckItemId =", badgeCheckItemId)
  end
  loginfo("Commercialize:_SetCommercializeDetail itemId =", self._itemInfo and self._itemInfo.id, "badgeCheckItemId =", badgeCheckItemId, "bIsUpgradableBadge =", bIsUpgradableBadge, "typeText =", typeText, "levelText =", levelText)

  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo, {typeText = typeText, levelText = levelText})
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentCommercialize, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 609-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetRedEnvelopeDetail]
ItemDetailContent.SetRedEnvelopeDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentRedEnvelope, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 617-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetOrnamentsDetail]
ItemDetailContent.SetOrnamentsDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
    if IsHD() then
      self._wtContentOrnaments = itemIns
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentOrnaments, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 631-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetOtherDetail]
ItemDetailContent.SetOtherDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentOther, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 640-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetMeleeWeaponDetail]
ItemDetailContent.SetMeleeWeaponDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemInfo)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentMeleesWeapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 648-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetCollectionDetail]
ItemDetailContent.SetCollectionDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemdetailContentCollection, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 657-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetBluePrintCollectionDetail]
ItemDetailContent.SetBluePrintCollectionDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemdetailContentBluePrintWeapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 667-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetWeaponMysticalSkinDetail]
ItemDetailContent.SetWeaponMysticalSkinDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
    if IsHD() then
      self._wtContentWeaponMysticalSkin = itemIns
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentWeaponMysticalSkin, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 681-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetWeaponSkinDetail]
ItemDetailContent.SetWeaponSkinDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemInfo, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentWeaponSkin, OnCreateSubUIFinished)
end

-- Original source @ItemDetailContent.lua, lines 690-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetItemDesc]
ItemDetailContent.SetItemDesc = function(self)
  local outStr = ItemDetailLogic.GetItemDesc(self._itemInfo)
  self._wtDesc:SetText(outStr)
  self._wtDesc:SetAutoWrapText(true)
end

-- Original source @ItemDetailContent.lua, lines 697-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SetWeaponRackUI]
ItemDetailContent.SetWeaponRackUI = function(self, bShowWeaponRack)
  local bIsValid = isvalid(self._wtWeaponRack)
  if not bIsValid then
    logerror("ItemDetailContent:_SetWeaponRackUI -- self._wtWeaponRack is nil!!!", self._wtWeaponRack)
    return
  end
  local bUnreceived = self:IsUnreceived()
  local rawPropInfo = isvalid(self._itemInfo) and self._itemInfo:GetRawPropInfo() or nil
  local bHasWeaponRackData = isvalid(rawPropInfo) and rawPropInfo.weapon_rack ~= nil
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local bIsSOL = armedForceMode == EArmedForceMode.SOL
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  local bIsArena = Server.GameModeServer:IsArena()
  bShowWeaponRack = bShowWeaponRack and (not bUnreceived or bHasWeaponRackData) and bIsSOL and not bIsChallenge and not bIsArena and Module.CollectionRoom:IsShowWeaponRackItemDetailData()
  if not bShowWeaponRack then
    self._wtWeaponRack:Collapsed()
    return
  end
  self._wtWeaponRack:SelfHitTestInvisible()
  self._wtWeaponRack:SetItem(self._itemInfo)
end

-- Original source @ItemDetailContent.lua, lines 720-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:IsUnreceived]
ItemDetailContent.IsUnreceived = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.IsUnreceived
  if not bIsValid then
    return true
  end
  return self._itemInfo:IsUnreceived()
end

-- Original source @ItemDetailContent.lua, lines 729-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_InitSourceAndUsePlace]
ItemDetailContent.InitSourceAndUsePlace = function(self)
  self._allSourceInfo = {}
  self._allUsePlaceInfo = {}
  ItemDetailLogic.InitSource(self._itemInfo, self._allSourceInfo)
  ItemDetailLogic.InitUsePlace(self._itemInfo, self._allUsePlaceInfo)
end

-- Original source @ItemDetailContent.lua, lines 736-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_RefreshSource]
ItemDetailContent.RefreshSource = function(self)
  self._sourceBtnMap = {}
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    local bHaveSource = false
    local subTitle = ItemDetailConfig.Loc.titleSource
    self._sourceDataList = {}
    local sourceType = {}
    for _, sourceInfo in ipairs(self._allSourceInfo) do
      if #sourceInfo.dataList > 0 then
        table.insert(sourceType, sourceInfo.sourceType)
        for _, datalist in pairs(sourceInfo.dataList) do
          table.insert(self._sourceDataList, datalist)
        end
      end
    end
    if #self._sourceDataList > 0 then
      table.sort(self._sourceDataList, ItemDetailContent.FuncSortWeight)
      bHaveSource = true
    end
    local sourceTypeList = {}
    for _, sourceType in pairs(sourceType) do
      local sourceTypeName = ItemDetailConfig.SourceText[sourceType]
      table.insert(sourceTypeList, sourceTypeName)
    end
    if bHaveSource and self._bSourceVisible then
      local btnType = {
        fOnClickWithSelf = CreateCallBack(self.OnCheckSourceBoxClicked, self),
        txt = ItemDetailConfig.Loc.titleSource,
        pcRightIcon = ItemDetailConfig.pcRightIconList.Source,
        btnGroupType = ItemDetailConfig.EBtnGroupType.SourceAndUsePlace,
        btnType = ItemDetailConfig.ItemBtnKey.InnerSource
      }
      self:AddBtnType(btnType)
    else
    end
  else
  end
end

-- Original source @ItemDetailContent.lua, lines 842-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnCheckSourceBoxClicked]
ItemDetailContent.OnCheckSourceBoxClicked = function(self)
  local tipsAlignWidget = self._bigTipsAlignWidget or self
  local title = ItemDetailConfig.Loc.titleSource
  local loadFinCall
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    function loadFinCall(uiIns)
      local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      
      if uiController then
        uiController:SetUIToLastPos(uiIns)
      end
    end
  end
  local handle = Module.CommonTips:ShowDescriptionWindow(self, title, nil, self._sourceDataList, tipsAlignWidget, nil, nil, loadFinCall)
  if handle == nil then
    return
  end
end

-- Original source @ItemDetailContent.lua, lines 871-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_RefreshUsePlace]
ItemDetailContent.RefreshUsePlace = function(self)
  if self._bDeployVehicleDetail then
    if self._wtUsePlaceInGame then
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.Collapsed)
    end
    return
  end
  local itemFeature = self._itemInfo:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment and itemFeature:IsExtendItem() then
    if self._wtUsePlaceInGame then
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.Collapsed)
    end
    return
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    if self._wtUsePlaceInGame then
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.Collapsed)
    end
    local bHaveUsePlace = false
    local subTitle = ItemDetailConfig.Loc.titleUsePlace
    self._usePlaceDataList = {}
    local sourceType = {}
    for _, sourceInfo in ipairs(self._allUsePlaceInfo) do
      if #sourceInfo.dataList > 0 then
        table.insert(sourceType, sourceInfo.sourceType)
        for _, datalist in pairs(sourceInfo.dataList) do
          table.insert(self._usePlaceDataList, datalist)
        end
      end
    end
    if #self._usePlaceDataList > 0 then
      table.sort(self._usePlaceDataList, ItemDetailContent.FuncSortWeight)
      bHaveUsePlace = true
    end
    local sourceTypeList = {}
    for _, sourceType in pairs(sourceType) do
      local sourceTypeName = ItemDetailConfig.UsePlaceText[sourceType]
      table.insert(sourceTypeList, sourceTypeName)
    end
    if bHaveUsePlace and self._bUsePlaceVisible then
      local btnType = {
        fOnClickWithSelf = CreateCallBack(self.OnCheckUsePlaceBoxClicked, self),
        txt = ItemDetailConfig.Loc.titleUsePlace,
        pcRightIcon = ItemDetailConfig.pcRightIconList.Usage,
        btnGroupType = ItemDetailConfig.EBtnGroupType.SourceAndUsePlace,
        btnType = ItemDetailConfig.ItemBtnKey.InnerUsePlace
      }
      self:AddBtnType(btnType)
    else
    end
  else
    local title = {}
    local bHaveUsePlace = false
    for _, usePlaceInfo in ipairs(self._allUsePlaceInfo) do
      if #usePlaceInfo.dataList > 0 then
        bHaveUsePlace = true
        local name = ItemDetailConfig.UsePlaceText[usePlaceInfo.sourceType]
        table.insert(title, tostring(name))
      end
    end
    self._wtUsePlaceTextInGame:SetText(table.concat(title, " / "))
    if bHaveUsePlace and self._wtUsePlaceInGame then
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtUsePlaceInGame:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @ItemDetailContent.lua, lines 1018-1045.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:OnCheckUsePlaceBoxClicked]
ItemDetailContent.OnCheckUsePlaceBoxClicked = function(self)
  local tipsAlignWidget = self._bigTipsAlignWidget or self
  local title = ItemDetailConfig.Loc.titleUsePlace
  local loadFinCall
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    function loadFinCall(uiIns)
      local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
      
      if uiController then
        uiController:SetUIToLastPos(uiIns)
      end
    end
  end
  local handle = Module.CommonTips:ShowDescriptionWindow(self, title, nil, self._usePlaceDataList, tipsAlignWidget, nil, nil, loadFinCall)
  if handle == nil then
    return
  end
end

-- Original source @ItemDetailContent.lua, lines 1047-1051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnScrolled]
ItemDetailContent.OnScrolled = function(self, CurOffset)
  if self._onContentScrollCallback then
    self._onContentScrollCallback(CurOffset)
  end
end

-- Original source @ItemDetailContent.lua, lines 1059-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetItem]
ItemDetailContent.SetItem = function(self, itemInfo, bForceReset, bIsNoToStart, bItemMoveCmd, bIconItemShow, itemDetaiLView)
  bForceReset = setdefault(bForceReset, false)
  bIsNoToStart = setdefault(bIsNoToStart, false)
  bItemMoveCmd = setdefault(bItemMoveCmd, false)
  self._bIconItemShow = setdefault(bIconItemShow, true)
  self._bDeployVehicleDetail = false
  if itemDetaiLView then
    self._ItemDetaiLView = itemDetaiLView
  end
  self._bSourceVisible = true
  self._bUsePlaceVisible = true
  if itemInfo == nil then
    logerror(" ItemDetailContent SetItem : itemInfo is nil ")
    return
  end
  self._itemInfo = itemInfo
  loginfo("ItemDetailContent:SetItem", itemInfo.id, bForceReset, bIsNoToStart, bItemMoveCmd, self._asyncCreateUIBatchId and #self._asyncCreateUIBatchId)
  if IsHD() then
    self._wtContentWeaponMysticalSkin = nil
    self._wtContentOrnaments = nil
  end
  if bForceReset == false and self._asyncCreateUIInst > 0 then
    return
  else
    self:_ClearAsyncLoadLogic()
  end
  if not self._bShowCommonContentBtn then
    self:InitContentBtnCfg(true, true, self, self._wtBtnWrapBox, nil, UIName2ID.ItemDetailDFCommonButtonV3S1, self._wContentSlotTop)
  end
  if not self._bIconItemShow and self._bAdjustBtnPosWhenIconHide and self._wtBtnWrapBox2 then
    self._btnParent = self
    self._btnParentSlot = self._wtBtnWrapBox2
    self._wtBtnLine:Collapsed()
  end
  table.removeByFunc(self._btnTypeList, ItemDetailContent.BtnTypeRemoveFunc)
  if bItemMoveCmd then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnWrapBox)
  else
    Facade.UIManager:RemoveSubUIByParent(self, self._wContentSlotTop)
  end
  self:_CreateTimerDelayShowSourceAndUsePlace()
  self:_CreateTimerDelayShowOtherBtnList()
  local itemFeature = self._itemInfo:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemInfo.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemInfo.id)
  local itemThirdType = ItemHelperTool.GetThirdTypeById(self._itemInfo.id)
  local bShowWeaponRack = false
  if ItemHelperTool.IsArmedForceUniquePropByItem(self._itemInfo) then
    self:_SetArmedForceItemDetail()
  elseif featureType == EFeatureType.Default and itemFeature:IsCollecionItem() then
    self:_SetCollectionDetail()
  elseif featureType == EFeatureType.Weapon then
    if itemMainType == EItemType.WeaponSkin then
      local bIsMPHeroItemSkin = self._itemInfo.IsMPHeroItemSkin and self._itemInfo:IsMPHeroItemSkin()
      if bIsMPHeroItemSkin then
        self._wtRealContentSlot:SetVisibility(ESlateVisibility.Collapsed)
      elseif itemThirdType == 0 then
        self:_SetWeaponMysticalSkinDetail()
      else
        self:_SetWeaponSkinDetail()
      end
    elseif itemFeature:IsKnife() then
      self:_SetMeleeWeaponDetail()
    elseif itemFeature:IsAirBrush() then
      self:_SetAirbrushDetail()
    elseif itemFeature:IsMeleeWeapon() then
      self:_SetOtherDetail()
    else
      bShowWeaponRack = true
      self:_SetWeaponDetail(bIsNoToStart)
    end
  elseif featureType == EFeatureType.Bullet then
    self:_SetBulletDetail()
  elseif featureType == EFeatureType.Health and itemFeature:IsMedicine() then
    self:_SetMedicineAndFoodDetail()
  elseif featureType == EFeatureType.Equipment then
    if itemFeature:IsKeyChain() then
      self:_SetKeyCaseDetail()
    elseif itemFeature:IsContainerItem() then
      if itemFeature:IsBag() or itemFeature:IsChestHanging() then
        self:_SetBagAndChestDetail()
      else
        self:_SetContainerDetail()
      end
    elseif itemFeature:IsExtendItem() then
      self:_SetDepotDetailNew()
    elseif itemFeature:IsBreastPlate() then
      self:_SetArmorDetail()
    elseif itemFeature:IsHelmet() then
      self:_SetHelmetDetail()
    end
  elseif featureType == EFeatureType.Adapter and itemFeature:IsAdapter() then
    self:_SetAdapterDetail()
  elseif featureType == EFeatureType.Key then
    self:_SetKeyDetail()
  elseif featureType == EFeatureType.Reward then
    self:_SetGiftDetail()
  elseif featureType == EFeatureType.Default and (itemFeature:IsRedEnvelope() or itemFeature:IsHongBao()) then
    self:_SetRedEnvelopeDetail()
  elseif featureType == EFeatureType.Default and itemFeature:IsPokerBoxItem() then
    self:_SetPokerBoxDetail()
  elseif featureType == EFeatureType.Default and itemFeature:IsCollectableItem() and ItemDetailLogic.IsDeployVehicleItem(self._itemInfo) then
    loginfo("[DeployVehicle] dispatch _SetDeployVehicleDetail itemId =", self._itemInfo and self._itemInfo.id, "featureType =", featureType, "itemMainType =", itemMainType)
    self:_SetDeployVehicleDetail()
  elseif featureType == EFeatureType.Default and itemFeature:IsCollectableItem() then
    self:_SetCollectableDetail()
  elseif featureType == EFeatureType.KeyBoxUnlockItem then
    self:_SetKeyCaseUnlockDetail()
  elseif itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant then
    self:_SetOrnamentsDetail()
  elseif ItemDetailLogic.IsCommercializeItem(self._itemInfo) then
    self:_SetCommercializeDetail()
  else
    self:_SetOtherDetail()
  end
  self:_SetItemDesc()
  self:_SetWeaponRackUI(bShowWeaponRack)
  self._wtBtnWrapBox:SelfHitTestInvisible()
  self:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
end

-- Original source @ItemDetailContent.lua, lines 1229-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_ClearTimerDelayShowSourceAndUsePlace]
ItemDetailContent.ClearTimerDelayShowSourceAndUsePlace = function(self)
  if self._timerDelayShowSourceAndUsePlace then
    Timer.CancelDelay(self._timerDelayShowSourceAndUsePlace)
    self._timerDelayShowSourceAndUsePlace = nil
  end
end

-- Original source @ItemDetailContent.lua, lines 1236-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_CreateTimerDelayShowSourceAndUsePlace]
ItemDetailContent.CreateTimerDelayShowSourceAndUsePlace = function(self)
  self:_ClearTimerDelayShowSourceAndUsePlace()
  self._timerDelayShowSourceAndUsePlace = Timer.DelayCall(0.1, self._DelayShowSourceAndUsePlace, self)
  self:AddAsyncFrameUINum()
end

-- Original source @ItemDetailContent.lua, lines 1242-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_DelayShowSourceAndUsePlace]
ItemDetailContent.DelayShowSourceAndUsePlace = function(self)
  self._timerDelayShowSourceAndUsePlace = nil
  self:_InitSourceAndUsePlace()
  self:_RefreshSource()
  self:_RefreshUsePlace()
  self:SubAsyncFrameUINum()
end

-- Original source @ItemDetailContent.lua, lines 1251-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponAttrOffset]
ItemDetailContent.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponAttrOffset then
      self._curSubContentWeakUiIns:SetWeaponAttrOffset(weaponAttrOffset, weaponAttrAlignment)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponAttrOffset,
      args = {weaponAttrOffset, weaponAttrAlignment}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1283-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetKeyDurabilityVisible]
ItemDetailContent.SetKeyDurabilityVisible = function(self, bVisible)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetKeyDurabilityVisible then
      self._curSubContentWeakUiIns:SetKeyDurabilityVisible(bVisible)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetKeyDurabilityVisible,
      args = {bVisible}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1299-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetSourceDescVisible]
ItemDetailContent.SetSourceDescVisible = function(self, bVisible)
  self._bSourceVisible = bVisible
end

-- Original source @ItemDetailContent.lua, lines 1311-1321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetUsePlaceDescVisible]
ItemDetailContent.SetUsePlaceDescVisible = function(self, bVisible)
  self._bUsePlaceVisible = bVisible
end

-- Original source @ItemDetailContent.lua, lines 1323-1325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetAdjustBtnPosWhenIconHide]
ItemDetailContent.SetAdjustBtnPosWhenIconHide = function(self, bAdjustBtnPosWhenIconHide)
  self._bAdjustBtnPosWhenIconHide = bAdjustBtnPosWhenIconHide
end

-- Original source @ItemDetailContent.lua, lines 1327-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponAdapterVisible]
ItemDetailContent.SetWeaponAdapterVisible = function(self, bVisible)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponAdapterVisible then
      self._curSubContentWeakUiIns:SetWeaponAdapterVisible(bVisible)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponAdapterVisible,
      args = {bVisible}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1343-1357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponBulletVisible]
ItemDetailContent.SetWeaponBulletVisible = function(self, bVisible)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponBulletVisible then
      self._curSubContentWeakUiIns:SetWeaponBulletVisible(bVisible)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponBulletVisible,
      args = {bVisible}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1359-1373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponBulletUnEquipVisible]
ItemDetailContent.SetWeaponBulletUnEquipVisible = function(self, bVisible)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponBulletUnEquipVisible then
      self._curSubContentWeakUiIns:SetWeaponBulletUnEquipVisible(bVisible)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponBulletUnEquipVisible,
      args = {bVisible}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1375-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetBulletDamge]
ItemDetailContent.SetBulletDamge = function(self, damage, armorDamage)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetBulletDamge then
      self._curSubContentWeakUiIns:SetBulletDamge(damage, armorDamage)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetBulletDamge,
      args = {damage, armorDamage}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1391-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetSourceInfo]
ItemDetailContent.SetSourceInfo = function(self, sourceInfo)
  self._allSourceInfo = sourceInfo
  self:_RefreshSource()
end

-- Original source @ItemDetailContent.lua, lines 1396-1399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetUsePlaceInfo]
ItemDetailContent.SetUsePlaceInfo = function(self, usePlaceInfo)
  self._allUsePlaceInfo = usePlaceInfo
  self:_RefreshUsePlace()
end

-- Original source @ItemDetailContent.lua, lines 1401-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetAssemblyQuickOperationInfo]
ItemDetailContent.SetAssemblyQuickOperationInfo = function(self, fUnEquipWeaponBulletCallback)
  self._fUnEquipWeaponBulletCallback = fUnEquipWeaponBulletCallback
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetAssemblyQuickOperationInfo then
      self._curSubContentWeakUiIns:SetAssemblyQuickOperationInfo(fUnEquipWeaponBulletCallback)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetAssemblyQuickOperationInfo,
      args = {fUnEquipWeaponBulletCallback}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1418-1433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetAdapterDragState]
ItemDetailContent.SetAdapterDragState = function(self, bCanDrag)
  self._bCanDragAdapter = bCanDrag
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetAdapterDragState then
      self._curSubContentWeakUiIns:SetAdapterDragState(bCanDrag)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetAdapterDragState,
      args = {bCanDrag}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1435-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetAdapterTipsShowButtonState]
ItemDetailContent.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self._bAdapterTipsShowBtton = bTipsShowBtton
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetAdapterTipsShowButtonState then
      self._curSubContentWeakUiIns:SetAdapterTipsShowButtonState(bTipsShowBtton)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetAdapterTipsShowButtonState,
      args = {bTipsShowBtton}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1452-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetAdapterFastUnequipState]
ItemDetailContent.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self._bAdapterCanFastUnequip = bCanFastUnequip
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetAdapterFastUnequipState then
      self._curSubContentWeakUiIns:SetAdapterFastUnequipState(bCanFastUnequip)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetAdapterFastUnequipState,
      args = {bCanFastUnequip}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1469-1484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetOnPoorWeaponState]
ItemDetailContent.SetOnPoorWeaponState = function(self, bOnPoorWeapon)
  self._bOnPoorWeapon = bOnPoorWeapon
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetOnPoorWeaponState then
      self._curSubContentWeakUiIns:SetOnPoorWeaponState(bOnPoorWeapon)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetOnPoorWeaponState,
      args = {bOnPoorWeapon}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1487-1502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponShowState]
ItemDetailContent.SetWeaponShowState = function(self, showState)
  self._weaponShowState = showState
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponShowState then
      self._curSubContentWeakUiIns:SetWeaponShowState(showState)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponShowState,
      args = {showState}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1505-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetWeaponTipsShowDirection]
ItemDetailContent.SetWeaponTipsShowDirection = function(self, direction)
  self._weaponTipsShowDirection = direction
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponTipsShowDirection then
      self._curSubContentWeakUiIns:SetWeaponTipsShowDirection(direction)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponTipsShowDirection,
      args = {direction}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1523-1537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:HideAllTipsBtn]
ItemDetailContent.HideAllTipsBtn = function(self)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.HideAllTipsBtn then
      self._curSubContentWeakUiIns:HideAllTipsBtn()
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.HideAllTipsBtn,
      args = {}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1541-1564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:PlayBreathAnimSource]
ItemDetailContent.PlayBreathAnimSource = function(self, btnType, times)
  times = setdefault(times, 0)
  if 0 < self._asyncCreateUIInst then
    table.insert(self._funcAfterContentFinish, {
      func = self.PlayBreathAnimSource,
      args = {btnType, times}
    })
  else
    local uiIns = self._sourceBtnMap[btnType]
    if uiIns then
      uiIns:PlayWidgetAnim(uiIns.BreathAnim, times)
    else
      function self._afterSourceBtnLoadCallback()
        local uiIns = self._sourceBtnMap[btnType]
        
        if uiIns then
          uiIns:PlayWidgetAnim(uiIns.BreathAnim, times)
        end
      end
    end
  end
end

-- Original source @ItemDetailContent.lua, lines 1568-1585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:StopBreathAnimSource]
ItemDetailContent.StopBreathAnimSource = function(self, btnType)
  if self._asyncCreateUIInst > 0 then
    table.insert(self._funcAfterContentFinish, {
      func = self.StopBreathAnimSource,
      args = {btnType}
    })
  else
    local uiIns = self._sourceBtnMap[btnType]
    if uiIns then
      uiIns:StopWidgetAnim(uiIns.BreathAnim)
    else
      self._afterSourceBtnLoadCallback = nil
    end
  end
end

-- Original source @ItemDetailContent.lua, lines 1587-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:Reset]
ItemDetailContent.Reset = function(self)
  self._afterSourceBtnLoadCallback = nil
  if self._curSubContentWeakUiIns then
    self._fUnEquipWeaponBulletCallback = nil
    self._curSubContentWeakUiIns = nil
    self._bCanDragAdapter = false
    self._bAdapterCanFastUnequip = false
    self._bAdapterTipsShowBtton = false
  end
  self._bAdjustBtnPosWhenIconHide = true
  self._bigTipsAlignWidget = nil
  self._funcAfterContentFinish = {}
  self:_ClearAsyncLoadLogic()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnWrapBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnWrapBox2)
  self._otherBtnList = nil
end

-- Original source @ItemDetailContent.lua, lines 1607-1623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_ClearAsyncLoadLogic]
ItemDetailContent.ClearAsyncLoadLogic = function(self)
  if self._asyncCreateUIBatchId and next(self._asyncCreateUIBatchId) then
    for _, uiBatchId in ipairs(self._asyncCreateUIBatchId) do
      if Facade.ResourceManager:CancelLoadByBatchId(uiBatchId) then
        local batch = Facade.ResourceManager:GetBatchByBatchId(uiBatchId)
        if batch and batch.mapPath2Idx then
          for path, _ in pairs(batch.mapPath2Idx) do
            loginfo("ItemDetailContent:_ClearAsyncLoadLogic---------子UI中断加载,已取消:", path)
          end
        end
      end
    end
  end
  self._asyncCreateUIBatchId = {}
  self._asyncCreateUIInst = 0
  self._asyncCreateBtnNum = 0
end

-- Original source @ItemDetailContent.lua, lines 1625-1640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetBigTipsAlignWidget]
ItemDetailContent.SetBigTipsAlignWidget = function(self, widget)
  self._bigTipsAlignWidget = widget
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetBigTipsAlignWidget then
      self._curSubContentWeakUiIns:SetBigTipsAlignWidget(widget)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetBigTipsAlignWidget,
      args = {widget}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1642-1656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetFromItemView]
ItemDetailContent.SetFromItemView = function(self, bFromItemDetailView)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetFromItemView then
      self._curSubContentWeakUiIns:SetFromItemView(bFromItemDetailView)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetFromItemView,
      args = {bFromItemDetailView}
    })
  end
end

-- Original source @ItemDetailContent.lua, lines 1658-1668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:AddToContent]
ItemDetailContent.AddToContent = function(self, widget)
end

-- Original source @ItemDetailContent.lua, lines 1683-1684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_SendToSafeHouse]
ItemDetailContent.SendToSafeHouse = function(self, btnType, scene)
end

-- Original source @ItemDetailContent.lua, lines 1688-1690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:GetBtnWrapBox]
ItemDetailContent.GetBtnWrapBox = function(self)
  return self._wtBtnWrapBox
end

-- Original source @ItemDetailContent.lua, lines 1692-1694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:GetContentSlot]
ItemDetailContent.GetContentSlot = function(self)
  return self._wContentSlotTop
end

-- Original source @ItemDetailContent.lua, lines 1696-1698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:GetBtnWrapBox2]
ItemDetailContent.GetBtnWrapBox2 = function(self)
  return self._wtBtnWrapBox2
end

-- Original source @ItemDetailContent.lua, lines 1700-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:AddBtnType]
ItemDetailContent.AddBtnType = function(self, btnType)
  if not btnType then
    logwarning("ItemDetailContent:AddBtnType >>> btnType is nil!")
    return
  end
  table.insert(self._btnTypeList, btnType)
end

-- Original source @ItemDetailContent.lua, lines 1708-1718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:ResetContentBtnCfg]
ItemDetailContent.ResetContentBtnCfg = function(self)
  self._bShowCommonContentBtn = nil
  self._bItemGeneralBtn = nil
  self._btnParent = nil
  self._btnParentSlot = nil
  self._btnTypeList = nil
  self._btnNavId = nil
  self._floorSlot = nil
  self._btnCreateFinished = nil
  self._btnExtraParams = nil
end

-- Original source @ItemDetailContent.lua, lines 1720-1731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:InitContentBtnCfg]
ItemDetailContent.InitContentBtnCfg = function(self, bShowCommonContentBtn, bItemGeneralBtn, btnParent, btnParentSlot, btnTypeList, btnNavId, floorSlot, btnCreateFinished, btnExtraParams)
  self._bShowCommonContentBtn = bShowCommonContentBtn
  self._bItemGeneralBtn = setdefault(bItemGeneralBtn, true)
  self._btnParent = setdefault(btnParent, self)
  self._btnParentSlot = setdefault(btnParentSlot, self._wtBtnWrapBox)
  self._btnTypeList = {}
  deepcopy(self._btnTypeList, btnTypeList or {})
  self._btnNavId = setdefault(btnNavId, UIName2ID.ItemDetailDFCommonButtonV3S1)
  self._floorSlot = setdefault(floorSlot, self._wContentSlotTop)
  self._btnCreateFinished = setdefault(btnCreateFinished, nil)
  self._btnExtraParams = setdefault(btnExtraParams, {})
end

-- Original source @ItemDetailContent.lua, lines 1733-1735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SetNeedHideUnequipBulletBtnState]
ItemDetailContent.SetNeedHideUnequipBulletBtnState = function(self, state)
  self._bNeedHideUnequipBulletBtn = state
end

-- Original source @ItemDetailContent.lua, lines 1737-1739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:AddAsyncFrameUINum]
ItemDetailContent.AddAsyncFrameUINum = function(self)
  self._asyncCreateBtnNum = self._asyncCreateBtnNum + 1
end

-- Original source @ItemDetailContent.lua, lines 1741-1747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:SubAsyncFrameUINum]
ItemDetailContent.SubAsyncFrameUINum = function(self)
  self._asyncCreateBtnNum = self._asyncCreateBtnNum - 1
  if self._asyncCreateBtnNum <= 0 then
    self._asyncCreateBtnNum = 0
    self:_OnProcessCreateBtn()
  end
end

-- Original source @ItemDetailContent.lua, lines 1749-1881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnProcessCreateBtn]
ItemDetailContent.OnProcessCreateBtn = function(self)
  if self._asyncCreateBtnNum > 0 then
    return
  end
  if 0 < #self._btnTypeList then
    if self._bIconItemShow and self._wtBtnLine then
      self._wtBtnLine:SelfHitTestInvisible()
    end
    if self._wtBtnWrapBox == self._btnParentSlot then
      self._wtBtnPanel:SelfHitTestInvisible()
    end
    if self._wtBtnWrapBox2 == self._btnParentSlot then
      self._wtBtnPanel2:SelfHitTestInvisible()
    end
    if self._bItemGeneralBtn then
      for inedx, btnType in ipairs(self._btnTypeList) do
        btnType.insertIDX = inedx
      end
      table.sort(self._btnTypeList, ItemDetailContent.BtnFuncSortWeight)
      
      local function fLoadFinLogic()
        Facade.UIManager:RemoveSubUIByParent(self._btnParent, self._btnParentSlot)
        for k, v in ipairs(self._btnTypeList) do
          local weakUiIns = Facade.UIManager:AddSubUI(self._btnParent, self._btnNavId, self._btnParentSlot, nil, self._itemInfo, v, self._floorSlot, table.unpack(self._btnExtraParams))
          if weakUiIns and getfromweak(weakUiIns) then
            if v.btnType == ItemDetailConfig.ItemBtnKey.InnerSource then
              self._InnerSourceWeakUIIns = weakUiIns
            end
            local uiIns = getfromweak(weakUiIns)
            if uiIns then
              uiIns:SetCppValue("bIsFocusable", true)
              Module.Guide:AddGuideWidgetProxy(string.format("guideProxyItemDetailContentBtn_%s", v.btnType), uiIns)
              if self._btnCreateFinished then
                self._btnCreateFinished(uiIns)
              end
              if self._bFromPop and IsHD() and uiIns.AddGamepadStyleListen then
                uiIns:AddGamepadStyleListen()
              end
              if self._bFromPop and k == 1 and UGPInputHelper.GetCurrentInputType(GetGameInstance()) == EGPInputType.Gamepad then
                WidgetUtil.SetUserFocusToWidget(uiIns, true)
              end
            end
          else
            logerror("ItemDetailContent:_OnProcessCreateBtn: weakUiIns is nil!")
          end
        end
        if self._ItemDetaiLView then
          self._ItemDetaiLView:SetBtnNum(#self._btnTypeList)
          Facade.UIManager:RemoveSubUIByParent(self._ItemDetaiLView, self._ItemDetaiLView._btnParentSlot)
          for k, v in ipairs(self._btnTypeList) do
            local weakUiIns = Facade.UIManager:AddSubUI(self._ItemDetaiLView, self._btnNavId, self._ItemDetaiLView._btnParentSlot, nil, self._itemInfo, v, self._floorSlot, table.unpack(self._btnExtraParams))
            if weakUiIns and getfromweak(weakUiIns) then
              local uiIns = getfromweak(weakUiIns)
              if uiIns then
                if self._btnCreateFinished then
                  self._btnCreateFinished(uiIns)
                end
                if self._bFromPop and IsHD() and uiIns.AddGamepadStyleListen then
                  uiIns:AddGamepadStyleListen()
                end
              end
            else
              logerror("ItemDetailContent:_OnProcessCreateBtn2: weakUiIns is nil!")
            end
          end
        end
      end
      
      local function fLoadFinCallback(mapPath2ResIns)
        fLoadFinLogic()
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(self._btnNavId) then
        fLoadFinLogic()
      else
        Facade.UIManager:AsyncLoadUIResOnly(self._btnNavId, fLoadFinCallback)
      end
    else
      local function fLoadFinLogic()
        Facade.UIManager:RemoveSubUIByParent(self._btnParent, self._btnParentSlot)
        
        local weakUiIns = Facade.UIManager:AddSubUI(self._btnParent, self._btnNavId, self._btnParentSlot, nil, self._itemInfo, self._btnTypeList, self._floorSlot, table.unpack(self._btnExtraParams))
        if weakUiIns and getfromweak(weakUiIns) then
          local uiIns = getfromweak(weakUiIns)
          if uiIns and self._btnCreateFinished then
            self._btnCreateFinished(uiIns)
          end
        else
          logerror("ItemDetailContent:_OnProcessCreateBtn: weakUiIns is nil!")
        end
        if self._ItemDetaiLView then
          self._ItemDetaiLView:SetBtnNum(#self._btnTypeList)
          Facade.UIManager:RemoveSubUIByParent(self._ItemDetaiLView, self._ItemDetaiLView._btnParentSlot)
          local weakUiIns = Facade.UIManager:AddSubUI(self._ItemDetaiLView, self._btnNavId, self._ItemDetaiLView._btnParentSlot, nil, self._itemInfo, self._btnTypeList, self._floorSlot, table.unpack(self._btnExtraParams))
          if weakUiIns and getfromweak(weakUiIns) then
            local uiIns = getfromweak(weakUiIns)
            if uiIns then
              uiIns:SetCppValue("bIsFocusable", true)
              if self._btnCreateFinished then
                self._btnCreateFinished(uiIns)
              end
            end
          else
            logerror("ItemDetailContent:_OnProcessCreateBtn2: weakUiIns is nil!")
          end
        end
      end
      
      local function fLoadFinCallback(mapPath2ResIns)
        fLoadFinLogic()
      end
      
      if Facade.UIManager:CheckUIHasBeenLoaded(self._btnNavId) then
        fLoadFinLogic()
      else
        Facade.UIManager:AsyncLoadUIResOnly(self._btnNavId, fLoadFinCallback)
      end
    end
  else
    if self._wtBtnLine then
      self._wtBtnLine:Collapsed()
    end
    if self._wtBtnPanel then
      self._wtBtnPanel:Collapsed()
    end
    if self._wtBtnPanel2 then
      self._wtBtnPanel2:Collapsed()
    end
    ItemDetailConfig.evtItemDetailPanelNoBtn:Invoke(self)
  end
end

-- Original source @ItemDetailContent.lua, lines 1883-1926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:BtnFuncSortWeight]
ItemDetailContent.BtnFuncSortWeight = function(a, b)
  if not a.btnGroupType then
    a.btnGroupType = ItemDetailConfig.EBtnGroupType.CommonOpt
    logwarning("ItemDetailContent:BtnFuncSortWeight: btnGroupType is nil! a.btnType: ", a.btnType)
  end
  if not b.btnGroupType then
    b.btnGroupType = ItemDetailConfig.EBtnGroupType.CommonOpt
    logwarning("ItemDetailContent:BtnFuncSortWeight: btnGroupType is nil! b.btnType: ", b.btnType)
  end
  if a.isRec then
    return true
  end
  if b.isRec then
    return false
  end
  local aOrder = table.orderfindkey(Module.ItemDetail.Config.InnerButtonAtTheBegin, a.btnType, false)
  local bOrder = table.orderfindkey(Module.ItemDetail.Config.InnerButtonAtTheBegin, b.btnType, false)
  if aOrder and bOrder then
    if aOrder ~= bOrder then
      return aOrder < bOrder
    else
      logwarning("ItemDetailContent:BtnFuncSortWeight: InnerButtonAtTheBegin is error! a.btnType: ", a.btnType)
      logwarning("ItemDetailContent:BtnFuncSortWeight: InnerButtonAtTheBegin is error! a.btnType: ", a.btnType)
      return false
    end
  else
    logwarning("ItemDetailContent:BtnFuncSortWeight: InnerButtonAtTheBegin is nil! a.btnType: ", a.btnType)
    logwarning("ItemDetailContent:BtnFuncSortWeight: InnerButtonAtTheBegin is nil! b.btnType: ", b.btnType)
  end
  if not aOrder then
    return false
  else
    return true
  end
end

-- Original source @ItemDetailContent.lua, lines 1929-1931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:RmoveItemBtn]
ItemDetailContent.RmoveItemBtn = function(self)
  table.removeByFunc(self._btnTypeList, ItemDetailContent.BtnTypeRemoveFuncByItem)
end

-- Original source @ItemDetailContent.lua, lines 1933-1935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:BtnTypeRemoveFunc]
ItemDetailContent.BtnTypeRemoveFunc = function(t)
  return t.btnGroupType and t.btnGroupType ~= ItemDetailConfig.EBtnGroupType.CommonOpt or false
end

-- Original source @ItemDetailContent.lua, lines 1937-1939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:BtnTypeRemoveFuncByItem]
ItemDetailContent.BtnTypeRemoveFuncByItem = function(t)
  return t.btnGroupType and t.btnGroupType == ItemDetailConfig.EBtnGroupType.Item or false
end

-- Original source @ItemDetailContent.lua, lines 1942-1944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:AddOtherBtnList]
ItemDetailContent.AddOtherBtnList = function(self, btnList)
  self._otherBtnList = btnList
end

-- Original source @ItemDetailContent.lua, lines 1946-1951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_ClearTimerDelayShowOtherBtnList]
ItemDetailContent.ClearTimerDelayShowOtherBtnList = function(self)
  if self._timerDelayShowOtherBtnList then
    Timer.CancelDelay(self._timerDelayShowOtherBtnList)
    self._timerDelayShowOtherBtnList = nil
  end
end

-- Original source @ItemDetailContent.lua, lines 1953-1957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_CreateTimerDelayShowOtherBtnList]
ItemDetailContent.CreateTimerDelayShowOtherBtnList = function(self)
  self:_ClearTimerDelayShowOtherBtnList()
  self._timerDelayShowOtherBtnList = Timer.DelayCall(0.1, self._DelayShowOtherBtnList, self)
  self:AddAsyncFrameUINum()
end

-- Original source @ItemDetailContent.lua, lines 1959-1963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_DelayShowOtherBtnList]
ItemDetailContent.DelayShowOtherBtnList = function(self)
  self._timerDelayShowOtherBtnList = nil
  self:_InternalAddOtherBtnList()
  self:SubAsyncFrameUINum()
end

-- Original source @ItemDetailContent.lua, lines 1965-1975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_InternalAddOtherBtnList]
ItemDetailContent.InternalAddOtherBtnList = function(self)
  local bIsEmpty = table.isempty(self._otherBtnList)
  if bIsEmpty then
    self._otherBtnList = nil
    return
  end
  for _, btnType in pairs(self._otherBtnList) do
    self:AddBtnType(btnType)
  end
  self._otherBtnList = nil
end

-- Original source @ItemDetailContent.lua, lines 1979-1984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:FuncSortWeight]
ItemDetailContent.FuncSortWeight = function(a, b)
  if a.sortIDX ~= b.sortIDX then
    return a.sortIDX < b.sortIDX
  end
  return a.insertIDX < b.insertIDX
end

-- Original source @ItemDetailContent.lua, lines 1986-2008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnSellOrSplitOpenClicked]
ItemDetailContent.OnSellOrSplitOpenClicked = function(self, itemStruct, btnTypeList)
  if self._wtBtnPanel then
    self._wtBtnPanel:Collapsed()
  end

  local function fLoadFinLogic()
    local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailViewBtnSplitBtn, self._wContentSlotTop, nil, itemStruct, btnTypeList)
    if weakUiIns and getfromweak(weakUiIns) then
    else
      logerror("ItemDetailContent:_OnSellOrSplitOpenClicked:UIManager:AddSubUI: weakUiIns is nil!")
    end
  end

  local function fLoadFinCallback(mapPath2ResIns)
    fLoadFinLogic()
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailViewBtnSplitBtn) then
    fLoadFinLogic()
  else
    Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailViewBtnSplitBtn, fLoadFinCallback)
  end
end

-- Original source @ItemDetailContent.lua, lines 2010-2015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnSellOrSplitCloseClicked]
ItemDetailContent.OnSellOrSplitCloseClicked = function(self)
  if self._wtBtnPanel then
    self._wtBtnPanel:SelfHitTestInvisible()
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wContentSlotTop)
end

-- Original source @ItemDetailContent.lua, lines 2017-2019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:MarkOpenFromPop]
ItemDetailContent.MarkOpenFromPop = function(self, bFromPop)
  self._bFromPop = bFromPop
end

-- Original source @ItemDetailContent.lua, lines 2021-2023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:GetSourceWeakUIIns]
ItemDetailContent.GetSourceWeakUIIns = function(self)
  return self._InnerSourceWeakUIIns
end

-- Original source @ItemDetailContent.lua, lines 2025-2032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:_OnInputTypeChanged]
ItemDetailContent.OnInputTypeChanged = function(self, InputType)
  if not IsHD() then
    return
  end
  if self._wtBtnWrapBox and self._wtBtnWrapBox.InvalidateLayoutAndVolatility then
    self._wtBtnWrapBox:InvalidateLayoutAndVolatility()
  end
end

-- Original source @ItemDetailContent.lua, lines 2034-2038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:ProcessVerticalBoxInvalidateLayoutAndVolatility]
ItemDetailContent.ProcessVerticalBoxInvalidateLayoutAndVolatility = function(self)
  if self._wtVerticalBox and self._wtVerticalBox.InvalidateLayoutAndVolatility then
    self._wtVerticalBox:InvalidateLayoutAndVolatility()
  end
end

-- Original source @ItemDetailContent.lua, lines 2041-2063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent][string:EnableSubUINavigation]
ItemDetailContent.EnableSubUINavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  local ItemDetailContentWeaponIns = getfromweak(self._curSubContentWeakUiIns)
  local bIsValid = isvalid(ItemDetailContentWeaponIns) and not hasdestroy(ItemDetailContentWeaponIns)
  if not bIsValid then
    return
  end
  if bEnable then
    local bInit = ItemDetailContentWeaponIns.InitShortcuts and (self._bInitShortcuts == nil or self._bInitShortcuts == false)
    if bInit then
      self._bInitShortcuts = true
      ItemDetailContentWeaponIns:InitShortcuts()
    end
  else
    local bRemove = ItemDetailContentWeaponIns.RemoveShortcuts
    if bRemove then
      self._bInitShortcuts = false
      ItemDetailContentWeaponIns:RemoveShortcuts()
    end
  end
end

return ItemDetailContent
