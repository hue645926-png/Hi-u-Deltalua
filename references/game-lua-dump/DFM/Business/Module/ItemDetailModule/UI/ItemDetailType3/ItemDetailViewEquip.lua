-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip
-- Debug sources: @ItemDetailViewEquip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailViewEquip = {}

-- Original source @ItemDetailViewEquip.lua, lines 17-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:Ctor]
ItemDetailViewEquip.Ctor = function(self)
  self._wtItemDetailTitle = self:Wnd("wItemDetailTitle", UIWidgetBase)
  self._wtScrollBoxContent = self:Wnd("wScrollBoxContent", UIScrollBox)
  self._wtRealContentSlot = self:Wnd("_wRealContentSlot", UIWidgetBase)
  self._wtExContentSlot = self:Wnd("DFNamedSlot_44", UIWidgetBase)
  self._wtCurrencyRichText = self:Wnd("wCurrencyText", UITextBlock)
  self._wtPanelPrice = self:Wnd("Price", UIWidgetBase)
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  self._wtExpirationSlot = self:Wnd("DFNamedSlot_0", UIWidgetBase)
  self._wtExpirationSlot:Collapsed()
  self._wtHasLine = self:Wnd("DFImage", UIImage)
  self._wtHasNum = self:Wnd("DFTextBlock_641", UITextBlock)
  self._wtDetailButtonPanel = self:Wnd("DFNamedSlot_Btn", UIWidgetBase)
  self._wtDetailButton = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  if self._wtDetailButton then
    self._wtDetailButton:Event("OnClicked", self._OnDetailButtonCallBack, self)
  end
  self._wBluePrintItem = self:Wnd("WBP_SlotCompBlueprintLabel", UIWidgetBase)
  self._wtCommonDownload = self:Wnd("WBP_CommonDownload", LiteCommonDownload)
  self._itemStruct = nil
  self._bInMp = false
  self._parent = nil
  self._bigTipsAlignWidget = nil
  self._tradeMode = ETradeMode.Sell
  self._callbackfunc = nil
  self._isShowBtn = true
  self._curSubContentWeakUiIns = nil
  self._asyncCreateUIInst = 0
  self._funcAfterContentFinish = {}
  self._bSourceVisible = true
  self._bUsePlaceVisible = true
  self._bShowLabelMark = true
  self._asyncCreateUIBatchId = {}
  self._exContentWeakUIIns = nil
  if IsHD() then
    self.evtOnMouseEnter = LuaEvent:NewIns("ItemDetailView.evtOnMouseEnter")
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 74-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnOpen]
ItemDetailViewEquip.OnOpen = function(self)
  if self.bAutoApplyThemeID then
    local themeID = Facade.UIManager:GetAutoApplyThemeID()
    self:OnApplyThemeIDChanged(themeID)
    self:AddLuaEvent(Facade.UIManager.Events.evtApplyThemeIDChanged, self.OnApplyThemeIDChanged, self)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnApplyThemeIDChanged]
ItemDetailViewEquip.OnApplyThemeIDChanged = function(self, themeID)
  if self.SetThemeID then
    self:SetThemeID(themeID)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetThemeID]
ItemDetailViewEquip.SetThemeID = function(self, themeID)
  if themeID == NONE_THEME_ID then
  elseif themeID == EThemeIDType.CrossOver then
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 96-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnClose]
ItemDetailViewEquip.OnClose = function(self)
  local _curRace = Module.ItemDetail.Field:GetAdapterRaceHandle()
  logerror("[ADAPTER_RACE][EQUIP-OnClose] self=", tostring(self), " curRace=", tostring(_curRace))
  if _curRace == self then
    Module.ItemDetail.Field:SetAdapterRaceHandle(nil)
  end
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtRealContentSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtExContentSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtExpirationSlot)
end

-- Original source @ItemDetailViewEquip.lua, lines 108-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnShowBegin]
ItemDetailViewEquip.OnShowBegin = function(self)
end

-- Original source @ItemDetailViewEquip.lua, lines 117-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnShow]
ItemDetailViewEquip.OnShow = function(self)
  Module.ItemDetail.Field:SetAdapterRaceHandle(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailViewEquip.lua, lines 122-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnHideBegin]
ItemDetailViewEquip.OnHideBegin = function(self)
  if IsHD() then
    self:EnableSubUINavigation(false)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:OnHide]
ItemDetailViewEquip.OnHide = function(self)
  local _curRace = Module.ItemDetail.Field:GetAdapterRaceHandle()
  logerror("[ADAPTER_RACE][EQUIP-OnHide] self=", tostring(self), " curRace=", tostring(_curRace))
  if _curRace == self then
    Module.ItemDetail.Field:SetAdapterRaceHandle(nil)
  end
  self:SetDetailBtnMainTitle(Module.ItemDetail.Config.Loc.ItemDetailViewEquipBtnDetailText)
  self:_RemoveEventListener()
