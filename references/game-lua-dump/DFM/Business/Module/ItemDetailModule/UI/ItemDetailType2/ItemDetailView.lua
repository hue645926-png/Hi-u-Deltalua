-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView
-- Debug sources: @ItemDetailView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailView = {}

-- Original source @ItemDetailView.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_CommonSetContentSubUI].<upvalue:loge>
ItemDetailView.CommonSetContentSubUI = function(...)
  logerror("[ ItemDetailView 嵌入式 ] ", ...)
end

-- Original source @ItemDetailView.lua, lines 35-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:Ctor]
ItemDetailView.Ctor = function(self)
  self:InjectLua()
  self._wtItemDetailTitle = self:Wnd("wItemDetailTitle", UIWidgetBase)
  self._wtScrollBoxContent = self:Wnd("wScrollBoxContent", UIScrollBox)
  self._wtRealContentSlot = self:Wnd("_wRealContentSlot", UIWidgetBase)
  self._wtCurrencyRichText = self:Wnd("wCurrencyText", UITextBlock)
  self._wtPanelPrice = self:Wnd("Price", UIWidgetBase)
  self._wtBluePrintText = self:Wnd("DFTextBlock_641", UITextBlock)
  self._wtTitleLine = self:Wnd("DFImage", UIWidgetBase)
  self._wtTitleLine:SetVisibility(ESlateVisibility.Collapsed)
  self._wtLine = self:Wnd("DFImage_141", UIWidgetBase)
  self._wtLine2 = self:Wnd("line_1", UIWidgetBase)
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  self._wtDesc:SetVisibility(ESlateVisibility.Collapsed)
  self._wtDFNamedSlot_139 = self:Wnd("DFNamedSlot_139", UIWidgetBase)
  self._wtExpirationSlot = self:Wnd("DFNamedSlot_139", UIWidgetBase)
  self._wtExpirationSlot:Collapsed()
  self._wtThemePanel = self:Wnd("Crossover", UIWidgetBase)
  self._wtThemeParent = self._wtThemePanel:Wnd("WBP_ItemDetailContent_CrossoverTag", UIWidgetBase)
  if self._wtThemeParent then
    self._wtThemeIcon = self._wtThemeParent:Wnd("DFImage_18", UIImage)
    self._wtThemeTxt = self._wtThemeParent:Wnd("DFTextBlock_29", TextBlock)
  end
  self._wtMPFocus = self:Wnd("DFButton_238", UIWidgetBase)
  self._itemStruct = nil
  self._bInMp = false
  self._parent = nil
  self._bigTipsAlignWidget = nil
  self._tradeMode = ETradeMode.Sell
  self._collectionBtnClickedCallback = nil
  self._curSubContentWeakUiIns = nil
  self._asyncCreateUIInst = 0
  self._funcAfterContentFinish = {}
  self._bSourceVisible = true
  self._bUsePlaceVisible = true
  self._bShowLabelMark = true
  self._asyncCreateUIBatchId = {}
  self._wtCommonDownload = self:Wnd("WBP_CommonDownload", LiteCommonDownload)
end

-- Original source @ItemDetailView.lua, lines 97-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:Destroy]
ItemDetailView.Destroy = function(self)
end

-- Original source @ItemDetailView.lua, lines 107-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:OnClose]
ItemDetailView.OnClose = function(self)
  self._currContentUINavID = nil
  self._curSubContentWeakUiIns = nil
  self:_ClearAsyncSubUI()
  self._GunsmithWeakUI = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtExpirationSlot)
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @ItemDetailView.lua, lines 116-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:OnShowBegin]
ItemDetailView.OnShowBegin = function(self)
  if IsHD() then
    self:EnableSubUINavigation(true)
  end
end

-- Original source @ItemDetailView.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:OnShow]
ItemDetailView.OnShow = function(self)
  Module.ItemDetail.Field:SetAdapterRaceHandle(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailView.lua, lines 129-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:OnHideBegin]
ItemDetailView.OnHideBegin = function(self)
  if IsHD() then
    self:EnableSubUINavigation(false)
  end
end

