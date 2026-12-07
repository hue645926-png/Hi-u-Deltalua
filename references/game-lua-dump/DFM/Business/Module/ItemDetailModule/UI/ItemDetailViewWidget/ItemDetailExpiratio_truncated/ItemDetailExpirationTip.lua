-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>
-- Debug sources: @ItemDetailExpirationTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailExpiratio_truncated = {}

-- Original source @ItemDetailExpirationTip.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:Ctor]
ItemDetailExpiratio_truncated.Ctor = function(self)
  self._wtExpirationText = self:Wnd("DFTextBlock_0", UITextBlock)
end

-- Original source @ItemDetailExpirationTip.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:Destroy]
ItemDetailExpiratio_truncated.Destroy = function(self)
  Timer.FastRemoveObjTimer(self)
  self._itemStruct = nil
  self._cachedExpireTimesTamp = nil
  self._cachedItemUniqueId = nil
end

-- Original source @ItemDetailExpirationTip.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:OnShow]
ItemDetailExpiratio_truncated.OnShow = function(self)
end

-- Original source @ItemDetailExpirationTip.lua, lines 29-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:OnHide]
ItemDetailExpiratio_truncated.OnHide = function(self)
  Timer.FastRemoveObjTimer(self)
  self:RemoveAllLuaEvent()
  self._cachedExpireTimesTamp = nil
  self._cachedItemUniqueId = nil
end

-- Original source @ItemDetailExpirationTip.lua, lines 39-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:UpdateUI]
ItemDetailExpiratio_truncated.UpdateUI = function(self, itemStruct)
  self._itemStruct = itemStruct
  local bIsValid = isvalid(self._itemStruct)
  if not bIsValid then
    self:UpdateDefaultUI()
    return
  end
  local currentUniqueId = self._itemStruct.unique_id or self._itemStruct.id
  if self._cachedItemUniqueId ~= currentUniqueId then
    self._cachedExpireTimesTamp = nil
    self._cachedItemUniqueId = currentUniqueId
  end
  self:SetExpirationUI()
  Timer.FastAddObjTimer(self, 5, 0, self._OnRefreshTimer)
end

-- Original source @ItemDetailExpirationTip.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:UpdateDefaultUI]
ItemDetailExpiratio_truncated.UpdateDefaultUI = function(self)
  self._wtExpirationText:SetText(ItemDetailConfig.Loc.ItemDetailExpirationTipNotValidText)
  self:SetType(1)
end

-- Original source @ItemDetailExpirationTip.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:SetExpirationUI]
ItemDetailExpiratio_truncated.SetExpirationUI = function(self)
  local typeIndex, expirationStr = self:_InternalExpirationInfo()
  self:SetType(typeIndex)
  expirationStr = expirationStr or ""
  self._wtExpirationText:SetText(expirationStr)
end

-- Original source @ItemDetailExpirationTip.lua, lines 70-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalExpirationInfo]
ItemDetailExpiratio_truncated.InternalExpirationInfo = function(self)
  local typeIndex = 0
  local bInGame = not self:_InternalIsInFrontEnd()
  local expirationStr
  if bInGame then
    expirationStr = ItemDetailConfig.Loc.ItemDetailExpirationTipExpirationItemText
  else
    typeIndex, expirationStr = self:_InternalExpirationTimeText()
  end
  return typeIndex, expirationStr
end

-- Original source @ItemDetailExpirationTip.lua, lines 82-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalExpirationTimeText]
ItemDetailExpiratio_truncated.InternalExpirationTimeText = function(self)
  local itemID = self._itemStruct.id
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = itemMainType == EItemType.Receiver
  local bIsWeapon = itemMainType == EItemType.Weapon
  if not bIsReceiver and not bIsWeapon then
    return self:_InternalGetNormalItemExpirationTimeText()
  end
  return self:_InternalGetWeaponExpirationTimeText()
end

