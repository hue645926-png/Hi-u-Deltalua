-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView
-- Debug sources: @ShopItemDisableMaskView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopItemDisableMaskView = {}

-- Original source @ShopItemDisableMaskView.lua, lines 10-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:Ctor]
ShopItemDisableMaskView.Ctor = function(self)
  self._wtPanelUnlock = self:Wnd("CanvasPanel_unlock", UIWidgetBase)
  self._wtTbUnlock = self:Wnd("Text_unlock", UITextBlock)
  self._wtPanelSellOut = self:Wnd("CanvasPanel_sellout", UIWidgetBase)
  self._wtPanelPanic = self:Wnd("CanvasPanel_panic", UIWidgetBase)
  self._wtSelloutDes = self:Wnd("Text_sellout", UITextBlock)
  self._wtTbPanicNum = self:Wnd("NumText_panic", UITextBlock)
  self._wtTbPanicBuyClientNum = self:Wnd("NumText_panicClient", UITextBlock)
  self._wtTbPanicDes = self:Wnd("TextBlock_panicDes", UITextBlock)
  self._wtLockImg = self:Wnd("DFCanvasPanel_59", UIWidgetBase)
end

-- Original source @ShopItemDisableMaskView.lua, lines 24-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnInitExtraData]
ShopItemDisableMaskView.OnInitExtraData = function(self, shopItem)
  if not shopItem.isMystery then
    if not shopItem then
      return
    end
    self.shopItem = shopItem
    self:SetMaskShowTypeByShopItem(self.shopItem)
  else
    self:CheckMysteryItem(shopItem)
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 36-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:SetMaskShowTypeByShopItem]
ShopItemDisableMaskView.SetMaskShowTypeByShopItem = function(self, shopItem)
  self:ResetUIAnim()
  self._wtPanelUnlock:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPanelSellOut:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPanelPanic:SetVisibility(ESlateVisibility.Collapsed)
  if shopItem:GetIsInPanicing() then
    self:_SetPanicShow()
  else
    self:_ResetPanicShow()
    if shopItem:GetIsUnlock() then
      local bUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId)
      if bUnlockNew and Server.ShopServer:IsUnlockExchangeIdInDelayToDelList(shopItem.exchangeId) then
        bUnlockNew = false
      end
      if bUnlockNew then
        self.isUnlockNew = true
        self:StopAllAnimations()
        self._wtPanelUnlock:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        if self._wtTbUnlock then
          if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and shopItem:IsArenaShopGroupMaxLimit() then
            self._wtTbUnlock:SetText(Module.Shop.Config.Loc.LimitGroupMax)
          else
            self._wtTbUnlock:SetText(shopItem:GetUnlockLvRichText(false, true))
          end
        end
      elseif not shopItem:GetIsSufficient() then
        if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and shopItem:IsArenaShopGroupMaxLimit() then
          self._wtPanelUnlock:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
          self._wtLockImg:SetVisibility(ESlateVisibility.Collapsed)
          self._wtTbUnlock:SetText(Module.Shop.Config.Loc.LimitGroupMax)
        else
          self:SetSoldOut()
        end
      end
    else
      self._wtPanelUnlock:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtLockImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      if self._wtTbUnlock then
        self._wtTbUnlock:SetText(shopItem:GetUnlockLvRichText())
      end
    end
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:ResetUIAnim]
ShopItemDisableMaskView.ResetUIAnim = function(self)
  self:PlayAnimTimeRange(self.WBP_Shop_ItemMaskView_unlockAni, 0, 0)
end

-- Original source @ShopItemDisableMaskView.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnShowBegin]
ShopItemDisableMaskView.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtLimitSItemCDChanged, self._OnLimitSItemCDChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged, self)
  self:StopAllAnimations()
end

-- Original source @ShopItemDisableMaskView.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnHideBegin]
ShopItemDisableMaskView.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtLimitSItemCDChanged, self._OnLimitSItemCDChanged)
end

-- Original source @ShopItemDisableMaskView.lua, lines 106-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:_OnLimitSItemCDChanged]
ShopItemDisableMaskView.OnLimitSItemCDChanged = function(self)
  if self.shopItem and self.shopItem:GetIsUnlock() and not self.shopItem:GetIsSufficient() then
    self:SetSoldOut()
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 115-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:CheckMysteryItem]
ShopItemDisableMaskView.CheckMysteryItem = function(self, mysteryItem)
  if not mysteryItem then
    return
  end
  self.mysteryItem = mysteryItem
  self._wtPanelUnlock:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPanelSellOut:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPanelPanic:SetVisibility(ESlateVisibility.Collapsed)
  if mysteryItem.bought then
    self:SetSoldOut()
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnOpen]
ShopItemDisableMaskView.OnOpen = function(self)
  loginfo("ShopItemDisableMaskView:OnOpen()")