-- Original source @ItemDetailView.lua, lines 137-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:OnHide]
ItemDetailView.OnHide = function(self)
  if Module.ItemDetail.Field:GetAdapterRaceHandle() == self then
    Module.ItemDetail.Field:SetAdapterRaceHandle(nil)
  end
  self:_RemoveEventListener()
end

-- Original source @ItemDetailView.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_OnItemDetailViewHide]
ItemDetailView.OnItemDetailViewHide = function(self)
  self:Collapsed()
end

-- Original source @ItemDetailView.lua, lines 149-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_OnItemMove]
ItemDetailView.OnItemMove = function(self, itemMoveCmd)
  local item = itemMoveCmd.item
  if self._itemStruct and itemMoveCmd.Reason == PropChangeType.Modify and item and item.gid == self._itemStruct.gid then
    self._itemStruct = item
  end
end

-- Original source @ItemDetailView.lua, lines 157-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_AddEventListener]
ItemDetailView.AddEventListener = function(self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailViewHide, self._OnItemDetailViewHide, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  ItemDetailLogic.BindWeaponDownloadHintRefresh(self)
  if REGION_OVERSEAS then
    self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleStateMaybeChanged, self._OnDownloadStateMaybeChanged, self)
  end
end

-- Original source @ItemDetailView.lua, lines 169-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_RemoveEventListener]
ItemDetailView.RemoveEventListener = function(self)
  ItemDetailLogic.UnbindWeaponDownloadHintRefresh(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailView.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_RefreshDownloadBtn]
ItemDetailView.RefreshDownloadBtn = function(self)
  if hasdestroy(self._wtCommonDownload) then
    return
  end
  if not self._itemStruct then
    self._wtCommonDownload:Collapsed()
    return
  end
  self._wtCommonDownload:InitByItemID(self._itemStruct.id)
end

-- Original source @ItemDetailView.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_OnDownloadStateMaybeChanged]
ItemDetailView.OnDownloadStateMaybeChanged = function(self, moduleKey, bDownloaded)
  self:_RefreshDownloadBtn()
end

-- Original source @ItemDetailView.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_UpdateDetailViewTitle]
ItemDetailView.UpdateDetailViewTitle = function(self)
  self._wtItemDetailTitle:SetItemTitle(self._itemStruct)
  self._wtItemDetailTitle:SetCloseBtnVisible(false)
end

-- Original source @ItemDetailView.lua, lines 199-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_UpdateExpirationUI]
ItemDetailView.UpdateExpirationUI = function(self)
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
    logerror("ItemDetailView:_UpdateExpirationUI -- self._wtExpirationTip: ", self._wtExpirationTip, " is not valid!!!")
    return
  end
  self._wtExpirationTip:UpdateUI(self._itemStruct)
end

-- Original source @ItemDetailView.lua, lines 220-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_CreateExpirationTip]
ItemDetailView.CreateExpirationTip = function(self)
  local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailExpirationTip, self._wtExpirationSlot, nil)
  local bIsValid = isvalid(weakUiIns)
  if not bIsValid then
    logerror("ItemDetailView:_CreateExpirationTip -- Facade.UIManager:AddSubUI UIName2ID.ItemDetailExpirationTip: ", weakUiIns, " is not valid!!!")
    return
  end
  self._wtExpirationTip = getfromweak(weakUiIns)
end

-- Original source @ItemDetailView.lua, lines 230-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_UpdateWeaponBluePrint]
ItemDetailView.UpdateWeaponBluePrint = function(self)
  self._wtLine:SetVisibility(ESlateVisibility.Collapsed)
  local weaponFeature = self._itemStruct and self._itemStruct:GetFeature(EFeatureType.Weapon) or nil
  if weaponFeature then
    self._wtBluePrintText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local isWeaponBP = weaponFeature:IsEquipWeaponBP()
    local skinId = weaponFeature:GetSkinId()
    local qualityColor
    if skinId ~= 0 then
      local skinquality = ItemHelperTool.GetQualityTypeById(skinId)
      qualityColor = ItemConfigTool.GetItemQualityLinearColor(skinquality)
      self._wtBluePrintText:SetText(self:_GetSkinName(skinId))
      self._wtLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      qualityColor = ItemConfigTool.GetItemQualityLinearColor(1)
      local bIsHaveBlueprint, skinDatas = Server.CollectionServer:IsHaveBlueprint(self._itemStruct.id)
      if bIsHaveBlueprint then
        self._wtBluePrintText:SetText(StringUtil.PluralTextFormat(ItemDetailConfig.Loc.notEquipBluePrint, {
          NumOfBP = #skinDatas
        }))
        self._wtLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        self._wtBluePrintText:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
      self._wtBluePrintText:SetVisibility(ESlateVisibility.Collapsed)
      self._wtLine:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    self._wtBluePrintText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailView.lua, lines 271-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_GetSkinName]
