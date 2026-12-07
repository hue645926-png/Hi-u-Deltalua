-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain
-- Debug sources: @SafeBoxAndKeyChainMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeBoxAndKeyChainMain = {}

-- Original source @SafeBoxAndKeyChainMain.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnUseButtonClick].<upvalue:log>
SafeBoxAndKeyChainMain.OnUseButtonClick = function(...)
  loginfo("[SafeBoxAndKeyChainMain]", ...)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 25-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:Ctor]
SafeBoxAndKeyChainMain.Ctor = function(self)
  self._wtItemDetailView = self:Wnd("wtItemDetailView", UIWidgetBase)
  self._wtSafeBoxAndKeyChainItem = self:Wnd("wtWeaponSkinScrollView", UIWidgetBase)
  self._wtSafeBpxAndKeyChainList = UIUtil.WndWaterfallScrollBox(self, "wtWeaponSkinScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtQuestionHintBox = self:Wnd("wtQuestionHintBox", UIWidgetBase)
  self._wtQuestionHintText = self:Wnd("wtQuestionHintText", UITextBlock)
  self._wtIconTips = self:Wnd("DFImage_86", UIImage)
  self._wtQuestionHintBox:Visible()
  self._wtQuestionHintText:Visible()
  self._wtIconTips:Collapsed()
  self._wtItemId = self:Wnd("wtItemID", UITextBlock)
  self._wtApplyBtn = self:Wnd("wtApplyBtn", DFCommonButtonOnly)
  self._wtDetailBtn = self:Wnd("wtDetailBtn_PC", DFCommonButtonOnly)
  if IsHD() then
    self._wtApplyBtn:SetDisplayInputAction("CommonBar_Confirm", true, nil, true)
    self._wtDetailBtn:SetDisplayInputAction("Common_ButtonLeft_Gamepad", true, nil, true)
  end
  self._wtBgIcon = self:Wnd("Image_Bg", DFCDNImage)
  self._wtItemIcon = self:Wnd("Image_Icon", DFCDNImage)
  self._wtTransformWidget = self:Wnd("DFScaleBox_0", UIWidgetBase)
  Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {})
  self._wtItemWidgetTable = {}
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnInitExtraData]
SafeBoxAndKeyChainMain.OnInitExtraData = function(self, type, item)
  self._type = type
  self._alreadySelectedItem = item
  self._bUsingItem = item
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnOpen]
SafeBoxAndKeyChainMain.OnOpen = function(self)
  self._isCustomizePanel = InventoryConfig.ESafeBoxType.Normal
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 72-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnShowBegin]
SafeBoxAndKeyChainMain.OnShowBegin = function(self)
  local topBarTitile = ""
  if self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    topBarTitile = InventoryConfig.SlotNameMapping[ESlotType.SafeBox]
    self:_GetSafeBoxAndKeyChainInfo()
  else
    topBarTitile = InventoryConfig.Loc.CustomizeText
    self:_GotoCustomizeFunc()
  end
  if not IsHD() then
    Module.CommonBar:RegStackUITopBarTitle(self, topBarTitile)
  end
  self:_EnableGamePadFeature()
  self._wtSafeBpxAndKeyChainList:RefreshAllItems()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 88-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnShow]
SafeBoxAndKeyChainMain.OnShow = function(self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionUsePropSucess, self.RefreshWidget, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtEquipSafeBoxSkin, self.RefreshSkinWidget, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  if self._navGroup then
    InventoryNavManager.FocusWithTimer(self._selectedCell)
  end
  self:_RefreshInfoPanel(self._alreadySelectedItem)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnHideBegin]
SafeBoxAndKeyChainMain.OnHideBegin = function(self)
  self:_DisableGamePadFeature()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 103-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnHide]