end

-- Original source @ItemDetailViewEquip.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_OnItemDetailViewHide]
ItemDetailViewEquip.OnItemDetailViewHide = function(self)
  self:Collapsed()
end

-- Original source @ItemDetailViewEquip.lua, lines 145-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_OnItemMove]
ItemDetailViewEquip.OnItemMove = function(self, itemMoveCmd)
  local item = itemMoveCmd.item
  if self._itemStruct and itemMoveCmd.Reason == PropChangeType.Modify and item and item.gid == self._itemStruct.gid then
    self._itemStruct = item
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 153-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_AddEventListener]
ItemDetailViewEquip.AddEventListener = function(self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailViewHide, self._OnItemDetailViewHide, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  if IsHD() then
    self:Event("OnMouseEnterEvent", self._OnMouseEnter, self)
    self:Event("OnMouseLeaveEvent", self._OnMouseLeave, self)
  end
  ItemDetailLogic.BindWeaponDownloadHintRefresh(self)
end

-- Original source @ItemDetailViewEquip.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_RemoveEventListener]
ItemDetailViewEquip.RemoveEventListener = function(self)
  ItemDetailLogic.UnbindWeaponDownloadHintRefresh(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailViewEquip.lua, lines 175-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_UpdateDetailViewTitle]
ItemDetailViewEquip.UpdateDetailViewTitle = function(self)
  self._wtItemDetailTitle:SetItemTitle(self._itemStruct)
  self._wtItemDetailTitle:SetCloseBtnVisible(false)
end

-- Original source @ItemDetailViewEquip.lua, lines 180-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_UpdateDetailContent]
ItemDetailViewEquip.UpdateDetailContent = function(self)
  if self._itemStruct == nil then
    logerror("ItemDetailViewEquip _UpdateDetailContent : itemStruct is nil ")
    return
  end
  local itemFeature = self._itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemStruct.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemStruct.id)
  if ItemHelperTool.IsArmedForceUniquePropByItem(self._itemStruct) then
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Receiver and self._itemStruct.id ~= 18080000008 and self._itemStruct.id ~= 18080000018 then
      self:_SetArmedForceItemDetail()
    elseif self._SetArmedPropDetail then
      self:_SetArmedPropDetail()
    end
  elseif featureType == EFeatureType.Default and itemFeature:IsCollecionItem() then
    self:_SetCollectionDetail()
  elseif featureType == EFeatureType.Weapon then
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
      local bIsMPHeroItemSkin = self._itemStruct.IsMPHeroItemSkin and self._itemStruct:IsMPHeroItemSkin()
      if bIsMPHeroItemSkin then
        self._wtRealContentSlot:SetVisibility(ESlateVisibility.Collapsed)
      elseif ItemHelperTool.GetThirdTypeById(self._itemStruct.id) == 0 then
        self:_SetWeaponMysticalSkinDetail()
      else
        self:_SetWeaponSkinDetail()
      end
    elseif itemFeature:IsMeleeWeapon() then
      self:_SetMeleeWeaponDetail()
    else
      self:_SetWeaponDetail()
    end
  elseif featureType == EFeatureType.Bullet then
    self:_SetBulletDetail()
  elseif featureType == EFeatureType.Equipment then
    if itemFeature:IsKeyChain() then
      self:_SetKeyCaseDetail()
    elseif itemFeature:IsContainerItem() then
      self:_SetContainerDetail()
    elseif itemFeature:IsHelmet() or itemFeature:IsBreastPlate() then
      self:_SetArmorDetail()
    end
  elseif featureType == EFeatureType.Adapter and itemFeature:IsAdapter() then
    if self._SetAdapterDetail then
      self:_SetAdapterDetail()
    end
  elseif itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant then
    self:_SetOrnamentsDetail()
  elseif itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.Card then
    self:_SetEsportsCardDetail()
  elseif itemMainType == EItemType.Box then
    self:_SetBoxDetail()
  elseif featureType == EFeatureType.Reward then
    self:_SetCollectionDetail()
  elseif featureType == EFeatureType.Vehicle then
    self:_SetVehiclesDetail()
  elseif featureType == EFeatureType.HeroProps then
    self:_SetHeroPropsDetail()
  else
    self:_SetOtherDetail()
  end
  self:_SetItemDesc()
end