ItemDetailView.GetSkinName = function(self, skinId)
  local skinName = ItemConfigTool.GetItemName(skinId)
  if skinName then
    local skinNameArray = string.split(skinName, "-")
    if skinNameArray and next(skinNameArray) then
      return skinNameArray[#skinNameArray]
    end
  end
  return ""
end

-- Original source @ItemDetailView.lua, lines 282-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_UpdateDetailContent]
ItemDetailView.UpdateDetailContent = function(self)
  if self._itemStruct == nil then
    loge("ItemDetailView _UpdateDetailContent : itemInfo is nil ")
    return
  end
  local itemFeature = self._itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if ItemHelperTool.IsArmedForceUniquePropByItem(self._itemStruct) then
    self:_SetArmedForceItemDetail()
  elseif featureType == EFeatureType.Default and itemFeature:IsCollecionItem() then
    self:_SetCollectionDetail()
  elseif featureType == EFeatureType.Weapon then
    if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
      local bIsMPHeroItemSkin = self._itemStruct.IsMPHeroItemSkin and self._itemStruct:IsMPHeroItemSkin()
      if bIsMPHeroItemSkin then
        self._wtRealContentSlot:SetVisibility(ESlateVisibility.Collapsed)
      else
        self:_SetWeaponCollectionDetail()
      end
    elseif itemFeature:IsMeleeWeapon() then
      self:_SetMeleeWeaponDetail()
    else
      self:_SetWeaponDetail()
    end
  elseif featureType == EFeatureType.Bullet then
    self:_SetBulletDetail()
  elseif featureType == EFeatureType.Equipment then
    if itemFeature:IsContainerItem() or itemFeature:IsExtendItem() then
      local isExtendItem = itemFeature:IsExtendItem()
      self:_SetContainerDetail(isExtendItem)
    elseif itemFeature:IsHelmet() or itemFeature:IsBreastPlate() then
      self:_SetArmorDetail()
    end
  elseif featureType == EFeatureType.Adapter and itemFeature:IsAdapter() then
    self:_SetAdapterDetail()
  elseif featureType == EFeatureType.Reward then
    self:_SetGiftDetail()
  elseif ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.VehicleSkin then
    self:_SetVehicleSkinDetail()
  else
    self:_SetOtherDetail()
  end
end

-- Original source @ItemDetailView.lua, lines 348-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_CommonSetContentSubUI]
ItemDetailView.CommonSetContentSubUI__L348_383 = function(self, uiId, setFinishCallback)
  self._wtRealContentSlot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)

  local function fLoadFinLogic()
    local prevContentUINavID = self._currContentUINavID
    self._currContentUINavID = uiId
    if prevContentUINavID ~= self._currContentUINavID then
      Facade.UIManager:RemoveSubUIByParent(self, self._wtRealContentSlot)
      local weakUiIns = Facade.UIManager:AddSubUI(self, uiId, self._wtRealContentSlot, nil, self)
      if getfromweak(weakUiIns) then
        self._curSubContentWeakUiIns = weakUiIns
      else
        loge("ItemDetailView:_CommonSetContentSubUI:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
    if self._wtScrollBoxContent and self._wtScrollBoxContent.ScrollToStart then
      self._wtScrollBoxContent:ScrollToStart()
    end
    if setFinishCallback then
      setFinishCallback(getfromweak(self._curSubContentWeakUiIns))
    end
  end

  local function fLoadFinCallback(mapPath2ResIns)
    self._asyncCreateUIInst = self._asyncCreateUIInst - 1
    fLoadFinLogic()
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(uiId) then
    fLoadFinLogic()
  else
    self._asyncCreateUIInst = self._asyncCreateUIInst + 1
    local uiBatchId = Facade.UIManager:AsyncLoadUIResOnly(uiId, fLoadFinCallback, nil)
    table.insert(self._asyncCreateUIBatchId, uiBatchId)
  end
end

-- Original source @ItemDetailView.lua, lines 385-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_AfterLoadContentUI]
ItemDetailView.AfterLoadContentUI = function(self)
  if self._asyncCreateUIInst > 0 then
    return
  end
  for _, delayFuncInfo in ipairs(self._funcAfterContentFinish) do
    delayFuncInfo.func(self, unpack(delayFuncInfo.args))
  end
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailView.lua, lines 395-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetWeaponDetail]
ItemDetailView.SetWeaponDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    exArgs.bCanDragAdapter = false
    exArgs.bAdapterCanFastUnequip = false
    exArgs.bAdapterTipsShowBtton = false
    itemIns:SetItem(self._itemStruct, exArgs)
    itemIns:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Weapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 408-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetWeaponCollectionDetail]
