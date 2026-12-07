-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget
-- Debug sources: @LootPriceWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootPriceWidget = {}

-- Original source @LootPriceWidget.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:SetCoinType].<upvalue:log>
LootPriceWidget.SetCoinType = function(...)
  loginfo("[LootPriceWidget]", ...)
end

-- Original source @LootPriceWidget.lua, lines 21-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:Ctor]
LootPriceWidget.Ctor = function(self)
  self._targetShowPrice = -1
  self._curShowPrice = -1
  self.PICKUP_CURRENCY_EFFECT_DELAY = 0.5
  self.PICKUP_CURRENCY_EFFECT_DURATION = 1.5
  self.PICKUP_ITEM_EFFECT_DURATION = 0.5
  self.PRICE_HIGHLIGHT_THRESHOLD = DFMGlobalConst.GetGlobalConstNumber("PRICE_HIGHLIGHT_THRESHOLD", 1000)
  self._wtPriceText = self:Wnd("wtPriceText", UITextBlock)
  if IsHD() then
    self._wtDetailBtn = self:Wnd("wtDetailBtn_1", UIButton)
    self._wtDetailBtn:Event("OnHovered", self._OnDetailBtnHover, self)
    self._wtDetailBtn:Event("OnUnhovered", self._OnDetailBtnUnhover, self)
  end
  self.bDetailPanelShow = false
  self.evtOnShowDetailPanel = LuaEvent:NewIns("evtOnShowDetailPanel")
  self._wtPriceText_1 = self:Wnd("wtPriceText_1", UITextBlock)
  self._wtDFImage_142 = self:Wnd("DFImage_142", UIWidgetBase)
  self._DFCanvasPanel_94 = self:Wnd("DFCanvasPanel_94", UIWidgetBase)
  self._ImageCoin = self:Wnd("Image_Coin", UIImage)
  if not IsHD() then
    self._wtDFTipsAnchor = self:Wnd("wtDFTipsAnchor", UILightWidget)
    self._wtCheckBtn = self:Wnd("DFButton_0", UIButton)
    self._wtCheckBtn:Event("OnClicked", self._OnCheckBtnClicked, self)
    self.bShowInstruction = false
  end
end

-- Original source @LootPriceWidget.lua, lines 51-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:OnShow]
LootPriceWidget.OnShow = function(self)
  self:AddLuaEvent(Module.Looting.Config.Events.evtOnInvMgrRepData, self._OnInvMgrRepData, self)
  if not IsHD() then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
  end
  self:RefreshPrice(true)
  self:SetCoinType()
end

-- Original source @LootPriceWidget.lua, lines 62-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:OnHide]
LootPriceWidget.OnHide = function(self)
  if IsHD() then
    self:StopWidgetAnim(self.WBP_LootPriceWidget_V1_Pc_pick)
  else
    self:StopWidgetAnim(self.WBP_LootPriceWidget_V1_pick)
  end
  self._wtPriceText_1:Collapsed()
  self._wtDFImage_142:Collapsed()
  self._DFCanvasPanel_94:Collapsed()
  self:_OnHideInstruction()
  self:RemoveAllLuaEvent()
  if not IsHD() then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonDownEvent, self)
  end
end

