-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift
-- Debug sources: @ItemDetailContentGift.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentGift = {}

-- Original source @ItemDetailContentGift.lua, lines 18-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:Ctor]
ItemDetailContentGift.Ctor = function(self)
  self._itemInfo = nil
  self._wtGiftRandomRewardTitleBox = self:Wnd("wGiftRandomRewardTitleBox", UIWidgetBase)
  self._wtGiftRandomRewardWrapBox = self:Wnd("wGiftRandomRewardWrapBox", UIScrollBox)
  self._wtMoreGiftPanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  if self._wtMoreGiftPanel then
    self._wtMoreGiftPanel:Collapsed()
  end
  self._wtGiftDetailBtn = self:Wnd("wGiftRandomDetailBtn", CommonButton)
  self._wtGiftDetailBtn:Event("OnClicked", self._OnGiftRandomDetailClick, self)
  self._wtGiftRandomRewardTitleBox:Collapsed()
  self._wtEstimatedValuePanel = self:Wnd("wEstimatedValuePanel", UIWidgetBase)
  self._wtEstimatedValueText = self:Wnd("wCurrencyText", UITextBlock)
  self._wtDecipheredPanel = self:Wnd("wDecipheredPanel", UIWidgetBase)
  self._wtEstimatedValuePanel:Collapsed()
  self._wtDecipheredPanel:Collapsed()
  self._wtUnableDecipherPanel = self:Wnd("wUnableDecipherPanel", UITextBlock)
  self._wtUnableDecipherPanel:Collapsed()
  self._prizeGroups = {}
  self.bShowBtn = false
  self.btnTypeCfg = {}
  self._itemIDAdded = {}
end

-- Original source @ItemDetailContentGift.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:Destroy]
ItemDetailContentGift.Destroy = function(self)
  self._prizeGroups = nil
  self.btnTypeCfg = nil
  self._itemIDAdded = nil
end

-- Original source @ItemDetailContentGift.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:OnClose]
ItemDetailContentGift.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtGiftRandomRewardWrapBox)
end

-- Original source @ItemDetailContentGift.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:OnShow]
ItemDetailContentGift.OnShow = function(self)
end

-- Original source @ItemDetailContentGift.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:OnHide]
ItemDetailContentGift.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContentGift.lua, lines 73-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:Reset]
ItemDetailContentGift.Reset = function(self)
  self.bShowBtn = false
  self.btnTypeCfg = nil
  self._wtGiftRandomRewardTitleBox:Collapsed()
  self._wtMoreGiftPanel:Collapsed()
  self._wtEstimatedValuePanel:Collapsed()
  self._wtDecipheredPanel:Collapsed()
  self._wtUnableDecipherPanel:Collapsed()
  self._itemIDAdded = {}
end

-- Original source @ItemDetailContentGift.lua, lines 85-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:SetItem]
ItemDetailContentGift.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:Reset()
  local itemFeature = self._itemInfo:GetFeature(EFeatureType.Reward)
  if itemFeature:IsUndecipheredBrick() then
    self:SetUndecipheredDetail()
  elseif itemFeature:IsUnableDecipherBrick() then
    self:SetUnableDecipherDetail()
  elseif itemFeature:IsDecipheredBrick() or itemFeature:IsSpecialBrick() then
    local loadPrizeCallback = CreateCallBack(self._SetNewGiftDetail, self)
    if exArgs and exArgs.detailContent then
      self._detailContent = exArgs.detailContent
    end
    self._detailContent:AddAsyncFrameUINum()
    Module.Store:LoadBlindboxPrizes(self._itemInfo.id, loadPrizeCallback)
  end
end