ItemDetailView.SetWeaponCollectionDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    exArgs.bSimple = self._bSimpleDetail
    exArgs.btnCallback = self._collectionBtnClickedCallback
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Collection, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 419-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetBulletDetail]
ItemDetailView.SetBulletDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Bullet, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 428-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetArmorDetail]
ItemDetailView.SetArmorDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Armor, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 436-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetAdapterDetail]
ItemDetailView.SetAdapterDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
    self:SetTitleBgVisible(false)
    if itemIns.hasBuff then
      self._wtLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtLine:SetVisibility(ESlateVisibility.Collapsed)
    end
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Adapter, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 450-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetGiftDetail]
ItemDetailView.SetGiftDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Gift, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 458-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetVehicleSkinDetail]
ItemDetailView.SetVehicleSkinDetail = function(self)
  local outStr = VehicleHelperTool.GetVehicleDescByID(self._itemStruct.id) or ""
  if not type(outStr) == "string" then
    outStr = tostring(outStr)
  end
  self:SetItemDesc(outStr)
  local themeID = ThemeHelperTool.TryGetItemMapThemeID(self._itemStruct.id)
  if themeID and self._wtThemeParent and UGPUserInterfaceUtil.IsThemeIDValid(themeID) and ItemDetailConfig.themeInfoList[themeID] then
    self._wtThemeIcon:AsyncSetImagePath(ItemDetailConfig.themeInfoList[themeID].ThemeIcon)
    self._wtThemeTxt:SetText(ItemDetailConfig.themeInfoList[themeID].ThemeTxt)
    self._wtThemePanel:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailView.lua, lines 479-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetCollectionDetail]
ItemDetailView.SetCollectionDetail = function(self)
  local outStr = self._itemStruct.description
  if not type(outStr) == "string" then
    outStr = tostring(outStr)
  end
  self:SetItemDesc(outStr)

  local function OnCreateSubUIFinished(itemIns)
    local exArgs = {}
    itemIns:SetItem(self._itemStruct, exArgs)
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemdetailContentCollection, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 494-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetContainerDetail]
ItemDetailView.SetContainerDetail = function(self, isExtendItem)
  isExtendItem = setdefault(isExtendItem, false)

  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    self:_AfterLoadContentUI()
  end

  self._wtTitleLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentType2Container, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 511-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetMeleeWeaponDetail]
ItemDetailView.SetMeleeWeaponDetail = function(self)
  local function OnCreateSubUIFinished(itemIns)
    itemIns:SetItem(self._itemStruct)
    
    self:_AfterLoadContentUI()
  end

  self:_CommonSetContentSubUI(UIName2ID.ItemDetailContentMeleeWeapon, OnCreateSubUIFinished)
end