-- Original source @LootPriceWidget.lua, lines 78-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:RefreshPrice]
LootPriceWidget.RefreshPrice = function(self, bForceReset)
  bForceReset = setdefault(bForceReset, false)
  local totalPrice = LootingLogic.GetPlayerGainValue()
  totalPrice = math.floor(totalPrice)
  log("RefreshPrice", totalPrice)
  if bForceReset or self._curShowPrice == -1 or self._targetShowPrice == -1 then
    self._targetShowPrice = totalPrice
    self:_InternalShowPrice(totalPrice)
    self:StopAllAnimations()
    return
  end
  local pickupCurrency = LootingLogic.GetPickupCurrency()
  if self._targetShowPrice >= 0 then
    if totalPrice - self._targetShowPrice > 0 then
      self:ShowPriceEffect(self._curShowPrice, totalPrice, 0 < pickupCurrency)
    else
      self:DirectShowPrice(totalPrice)
    end
  end
  self._targetShowPrice = totalPrice
  if 0 < pickupCurrency then
    self._wtPriceText_1:SetText(string.format(Module.Looting.Config.Loc.PickupCurrency, CurrencyHelperTool.GetCurrencyNumFormatStr(pickupCurrency)))
    self._wtPriceText_1:SelfHitTestInvisible()
    self._wtDFImage_142:SelfHitTestInvisible()
    self._DFCanvasPanel_94:SelfHitTestInvisible()
    if IsHD() then
      self:PlayWidgetAnim(self.WBP_LootPriceWidget_V1_Pc_pick)
    else
      self:PlayWidgetAnim(self.WBP_LootPriceWidget_V1_pick)
    end
  end
end

-- Original source @LootPriceWidget.lua, lines 119-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:ShowPriceEffect]
LootPriceWidget.ShowPriceEffect = function(self, curNum, targetNum, bPickupCurrency)
  if bPickupCurrency then
    self._timerHandle = Timer.DelayCall(self.PICKUP_CURRENCY_EFFECT_DELAY, self._DelayCreateTweener, self, curNum, targetNum, self.PICKUP_CURRENCY_EFFECT_DURATION)
  else
    self:_DelayCreateTweener(curNum, targetNum, self.PICKUP_ITEM_EFFECT_DURATION)
  end
end

-- Original source @LootPriceWidget.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:PlayHighlightAnim]
LootPriceWidget.PlayHighlightAnim = function(self)
  self:PlayWidgetAnim(self.WBP_LootPriceWidget_V1_move1)
end

-- Original source @LootPriceWidget.lua, lines 141-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:CheckSearchState]
LootPriceWidget.CheckSearchState = function(self)
  self:SetCppValue("Searched", true)
  self:BP_SetType()
  self:PlayWidgetAnim(self.WBP_LootPriceWidget_V1_Search)
end

-- Original source @LootPriceWidget.lua, lines 148-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:PlaySearchDoneAnim]
LootPriceWidget.PlaySearchDoneAnim = function(self)
  self:SetCppValue("Searched", false)
  self:BP_SetType()
end

-- Original source @LootPriceWidget.lua, lines 153-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_DelayCreateTweener]
LootPriceWidget.DelayCreateTweener = function(self, curNum, targetNum, duration)
  if self._curTweener then
    self._curTweener:cancel()
    self._curTweener = nil
  end
  self._curTweener = Facade.TweenManager:CreateTweener(duration, {showNum = curNum}, {showNum = targetNum}, "linear")
  self._curTweener:OnUpdate(self, self._UpdateShowNum)
end

-- Original source @LootPriceWidget.lua, lines 164-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:DirectShowPrice]
LootPriceWidget.DirectShowPrice = function(self, price)
  if self._curTweener then
    self._curTweener:cancel()
    self._curTweener = nil
  end
  if self._timerHandle then
    Timer.CancelDelay(self._timerHandle)
    self._timerHandle = nil
  end
  self:_InternalShowPrice(price)
end

-- Original source @LootPriceWidget.lua, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_UpdateShowNum]
LootPriceWidget.UpdateShowNum = function(self, tween)
  local price = math.round(tween.subject.showNum)
  self:_InternalShowPrice(price)
end

-- Original source @LootPriceWidget.lua, lines 182-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_InternalShowPrice]
LootPriceWidget.InternalShowPrice = function(self, price)
  self._curShowPrice = price
  local str
  if IsHD() then
    str = CurrencyHelperTool.GetCurrencyNumFormatStr(price, 0)
  else
    str = CurrencyHelperTool.GetCurrencyNumFormatStr(price)
  end
  self._wtPriceText:SetText(str)
end

-- Original source @LootPriceWidget.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnInvMgrRepData]
LootPriceWidget.OnInvMgrRepData = function(self)
  self:RefreshPrice()
end