-- Original source @ItemDetailViewEquip.lua, lines 265-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_CommonSetContentSubUI]
ItemDetailViewEquip.CommonSetContentSubUI = function(self, uiId, setFinishCallback)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRealContentSlot)
  self._wtRealContentSlot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)

  local function fLoadFinCallback(mapPath2ResIns)
    local weakUiIns = Facade.UIManager:AddSubUI(self, uiId, self._wtRealContentSlot, nil)
    if weakUiIns and getfromweak(weakUiIns) then
      self._asyncCreateUIInst = self._asyncCreateUIInst - 1
      self._curSubContentWeakUiIns = weakUiIns
      if self._wtScrollBoxContent and self._wtScrollBoxContent.ScrollToStart then
        self._wtScrollBoxContent:ScrollToStart()
      end
      if setFinishCallback then
        setFinishCallback(getfromweak(weakUiIns))
      end
      self._CollectionWeaponSkinPanel = getfromweak(weakUiIns)
    else
      logerror("ItemDetailViewEquip:_CommonSetContentSubUI:UIManager:AddSubUI: weakUiIns is nil!")
    end
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(uiId) then
    local weakUiIns = Facade.UIManager:AddSubUI(self, uiId, self._wtRealContentSlot, nil)
    if weakUiIns and getfromweak(weakUiIns) then
      self._curSubContentWeakUiIns = weakUiIns
      if self._wtScrollBoxContent and self._wtScrollBoxContent.ScrollToStart then
        self._wtScrollBoxContent:ScrollToStart()
      end
      if setFinishCallback then
        setFinishCallback(getfromweak(weakUiIns))
      end
      self._CollectionWeaponSkinPanel = getfromweak(weakUiIns)
    else
      logerror("ItemDetailViewEquip:_CommonSetContentSubUI:UIManager:AddSubUI: weakUiIns is nil!")
    end
  else
    self._asyncCreateUIInst = self._asyncCreateUIInst + 1
    local uiBatchId = Facade.UIManager:AsyncLoadUIResOnly(uiId, fLoadFinCallback, nil)
    table.insert(self._asyncCreateUIBatchId, uiBatchId)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 314-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_AfterLoadContentUI]
ItemDetailViewEquip.AfterLoadContentUI = function(self)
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

-- Original source @ItemDetailViewEquip.lua, lines 330-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetWeaponSkinDetail]
ItemDetailViewEquip.SetWeaponSkinDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentWeaponSkin, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 339-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetWeaponMysticalSkinDetail]
ItemDetailViewEquip.SetWeaponMysticalSkinDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipWeaponMysticalSkin, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 348-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetCollectionDetail]
ItemDetailViewEquip.SetCollectionDetail = function(self)
  self._wtHasLine:SelfHitTestInvisible()
  self._wtHasNum:SelfHitTestInvisible()
  local num = 0
  local itemData = Server.CollectionServer:GetCollectionItemById(tonumber(self._itemStruct.id))
  if itemData ~= nil then
    num = itemData.num
  end
  if num > Module.CommonWidget.Config.CollectItemMaxShowNum then
    self._wtHasNum:SetText(string.format(Module.ItemDetail.Config.Loc.CollectionsNum, Module.CommonWidget.Config.CollectItemMaxShowNum))
  else
    self._wtHasNum:SetText(string.format(Module.ItemDetail.Config.Loc.CollectionsNum, num))
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 363-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetWeaponDetail]
ItemDetailViewEquip.SetWeaponDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    self._subItemIns = itemIns
    
    self:SetWeaponContent()
    itemIns:SetItem(self._itemStruct)
    itemIns:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
    itemIns:BindClickCallback(self._callbackfunc)
    itemIns:SetIsChecked(self.bChecked)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentWeapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 376-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetBulletDetail]
ItemDetailViewEquip.SetBulletDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentBullet, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 385-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetArmorDetail]
ItemDetailViewEquip.SetArmorDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentArmor, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 393-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetContainerDetail]
ItemDetailViewEquip.SetContainerDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentContainer, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 401-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetKeyCaseDetail]
ItemDetailViewEquip.SetKeyCaseDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentKeyCase, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 414-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetMeleeWeaponDetail]
ItemDetailViewEquip.SetMeleeWeaponDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentMeleesWeapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 422-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetOrnamentsDetail]
ItemDetailViewEquip.SetOrnamentsDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipOrnaments, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 430-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetBoxDetail]
ItemDetailViewEquip.SetBoxDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentBox, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 441-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetEsportsCardDetail]
ItemDetailViewEquip.SetEsportsCardDetail = function(self)
  local isEsportCard = Server.EsportsServer:GetTeamCardInfoByCardID(self._itemStruct and self._itemStruct.id)
  if not isEsportCard then
    return
  end

  local function OnCreateSubUIFinished(itemIns)
    if itemIns and itemIns.SetData then
      local params = self._cardDetailParams or {
        bShowLevel = true,
        bShowSupportAll = true,
        bShowSupportSelf = true,
        levelTipsData = nil,
        supportAllTipsData = nil,
        supportSelfTipsData = nil
      }
      itemIns:SetData(params)
    end
    self._cardDetailContentIns = itemIns
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.EsportsReelBettingContentStreamlineCard, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 477-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetCardDetailParams]
ItemDetailViewEquip.SetCardDetailParams = function(self, params)
  self._cardDetailParams = params