-- Original source @ItemDetailView.lua, lines 519-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_Reset]
ItemDetailView.Reset = function(self)
  self._tradeMode = ETradeMode.Sell
  self._bigTipsAlignWidget = self._wtItemDetailTitle
  self:_ClearAsyncSubUI()
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailView.lua, lines 529-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_ClearAsyncSubUI]
ItemDetailView.ClearAsyncSubUI = function(self)
  if self._asyncCreateUIBatchId and next(self._asyncCreateUIBatchId) then
    for _, uiBatchId in ipairs(self._asyncCreateUIBatchId) do
      if Facade.ResourceManager:CancelLoadByBatchId(uiBatchId) then
        local batch = Facade.ResourceManager:GetBatchByBatchId(uiBatchId)
        if batch and batch.mapPath2Idx then
          for path, _ in pairs(batch.mapPath2Idx) do
            loginfo("ItemDetailView:_ClearAsyncSubUI---------子UI中断加载,已取消:", path)
          end
        end
      end
    end
  end
  self._asyncCreateUIBatchId = {}
  self._asyncCreateUIInst = 0
end

-- Original source @ItemDetailView.lua, lines 546-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetItemPrice]
ItemDetailView.SetItemPrice = function(self, customRichText)
  local showItem = self._itemStruct
  local itemFeature
  if showItem ~= nil then
    itemFeature = showItem:GetFeature()
  end
  local bDisablePrice = itemFeature == nil or itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() or itemFeature.IsCurrency and itemFeature:IsCurrency()
  if bDisablePrice then
    self:SetPriceVisible(false)
    return
  elseif showItem and ItemHelperTool.GetMainTypeById(showItem.id) == EItemType.WeaponSkin then
    self:SetPriceVisible(false)
    return
  elseif showItem and ItemHelperTool.GetMainTypeById(showItem.id) == EItemType.Vehicle then
    self:SetPriceVisible(false)
    return
  elseif showItem and ItemHelperTool.GetMainTypeById(showItem.id) == EItemType.VehicleSkin then
    self:SetPriceVisible(false)
    return
  elseif showItem and ItemHelperTool.GetMainTypeById(showItem.id) == EItemType.SocialAppearance then
    self:SetPriceVisible(false)
    return
  elseif showItem and ItemHelperTool.GetMainTypeById(showItem.id) == EItemType.HeroAccessory then
    self:SetPriceVisible(false)
    return
  end
  local realPrice = 0
  if self._tradeMode == ETradeMode.Sell then
    realPrice = showItem:GetSingleSellPrice()
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3(showItem, 1, nil, nil, customRichText, false, FVector2D(44, 44)))
  else
    local bForceDefault = true
    realPrice = Server.ShopServer:GetShopBuyPriceByItem(showItem)
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetShopBuyPriceRichTextByItemV3(showItem, 1, false, bForceDefault, customRichText))
  end
  self:SetPriceVisible(realPrice ~= 0)
end

-- Original source @ItemDetailView.lua, lines 590-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_SetItemSpace]
ItemDetailView.SetItemSpace = function(self)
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
    grid:SetColorAndOpacity(FLinearColor(0.3, 0.3, 0.3, 1))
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

-- Original source @ItemDetailView.lua, lines 709-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:Imp_SetInventoryItemInfo]
ItemDetailView.Imp_SetInventoryItemInfo = function(self, InventoryItemInfo, PresetName)
  if isinvalid(InventoryItemInfo) then
    logerror("ItemDetailView:Imp_SetInventoryItemInfo InventoryItemInfo is nil!")
    return
  end
  local newItem
  local id = UItemIDUtil.ToUint64(InventoryItemInfo.ItemId)
  if ItemHelperTool.GetSubTypeById(id) == ItemConfig.EWeaponItemType.Melee then
    logerror("ItemDetailView:Imp_SetInventoryItemInfo id is ItemConfig.EWeaponItemType.Melee! id: ", id)
    return
  end
  local num = InventoryItemInfo.ItemCount
  newItem = ItemBase:New(id, num)
  newItem:SetRawCppInfo(InventoryItemInfo)
  self:UpdateItem(newItem, false, false)
  self:BattleFieldStyle()
  self._wtItemDetailTitle:SelfHitTestInvisible()
  if PresetName and PresetName ~= "" then
    self._wtBluePrintText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtBluePrintText:SetText(PresetName)
    self._wtLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtTitleLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBluePrintText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtLine:SetVisibility(ESlateVisibility.Collapsed)
    self._wtTitleLine:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
end