SafeBoxAndKeyChainMain.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:Reset()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnClose]
SafeBoxAndKeyChainMain.OnClose = function(self)
  self._wtItemWidgetTable = {}
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 112-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:Reset]
SafeBoxAndKeyChainMain.Reset = function(self)
  self._selectedCell = nil
  self._selectedPos = nil
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnGetItemCount]
SafeBoxAndKeyChainMain.OnGetItemCount = function(self)
  return self._groupItems and #self._groupItems or 0
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 127-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnProcessItemWidget]
SafeBoxAndKeyChainMain.OnProcessItemWidget = function(self, position, itemWidget)
  self._wtItemWidgetTable[position] = itemWidget
  itemWidget:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.ListItemView)
  itemWidget:InitItem(self._groupItems[position])
  self:SetSafeBoxSkinItem(itemWidget, self._groupItems[position])
  itemWidget:SetSelected(self._groupItems[position], false)
  local itemNameComp = itemWidget:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  itemNameComp:RefreshComponent()
  local equipmentFeature = self._groupItems[position] and self._groupItems[position]:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsNetBarSafeBox() then
    local rightComponent = itemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    rightComponent:ShowIconOnly("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Icon_Cybercafe.CommonHall_Icon_Cybercafe'")
    rightComponent:EnableComponent(true)
  else
    itemWidget:EnableComponent(EComp.BottomRightIconText, false)
  end
  if self._groupItems[position].id == self._bUsingItem.id or self:_IsUsingSafeBoxSkin(self._groupItems[position].id) then
    local topRightComponent = itemWidget:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight)
    if topRightComponent then
      topRightComponent:EnableComponent(true)
    end
  else
    itemWidget:EnableComponent(EComp.TopRightIconText, false)
  end
  local fClickCb = CreateCallBack(self._SafeBoxItemClicked, self, itemWidget, position)
  itemWidget:BindCustomOnClicked(fClickCb)
  if self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    if self._alreadySelectedItem.id % 10 == itemWidget.item.id % 10 then
      self:_SafeBoxItemClicked(itemWidget, position)
      self._selectedCell = itemWidget
    end
  elseif self._alreadySelectedItem.id == tonumber(itemWidget.item.id) then
    self:_SafeBoxItemClicked(itemWidget, position)
    self._selectedCell = itemWidget
  end
  if self._navGroup then
    self._navGroup:AddNavWidgetToArray(itemWidget)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 172-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_SafeBoxItemClicked]
SafeBoxAndKeyChainMain.SafeBoxItemClicked = function(self, itemWidget, position)
  if self._selectedPos ~= position then
    if self._selectedCell then
      self._selectedCell:SetSelected(self._alreadySelectedItem, false)
    end
    itemWidget:SetSelected(itemWidget.item, true)
    self._selectedCell = itemWidget
    self._selectedPos = position
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
    self._alreadySelectedItem = itemWidget.item
    self:_RefreshInfoPanel(itemWidget.item)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 187-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_RefreshInfoPanel]
SafeBoxAndKeyChainMain.RefreshInfoPanel = function(self, item)
  self:InitItemDetailPanel(item)
  if not VersionUtil.IsShipping() then
    self._wtItemId:Visible()
    self._wtItemId:SetText(string.format("%s", item.id))
  else
    self._wtItemId:Collapsed()
  end
  if self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    self:_RefreshBtnPanel(item)
  else
    self:_RefreshSkinPanel(item)
  end
  self:_SetBackGroundImg(true, item.id)
  InventoryNavManager.FocusWithTimer(self._selectedCell)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 206-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_RefreshBtnPanel]