end

-- Original source @ItemDetailViewEquip.lua, lines 483-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:RefreshCardDetailData]
ItemDetailViewEquip.RefreshCardDetailData = function(self, params)
  self._cardDetailParams = params
  if self._cardDetailContentIns and not hasdestroy(self._cardDetailContentIns) and self._cardDetailContentIns.SetData then
    self._cardDetailContentIns:SetData(params)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 491-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_Reset]
ItemDetailViewEquip.Reset = function(self)
  self._tradeMode = ETradeMode.Sell
  self._wtHasLine:Collapsed()
  self._wtHasNum:Collapsed()
  self:SetDetailBtnVisible(false)
  self._bigTipsAlignWidget = self._wtItemDetailTitle
  self:SetDetailBtnMainTitle(Module.ItemDetail.Config.Loc.ItemDetailViewEquipBtnDetailText)
  if self._curSubContentWeakUiIns then
    self._curSubContentWeakUiIns = nil
  end
  self._cardDetailContentIns = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRealContentSlot)
  self:_ClearAsyncSubUI()
  self._funcAfterContentFinish = {}
  if self._exContentWeakUIIns then
    local uiIns = getfromweak(self._exContentWeakUIIns)
    if uiIns then
      uiIns:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 517-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_ClearAsyncSubUI]
ItemDetailViewEquip.ClearAsyncSubUI = function(self)
  if self._asyncCreateUIBatchId and next(self._asyncCreateUIBatchId) then
    for _, uiBatchId in ipairs(self._asyncCreateUIBatchId) do
      if Facade.ResourceManager:CancelLoadByBatchId(uiBatchId) then
        local batch = Facade.ResourceManager:GetBatchByBatchId(uiBatchId)
        if batch and batch.mapPath2Idx then
          for path, _ in pairs(batch.mapPath2Idx) do
            loginfo("ItemDetailViewEquip:_ClearAsyncSubUI---------子UI中断加载,已取消:", path)
          end
        end
      end
    end
  end
  self._asyncCreateUIBatchId = {}
  self._asyncCreateUIInst = 0
end

-- Original source @ItemDetailViewEquip.lua, lines 534-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetItemPrice]
ItemDetailViewEquip.SetItemPrice = function(self, customRichText)
  local showItem = self._itemStruct
  local bShowPrice = ItemDetailLogic.IsShowPrice(self._itemStruct)
  if not bShowPrice then
    self:SetPriceVisible(bShowPrice)
    return
  end
  local realPrice = 0
  if self._tradeMode == ETradeMode.Sell then
    realPrice = showItem:GetSingleSellPrice()
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3(showItem, 1, nil, nil, customRichText, false, FVector2D(44, 44)))
  else
    local bForceDefault = true
    realPrice = Server.ShopServer:GetShopBuyPriceByItem(showItem)
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetShopBuyPriceRichTextByItemV2(showItem, 1, false, bForceDefault, customRichText))
  end
  self:SetPriceVisible(realPrice ~= 0)
end

