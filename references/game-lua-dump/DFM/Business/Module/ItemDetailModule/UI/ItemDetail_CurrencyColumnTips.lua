-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips
-- Debug sources: @ItemDetail_CurrencyColumnTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetail_CurrencyColumnTips = {}

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 14-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:Ctor]
ItemDetail_CurrencyColumnTips.Ctor = function(self)
  self._wtCurrencyName = self:Wnd("_wtTextContent", UITextBlock)
  self._wtCurrencyDesc = self:Wnd("_wtTextContent_1", UITextBlock)
  self._wtCurrencyBtn = self:Wnd("DFButton_161", UIButton)
  self._wtBindCurrencyName = self:Wnd("_wtTextContent_3", UITextBlock)
  self._wtBindCurrencyDesc = self:Wnd("_wtTextContent_2", UITextBlock)
  self._wtBindCurrencyPanel = self:Wnd("DFCanvasPanel_4", UIWidgetBase)
  self._wtCurrencyExtraDesc = self:Wnd("_wtTextContent_4", UITextBlock)
  self._wtCurrencyExtraPanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtLimitedTimePanel = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
  self._wtLimitedTimeTxt = self:Wnd("DFTextBlock_95", UITextBlock)
  self._wtCurrencyBtn:Event("OnClicked", self._OnCurrencyBtnClick, self)
  self._wtSOLChallengeBtnSlot = self:Wnd("DFSlot_SOLChallengeBtn", UIWidgetBase)
  self._wItembindTips = self:Wnd("SizeBox_0", UIWidgetBase)
  self._bKeepParentClickState = false
  self._parentWidget = nil
  self._onCloseCallback = nil
  self.bNotAutoClose = true
  self._layerLevel = nil
  self:InitSOLChallengeBtn()
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 45-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:InitSOLChallengeBtn]
ItemDetail_CurrencyColumnTips.InitSOLChallengeBtn = function(self)
  if self._wtSOLChallengeBtnSlot then
    if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      local tabData = TabUIContentData:NewIns(0, Module.LobbySOLChallenge.Config.Loc.SalaryFlowStatement, true)
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.DFCommonButtonV3S1, self._wtSOLChallengeBtnSlot, nil, tabData)
      local showSalaryFlowStatementBtn = getfromweak(weakUIIns)
      if showSalaryFlowStatementBtn then
        showSalaryFlowStatementBtn:RemoveEvent("OnClicked")
        showSalaryFlowStatementBtn:RemoveEvent("OnDeClicked")
        showSalaryFlowStatementBtn:Event("OnClicked", self.OnShowSalaryFlowStatementBtnClicked, self)
      end
      self._wtSOLChallengeBtnSlot:SelfHitTestInvisible()
    else
      self._wtSOLChallengeBtnSlot:Collapsed()
    end
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnShowSalaryFlowStatementBtnClicked]
ItemDetail_CurrencyColumnTips.OnShowSalaryFlowStatementBtnClicked = function(self)
  loginfo("ItemDetail_CurrencyColumnTips:OnShowSalaryFlowStatementBtnClicked()")
  if rawget(Server, "LobbySOLChallengeServer") then
    Server.LobbySOLChallengeServer.Events.evtOnShowSalaryFlowStatement:Invoke()
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnOpen]
ItemDetail_CurrencyColumnTips.OnOpen = function(self)
  if DFHD_LUA == 1 then
    self._wItembindTips:SetRenderScale(FVector2D(PC_SCALE, PC_SCALE))
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnShowBegin]
ItemDetail_CurrencyColumnTips.OnShowBegin = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 90-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnHideBegin]
ItemDetail_CurrencyColumnTips.OnHideBegin = function(self)
  Module.ItemDetail.Config.evtItemDetailTipsClose:Invoke(false)
  if self._parentWidget and self._bKeepParentClickState then
    if self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(false)
    end
    if self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox) then
      self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox):SetCheckedState(ECheckBoxState.Unchecked)
    end
  end
  if self._parentWidget then
    Module.ItemDetail:DeleteHandle(self._parentWidget)
  end
  self:_RemoveEventListener()
  if self._onCloseCallback then
    self._onCloseCallback()
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnHide]
ItemDetail_CurrencyColumnTips.OnHide = function(self)
  if self.countDownTimer then
    Timer.CancelDelay(self.countDownTimer)
    self.countDownTimer = nil
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 116-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:_AddEventListener]
ItemDetail_CurrencyColumnTips.AddEventListener = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self.OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self.OnMouseButtonDown, self)
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 122-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:_RemoveEventListener]
ItemDetail_CurrencyColumnTips.RemoveEventListener = function(self)
  local gameInst = GetGameInstance()
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 132-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnMouseButtonUp]
ItemDetail_CurrencyColumnTips.OnMouseButtonUp = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  if Module.ItemDetail.Field:GetIsLastDrag() then
    return
  end
  local sceenPos = MouseEvent:GetScreenSpacePosition()
  local isUnder = self:IsHit(sceenPos)
  if not isUnder and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, sceenPos, true) then
    if not Module.ItemDetail.Field:GetMainPanelHandle() then
      Facade.UIManager:CloseUI(self)
    else
      Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
    end
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 153-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnMouseButtonDown]
ItemDetail_CurrencyColumnTips.OnMouseButtonDown = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  Module.ItemDetail:SetIsLastClosed(false)
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 161-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnInitExtraData]
ItemDetail_CurrencyColumnTips.OnInitExtraData = function(self, currencyId, parentWidget, alignWidget, bKeepParentClickState, deltaSpacing, bAlignDown)
  self._currencyId = currencyId
  if bKeepParentClickState then
    self._bKeepParentClickState = bKeepParentClickState
    self._parentWidget = parentWidget
    if parentWidget and self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(true)
    end
  end
  self:_IsShowEndTime(currencyId)
  local bindId = Module.Currency:GetBindId(currencyId)
  local currencyName = Module.Currency:GetName(currencyId)
  local currencyDesc = Module.Currency:GetTransactionDesc(currencyId)
  local currencyImgId = Module.Currency:GetRichTxtImgId(currencyId)
  local currencyNum = Module.Currency:GetRealNum(currencyId)
  local name = string.format(Module.ItemDetail.Config.Loc.CurrencyName, currencyImgId, currencyName)
  local tempCurrencyDesc = MathUtil.GetNumberFormatStr(currencyNum) .. "\n" .. currencyDesc
  self._wtCurrencyName:SetText(name)
  self._wtCurrencyDesc:SetText(tempCurrencyDesc)
  if Module.Currency:GetBindType(currencyId) == ECurrencyBindType.BindAndUnbind then
    local bindId = Module.Currency:GetBindId(currencyId)
    local bindCurrencyName = Module.Currency:GetName(bindId)
    local bindCurrencyDesc = Module.Currency:GetTransactionDesc(bindId)
    local bindCurrencyImgId = Module.Currency:GetRichTxtImgId(bindId)
    local bindCurrencyNum = Module.Currency:GetRealNum(bindId)
    local unBindCurrencyNum = Module.Currency:GetRealNum(Module.Currency:GetUnbindId(currencyId))
    local bindName = string.format(Module.ItemDetail.Config.Loc.CurrencyName, bindCurrencyImgId, bindCurrencyName)
    bindCurrencyDesc = MathUtil.GetNumberFormatStr(bindCurrencyNum) .. "\n" .. bindCurrencyDesc
    currencyDesc = MathUtil.GetNumberFormatStr(unBindCurrencyNum) .. "\n" .. currencyDesc
    self._wtCurrencyDesc:SetText(currencyDesc)
    self._wtBindCurrencyName:SetText(bindName)
    self._wtBindCurrencyDesc:SetText(bindCurrencyDesc)
    self._wtBindCurrencyPanel:Visible()
    self._wtCurrencyExtraDesc:SetText(Module.ItemDetail.Config.Loc.CurrencyDiamondDesc)
    self._wtCurrencyExtraPanel:Visible()
  else
    self._wtBindCurrencyPanel:Collapsed()
    self._wtCurrencyExtraPanel:Collapsed()
  end
  self:_UpdateTipsPos(alignWidget, deltaSpacing, bAlignDown)
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 216-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:_IsShowEndTime]
ItemDetail_CurrencyColumnTips.IsShowEndTime = function(self, currencyId)
  if currencyId == ECurrencyClientId.LogisticsVoucher then
    local endTime = Server.ActivityServer:GetVoucherEndTime()
    if self._wtLimitedTimePanel and self._wtLimitedTimeTxt and endTime then
      local itemDesc = string.format(Module.ItemDetail.Config.Loc.NumDay, endTime)
      self._wtLimitedTimeTxt:SetText(itemDesc or "")
      self._wtLimitedTimePanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    end
  elseif currencyId == ECurrencyClientId.RankCoin then
    if self._wtLimitedTimePanel and self._wtLimitedTimeTxt then
      local remainDay, remainHour, remainMin = Module.Ranking:GetSeasonRemainTime()
      local timeDesc = "?"
      if remainDay and 0 < remainDay then
        timeDesc = string.format(Module.CommonBar.Config.Loc.NumDay, remainDay)
      elseif remainHour and 0 < remainHour then
        timeDesc = string.format(Module.CommonBar.Config.Loc.NumHour, remainHour)
      elseif remainMin then
        timeDesc = string.format(Module.CommonBar.Config.Loc.NumMin, remainMin)
      end
      self._wtLimitedTimeTxt:SetText(timeDesc or "")
      self._wtLimitedTimePanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    end
  elseif currencyId == ECurrencyClientId.ConsumerCoupon then
    local consumerCouponInfoStr = StoreLogic.GetConsumerCouponInfoStr()
    if consumerCouponInfoStr then
      self._wtLimitedTimeTxt:SetText(consumerCouponInfoStr)
      self._wtLimitedTimePanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    end
    if self.countDownTimer then
      Timer.CancelDelay(self.countDownTimer)
      self.countDownTimer = nil
    end
    self.countDownTimer = Timer.DelayCallSomeTimes(1, 0, function()
      local consumerCouponInfoStr = StoreLogic.GetConsumerCouponInfoStr()
      if consumerCouponInfoStr then
        self._wtLimitedTimeTxt:SetText(consumerCouponInfoStr)
        self._wtLimitedTimePanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
      end
    end, self)
  elseif self._wtLimitedTimePanel then
    self._wtLimitedTimePanel:Collapsed()
  end
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 264-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:_UpdateTipsPos]
ItemDetail_CurrencyColumnTips.UpdateTipsPos = function(self, alignWidget, deltaSpacing, bAlignDown)
  if alignWidget == nil then
    return
  end
  local tipPos, detailViewAlignment
  local adjustScale = 1
  if IsHD() then
    adjustScale = PC_SCALE
  end
  if not bAlignDown then
    tipPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPos(self, self._wItembindTips, alignWidget, nil, nil, nil, deltaSpacing, nil, adjustScale)
  else
    tipPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosType2(self, self._wItembindTips, alignWidget, nil, nil, deltaSpacing, adjustScale)
  end
  self._wItembindTips.Slot:SetAlignment(detailViewAlignment)
  self._wItembindTips:SetRenderTransformPivot(detailViewAlignment)
  local alignAttachAlignment
  local uISetting = self:GetUISettings()
  if detailViewAlignment.X == 0 then
    alignAttachAlignment = FVector2D(1, 0)
  else
    alignAttachAlignment = FVector2D(0, 0)
  end
  self._wItembindTips.Slot:SetPosition(tipPos)
  self._wItembindTips:SetRenderOpacity(1)
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 316-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:UpdateTipsPos]
ItemDetail_CurrencyColumnTips.UpdateTipsPos__L316_323 = function(self, alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
  if alignWidget == nil then
    return
  end
  self._wItembindTips.Slot:SetAlignment(LuaGlobalConst.TOP_RIGHT_VECTOR)
  UIUtil.AttachWidgetTo(self, self._wItembindTips, alignWidget, deltaSpacing, adjustAttachAlignment, alignAttachAlignment)
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 325-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:_OnCloseBtnClicked]
ItemDetail_CurrencyColumnTips.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 330-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:IsHit]
ItemDetail_CurrencyColumnTips.IsHit = function(self, absolutePoint)
  if self._isClosing then
    return false
  end
  local geometry = self._wItembindTips:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  if self._parentWidget and self._bKeepParentClickState and self._parentWidget.GetCachedGeometry then
    geometry = self._parentWidget:GetCachedGeometry()
    if geometry and not isUnder then
      isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
    end
  end
  return isUnder
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:SetTipsLayerLevel]
ItemDetail_CurrencyColumnTips.SetTipsLayerLevel = function(self, layerLevel)
  self._layerLevel = layerLevel
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:SetCloseCallback]
ItemDetail_CurrencyColumnTips.SetCloseCallback = function(self, cb)
  self._onCloseCallback = cb
end

-- Original source @ItemDetail_CurrencyColumnTips.lua, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_CurrencyColumnTips][string:OnClose]
ItemDetail_CurrencyColumnTips.OnClose = function(self)
end

return ItemDetail_CurrencyColumnTips