end

-- Original source @ShopItemDisableMaskView.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:_SetPanicShow]
ShopItemDisableMaskView.SetPanicShow = function(self)
  self._wtPanelPanic:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtTbPanicNum:SetText(self.shopItem.item.num)
  self._wtTbPanicBuyClientNum:SetText("0")
  local merchantConfig = Module.Shop.Config.TraderTable[tostring(self.shopItem.merchantId)]
  self._wtTbPanicDes:SetText(merchantConfig.TraderTitle .. Module.Shop.Config.Loc.PanicDes)
  self:AddLuaEvent(Server.ShopServer.Events.evtPanicSItemTickFresh, self.OnPanicSItemTickFresh, self)
end

-- Original source @ShopItemDisableMaskView.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:_ResetPanicShow]
ShopItemDisableMaskView.ResetPanicShow = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtPanicSItemTickFresh)
end

-- Original source @ShopItemDisableMaskView.lua, lines 144-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnPanicSItemTickFresh]
ShopItemDisableMaskView.OnPanicSItemTickFresh = function(self, msg)
  if msg.shopItem == self.shopItem then
    self._wtTbPanicBuyClientNum:SetText(msg.WaitingNum)
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 150-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:SetSoldOut]
ShopItemDisableMaskView.SetSoldOut = function(self)
  if self.shopItem and Module.LobbySOLChallenge:CheckInSOLChallengeMode() and self.shopItem:IsArenaShopGroupMaxLimit() then
    return
  end
  self._wtPanelUnlock:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPanelSellOut:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtPanelPanic:SetVisibility(ESlateVisibility.Collapsed)
  local soldOutDesc = ""
  if self.mysteryItem then
    soldOutDesc = self.mysteryItem:TryGetSoldOutStr()
  elseif self.shopItem:TryGetLimitType() == MallLimitType.HasNum then
    soldOutDesc = self.shopItem:TryGetLimitTimeStr(true)
  else
    soldOutDesc = Module.Shop.Config.Loc.SellOutBtnText .. "\n" .. self.shopItem:TryGetLimitTimeStr(true)
  end
  self._wtSelloutDes:SetText(soldOutDesc)
end

-- Original source @ShopItemDisableMaskView.lua, lines 172-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnAnimStarted]
ShopItemDisableMaskView.OnAnimStarted = function(self, anim)
  if anim == self.WBP_Shop_ItemMaskView_unlockAni and self.shopItem and self.isUnlockNew then
    Server.ShopServer:DelayToDelUnlockExchangeId(self.shopItem.exchangeId)
    self.isUnlockNew = false
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnAnimFinished]
ShopItemDisableMaskView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_ItemMaskView_unlockAni then
  end
end

-- Original source @ShopItemDisableMaskView.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:OnClose]
ShopItemDisableMaskView.OnClose = function(self)
  logwarning("ShopItemDisableMaskView:OnClose()")
end

-- Original source @ShopItemDisableMaskView.lua, lines 191-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:PlayUnlockNewAnim]
ShopItemDisableMaskView.PlayUnlockNewAnim = function(self)
  self:StopAllAnimations()
  self:PlayWidgetAnim(self.WBP_Shop_ItemMaskView_unlockAni, 1, EUMGSequencePlayMode.Forward, 1, false)
  Timer.DelayCall(self.WBP_Shop_ItemMaskView_unlockAni:GetEndTime() * 0.6, function()
    Module.Shop.Config.evtUnlockAnimFinished:Invoke(self.shopItem)
  end)
end

-- Original source @ShopItemDisableMaskView.lua, lines 199-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopItemDisableMaskView][string:_OnSelectedSItemChanged]
ShopItemDisableMaskView.OnSelectedSItemChanged = function(self, shopItem, dataIdx)
  if self.shopItem and self.shopItem == shopItem and self.isUnlockNew then
    self:ResetUIAnim()
    Server.ShopServer:DelayToDelUnlockExchangeId(self.shopItem.exchangeId)
    self.isUnlockNew = false
  end
end

return ShopItemDisableMaskView