-- Original source @ItemDetailViewEquip.lua, lines 556-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetItemSpace]
ItemDetailViewEquip.SetItemSpace = function(self)
  local length, height = self._itemStruct.length, self._itemStruct.width
  if length == 0 or height == 0 or ItemDetailLogic.IsCurrencyItem(self._itemStruct.id) or self._bInMp then
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.Collapsed)
    return
  else
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
    self._wtWeightText:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtWeightText:SetText(StringUtil.Key2StrFormat(ItemDetailConfig.Loc.weigth, {
      weight = MathUtil.GetNumberFormatStr(self._itemStruct.weight, 2)
    }))
    self._wtWeightText:SetVisibility(self._itemStruct.weight == 0 and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  end
  for idx = 0, 27 do
    local grid = self._wtItemSpaceGrid:GetChildAt(idx)
    grid:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C003"))
  end
  if not self._itemStruct:GetFeature(EFeatureType.Weapon) then
    for h = 1, 4 do
      local sIdx = h * 7 - 3
      for idx = sIdx, h * 7 - 1 do
        local grid = self._wtItemSpaceGrid:GetChildAt(idx)
        if grid then
          grid:Collapsed()
        end
      end
    end
  else
    for idx = 0, 27 do
      local grid = self._wtItemSpaceGrid:GetChildAt(idx)
      grid:SelfHitTestInvisible()
    end
  end
  for h = 1, height do
    local sIdx = 7 * (h - 1)
    for idx = sIdx, sIdx + length - 1 do
      local grid = self._wtItemSpaceGrid:GetChildAt(idx)
      if grid then
        grid:SetColorAndOpacity(FLinearColor(1, 1, 1, 1))
      end
    end
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 610-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:UpdateItem]
ItemDetailViewEquip.UpdateItem = function(self, itemStruct, bPlayInAnim, ...)
  bPlayInAnim = setdefault(bPlayInAnim, true)
  self._itemStruct = itemStruct
  self:_Reset()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._bInMp = armedForceMode == EArmedForceMode.MP
  logwarning("[BlackIronDlId] ItemDetailViewEquip calling RefreshWeaponDownloadHint, itemID:", self._itemStruct and self._itemStruct.id)
  ItemDetailLogic.RefreshWeaponDownloadHint(self._wtCommonDownload, nil, self._itemStruct)
  self:_UpdateDetailViewTitle()
  self:_UpdateWeaponBluePrint()
  self:_SetItemPrice()
  self:_UpdateDetailContent()
  self:_UpdateExpirationUI()
  self:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
  local itemID = itemStruct == nil and 0 or itemStruct.id
  LogAnalysisTool.DoSendOpenItemDetailUILog(itemID)
end

-- Original source @ItemDetailViewEquip.lua, lines 639-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:GetItem]
ItemDetailViewEquip.GetItem = function(self)
  return self._itemStruct
end

-- Original source @ItemDetailViewEquip.lua, lines 645-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetTradeMode]
ItemDetailViewEquip.SetTradeMode = function(self, tradeMode)
  self._tradeMode = tradeMode
  self:_SetItemPrice()
end

-- Original source @ItemDetailViewEquip.lua, lines 650-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetPriceVisible]
ItemDetailViewEquip.SetPriceVisible = function(self, bVisible)
  if self._bInMp then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtPanelPrice:Collapsed()
    return
  end
  if bVisible then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtPanelPrice:Visible()
  else
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtPanelPrice:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 666-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetSpaceAndWeightVisible]
ItemDetailViewEquip.SetSpaceAndWeightVisible = function(self, bVisible)
  if self._bInMp then
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.Collapsed)
    self._wtWeightText:Collapsed()
    return
  end
  if bVisible then
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtWeightText:SelfHitTestInvisible()
  else
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.Collapsed)
    self._wtWeightText:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 682-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetSourcePanelVisible]
ItemDetailViewEquip.SetSourcePanelVisible = function(self, bVisible)
  if self._bInMp then
    self._wtSourcePanel:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if bVisible then
    self._wtSourcePanel:SelfHitTestInvisible()
  else
    self._wtSourcePanel:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 694-697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetDetailBtnMainTitle]
ItemDetailViewEquip.SetDetailBtnMainTitle = function(self, text)
  text = setdefault(text, Module.ItemDetail.Config.Loc.ItemDetailViewEquipBtnDetailText)
  self._wtDetailButton:SetMainTitle(text)
end

-- Original source @ItemDetailViewEquip.lua, lines 700-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetDetailBtnVisible]
ItemDetailViewEquip.SetDetailBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtDetailButton:SelfHitTestInvisible()
  else
    self._wtDetailButton:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 709-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetDetailBtnPanelVisible]
ItemDetailViewEquip.SetDetailBtnPanelVisible = function(self, bVisible)
  if bVisible then
    self._wtDetailButtonPanel:SelfHitTestInvisible()
  else
    self._wtDetailButtonPanel:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 719-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetDescBtnVisible]
ItemDetailViewEquip.SetDescBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtDesc:SelfHitTestInvisible()
  else
    self._wtDesc:Collapsed()
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 728-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetItemTitleName]
ItemDetailViewEquip.SetItemTitleName = function(self, name)
  self._wtItemDetailTitle:SetItemTitleName(name)
end

-- Original source @ItemDetailViewEquip.lua, lines 733-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetItemDesc]
ItemDetailViewEquip.SetItemDesc = function(self, desc)
  self._wtDesc:SetText(desc)
  self._wtDesc:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @ItemDetailViewEquip.lua, lines 738-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetWeaponAdapterVisible]
ItemDetailViewEquip.SetWeaponAdapterVisible = function(self, bVisible)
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

-- Original source @ItemDetailViewEquip.lua, lines 751-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetSourceDescVisible]
ItemDetailViewEquip.SetSourceDescVisible = function(self, bVisible)
  self._bSourceVisible = bVisible