-- Original source @ItemDetailContentGift.lua, lines 104-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:GetPrice]
ItemDetailContentGift.GetPrice = function(self)
  local currencyIconRichTxt
  local data = ItemConfigTool.GetItemConfigById(self._itemInfo.id)
  if data and tonumber(data.RecycleMoney) and data.RecyclePrice then
    if MapCurrencyId2ClientType[tonumber(data.RecycleMoney)] then
      if ECurrencyClientType2RichIconTxtV2[MapCurrencyId2ClientType[tonumber(data.RecycleMoney)]] then
        currencyIconRichTxt = ECurrencyClientType2RichIconTxtV2[MapCurrencyId2ClientType[tonumber(data.RecycleMoney)]] .. MathUtil.GetNumberFormatStr(data.RecyclePrice)
      end
    else
      currencyIconRichTxt = Module.ItemDetail.Config.DiamondText .. MathUtil.GetNumberFormatStr(data.RecyclePrice)
    end
  end
  return currencyIconRichTxt
end

-- Original source @ItemDetailContentGift.lua, lines 121-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:SetUndecipheredDetail]
ItemDetailContentGift.SetUndecipheredDetail = function(self)
  self._wtEstimatedValuePanel:SelfHitTestInvisible()
  self._wtDecipheredPanel:SelfHitTestInvisible()
  if self:GetPrice() then
    self._wtEstimatedValueText:SetText(self:GetPrice())
  else
    self._wtEstimatedValueText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItemV2(self._itemInfo))
  end
  self:PlayWidgetAnim(self.WBP_ContentGift_Loop, 0, EUMGSequencePlayMode.Forward)
end

-- Original source @ItemDetailContentGift.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:SetUnableDecipherDetail]
ItemDetailContentGift.SetUnableDecipherDetail = function(self)
  self._wtUnableDecipherPanel:SelfHitTestInvisible()
end

-- Original source @ItemDetailContentGift.lua, lines 263-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:_SetNewGiftDetail]
ItemDetailContentGift.SetNewGiftDetail = function(self, prizeGroups)
  if prizeGroups == nil then
    self._detailContent:SubAsyncFrameUINum()
    logerror(" ItemDetailContent _SetGiftDetail : GetGiftInfoByItemId is nil, item id :", self._itemInfo.id)
    return
  end
  if 0 < #prizeGroups then
    self._prizeGroups = prizeGroups
    self._wtGiftRandomRewardTitleBox:SelfHitTestInvisible()
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      self.bShowBtn = true
    else
      self._wtMoreGiftPanel:Collapsed()
    end
    self._wtGiftRandomRewardWrapBox:ClearChildren()
    self._itemIDAdded = {}
    for index, group in ipairs(prizeGroups) do
      for index, item in ipairs(group.items) do
        if group.core_flag == true then
          self:OnProcessCreateGiftItem(item)
        end
      end
    end
    
    local function _delay(self)
      self._wtGiftRandomRewardWrapBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._detailContent:ProcessVerticalBoxInvalidateLayoutAndVolatility()
    end
    
    Timer.DelayCall(0, _delay, self)
  else
    self._wtGiftRandomRewardTitleBox:Collapsed()
    self._wtGiftRandomRewardWrapBox:Collapsed()
  end
  if self.bShowBtn then
    self._detailContent:RmoveItemBtn()
    self.btnTypeCfg = {
      fOnClickWithSelf = CreateCallBack(self._OnGiftRandomDetailClick, self),
      txt = ItemDetailConfig.Loc.MoreReward,
      pcRightIcon = ItemDetailConfig.pcRightIconList.Source,
      btnGroupType = ItemDetailConfig.EBtnGroupType.Item
    }
    self._detailContent:AddBtnType(self.btnTypeCfg)
  end
  self._detailContent:SubAsyncFrameUINum()
end

-- Original source @ItemDetailContentGift.lua, lines 313-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:OnProcessCreateGiftItem]
ItemDetailContentGift.OnProcessCreateGiftItem = function(self, item)
  self:InternalProcessCreateGiftItem(item)
  local bHasSubItem = isvalid(item) and not table.isempty(item.sub_props_info)
  if not bHasSubItem then
    return
  end
  for _, subItem in ipairs(item.sub_props_info) do
    self:InternalProcessCreateGiftItem(subItem)
  end
end