SafeBoxAndKeyChainMain.RefreshBtnPanel = function(self, item)
  local itemFeature = item:GetFeature(EFeatureType.Equipment)
  local cardsTable = ItemConfigTool.FindPermissionActivateCard(item.id)
  local activateCardTable = {}
  for _, cardID in ipairs(cardsTable) do
    local activateCard = Server.CollectionServer:GetCollectionItemById(cardID, nil, true)
    table.insert(activateCardTable, activateCard)
  end
  self.activateCard = activateCardTable[1]
  local itemIdLast = tonumber(self._alreadySelectedItem.id) % 10
  if itemIdLast == 4 then
    self._wtDetailBtn:Visible()
    self._wtDetailBtn:RemoveEvent("OnClicked")
    self._wtDetailBtn:RemoveEvent("OnDeClicked")
    self._wtDetailBtn:SetMainTitle(InventoryConfig.Loc.CustomizeText)
    if BUILD_REGION_CN_EXPER then
      self._wtDetailBtn:SetIsEnabledStyle(false)
      
      local function ShowTips()
        Module.CommonTips:ShowSimpleTip(Module.BattlefieldEntry.Config.Loc.CommingSoon)
      end
      
      self._wtDetailBtn:Event("OnDeClicked", ShowTips, self)
    else
      self._wtDetailBtn:SetIsEnabledStyle(true)
      self._wtDetailBtn:Event("OnClicked", self._GotoCustomizeFunc, self)
    end
  else
    self._wtDetailBtn:Collapsed()
  end
  self._wtApplyBtn:RemoveEvent("OnClicked")
  self._wtQuestionHintText:Visible()
  if itemFeature:PermissionCanUse() then
    local bUsing = self._bUsingItem.id == self._alreadySelectedItem.id
    local timeStr
    if itemFeature:PermissionItemIsFree() then
      timeStr = InventoryConfig.Loc.PermanentText
    elseif itemFeature:IsNetBarSafeBox() then
      timeStr = InventoryConfig.Loc.NetBarSafeBoxText
    else
      timeStr = InventoryLogic.GetRemainTime(itemFeature._expireTimes)
    end
    local timeStr = string.format(InventoryConfig.Loc.UseTimeText, timeStr)
    self._wtQuestionHintText:SetText(timeStr)
    self._wtApplyBtn:SetBtnEnable(not bUsing)
    self._wtApplyBtn:SetMainTitle(bUsing and InventoryConfig.Loc.ItemUsedText or InventoryConfig.Loc.UseContainerText)
    self._wtApplyBtn:Event("OnClicked", self._OnUseButtonClick, self)
  elseif not self.activateCard and not itemFeature:PermissionCanUse() then
    self._wtApplyBtn:SetBtnEnable(true)
    self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.GotoGetText)
    self._wtApplyBtn:Event("OnClicked", self._OnRenewalBtnClick, self)
    local getWayTxt
    if Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
      local curSeason = Server.RankingServer:GetCurSerial()
      if itemIdLast == 2 or itemIdLast == 3 then
        getWayTxt = string.format(InventoryConfig.Loc.GetSafeBoxWayTxt_2, curSeason)
      end
    else
      getWayTxt = Module.Inventory.Config.Loc.BPLockTxt
    end
    if itemIdLast == 4 then
      getWayTxt = string.format(InventoryConfig.Loc.GetSafeBoxWayTxt_1, curSeason and curSeason or Server.RankingServer:GetCurSerial())
    end
    self._wtQuestionHintText:SetText(getWayTxt)
  else
    local activateCardNum = 0
    for _, card in ipairs(activateCardTable) do
      activateCardNum = activateCardNum + card.num
    end
    local activateCardTxt = string.format(InventoryConfig.Loc.ActivateCardNum, activateCardNum)
    self._wtQuestionHintText:SetText(activateCardTxt)
    self._wtApplyBtn:SetBtnEnable(true)
    self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.ActivatePermissions)
    self._wtApplyBtn:Event("OnClicked", self._OnUseActivateCardFunc, self)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 298-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_RefreshSkinPanel]
SafeBoxAndKeyChainMain.RefreshSkinPanel = function(self, item)
  local equipedSkinId = Server.CollectionServer.safeboxInfoEquiped
  self._wtQuestionHintText:Collapsed()
  self._wtApplyBtn:RemoveEvent("OnClicked")
  local itemFeature = item:GetFeature(EFeatureType.Equipment)
  local isDefaultSkin = item.id == 33010010001
  if equipedSkinId and equipedSkinId == item.id or equipedSkinId == 0 and isDefaultSkin then
    self._wtApplyBtn:SetBtnEnable(false)
    self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.ItemUsedText)
  elseif self:_IsHaveSafeBoxSkin(item.id) or isDefaultSkin then
    self._wtApplyBtn:SetBtnEnable(true)
    self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.UseContainerText)
    self._wtApplyBtn:Event("OnClicked", self.UseSafeBoxSkinBtn, self)
  else
    local safeboxSkinData = ItemHelperTool.FindSafeBoxSkinByID(item.id)
    if not safeboxSkinData then
      return
    end
    local curSeason = Server.BattlePassServer:GetSeasonID()
    local seasonNum = ItemHelperTool.GetSeasonBySeasonID(safeboxSkinData.SeasonID)
    local getWayTxt = string.format(InventoryConfig.Loc.GetSafeBoxWayTxt_1, seasonNum)
    self._wtQuestionHintText:SelfHitTestInvisible()
    self._wtQuestionHintText:SetText(getWayTxt)
    loginfo("SunBillowsTest-curSeason:", curSeason, " seasonNum:", seasonNum)
    if curSeason == safeboxSkinData.SeasonID then
      self._wtApplyBtn:SetBtnEnable(true)
      self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.GotoGetText)
      self._wtApplyBtn:Event("OnClicked", self._OnRenewalBtnClick, self)
    else
      self._wtApplyBtn:SetBtnEnable(false)
      self._wtApplyBtn:SetMainTitle(InventoryConfig.Loc.RepairText)
    end
  end
  self._wtDetailBtn:SetMainTitle(InventoryConfig.Loc.DetailCheckTxt)
  self._wtDetailBtn:RemoveEvent("OnClicked")
  self._wtDetailBtn:Event("OnClicked", self._OnDetailBtnClick, self)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 342-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_SetBackGroundImg]