end

-- Original source @ItemDetailViewEquip.lua, lines 755-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetUsePlaceDescVisible]
ItemDetailViewEquip.SetUsePlaceDescVisible = function(self, bVisible)
  self._bUsePlaceVisible = bVisible
end

-- Original source @ItemDetailViewEquip.lua, lines 758-760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetLabelMarkItemVisible]
ItemDetailViewEquip.SetLabelMarkItemVisible = function(self, bVisible)
  self._bShowLabelMark = bVisible
end

-- Original source @ItemDetailViewEquip.lua, lines 762-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:PlayInAnimation]
ItemDetailViewEquip.PlayInAnimation = function(self, bShow, bUp)
  self:PlayAnimation(self.Anima_AutoIn, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ItemDetailViewEquip.lua, lines 766-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetBigTipsAlignWidget]
ItemDetailViewEquip.SetBigTipsAlignWidget = function(self, widget)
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

-- Original source @ItemDetailViewEquip.lua, lines 780-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetShowSkinNum]
ItemDetailViewEquip.SetShowSkinNum = function(self, bShow)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetShowSkinNum then
      self._curSubContentWeakUiIns:SetShowSkinNum(bShow)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetShowSkinNum,
      args = {bShow}
    })
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 793-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetShowkillCnt]
ItemDetailViewEquip.SetShowkillCnt = function(self, bShow)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetShowkillCnt then
      self._curSubContentWeakUiIns:SetShowkillCnt(bShow)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetShowkillCnt,
      args = {bShow}
    })
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 808-819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetQualityStyle]
ItemDetailViewEquip.SetQualityStyle = function(self, styleList)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetQualityStyle then
      self._curSubContentWeakUiIns:SetQualityStyle(styleList)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetQualityStyle,
      args = {styleList}
    })
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 821-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetBluePrintEffect]
ItemDetailViewEquip.SetBluePrintEffect = function(self, skinEffectList)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetBluePrintEffect then
      self._curSubContentWeakUiIns:SetBluePrintEffect(skinEffectList)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetBluePrintEffect,
      args = {skinEffectList}
    })
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 835-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetTargetGun]
ItemDetailViewEquip.SetTargetGun = function(self, targetGun)
  if self._exContentWeakUIIns then
    local uiIns = getfromweak(self._exContentWeakUIIns)
    if uiIns then
      uiIns:SetVisibility(ESlateVisibility.Visible)
      uiIns:SetItem(self._itemStruct, {targetGun = targetGun})
    end
  else
    local function _onLoadSubUIFinished(itemIns)
      itemIns:SetItem(self._itemStruct, {targetGun = targetGun})
    end
    
    local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailEquipContentBulletExDamage, self._wtExContentSlot, nil)
    if weakUIIns and getfromweak(weakUIIns) then
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._exContentWeakUIIns = weakUIIns
        _onLoadSubUIFinished(itemIns)
      end
    end
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 857-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:Reset]
ItemDetailViewEquip.Reset__L857_859 = function(self)
  self:_Reset()
end

-- Original source @ItemDetailViewEquip.lua, lines 861-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetBtnClickedCallback]
ItemDetailViewEquip.SetBtnClickedCallback = function(self, fCallback, callerIns)
  if fCallback then
    self._callbackfunc = SafeCallBack(fCallback, callerIns)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 867-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetDetailBtnClickedCallback]
ItemDetailViewEquip.SetDetailBtnClickedCallback = function(self, fCallback, callerIns)
  if fCallback then
    self._detailBtnCallbackfunc = SafeCallBack(fCallback, callerIns)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 873-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetMarketFindSimilarSkinsBtnClicked]
ItemDetailViewEquip.SetMarketFindSimilarSkinsBtnClicked = function(self)
  self._detailBtnCallbackfunc = SafeCallBack(ItemDetailLogic.OnFindSimilarSkinsBtnClicked, nil, self._itemStruct)
end

-- Original source @ItemDetailViewEquip.lua, lines 877-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetWeaponContent]
ItemDetailViewEquip.SetWeaponContent = function(self)
  if self._subItemIns then
    self._subItemIns:SetIsChecked(self._buttonChecked)
    if self._callbackfunc then
      self._callbackfunc(self._buttonChecked)
    end
    self._subItemIns._bHide = self._isHideBtn
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 887-891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_OnDetailButtonCallBack]
ItemDetailViewEquip.OnDetailButtonCallBack = function(self, ...)
  if self._detailBtnCallbackfunc then
    self._detailBtnCallbackfunc(...)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 893-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetWeaponDetailIsHideBtn]
ItemDetailViewEquip.SetWeaponDetailIsHideBtn = function(self, bHide)
  self._isHideBtn = bHide