-- Original source @ItemDetailContentGift.lua, lines 325-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:InternalProcessCreateGiftItem]
ItemDetailContentGift.InternalProcessCreateGiftItem = function(self, item)
  local bIsValid = isvalid(item) and item.id and item.id ~= 0
  if not bIsValid then
    return
  end
  local itemID = item.id
  local bAdded = self._itemIDAdded[itemID]
  if bAdded then
    return
  end
  self._itemIDAdded[itemID] = true

  local function clickedItemView()
    local itemFeature = item:GetFeature(EFeatureType.Weapon)
    if itemFeature and itemFeature:IsWeaponSkin() then
      if Facade.GameFlowManager:CheckIsInFrontEnd() then
        loginfo("[SunBillows's Log]:Show WeaponSkin Panel")
        self.blindBoxCallBack = Module.ItemDetail.Field:GetBlindBoxCallBack()
        local weaponSkinPanelHandle = Module.ItemDetail.Field:GetWeaponSkinPanelHandle()
        if weaponSkinPanelHandle == true then
          return
        elseif Facade.UIManager:GetCurrentStackUIId() == UIName2ID.CollectionWeaponSkinDetailPage and weaponSkinPanelHandle ~= nil then
          Facade.UIManager:CloseUI(weaponSkinPanelHandle)
        end
        Module.ItemDetail.Field:SetWeaponSkinPanelHandle(true)
        
        local function fOnLoadFinCallback(uiIns)
          Module.ItemDetail.Field:SetWeaponSkinPanelHandle(uiIns)
        end
        
        Facade.UIManager:AsyncShowUI(UIName2ID.CollectionWeaponSkinDetailPage, fOnLoadFinCallback, nil, item, self.blindBoxCallBack)
        local socialMainHandle = Module.Mail:GetSocialMainUIins()
        if socialMainHandle then
          Facade.UIManager:CloseUI(socialMainHandle)
        end
      else
        Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.rewardNameInGame, item.name))
      end
    else
      Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.rewardNameAndCount, item.name, item.num))
    end
  end

  local weakUIIns = self:_CreateCommonItemViewByItem(item)
  if weakUIIns then
    local widget = getfromweak(weakUIIns)
    if widget then
      widget:EnableComponent(EComp.ItemQuality, true)
      widget:InitItem(item)
      widget:BindCustomOnClicked(clickedItemView)
    end
  end
end

-- Original source @ItemDetailContentGift.lua, lines 390-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:_OnGiftRandomDetailClick]
ItemDetailContentGift.OnGiftRandomDetailClick = function(self)
  if not self._itemInfo then
    return
  end

  local function fOnClose()
    Module.ItemDetail.Field:SetPrizePop(false)
  end

  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.contentGiftButtonText)
    return
  end
  Module.Store.OpenStorePrizePopPanel(nil, fOnClose, self._itemInfo.id, true)
  if self._overallPropUI then
    Module.ItemDetail.Field:SetPrizePop(true)
  end
  local socialMainHandle = Module.Mail:GetSocialMainUIins()
  if socialMainHandle then
    Facade.UIManager:CloseUI(socialMainHandle)
  end
end

-- Original source @ItemDetailContentGift.lua, lines 411-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:_CreateCommonItemViewByItem]
ItemDetailContentGift.CreateCommonItemViewByItem = function(self, itembase)
  local itemFeature = itembase:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Weapon then
    local weakUIIns = Module.CommonWidget:CreateIVCommonItemTemplateBySize(self, self._wtGiftRandomRewardWrapBox, nil, 336, 168)
    if weakUIIns then
      local widget = getfromweak(weakUIIns)
      if widget then
        widget:EnableComponent(EComp.ItemQuality, false)
      end
    end
    return weakUIIns
  end
  return Module.CommonWidget:CreateIVCommonItemTemplateBySize(self, self._wtGiftRandomRewardWrapBox, nil, 168, 168)
end

-- Original source @ItemDetailContentGift.lua, lines 427-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentGift][string:PlayInAnim]
ItemDetailContentGift.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentGift_in)
end

return ItemDetailContentGift