-- Original source @ItemDetailView.lua, lines 744-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:UpdateItem]
ItemDetailView.UpdateItem = function(self, itemStruct, bPlayInAnim, bSimple, ...)
  bPlayInAnim = setdefault(bPlayInAnim, true)
  self._itemStruct = itemStruct
  self._bSimpleDetail = bSimple
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._bInMp = armedForceMode == EArmedForceMode.MP
  self:_Reset()
  self._wtDFNamedSlot_139:Collapsed()
  self._wtThemePanel:Collapsed()
  self._wtDesc:SetVisibility(ESlateVisibility.Collapsed)
  self._wtTitleLine:SetVisibility(ESlateVisibility.Collapsed)
  if self._wtCommonDownload and self._itemStruct then
    if self._itemStruct.IsWeaponFromItemType and self._itemStruct:IsWeaponFromItemType() then
      logwarning("[BlackIronDlId] ItemDetailViewType2 calling RefreshWeaponDownloadHint, itemID:", self._itemStruct and self._itemStruct.id)
      ItemDetailLogic.RefreshWeaponDownloadHint(self._wtCommonDownload, nil, self._itemStruct)
    elseif self._itemStruct.itemMainType == EItemType.Equipment and REGION_OVERSEAS then
      self:_RefreshDownloadBtn()
    else
      self._wtCommonDownload:Collapsed()
    end
  end
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP and not Facade.GameFlowManager:CheckIsInFrontEnd() then
    if self._wtMPFocus then
      self._wtMPFocus:Visible()
    end
  elseif self._wtMPFocus then
    self._wtMPFocus:Collapsed()
  end
  self:_UpdateDetailViewTitle()
  self:_SetItemPrice()
  self:_UpdateDetailContent()
  self:_UpdateWeaponBluePrint()
  self:_UpdateExpirationUI()
  self:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
  if bPlayInAnim then
    self:PlayFadeInAnim()
  end
  local itemID = itemStruct == nil and 0 or itemStruct.id
  LogAnalysisTool.DoSendOpenItemDetailUILog(itemID)
end

-- Original source @ItemDetailView.lua, lines 798-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:GetItem]
ItemDetailView.GetItem = function(self)
  return self._itemStruct
end

-- Original source @ItemDetailView.lua, lines 804-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetTradeMode]
ItemDetailView.SetTradeMode = function(self, tradeMode)
  self._tradeMode = tradeMode
  self:_SetItemPrice()
end

-- Original source @ItemDetailView.lua, lines 809-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetPriceVisible]
ItemDetailView.SetPriceVisible = function(self, bVisible)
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

-- Original source @ItemDetailView.lua, lines 824-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetItemByGunsmithDetailPreviewMainUI]
ItemDetailView.SetItemByGunsmithDetailPreviewMainUI = function(self, bIsGunsmith)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetItemByGunsmithDetailPreviewMainUI then
      self._curSubContentWeakUiIns:SetItemByGunsmithDetailPreviewMainUI(bIsGunsmith)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetItemByGunsmithDetailPreviewMainUI,
      args = {bIsGunsmith}
    })
  end
end

-- Original source @ItemDetailView.lua, lines 838-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetSpaceAndWeightVisible]
ItemDetailView.SetSpaceAndWeightVisible = function(self, bVisible)
  if self._bInMp then
    return
  end
  if bVisible then
  else
  end
end

-- Original source @ItemDetailView.lua, lines 867-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetItemTitleName]
ItemDetailView.SetItemTitleName = function(self, name)
  self._wtItemDetailTitle:SetItemTitleName(name)
end

-- Original source @ItemDetailView.lua, lines 872-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetItemDesc]
ItemDetailView.SetItemDesc = function(self, desc)
  self._wtDesc:SetText(desc)
  self._wtDesc:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @ItemDetailView.lua, lines 877-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetTitleBgVisible]
ItemDetailView.SetTitleBgVisible = function(self, bShow)
  self._wtItemDetailTitle:SetTitleBgVisible(bShow)
end

-- Original source @ItemDetailView.lua, lines 881-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetCloseBtnVisible]
ItemDetailView.SetCloseBtnVisible = function(self, bShow)
  self._wtItemDetailTitle:SetCloseBtnVisible(bShow)
end