end

-- Original source @ItemDetailViewEquip.lua, lines 897-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetShowWeaponDetailCheckBox]
ItemDetailViewEquip.SetShowWeaponDetailCheckBox = function(self, bChecked)
  self._buttonChecked = bChecked
end

-- Original source @ItemDetailViewEquip.lua, lines 902-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:GetContentSlot]
ItemDetailViewEquip.GetContentSlot = function(self)
  return self._wContentSlot
end

-- Original source @ItemDetailViewEquip.lua, lines 906-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:ScrollToContentEnd]
ItemDetailViewEquip.ScrollToContentEnd = function(self)
  self._wtItemDetailContent:ScrollToContentEnd()
end

-- Original source @ItemDetailViewEquip.lua, lines 910-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:ScrollToContentStart]
ItemDetailViewEquip.ScrollToContentStart = function(self)
  self._wtItemDetailContent:ScrollToContentStart()
end

-- Original source @ItemDetailViewEquip.lua, lines 914-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetContentScrollCallback]
ItemDetailViewEquip.SetContentScrollCallback = function(self, callback)
  self._wtItemDetailContent:SetContentScrollCallback(callback)
end

-- Original source @ItemDetailViewEquip.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetWeaponAttrOffset]
ItemDetailViewEquip.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  self._wtItemDetailContent:SetWeaponAttrOffset(weaponAttrOffset, weaponAttrAlignment)
end

-- Original source @ItemDetailViewEquip.lua, lines 924-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:SetWeaponTipsShowDirection]
ItemDetailViewEquip.SetWeaponTipsShowDirection = function(self, direction)
  self._wtItemDetailContent:SetWeaponTipsShowDirection(direction)
end

-- Original source @ItemDetailViewEquip.lua, lines 928-930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetArmedForceItemDetail]
ItemDetailViewEquip.SetArmedForceItemDetail = function(self)
  self:_SetWeaponDetail()
end

-- Original source @ItemDetailViewEquip.lua, lines 932-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_GetArmedPropDesc]
ItemDetailViewEquip.GetArmedPropDesc = function(self)
  local propSkillMap = Facade.TableManager:GetTable("PresetArmedProps")
  if propSkillMap then
    for _, propSubInfo in pairs(propSkillMap) do
      if propSubInfo.PropID == self._itemStruct.id then
        return propSubInfo.Desc
      end
    end
  end
  logerror("ItemDetailViewEquip:_GetArmedPropDesc : itemId not in Skill/PropSkillMapConfig! itemId:", self._itemStruct.id)
  return ""
end

-- Original source @ItemDetailViewEquip.lua, lines 945-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetVehiclesDetail]
ItemDetailViewEquip.SetVehiclesDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentVehicles, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 953-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetHeroPropsDetail]
ItemDetailViewEquip.SetHeroPropsDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailEquipContentHeroProps, OnCreateSubUIFinished)
end

-- Original source @ItemDetailViewEquip.lua, lines 961-1009.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_SetItemDesc]
ItemDetailViewEquip.SetItemDesc__L961_1009 = function(self)
  local outStr = self._itemStruct.description
  local itemFeature = self._itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  self:SetDescBtnVisible(true)
  local bIsMPHeroItemSkin = self._itemStruct.IsMPHeroItemSkin and self._itemStruct:IsMPHeroItemSkin()
  if bIsMPHeroItemSkin then
    local bIsShipping = VersionUtil.IsShipping()
    if not bIsShipping then
      local checkStr = tostring(outStr)
      local bIsValid = checkStr ~= nil and string.len(checkStr) > 0
      if not bIsValid then
        loginfo("No Description!!!please check GameItem, id:", self._itemStruct.id)
      end
    end
  elseif ItemHelperTool.IsArmedForceUniquePropByItem(self._itemStruct) then
    outStr = self:_GetArmedPropDesc()
  elseif featureType == EFeatureType.Vehicle then
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.VehicleSkin then
      outStr = VehicleHelperTool.GetVehicleDescByID(self._itemStruct.id) or ""
    end
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
    local skinsInfo = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
    local skinInfo = skinsInfo[self._itemStruct.id]
    if skinInfo == nil then
      skinInfo = Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(self._itemStruct.id))
    end
    if not skinInfo then
      loginfo("please check WeaponSkinDataTable:", self._itemStruct.id)
    else
      outStr = skinInfo.SkinDescription
    end
  elseif featureType ~= EFeatureType.Weapon or itemFeature:IsMeleeWeapon() then
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
  else
    self:SetDescBtnVisible(false)
  end
  if not type(outStr) == "string" then
    outStr = tostring(outStr)
  end
  self._wtDesc:SetText(outStr)