-- Original source @ItemDetailExpirationTip.lua, lines 94-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalGetNormalItemExpirationTimeText]
ItemDetailExpiratio_truncated.InternalGetNormalItemExpirationTimeText = function(self)
  local bIsExpirationItem, expireTimesTamp = self._itemStruct:IsExpiredItem()
  expireTimesTamp = self:_GetCachedExpireTimesTamp(expireTimesTamp)
  local bExpired, expirationStr = self:_InternalRemainTimeText(expireTimesTamp)
  local typeIndex = 0
  if bExpired then
    typeIndex = 1
    expirationStr = ItemDetailConfig.Loc.ItemDetailExpirationTipExpiredText
  end
  return typeIndex, expirationStr
end

-- Original source @ItemDetailExpirationTip.lua, lines 107-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalGetWeaponExpirationTimeText]
ItemDetailExpiratio_truncated.InternalGetWeaponExpirationTimeText = function(self)
  local bIsExpirationItem, weaponExpireTimesTamp = self._itemStruct:IsExpiredItem()
  local bIsExpirationWeapon = self:_IsValidExpireTimesTamp(weaponExpireTimesTamp)
  local bIsExpiredWeapon, expirationStr = bIsExpirationWeapon and self:_InternalRemainTimeText(weaponExpireTimesTamp)
  local propInfo = self._itemStruct:GetRawPropInfo()
  local minPartExpireTimesTamp = self:_InternalGetChildPartMinExpireTimesTamp(propInfo)
  local bIsExpirationPart = self:_IsValidExpireTimesTamp(minPartExpireTimesTamp)
  local bIsExpiredPart = bIsExpirationPart and self:_GetRemainTime(minPartExpireTimesTamp)
  if bIsExpiredWeapon then
    return 1, ItemDetailConfig.Loc.ItemDetailExpirationTipExpiredText
  end
  if bIsExpiredPart and not bIsExpirationWeapon then
    return 1, ItemDetailConfig.Loc.ItemDetailExpirationTipPartExpiredText
  end
  if bIsExpiredPart and not bIsExpiredWeapon then
    local timeFormatTable = {}
    timeFormatTable.time = expirationStr
    expirationStr = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ItemDetailExpirationTipWeaponExpirationItemText, timeFormatTable)
    return 0, expirationStr
  end
  if bIsExpirationItem and not bIsExpiredWeapon then
    return 0, expirationStr
  end
  return 0, ItemDetailConfig.Loc.ItemDetailExpirationTipPartExpirationItemText
end

-- Original source @ItemDetailExpirationTip.lua, lines 144-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalRemainTimeText]
ItemDetailExpiratio_truncated.InternalRemainTimeText = function(self, expireTimesTamp)
  local bExpired, remainTime = self:_GetRemainTime(expireTimesTamp)
  if bExpired then
    return bExpired
  end
  local expirationStr
  local dd, hh, mm = TimeUtil.GetSecondsFormatDDHHMM(remainTime)
  local expirationTimeStr
  if dd == 0 and hh == 0 and mm == 0 then
    local ss = remainTime % 60
    if ss <= 0 then
      return true
    end
    local secondFormatTable = {}
    secondFormatTable.sec = ss
    expirationTimeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.SecondText, secondFormatTable)
  else
    local minuteFormatTable = {}
    minuteFormatTable.minute = mm
    expirationTimeStr = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ItemDetailExpirationTipExpirationTimeMinute, minuteFormatTable)
  end
  if 0 < hh or 0 < dd then
    local hourFormatTable = {}
    hourFormatTable.hour = hh
    hourFormatTable.leftTime = tostring(expirationTimeStr)
    expirationTimeStr = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ItemDetailExpirationTipExpirationTimeHour, hourFormatTable)
  end
  if 0 < dd then
    local dayFormatTable = {}
    dayFormatTable.day = dd
    dayFormatTable.leftTime = tostring(expirationTimeStr)
    expirationTimeStr = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ItemDetailExpirationTipExpirationTimeDay, dayFormatTable)
  end
  expirationStr = expirationTimeStr
  return bExpired, expirationStr
end

-- Original source @ItemDetailExpirationTip.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalIsInFrontEnd]
ItemDetailExpiratio_truncated.InternalIsInFrontEnd = function(self)
  return Facade.GameFlowManager:CheckIsInFrontEnd()