SafeBoxAndKeyChainMain.SetBackGroundImg = function(self, bShow, propId)
  if tonumber(self._alreadySelectedItem.id) % 10 == 4 and self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    local safeSkinEquipped = Server.CollectionServer.safeboxInfoEquiped
    if safeSkinEquipped ~= 0 then
      local skinGameItemRow = ItemConfigTool.GetItemConfigById(safeSkinEquipped)
      local skinItemCDNImagePaths = {}
      local skinItemimageTransforms = {}
      if skinGameItemRow then
        skinItemCDNImagePaths[2] = skinGameItemRow.Pictures[2]
        skinItemimageTransforms[2] = skinGameItemRow.PictureTransforms[2]
      end
      local bgGameItemRow = ItemConfigTool.GetItemConfigById(propId)
      if bgGameItemRow then
        skinItemCDNImagePaths[1] = bgGameItemRow.Pictures[1]
        skinItemimageTransforms[1] = bgGameItemRow.PictureTransforms[1]
      end
      Module.Collection:SetBackgroundImg({
        self._wtBgIcon,
        self._wtItemIcon
      }, bShow, Module.CDNIcon.Config.ECdnTagEnum.Collection, nil, skinItemCDNImagePaths, self._wtTransformWidget, skinItemimageTransforms)
    else
      Module.Collection:SetBackgroundImgByPropId({
        self._wtBgIcon,
        self._wtItemIcon
      }, bShow, Module.CDNIcon.Config.ECdnTagEnum.Collection, nil, propId, self._wtTransformWidget)
    end
  else
    Module.Collection:SetBackgroundImgByPropId({
      self._wtBgIcon,
      self._wtItemIcon
    }, bShow, Module.CDNIcon.Config.ECdnTagEnum.Collection, nil, propId, self._wtTransformWidget)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 370-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnUseButtonClick]
SafeBoxAndKeyChainMain.OnUseButtonClick__L370_373 = function(self)
  log("_OnUseButtonClick")
  ItemOperaTool.DoPlacePermissionItem(self._alreadySelectedItem, self._type)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 376-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnRenewalBtnClick]
SafeBoxAndKeyChainMain.OnRenewalBtnClick = function(self)
  log("_OnUseButtonClick")
  local equipmentFeature = self._alreadySelectedItem:GetFeature(EFeatureType.Equipment)
  local isSafeBox = equipmentFeature and equipmentFeature:IsSafeBox()
  local isKeyChain = equipmentFeature and equipmentFeature:IsKeyChain()
  local itemIdLast = tonumber(self._alreadySelectedItem.id) % 10
  if isKeyChain then
    if itemIdLast == 2 then
      if IsHD() then
        Module.Quest:Jump()
      else
        Module.Shop:OpenChooseDepartmentView(EDepartmentType.Quest)
      end
    elseif itemIdLast == 3 or itemIdLast == 4 then
      Module.Shop:ShowChooseMerchantPanel()
    elseif itemIdLast == 5 then
      if Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleRankSOL) then
        Module.Ranking:ShowMainPanel()
      else
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.RankingSOLUnLockTxt)
      end
    end
  elseif isSafeBox then
    if itemIdLast == 4 then
      Module.Jump:JumpByID(Module.Quest.Config.QuestSeasonMainJumpID)
    elseif Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
      Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain)
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.BPLockTxt)
    end
  else
    Module.Jump:JumpByID(Module.Quest.Config.QuestSeasonMainJumpID)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 422-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnUseActivateCardFunc]
SafeBoxAndKeyChainMain.OnUseActivateCardFunc = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionActivationCard, nil, self, self.activateCard)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 433-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_GotoCustomizeFunc]
SafeBoxAndKeyChainMain.GotoCustomizeFunc = function(self)
  self:_GetSafeBoxSkinInfo()
  local equipSafeBoxSkinID = Server.CollectionServer.safeboxInfoEquiped
  if equipSafeBoxSkinID and equipSafeBoxSkinID ~= 0 then
    for _, skinItem in ipairs(self._groupItems) do
      if skinItem.id == equipSafeBoxSkinID then
        self._alreadySelectedItem = skinItem
      end
    end
  else
    self._alreadySelectedItem = self._groupItems[1]
  end
  if not IsHD() then
    Module.CommonBar:ChangeBackBtnText(InventoryConfig.Loc.CustomizeText)
  end
  Module.CommonBar:BindBackHandler(self._OnTopBarBackBtnClicked, self)
  self._isCustomizePanel = InventoryConfig.ESafeBoxType.SafeBoxSkin
  self._wtSafeBpxAndKeyChainList:RefreshAllItems()
  self:_RefreshInfoPanel(self._alreadySelectedItem)
  WidgetUtil.HideFreeAnalogCursor(false)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 458-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnDetailBtnClick]