end

-- Original source @ItemDetailViewEquip.lua, lines 1011-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_UpdateWeaponBluePrint]
ItemDetailViewEquip.UpdateWeaponBluePrint = function(self)
  local itemFeature = self._itemStruct and self._itemStruct:GetFeature(EFeatureType.Weapon) or nil
  if itemFeature then
    self._wBluePrintItem:ResetData()
    self._wBluePrintItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local weaponPropInfo = self._itemStruct:GetRawPropInfo()
    local isWeaponBP = itemFeature:IsEquipWeaponBP()
    local skinId = Server.InventoryServer:GetWeaponSkinID(self._itemStruct.gid)
    local skinGId = Server.InventoryServer:GetWeaponSkinGID(self._itemStruct.gid)
    local desc = self._itemStruct:GetRawDescObj()
    if skinId ~= 0 and not itemFeature:IsMeleeWeapon() then
      self._wBluePrintItem:SetWeaponSkinID(skinId)
      self._wBluePrintItem:SetShowStyle(Module.CommonWidget.Config.EIVWeaponBPShowStyle.NameAndShading)
      self._wBluePrintItem:fRefreshFunc()
      self._wBluePrintItem:SetShowType(3)
      if ItemHelperTool.GetThirdTypeById(skinId) == 0 and isvalid(desc) then
        local mysticalPropInfo = desc:GetSkinInfo()
        if mysticalPropInfo then
          local wearText = ItemConfigTool.GetMysticalWearConfig(mysticalPropInfo.Wear) or ""
          local rateText = ""
          local ratityID = ItemConfigTool.GetItemRatityID(mysticalPropInfo.MysticalId)
          if ItemConfigTool.GetItemQuality(skinId) == 5 and Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID] then
            rateText = string.format("%s|", Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID])
          end
          self._wBluePrintItem:SetMysticalInfo(string.format(Module.ItemDetail.Config.Loc.MysticalSkinWearAndRarity, rateText, wearText))
        end
      end
    else
      local bIsHaveBlueprint, skinDatas = Server.CollectionServer:IsHaveBlueprint(self._itemStruct.id)
      if bIsHaveBlueprint then
        self._wBluePrintItem:SetShowStyle(Module.CommonWidget.Config.EIVWeaponBPShowStyle.ShadingAndNoEquipText)
        self._wBluePrintItem:SetWeaponSkinsNumber(#skinDatas)
        self._wBluePrintItem:fRefreshFunc()
        self._wBluePrintItem:SetShowType(3)
      else
        self._wBluePrintItem:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  else
    self._wBluePrintItem:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 1068-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_UpdateExpirationUI]
ItemDetailViewEquip.UpdateExpirationUI = function(self)
  local bShow = ItemDetailLogic.IsExpiration(self._itemStruct)
  self._wtExpirationSlot:SetActive(bShow)
  if not bShow then
    return
  end
  local bIsValid = isvalid(self._wtExpirationTip)
  if not bIsValid then
    self:_CreateExpirationTip()
  end
  bIsValid = isvalid(self._wtExpirationTip) and self._wtExpirationTip.UpdateUI
  if not bIsValid then
    logerror("ItemDetailViewEquip:_UpdateExpirationUI -- self._wtExpirationTip: ", self._wtExpirationTip, " is not valid!!!")
    return
  end
  self._wtExpirationTip:UpdateUI(self._itemStruct)
end

-- Original source @ItemDetailViewEquip.lua, lines 1089-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_CreateExpirationTip]
ItemDetailViewEquip.CreateExpirationTip = function(self)
  local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailExpirationTip, self._wtExpirationSlot, nil)
  local bIsValid = isvalid(weakUiIns)
  if not bIsValid then
    logerror("ItemDetailViewEquip:_UpdateExpirationUI -- Facade.UIManager:AddSubUI UIName2ID.ItemDetailContentExpirationTip: ", weakUiIns, " is not valid!!!")
    return
  end
  self._wtExpirationTip = getfromweak(weakUiIns)
end

-- Original source @ItemDetailViewEquip.lua, lines 1100-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_OnMouseEnter]
ItemDetailViewEquip.OnMouseEnter = function(self)
  if IsHD() then
    self.evtOnMouseEnter:Invoke(true)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 1106-1110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:_OnMouseLeave]
ItemDetailViewEquip.OnMouseLeave = function(self)
  if IsHD() then
    self.evtOnMouseEnter:Invoke(false)
  end
end

-- Original source @ItemDetailViewEquip.lua, lines 1112-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailViewEquip][string:EnableSubUINavigation]
ItemDetailViewEquip.EnableSubUINavigation = function(self, bEnable)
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

return ItemDetailViewEquip
