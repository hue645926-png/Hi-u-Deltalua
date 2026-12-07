-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope
-- Debug sources: @ItemDetailContentRedEnvelope.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentRedEnvelope = {}

-- Original source @ItemDetailContentRedEnvelope.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:Ctor]
ItemDetailContentRedEnvelope.Ctor = function(self)
  self._itemInfo = nil
  self._wtKeyProcess = self:Wnd("wKeyProcess", UIWidgetBase)
  self._wtUsageTimeText = self:Wnd("Text_01", UITextBlock)
  self._wtRedEnvelopePanel = self:Wnd("WBP_ItemDetailContent_Item_11", UIWidgetBase)
  self._wtRedEnvelopeText = self:Wnd("DFRichTextBlock_61", UITextBlock)
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:SetItem]
ItemDetailContentRedEnvelope.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetUsageTimeDetail()
  self:_SetRedEnvelopeDetail()
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:_SetUsageTimeDetail]
ItemDetailContentRedEnvelope.SetUsageTimeDetail = function(self)
  local bIsShow = self:_InternalIsShowUsageTimeDetail()
  bIsShow = bIsShow and not self:IsUnreceivedRedEnvelope()
  self._wtKeyProcess:SetActive(bIsShow)
  if not bIsShow then
    return
  end
  local curDurability, maxDurability = self:GetRedEnvelopeCnt()
  self:_SetProcess(curDurability, maxDurability, self._wtUsageTimeText, self._wtKeyProcess:Wnd("wProgressBar", UIProgressBar))
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 43-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:GetRedEnvelopeCnt]
ItemDetailContentRedEnvelope.GetRedEnvelopeCnt = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.GetRedEnvelopeLeftTimes and self._itemInfo.GetRedEnvelopeCostTimes
  if not bIsValid then
    return 0, 1
  end
  local leftTimes = self._itemInfo:GetRedEnvelopeLeftTimes()
  local costTimes = self._itemInfo:GetRedEnvelopeCostTimes()
  if leftTimes < 0 then
    leftTimes = 0
  end
  return leftTimes, costTimes
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 56-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:_InternalIsShowUsageTimeDetail]
ItemDetailContentRedEnvelope.InternalIsShowUsageTimeDetail = function(self)
  local itemFeature = self._itemInfo:GetFeature(EFeatureType.Default)
  local bIsValid = isvalid(itemFeature) and itemFeature.IsRedEnvelope
  if not bIsValid then
    return false
  end
  return itemFeature:IsRedEnvelope()
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:_GetItemID]
ItemDetailContentRedEnvelope.GetItemID = function(self)
  return self._itemInfo.id
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 69-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:_SetRedEnvelopeDetail]
ItemDetailContentRedEnvelope.SetRedEnvelopeDetail = function(self)
  local bIsShow = self:_InternalIsShowRedEnvelopeDetail()
  bIsShow = bIsShow and not self:IsUnreceivedRedEnvelope()
  self._wtRedEnvelopePanel:SetActive(bIsShow)
  if not bIsShow then
    return
  end
  local price = self:GetHongbaoPrice()
  local itemPriceStr = MathUtil.GetNumberFormatStr(price)
  local currencyIconTxt = ECurrencyClientType2RichIconTxt[ECurrencyClientType.OnlyUnBind]
  local param = {currencyIconTxt = currencyIconTxt, priceStr = itemPriceStr}
  local RedEnvelopeText = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPriceText, param)
  self._wtRedEnvelopeText:SetText(RedEnvelopeText)
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:_InternalIsShowRedEnvelopeDetail]
ItemDetailContentRedEnvelope.InternalIsShowRedEnvelopeDetail = function(self)
  local itemFeature = self._itemInfo:GetFeature(EFeatureType.Default)
  local bIsValid = isvalid(itemFeature) and itemFeature.IsHongBao
  if not bIsValid then
    return false
  end
  return itemFeature:IsHongBao()
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 96-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:GetHongbaoPrice]
ItemDetailContentRedEnvelope.GetHongbaoPrice = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.GetHongbaoPrice
  if not bIsValid then
    return 0
  end
  return self._itemInfo:GetHongbaoPrice()
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:IsUnreceivedRedEnvelope]
ItemDetailContentRedEnvelope.IsUnreceivedRedEnvelope = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.IsUnreceivedRedEnvelope
  if not bIsValid then
    return false
  end
  return self._itemInfo:IsUnreceivedRedEnvelope()
end

-- Original source @ItemDetailContentRedEnvelope.lua, lines 112-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentRedEnvelope][string:LimitDisplay]
ItemDetailContentRedEnvelope.LimitDisplay = function(self)
  self._wtKeyProcess:SetActive(false)
  self._wtRedEnvelopePanel:SetActive(false)
end

return ItemDetailContentRedEnvelope