SafeBoxAndKeyChainMain.OnDetailBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxSkinDetailPage, nil, self, self._alreadySelectedItem)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 463-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:UseSafeBoxSkinBtn]
SafeBoxAndKeyChainMain.UseSafeBoxSkinBtn = function(self)
  local skinId = self._alreadySelectedItem.id
  if ItemHelperTool.FindSafeBoxSkinByID(skinId) then
    Server.CollectionServer:EquipSafeBoxSkin(tonumber(skinId))
  else
    Server.CollectionServer:EquipSafeBoxSkin(0)
  end
  Module.CommonTips:ShowSimpleTip(Module.Collection.Config.Loc.AppearanceApplied)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnCloseBtnClick]
SafeBoxAndKeyChainMain.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 477-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_AddNoPermissionInfo]
SafeBoxAndKeyChainMain.AddNoPermissionInfo = function(self, ownGroup, allItemsGroup)
  table.sort(ownGroup, function(a, b)
    return a.id > b.id
  end)
  local actTable = {}
  for key, itemInfo in ipairs(ownGroup) do
    if allItemsGroup[tostring(itemInfo.id)] then
      allItemsGroup[tostring(itemInfo.id)] = nil
    end
    local subStr = itemInfo.id % 10
    if not actTable[subStr] then
      local equipFeature = itemInfo:GetFeature(EFeatureType.Equipment)
      if equipFeature and equipFeature:PermissionCanUse() then
        actTable[subStr] = itemInfo
      end
    end
  end
  for key, itemInfo in pairs(allItemsGroup) do
    local type = tonumber(itemInfo.VirtualItemID) % 10
    if itemInfo and not actTable[type] then
      local newItem = ItemBase:New(tonumber(itemInfo.VirtualItemID))
      actTable[type] = newItem
    end
  end

  local function fsortfunc(a, b)
    local id_a = a.id % 10
    local id_b = b.id % 10
    return id_a < id_b
  end

  table.sort(actTable, fsortfunc)
  return actTable
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 515-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_AddSafeBoxSkinInfo]
SafeBoxAndKeyChainMain.AddSafeBoxSkinInfo = function(self, allSkinGroup, safeboxSkinList)
  for _, skinInfo in ipairs(safeboxSkinList) do
    local skinItem = ItemBase:New(skinInfo)
    table.insert(self._safeboxSkinList, skinItem)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 522-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_GetSafeBoxAndKeyChainInfo]
SafeBoxAndKeyChainMain.GetSafeBoxAndKeyChainInfo = function(self)
  local ownGroup = Server.InventoryServer:GetSafeBoxItems()
  local allItemsGroup = ItemHelperTool.FindPermissonArray(1)
  self._groupItems = self:_AddNoPermissionInfo(ownGroup, allItemsGroup)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 528-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_GetSafeBoxSkinInfo]
SafeBoxAndKeyChainMain.GetSafeBoxSkinInfo = function(self)
  self._groupItems = ItemHelperTool.FindSafeBoxSkinData()
  table.insert(self._groupItems, 1, ItemBase:New(33010010001))
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 533-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_OnTopBarBackBtnClicked]
SafeBoxAndKeyChainMain.OnTopBarBackBtnClicked = function(self)
  Module.CommonBar:BindBackHandler(nil)
  self:_GetSafeBoxAndKeyChainInfo()
  self._alreadySelectedItem = self._groupItems[4]
  self._isCustomizePanel = InventoryConfig.ESafeBoxType.Normal
  self._wtSafeBpxAndKeyChainList:RefreshAllItems()
  self:_RefreshInfoPanel(self._alreadySelectedItem)
  if not IsHD() then
    Module.CommonBar:ChangeBackBtnText(InventoryConfig.SlotNameMapping[ESlotType.SafeBox])
  end
  WidgetUtil.HideFreeAnalogCursor(false)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 546-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_IsHaveSafeBoxSkin]