-- Original source @LootPriceWidget.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnRepCurrencyInGame]
LootPriceWidget.OnRepCurrencyInGame = function(self)
  self:RefreshPrice(not IsHD())
end

-- Original source @LootPriceWidget.lua, lines 202-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnDetailBtnHover]
LootPriceWidget.OnDetailBtnHover = function(self)
  self.bDetailPanelShow = true
  self.evtOnShowDetailPanel:Invoke(true)
end

-- Original source @LootPriceWidget.lua, lines 207-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnDetailBtnUnhover]
LootPriceWidget.OnDetailBtnUnhover = function(self)
  self.bDetailPanelShow = false
  self.evtOnShowDetailPanel:Invoke(false)
end

-- Original source @LootPriceWidget.lua, lines 212-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnDetailBtnClicked]
LootPriceWidget.OnDetailBtnClicked = function(self, bChecked)
  self.bDetailPanelShow = bChecked
  self.evtOnShowDetailPanel:Invoke(self.bDetailPanelShow)
end

-- Original source @LootPriceWidget.lua, lines 217-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:OnAnimFinished]
LootPriceWidget.OnAnimFinished = function(self, animation)
  if animation == self.WBP_LootPriceWidget_V1_Pc_pick or animation == self.WBP_LootPriceWidget_V1_pick then
    self._wtPriceText_1:Collapsed()
    self._wtDFImage_142:Collapsed()
    self._DFCanvasPanel_94:Collapsed()
  end
end

-- Original source @LootPriceWidget.lua, lines 225-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnCheckBtnClicked]
LootPriceWidget.OnCheckBtnClicked = function(self)
  self.bShowInstruction = not self.bShowInstruction
  if self.bShowInstruction then
    self:_OnShowInstruction()
  else
    self:_OnHideInstruction()
  end
end

-- Original source @LootPriceWidget.lua, lines 235-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnShowInstruction]
LootPriceWidget.OnShowInstruction = function(self)
  if not self._tipHandle then
    local function loadFinCall(uiIns)
      self._wtDFTipsAnchor:BindTipsWidget(uiIns)
    end
    
    self._tipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LootPriceTips, loadFinCall, nil)
  end
end

-- Original source @LootPriceWidget.lua, lines 244-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnHideInstruction]
LootPriceWidget.OnHideInstruction = function(self)
  if self._tipHandle then
    local uiIns = self._tipHandle:GetUIIns()
    if uiIns then
      self._wtDFTipsAnchor:UnbindTipsWidget()
    end
    Facade.UIManager:CloseUIByHandle(self._tipHandle)
    self._tipHandle = nil
    self.bShowInstruction = false
  end
end

-- Original source @LootPriceWidget.lua, lines 257-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:_OnHandleMouseButtonDownEvent]
LootPriceWidget.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtCheckBtn, absolutePoint)
  if not bInside then
    self:_OnHideInstruction()
  end
end

-- Original source @LootPriceWidget.lua, lines 265-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPriceWidget][string:SetCoinType]
LootPriceWidget.SetCoinType__L265_297 = function(self)
  log("LootPriceWidget:SetCoinType")
  local Controller = InGameController:Get()
  if Controller == nil then
    log("LootPriceWidget:SetCoinType Controller nil")
    return
  end
  local localPlayerState = Controller:GetPlayerState()
  if localPlayerState == nil then
    log("LootPriceWidget:localPlayerState nil")
    return
  end
  if not localPlayerState.GetCoinType then
    log("LootPriceWidget:SetCoinType GetCoinType nil")
    return
  end
  local coinType = localPlayerState:GetCoinType()
  if coinType == UE.ECoinType.Trials then
    if self._ImageCoin and self.CoinImage_Trials then
      self._ImageCoin:AsyncSetImagePath(self.CoinImage_Trials)
    end
  elseif coinType == UE.ECoinType.Common and self._ImageCoin and self.CoinImage_Common then
    self._ImageCoin:AsyncSetImagePath(self.CoinImage_Common)
  end
end

return LootPriceWidget