-- Original source @ItemDetailView.lua, lines 885-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetCloseBtnCallback]
ItemDetailView.SetCloseBtnCallback = function(self, callback)
  self._wtItemDetailTitle:SetCloseBtnCallback(callback)
end

-- Original source @ItemDetailView.lua, lines 889-891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetBtnClickedCallback]
ItemDetailView.SetBtnClickedCallback = function(self, callback)
  self._collectionBtnClickedCallback = callback
end

-- Original source @ItemDetailView.lua, lines 893-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetWeaponAdapterVisible]
ItemDetailView.SetWeaponAdapterVisible = function(self, bVisible)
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

-- Original source @ItemDetailView.lua, lines 906-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetWeaponAttrVisible]
ItemDetailView.SetWeaponAttrVisible = function(self, bVisible)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.SetWeaponAttrVisible then
      self._curSubContentWeakUiIns:SetWeaponAttrVisible(bVisible)
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.SetWeaponAttrVisible,
      args = {bVisible}
    })
  end
end

-- Original source @ItemDetailView.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetUsePlaceDescVisible]
ItemDetailView.SetUsePlaceDescVisible = function(self, bVisible)
end

-- Original source @ItemDetailView.lua, lines 930-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:PlayInAnimation]
ItemDetailView.PlayInAnimation = function(self, bShow, bUp)
  self:PlayAnimation(self.Anima_AutoIn, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ItemDetailView.lua, lines 934-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetBigTipsAlignWidget]
ItemDetailView.SetBigTipsAlignWidget = function(self, widget)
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

-- Original source @ItemDetailView.lua, lines 948-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:BattleFieldStyle]
ItemDetailView.BattleFieldStyle = function(self)
  if self._curSubContentWeakUiIns and getfromweak(self._curSubContentWeakUiIns) then
    if self._curSubContentWeakUiIns.BattleFieldStyle then
      self._curSubContentWeakUiIns:BattleFieldStyle()
    end
  else
    table.insert(self._funcAfterContentFinish, {
      func = self.BattleFieldStyle,
      args = {}
    })
  end
end

-- Original source @ItemDetailView.lua, lines 961-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:Reset]
ItemDetailView.Reset__L961_963 = function(self)
  self:_Reset()
end

-- Original source @ItemDetailView.lua, lines 966-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:GetContentSlot]
ItemDetailView.GetContentSlot = function(self)
  return self._wContentSlot
end

-- Original source @ItemDetailView.lua, lines 970-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:ScrollToContentEnd]
ItemDetailView.ScrollToContentEnd = function(self)
  self._wtScrollBoxContent:ScrollToContentEnd()
end

-- Original source @ItemDetailView.lua, lines 974-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:ScrollToContentStart]
ItemDetailView.ScrollToContentStart = function(self)
  self._wtScrollBoxContent:ScrollToContentStart()
end

-- Original source @ItemDetailView.lua, lines 978-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:PlayFadeInAnim]
ItemDetailView.PlayFadeInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ItemDetailView_in_01)
end

-- Original source @ItemDetailView.lua, lines 982-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:SetContentScrollCallback]
ItemDetailView.SetContentScrollCallback = function(self, callback)
  if callback then
    self._wtScrollBoxContent:Event("OnUserScrolled", self._OnScrolled, self)
  else
    self._wtScrollBoxContent:RemoveEvent("OnUserScrolled")
  end
  self._onContentScrollCallback = callback
end

-- Original source @ItemDetailView.lua, lines 991-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:_OnScrolled]
ItemDetailView.OnScrolled = function(self, CurOffset)
  if self._onContentScrollCallback then
    self._onContentScrollCallback(CurOffset)
  end
end

-- Original source @ItemDetailView.lua, lines 998-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:InitSubUIShortcuts]
ItemDetailView.InitSubUIShortcuts = function(self)
  if not IsHD() then
    return
  end
  local curSubContentWeakUiIns = getfromweak(self._curSubContentWeakUiIns)
  if curSubContentWeakUiIns and curSubContentWeakUiIns.InitShortcuts then
    curSubContentWeakUiIns:InitShortcuts()
  end
end

