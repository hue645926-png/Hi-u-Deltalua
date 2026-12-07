-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget
-- Debug sources: @LootCurrencyWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootCurrencyWidget = {}

-- Original source @LootCurrencyWidget.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:SetCoinType].<upvalue:log>
LootCurrencyWidget.SetCoinType = function(...)
  loginfo("[LootCurrencyWidget]", ...)
end

-- Original source @LootCurrencyWidget.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:Ctor]
LootCurrencyWidget.Ctor = function(self)
  self._wtBtn = self:Wnd("wtDetailBtn_1", DFCommonButtonOnly)
  self._wtBtn:Event("OnClicked", self._OnBtnClicked, self)
  self._wtBtn:Event("OnDeClicked", self._OnBtnDeClicked, self)
  self._wtPriceText = self:Wnd("wtPriceText", UITextBlock)
  self._ImageCoin = self:Wnd("Image_Coin", UIImage)
  self._currency = 0
  self._tween = nil
  self._duration = LootingConfig.PICKUP_CURRENCY_NUM_ANIM_DURATION
  self._isPlayingAnim = false
  self.coinType = UE.ECoinType.Common
end

-- Original source @LootCurrencyWidget.lua, lines 36-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:OnShow]
LootCurrencyWidget.OnShow = function(self)
  UDFMGameplayGlobalDelegates.Get(GetWorld()).OnClientNotifyPickupDeadbodyCurrency:Add(self._OnClientNotifyPickupDeadbodyCurrency, self)
  if Facade.GameFlowManager:IsInOBMode() then
    self._wtBtn:Collapsed()
  else
    self._wtBtn:SelfHitTestInvisible()
  end
  self:SetCoinType()
end

-- Original source @LootCurrencyWidget.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:OnHide]
LootCurrencyWidget.OnHide = function(self)
  self._isPlayingAnim = false
  UDFMGameplayGlobalDelegates.Get(GetWorld()).OnClientNotifyPickupDeadbodyCurrency:Remove(self._OnClientNotifyPickupDeadbodyCurrency, self)
  self:_RemoveTween()
  self:_StopHintAnim()
end

-- Original source @LootCurrencyWidget.lua, lines 54-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:RefreshView]
LootCurrencyWidget.RefreshView = function(self)
  if Module.Looting:CheckDeadbodyShouldBehaveAsPlayer() then
    self:SelfHitTestInvisible()
    local interactor = Server.LootingServer:GetCurrentInteractingBox()
    local currency = interactor:GetDeadbodyCurrency()
    self:_SetCurrency(currency)
    if 0 < currency then
      self._wtBtn:SetIsEnabledStyle(true)
      self:_StartHintAnim()
      if IsHD() then
        self._wtBtn.wtCommonBtn.ButtonInternal:SetIsFocusable(true)
      end
    else
      self._wtBtn:SetIsEnabledStyle(false)
      self:_StopHintAnim()
      if IsHD() then
        self._wtBtn.wtCommonBtn.ButtonInternal:SetIsFocusable(false)
      end
    end
  else
    self:_StopHintAnim()
    self:Collapsed()
  end
end

-- Original source @LootCurrencyWidget.lua, lines 79-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_StartHintAnim]
LootCurrencyWidget.StartHintAnim = function(self)
  self:_StopHintAnim()
  if IsHD() and self.WBP_LootPriceWidget_V2_Pc_hint then
    self:PlayAnimation(self.WBP_LootPriceWidget_V2_Pc_hint, 0, 3, EUMGSequencePlayMode.Forward, 1, true)
  end
  if not IsHD() and self.WBP_LootPriceWidget_V2_hint then
    self:PlayAnimation(self.WBP_LootPriceWidget_V2_hint, 0, 3, EUMGSequencePlayMode.Forward, 1, true)
  end
end

-- Original source @LootCurrencyWidget.lua, lines 89-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_StopHintAnim]
LootCurrencyWidget.StopHintAnim = function(self)
  if IsHD() and self.WBP_LootPriceWidget_V2_Pc_hint then
    self:StopWidgetAnim(self.WBP_LootPriceWidget_V2_Pc_hint)
  end
  if not IsHD() and self.WBP_LootPriceWidget_V2_hint then
    self:StopWidgetAnim(self.WBP_LootPriceWidget_V2_hint)
  end