SafeBoxAndKeyChainMain.IsHaveSafeBoxSkin = function(self, itemID)
  local safeboxSkinList = Server.CollectionServer._propSafeBoxList
  for _, skinID in ipairs(safeboxSkinList) do
    if skinID == itemID then
      return true
    end
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 558-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:OnItemMove]
SafeBoxAndKeyChainMain.OnItemMove = function(self, moveItemInfo)
  local newSlot = moveItemInfo and moveItemInfo.NewLoc and moveItemInfo.NewLoc.ItemSlot
  if newSlot and newSlot.SlotType == ESlotType.SafeBox then
    self._bUsingItem = moveItemInfo.item
    self:RefreshWidget()
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 569-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:RefreshWidget]
SafeBoxAndKeyChainMain.RefreshWidget = function(self)
  if self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    self:_GetSafeBoxAndKeyChainInfo()
  else
    self:_GetSafeBoxSkinInfo()
  end
  self._selectedPos = nil
  self._wtSafeBpxAndKeyChainList:RefreshAllItems()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 581-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:RefreshSkinWidget]
SafeBoxAndKeyChainMain.RefreshSkinWidget = function(self)
  self:_OnTopBarBackBtnClicked()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 587-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:InitItemDetailPanel]
SafeBoxAndKeyChainMain.InitItemDetailPanel = function(self, item)
  self._wtItemDetailView:UpdateItem(item, true)
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 602-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_EnableGamePadFeature]
SafeBoxAndKeyChainMain.EnableGamePadFeature = function(self)
  if not IsHD() then
    return
  end
  self:_RegisterNavGroup()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 610-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_DisableGamePadFeature]
SafeBoxAndKeyChainMain.DisableGamePadFeature = function(self)
  if not IsHD() then
    return
  end
  self:_RemoveNavGroup()
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 618-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_RegisterNavGroup]
SafeBoxAndKeyChainMain.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self._wtSafeBpxAndKeyChainList, self, "Hittest")
    self._navGroup:SetSimulatedClickIsIgnored(true)
    self._navGroup:SetScrollRecipient(self._wtSafeBpxAndKeyChainList)
    self._navGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
  end
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  if not self._wtApplyBtnHandle then
    self._wtApplyBtnHandle = self:AddInputActionBinding("CommonBar_Confirm", EInputEvent.IE_Pressed, self._wtApplyBtn.ButtonClick, self._wtApplyBtn, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._wtDetailBtnHandle then
    self._wtDetailBtnHandle = self:AddInputActionBinding("Common_ButtonLeft_Gamepad", EInputEvent.IE_Pressed, self._wtDetailBtn.ButtonClick, self._wtDetailBtn, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 639-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_RemoveNavGroup]
SafeBoxAndKeyChainMain.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._navGroup = nil
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  if self._wtApplyBtnHandle then
    self:RemoveInputActionBinding(self._wtApplyBtnHandle)
    self._wtApplyBtnHandle = nil
  end
  if self._wtDetailBtnHandle then
    self:RemoveInputActionBinding(self._wtDetailBtnHandle)
    self._wtDetailBtnHandle = nil
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 660-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:_IsUsingSafeBoxSkin]
SafeBoxAndKeyChainMain.IsUsingSafeBoxSkin = function(self, skinID)
  local curUsingSafeBoxID = Server.CollectionServer.safeboxInfoEquiped
  if curUsingSafeBoxID ~= 0 then
    return curUsingSafeBoxID == skinID
  else
    return tostring(skinID) == "33010010001"
  end
end

-- Original source @SafeBoxAndKeyChainMain.lua, lines 670-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainMain][string:SetSafeBoxSkinItem]
SafeBoxAndKeyChainMain.SetSafeBoxSkinItem = function(self, itemWidget, itemBase)
  if itemWidget and tonumber(itemBase.id) % 10 == 4 and self._isCustomizePanel == InventoryConfig.ESafeBoxType.Normal then
    local safeSkinEquipped = Server.CollectionServer.safeboxInfoEquiped
    if safeSkinEquipped ~= 0 then
      local mainiconComp = itemWidget:GetComponent(EComp.ItemIcon)
      local itemAsset = ItemConfigTool.GetItemAssetById(safeSkinEquipped)
      if itemAsset and mainiconComp then
        RuntimeIconTool.SetStaticIcon(itemAsset.ItemIconPath, mainiconComp:GetActualIconImg())
      end
    end
  end
end

return SafeBoxAndKeyChainMain
