-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.RewardItemBox
-- Debug sources: @RewardItemBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardItemBox = {}

-- Original source @RewardItemBox.lua, lines 13-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:Ctor]
RewardItemBox.Ctor = function(self)
  self._wtSelected = self:Wnd("wtSelected", UIWidgetBase)
  self._wtCommonItemTemplate = self:Wnd("wtCommonItemTemplate", IVCommonItemTemplate)
  self._wtOwnedText = self:Wnd("wtOwnedText", UITextBlock)
  self._wtLevelText = self:Wnd("wtLevelText", UITextBlock)
end

-- Original source @RewardItemBox.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:OnInitExtraData]
RewardItemBox.OnInitExtraData = function(self)
end

-- Original source @RewardItemBox.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:OnOpen]
RewardItemBox.OnOpen = function(self)
  self._wtSelected:Collapsed()
  self._wtOwnedText:Collapsed()
  self._wtLevelText:Collapsed()
end

-- Original source @RewardItemBox.lua, lines 30-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:SetInfo]
RewardItemBox.SetInfo = function(self, item)
  self._item = item
  local bindingComp = self._wtCommonItemTemplate:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  if bindingComp then
    bindingComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Binding)
  end
  if item.itemMainType == EItemType.Fashion then
    local bgComp = self._wtCommonItemTemplate:FindOrAdd(EComp.SecondaryIcon, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.BgLayer)
    if bgComp then
      bgComp:RefreshComponent()
    end
    local iconComp = self._wtCommonItemTemplate:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVCommercializeItemComponent, EIVSlotPos.IconLayer)
    if iconComp then
      iconComp:RefreshComponent()
    end
    self._wtCommonItemTemplate:EnableComponent(EComp.SecondaryIcon, true)
    self._wtCommonItemTemplate:EnableComponent(EComp.NeedBuyIcon, true)
    self._wtCommonItemTemplate:EnableComponent(EComp.ItemIcon, false)
  end
  if item.bGiveaway == true then
    local giveawayComp = self._wtCommonItemTemplate:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVGiveawayComponent, EIVSlotPos.TopRight)
    if giveawayComp then
      giveawayComp:RefreshComponent()
    end
    self._wtCommonItemTemplate:EnableComponent(EComp.TopRightIconText, true)
    if giveawayComp then
      giveawayComp:PlayAnimation(giveawayComp.WBP_Store_PacksItem_suan, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
    end
  end
  local bConverted = false
  if item.conversionTxt and item.conversionTxt ~= "" then
    local decompositionComp = self._wtCommonItemTemplate:FindOrAdd(EComp.TipMask, UIName2ID.IVDecompositionComp, EIVSlotPos.MaskLayer)
    decompositionComp:SetRichText(item.conversionTxt)
    decompositionComp:RefreshComponent()
    bConverted = true
  end
  self._wtCommonItemTemplate:InitItem(self._item)
  self._wtCommonItemTemplate:CheckIsShowDownLoadComp()
  if not bConverted then
    local rawExpireInfo = Server.CollectionServer:GetPropExpireInfo(self._item.id)
    if rawExpireInfo and 0 < #rawExpireInfo then
      table.sort(rawExpireInfo, function(expireInfoA, expireInfoB)
        return expireInfoA.expireTime > expireInfoB.expireTime
      end)
      local expireTextComp = self._wtCommonItemTemplate:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
      expireTextComp:ShowIconAndText("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0011.Common_ItemProp_Icon_0011'", Module.Collection:GetExpireTimeTextByTimestamp(rawExpireInfo[1].expireTime))
      expireTextComp:SetCornerStyle()
      self._wtCommonItemTemplate:EnableComponent(EComp.BottomLeftIconText, rawExpireInfo and 0 < #rawExpireInfo)
    end
  end
  self._wtCommonItemTemplate:SetIsOnCommonPop(true)
  local fOnWidgetInsClicked = CreateCallBack(function(self, bSelected, itemWidget)
    if itemWidget and itemWidget.SetWeaponBulletUnEquipVisible then
      itemWidget:SetWeaponBulletUnEquipVisible(false)
    end
    self:SetSelected(bSelected)
  end, self)
  self._wtCommonItemTemplate:SetAdditionalClickCallback(fOnWidgetInsClicked)
  if self._item.owned == true then
    self._wtOwnedText:SetText(Module.Reward.Config.Loc.Owned)
    self._wtOwnedText:Visible()
  end
  self._wtCommonItemTemplate:Visible()
end

-- Original source @RewardItemBox.lua, lines 101-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:PlayAnim]
RewardItemBox.PlayAnim = function(self)
  if self._item then
    if self._item.quality == 6 then
      self._wtCommonItemTemplate:PlayIVAnimation("WBP_CommonItemTemplate_in_special", 1, EUMGSequencePlayMode.Forward, 1, false, 5)
    elseif self._item.quality == 5 then
      self._wtCommonItemTemplate:PlayIVAnimation("WBP_CommonItemTemplate_in_special", 1, EUMGSequencePlayMode.Forward, 1, false, 4)
    elseif self._item.quality == 4 then
      self._wtCommonItemTemplate:PlayIVAnimation("WBP_CommonItemTemplate_in_special", 1, EUMGSequencePlayMode.Forward, 1, false, 3)
    else
      self._wtCommonItemTemplate:PlayIVAnimation("WBP_CommonItemTemplate_in_2", 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
end

-- Original source @RewardItemBox.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemBox][string:SetSelected]
RewardItemBox.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtSelected:SelfHitTestInvisible()
  else
    self._wtSelected:Collapsed()
  end
end

return RewardItemBox