end

-- Original source @LootCurrencyWidget.lua, lines 98-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_OnClientNotifyPickupDeadbodyCurrency]
LootCurrencyWidget.OnClientNotifyPickupDeadbodyCurrency = function(self, deadBody, currency)
  if deadBody ~= nil and deadBody == Server.LootingServer:GetCurrentInteractingBox() then
    if 0 < currency then
      self:_CreateTween(self._currency, 0)
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.Ingame_Inv_Itemview_Down_Currency)
    else
      self:_SetCurrency(0)
      if currency == 0 then
        Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootPickupTitle_PickupCurrencyFail)
      end
    end
    self._wtBtn:SetIsEnabledStyle(false)
    self:_StopHintAnim()
  end
end

-- Original source @LootCurrencyWidget.lua, lines 114-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_OnBtnClicked]
LootCurrencyWidget.OnBtnClicked = function(self)
  if self._currency > 0 and not self._isPlayingAnim then
    local invMgr = InGameController:Get():GetGPCharacterInventoryMgr()
    if invMgr then
      invMgr:ReqPickupCurrency(Server.LootingServer:GetCurrentInteractingBox())
    end
  end
end

-- Original source @LootCurrencyWidget.lua, lines 123-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_OnBtnDeClicked]
LootCurrencyWidget.OnBtnDeClicked = function(self)
  if self.coinType == UE.ECoinType.Trials then
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootPickupTitle_NoCurrencyTrials)
  else
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootPickupTitle_NoCurrency)
  end
end

-- Original source @LootCurrencyWidget.lua, lines 132-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_SetCurrency]
LootCurrencyWidget.SetCurrency = function(self, number)
  self._currency = number
  self._wtPriceText:SetText(CurrencyHelperTool.GetCurrencyNumFormatStr(math.floor(self._currency), 0))
end

-- Original source @LootCurrencyWidget.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_PlayAnimFrame]
LootCurrencyWidget.PlayAnimFrame = function(self, tween)
  if tween.subject.X == 0 then
    self._wtBtn:SetIsEnabledStyle(false)
    self._isPlayingAnim = false
  end
  self:_SetCurrency(tween.subject.X)
end

-- Original source @LootCurrencyWidget.lua, lines 145-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_CreateTween]
LootCurrencyWidget.CreateTween = function(self, from, to)
  self._isPlayingAnim = true
  self:_RemoveTween()
  self._tween = Facade.TweenManager:CreateTweener(self._duration, {X = from}, {X = to}, "linear")
  if self._tween then
    self._tween:OnUpdate(self, self._PlayAnimFrame)
  else
    self:_SetCurrency(to)
  end
end

-- Original source @LootCurrencyWidget.lua, lines 156-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:_RemoveTween]
LootCurrencyWidget.RemoveTween = function(self)
  if self._tween then
    Facade.TweenManager:RemoveTween(self._tween)
  end
end

-- Original source @LootCurrencyWidget.lua, lines 162-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootCurrencyWidget][string:SetCoinType]
LootCurrencyWidget.SetCoinType__L162_193 = function(self)
  log("LootCurrencyWidget:SetCoinType")
  local Controller = InGameController:Get()
  if Controller == nil then
    log("LootCurrencyWidget:SetCoinType Controller nil")
    return
  end
  local localPlayerState = Controller:GetPlayerState()
  if localPlayerState == nil then
    log("LootCurrencyWidget:SetCoinType localPlayerState nil")
    return
  end
  if not localPlayerState.GetCoinType then
    log("LootCurrencyWidget:SetCoinType GetCoinType nil")
    return
  end
  self.coinType = localPlayerState:GetCoinType()
  if self.coinType == UE.ECoinType.Trials then
    log("LootCurrencyWidget:SetCoinType: Trials")
    if self._ImageCoin and self.CoinImage_Trials then
      self._ImageCoin:AsyncSetImagePath(self.CoinImage_Trials)
    end
  elseif self.coinType == UE.ECoinType.Common then
    log("LootCurrencyWidget:SetCoinType: Common")
    if self._ImageCoin and self.CoinImage_Common then
      self._ImageCoin:AsyncSetImagePath(self.CoinImage_Common, false)
    end
  end
end

return LootCurrencyWidget