-- Original source @ItemDetailView.lua, lines 1010-1019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:RemoveSubUIShortcuts]
ItemDetailView.RemoveSubUIShortcuts = function(self)
  if not IsHD() then
    return
  end
  local curSubContentWeakUiIns = getfromweak(self._curSubContentWeakUiIns)
  if curSubContentWeakUiIns and curSubContentWeakUiIns.RemoveShortcuts then
    curSubContentWeakUiIns:RemoveShortcuts()
  end
end

-- Original source @ItemDetailView.lua, lines 1021-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:EnableSubUINavigation]
ItemDetailView.EnableSubUINavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  local ItemDetailContentWeaponIns = getfromweak(self._curSubContentWeakUiIns)
  if not hasdestroy(ItemDetailContentWeaponIns) then
    if bEnable then
      if not self._NavGroup_ScrollBox then
        self._NavGroup_ScrollBox = WidgetUtil.RegisterNavigationGroup(self._wtScrollBoxContent, self, "Hittest")
        if self._NavGroup_ScrollBox then
          self._NavGroup_ScrollBox:MarkIsStackControlGroup()
        end
        if ItemDetailContentWeaponIns.InitNavigationDetailContentWeapon then
          ItemDetailContentWeaponIns:InitNavigationDetailContentWeapon(self._wtScrollBoxContent)
        end
        local DFHorizontalBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
        if DFHorizontalBox and not self._NavGroup_HorizontalBox then
          self._NavGroup_HorizontalBox = WidgetUtil.RegisterNavigationGroup(DFHorizontalBox, self, "Hittest")
          if self._NavGroup_HorizontalBox then
            self._NavGroup_HorizontalBox:AddNavWidgetToArray(DFHorizontalBox)
            self._NavGroup_HorizontalBox:SetScrollRecipient(self._wtScrollBoxContent)
          end
        end
        WidgetUtil.BuildGroupTree(self._wtScrollBoxContent)
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup_ScrollBox)
      end
    else
      if self._NavGroup_ScrollBox or self._NavGroup_HorizontalBox then
        WidgetUtil.RemoveNavigationGroup(self)
        self._NavGroup_ScrollBox = nil
        self._NavGroup_HorizontalBox = nil
      end
      if ItemDetailContentWeaponIns.RemoveNavigationDetailContentWeapon then
        ItemDetailContentWeaponIns:RemoveNavigationDetailContentWeapon()
      end
    end
  end
end

-- Original source @ItemDetailView.lua, lines 1087-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailView][string:RefreshGunsmithUI]
ItemDetailView.RefreshGunsmithUI = function(self, labelTexts, labelTipText, labelTipDesc, weaponName)
  labelTexts = labelTexts or {}
  labelTipText = labelTipText or ""
  labelTipDesc = labelTipDesc or ""
  weaponName = weaponName or ""
  local uiIns = getfromweak(self._GunsmithWeakUI)
  if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() then
    self._wtDFNamedSlot_139:SelfHitTestInvisible()
    uiIns:RefreshUI(labelTexts, labelTipText, labelTipDesc, weaponName)
  else
    local function fLoadFinLogic()
      self._wtDFNamedSlot_139:SelfHitTestInvisible()
      
      Facade.UIManager:RemoveSubUIByParent(self, self._wtDFNamedSlot_139)
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailEquippedSolution, self._wtDFNamedSlot_139)
      uiIns = getfromweak(weakUiIns)
      if uiIns then
        self._GunsmithWeakUI = weakUiIns
        uiIns:RefreshUI(labelTexts, labelTipText, labelTipDesc, weaponName)
      else
        logerror("ItemDetailView:InitLabelUI: weakUiIns is nil!")
      end
    end
    
    local SafeLoadFinLogic = CreateCallBack(fLoadFinLogic, self)
    
    local function fLoadFinCallback(mapPath2ResIns)
      self._asyncCreateUIInst = self._asyncCreateUIInst - 1
      SafeLoadFinLogic()
    end
    
    if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailEquippedSolution) then
      SafeLoadFinLogic()
    else
      self._asyncCreateUIInst = self._asyncCreateUIInst + 1
      do
        local uiBatchId = Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailEquippedSolution, fLoadFinCallback, nil)
        table.insert(self._asyncCreateUIBatchId, uiBatchId)
      end
    end
  end
end

return ItemDetailView
