-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7
-- Debug sources: @Assembled_CommonMessageTips_V7.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V7 = {}

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:Ctor]
Assembled_CommonMessageTips_V7.Ctor = function(self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtNum = self:Wnd("wtNum", UITextBlock)
  self._wtDesc = self:Wnd("wtDesc", UITextBlock)
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:OnHideBegin]
Assembled_CommonMessageTips_V7.OnHideBegin = function(self)
  self:RemoveAllLuaEvent()
  self:_ReleaseTimer()
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:OnShowBegin]
Assembled_CommonMessageTips_V7.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, self._OnUpdateCollectionData, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionAutoDistributionReqSucess, self._UpdateNum, self)
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:OnInitExtraData]
Assembled_CommonMessageTips_V7.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self.itemId = data.itemId
  self:InitData()
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 39-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:InitData]
Assembled_CommonMessageTips_V7.InitData = function(self)
  self._itemData = ItemConfigTool.GetItemConfigById(self.itemId)
  if not self._itemData then
    logerror("Assembled_CommonMessageTips_V7:OnInitExtraData self._itemData is nil", self.itemId)
  end
  local rentalVoucherNum = Server.CollectionServer:GetCollectionItemsNumById(self.itemId)
  local maxNum = ItemConfigTool.GetMaxStacksNumById(self.itemId) or 0
  local quality = ItemConfigTool.GetItemQuality(self.itemId)
  local rentalID2RichIconTxt = ""
  if ItemConfig.ERentalQuality2RichIconTxt[quality] then
    rentalID2RichIconTxt = ItemConfig.ERentalQuality2RichIconTxt[quality]
  end
  self._rentalVoucherTitle = StringUtil.Key2StrFormat(Module.CommonTips.Config.Loc.RentalVoucherTitle, {
    RichIconTxt = rentalID2RichIconTxt,
    ItemName = self._itemData and self._itemData.Name or ""
  })
  self._rentalVoucherNum = StringUtil.Key2StrFormat(Module.CommonTips.Config.Loc.RentalVoucherNum, {CurNum = rentalVoucherNum, MaxNum = maxNum})
  self._wtTitle:SetText(self._rentalVoucherTitle or "")
  self._wtDesc:SetText(self._itemData and self._itemData.Description or "")
  if self.itemId == 32330000001 and rentalVoucherNum < maxNum then
    self:_ReleaseTimer()
    self:_UpdateNum(true)
    self._timerHandle = Timer:NewIns(0.5, 0)
    self._timerHandle:AddListener(self._UpdateNum, self)
    self._timerHandle:Start()
  else
    self:_UpdateNum(false)
  end
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 71-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:_UpdateNum]
Assembled_CommonMessageTips_V7.UpdateNum = function(self, bShowCountdownTime)
  bShowCountdownTime = setdefault(bShowCountdownTime, true)
  if self.itemId then
    local nextRefreshTime = Server.CollectionServer:GetLowRentalNextDistributeTs()
    local senconds = TimeUtil.GetLocalRemainTime2Seconds(nextRefreshTime)
    local countdownTime = TimeUtil.GetSecondsFormatHHMMSSString(senconds)
    local countdownTimeStr = string.format(" <customstyle color=\"C002\">(%s)</>", countdownTime)
    if self.itemId == 32330000001 and bShowCountdownTime and 0 < nextRefreshTime then
      self._wtNum:SetText(self._rentalVoucherNum .. countdownTimeStr)
    else
      self._wtNum:SetText(self._rentalVoucherNum)
    end
  end
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:_ReleaseTimer]
Assembled_CommonMessageTips_V7.ReleaseTimer = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
  end
end

-- Original source @Assembled_CommonMessageTips_V7.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V7][string:_OnUpdateCollectionData]
Assembled_CommonMessageTips_V7.OnUpdateCollectionData = function(self)
  self:InitData()
end

return Assembled_CommonMessageTips_V7