end

-- Original source @ItemDetailExpirationTip.lua, lines 193-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_GetRemainTime]
ItemDetailExpiratio_truncated.GetRemainTime = function(self, expireTimesTamp)
  local serverTimestamp = Facade.ClockManager:GetServerTimestamp()
  local bExpired = expireTimesTamp == nil or expireTimesTamp == 0 or expireTimesTamp < serverTimestamp
  if bExpired then
    return true
  end
  return false, expireTimesTamp - serverTimestamp
end

-- Original source @ItemDetailExpirationTip.lua, lines 202-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_InternalGetChildPartMinExpireTimesTamp]
ItemDetailExpiratio_truncated.InternalGetChildPartMinExpireTimesTamp = function(self, propInfo)
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return
  end
  local minPartExpireTimesTamp, fComponentsIterator

  local function fFindMinExpireTimesTamp(child)
    local bIsValidChild = isvalid(child) and isvalid(child.prop_data) and child.prop_data.id > 0 and 0 < child.slot
    if not bIsValidChild then
      return
    end
    fComponentsIterator(child.prop_data.components)
    local expireTimesTamp = self:GetExpireTimesTampByPropInfo(child.prop_data)
    local bIsValid = self:_IsValidExpireTimesTamp(expireTimesTamp)
    if not bIsValid then
      return
    end
    local bAssignment = minPartExpireTimesTamp == nil or expireTimesTamp < minPartExpireTimesTamp
    if not bAssignment then
      return
    end
    minPartExpireTimesTamp = expireTimesTamp
  end

  function fComponentsIterator(components)
    local bIsValidComponent = components and next(components)
    if not bIsValidComponent then
      return
    end
    for _, child in pairs(components) do
      fFindMinExpireTimesTamp(child)
    end
  end

  fComponentsIterator(propInfo.components)
  return minPartExpireTimesTamp
end

-- Original source @ItemDetailExpirationTip.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_IsValidExpireTimesTamp]
ItemDetailExpiratio_truncated.IsValidExpireTimesTamp = function(self, expireTimesTamp)
  return expireTimesTamp and expireTimesTamp ~= 0
end

-- Original source @ItemDetailExpirationTip.lua, lines 246-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_OnRefreshTimer]
ItemDetailExpiratio_truncated.OnRefreshTimer = function(self)
  if not isvalid(self._itemStruct) then
    Timer.FastRemoveObjTimer(self)
    return
  end
  self:SetExpirationUI()
end

-- Original source @ItemDetailExpirationTip.lua, lines 254-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:_GetCachedExpireTimesTamp]
ItemDetailExpiratio_truncated.GetCachedExpireTimesTamp = function(self, newExpireTimesTamp)
  if self._cachedExpireTimesTamp == nil then
    self._cachedExpireTimesTamp = newExpireTimesTamp
    return newExpireTimesTamp
  end
  if newExpireTimesTamp == nil or newExpireTimesTamp == 0 then
    return self._cachedExpireTimesTamp
  end
  local serverTimestamp = Facade.ClockManager:GetServerTimestamp()
  local bOldExpired = serverTimestamp > self._cachedExpireTimesTamp
  local bNewNotExpired = newExpireTimesTamp > serverTimestamp
  if bOldExpired and bNewNotExpired then
    return self._cachedExpireTimesTamp
  end
  self._cachedExpireTimesTamp = newExpireTimesTamp
  return newExpireTimesTamp
end

-- Original source @ItemDetailExpirationTip.lua, lines 276-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewWidget.ItemDetailExpiratio<truncated>][string:GetExpireTimesTampByPropInfo]
ItemDetailExpiratio_truncated.GetExpireTimesTampByPropInfo = function(self, propInfo)
  local bIsExpirationItem, expireTimesTamp = ItemHelperTool.IsExpiredItemByPropInfo(propInfo)
  if bIsExpirationItem then
    return expireTimesTamp
  end
  return 0
end

return ItemDetailExpiratio_truncated
