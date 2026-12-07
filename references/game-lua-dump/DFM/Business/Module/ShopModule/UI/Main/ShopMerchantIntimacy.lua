-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy
-- Debug sources: @ShopMerchantIntimacy.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMerchantIntimacy = {}

-- Original source @ShopMerchantIntimacy.lua, lines 14-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:Ctor]
ShopMerchantIntimacy.Ctor = function(self)
  self._wtBtnIntimacy = self:Wnd("Button_intimacy", UIButton)
  self._wtBtnIntimacy:Event("OnClicked", self.OnBtnIntimacyClick, self)
  self._wtBtnIntimacyBar = self:Wnd("Button_IntimacyBar", UIButton)
  self._wtBtnIntimacyBar:Event("OnClicked", self.OnBtnIntimacyClick, self)
  self._wtBtnGift:Collapsed()
  self._wtImgIntimacy = self:Wnd("Image_heart", UIImage)
  self._wtPanelTip = self:Wnd("CanvasPanel_tip", UIWidgetBase)
  self._wtTbTodayValue = self:Wnd("TextBlock_value", UITextBlock)
  self._wtTbLevelTitle = self:Wnd("TextBlock_levelTitle", UITextBlock)
  self._wtPbBar = self:Wnd("ProgressBar_Intimacy", UIProgressBar)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self._OnTargetMerchantChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self._OnTimeChangeFresh, self)
end

-- Original source @ShopMerchantIntimacy.lua, lines 36-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:OnOpen]
ShopMerchantIntimacy.OnOpen = function(self)
  local merchant_id = Module.Shop.Field:GetCurTargetMerchantId()
  if merchant_id then
    self:FreshMerchantByMid(merchant_id)
  else
    self:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 45-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:FreshMerchantDataInfo]
ShopMerchantIntimacy.FreshMerchantDataInfo = function(self, intimacyDeltas, giveItem)
  local merchantId = Module.Shop.Field:GetCurTargetMerchantId()
  self:FreshMerchantByMid(merchantId)
  local factor = 1
  local quality = 0
  if giveItem then
    local ItemGiftTable = Facade.TableManager:GetTable("TraderGift")
    local TraderGiftRow = ItemGiftTable[tostring(giveItem.id)]
    local traderInfoStr = TraderGiftRow["Trader" .. Module.Shop.Field:GetCurTargetMerchantId()]
    local traderInfo = StringUtil.StringSplit(traderInfoStr, ",")
    factor = traderInfo[4] or 1
  end
  print("赠礼倍率为:", factor, "颜色为:", quality)
  if intimacyDeltas then
    for _, deltaInfo in pairs(intimacyDeltas) do
      if deltaInfo.id == merchantId then
        local lvlabs = factor
        if 0 > deltaInfo.delta then
          self:PlayDisLikeAni()
          break
        end
        self:PlayLikeAni()
        break
      end
    end
  else
    Module.Shop.Field:SetCurSelectedShopItem(nil)
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 110-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:OnAnimFinished]
ShopMerchantIntimacy.OnAnimFinished = function(self, anim)
  if anim == self.Anim_Like or anim == self.Anim_DisLike then
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_OnMerchantDataFresh]
ShopMerchantIntimacy.OnMerchantDataFresh = function(self, intimacyDeltas, giveItem)
  self:FreshMerchantDataInfo(intimacyDeltas, giveItem)
end

-- Original source @ShopMerchantIntimacy.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_OnTargetMerchantChanged]
ShopMerchantIntimacy.OnTargetMerchantChanged = function(self, targetMerchantId)
  if targetMerchantId then
    self:FreshMerchantByMid(targetMerchantId)
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_OnTimeChangeFresh]
ShopMerchantIntimacy.OnTimeChangeFresh = function(self)
  self:FreshMerchantDataInfo()
end

-- Original source @ShopMerchantIntimacy.lua, lines 132-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:FreshMerchantByMid]
ShopMerchantIntimacy.FreshMerchantByMid = function(self, merchant_id)
  self.merchant_id = merchant_id
  local merchantStruct = Server.ShopServer:GetMerchantStructById(merchant_id)
  if merchantStruct:CheckIsPLvUnlockIntimacy() then
    self:SelfHitTestInvisible()
  else
    self:Collapsed()
  end
  local merchant = merchantStruct:GetMerchantData()
  if merchant then
    self._wtTbTodayValue:SetText(string.format(Module.Shop.Config.Loc.TodayMerchant, merchant.today_intimacy, Module.Shop.Config.DailyMaxFavorabilityIncrease))
    if merchant.intimacy_lvl >= 0 then
      self._wtTbLevelTitle:SetText(Module.Shop.Config.Loc["FavorabilityNameLv" .. merchant.intimacy_lvl])
    else
      local lvlabs = math.abs(merchant.intimacy_lvl)
      self._wtTbLevelTitle:SetText(Module.Shop.Config.Loc["FavorabilityNameLvN" .. lvlabs])
    end
    local percent = MerchantLogic.GetIntimacyPercent(merchant)
    self:_SetPbPercent(percent)
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 156-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:OnPercentChangedShow]
ShopMerchantIntimacy.OnPercentChangedShow = function(self)
  if self.merchant_id then
    local merchant = Server.ShopServer:GetMerchantDataById(self.merchant_id)
    local percent = MerchantLogic.GetIntimacyPercent(merchant)
    if merchant.today_intimacy >= Module.Shop.Config.DailyMaxFavorabilityIncrease then
      self._wtTbTodayValue:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_Green"))
      self:PlayWidgetAnim(self.MaxLoopAnim, 0, EUMGSequencePlayMode.Forward, 1, true)
    else
      self._wtTbTodayValue:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    end
    if 0.5 <= percent then
      self._wtPbBar:SetFillColorAndOpacity(self.BP_GoodColor)
      self._wtImgIntimacy:SetColorAndOpacity(self.BP_GoodColor)
    else
      self._wtPbBar:SetFillColorAndOpacity(self.BP_BadColor)
      self._wtImgIntimacy:SetColorAndOpacity(self.BP_BadColor)
    end
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_SetPbPercent]
ShopMerchantIntimacy.SetPbPercent = function(self, percent)
  self:StopWidgetAnim(self.MaxLoopAnim)
  self._wtPbBar:SetPercent(percent)
  self:OnPercentChangedShow()
end

-- Original source @ShopMerchantIntimacy.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:HideEnterGiftBtn]
ShopMerchantIntimacy.HideEnterGiftBtn = function(self)
  self._wtBtnGift:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @ShopMerchantIntimacy.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:PlayLikeAni]
ShopMerchantIntimacy.PlayLikeAni = function(self)
  self:PlayWidgetAnim(self.Anim_Like)
end

-- Original source @ShopMerchantIntimacy.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:PlayDisLikeAni]
ShopMerchantIntimacy.PlayDisLikeAni = function(self)
  self:PlayWidgetAnim(self.Anim_DisLike)
end

-- Original source @ShopMerchantIntimacy.lua, lines 201-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:OnBtnIntimacyClick]
ShopMerchantIntimacy.OnBtnIntimacyClick = function(self)
  self._wtPanelTip:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
end

-- Original source @ShopMerchantIntimacy.lua, lines 208-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_OnGlobalItemDragStart]
ShopMerchantIntimacy.OnGlobalItemDragStart = function(self)
  if self._wtPanelTip:IsVisible() then
    self._wtPanelTip:SetVisibility(ESlateVisibility.Collapsed)
    self:RemoveLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart)
    if self._buttonUpHandle then
      local gameInst = GetGameInstance()
      UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
      self._buttonUpHandle = nil
    end
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 220-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:_OnHandleMouseButtonUpEvent]
ShopMerchantIntimacy.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  loginfo("_OnHandleMouseButtonUpEvent", self._wtPanelTip:GetVisibility(), self)
  if self._wtPanelTip:IsVisible() then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtPanelTip, absolutePoint)
    if not bInside then
      self._wtPanelTip:SetVisibility(ESlateVisibility.Collapsed)
      self:RemoveLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart)
      if self._buttonUpHandle then
        local gameInst = GetGameInstance()
        UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
        self._buttonUpHandle = nil
      end
    end
  end
end

-- Original source @ShopMerchantIntimacy.lua, lines 237-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantIntimacy][string:OnClose]
ShopMerchantIntimacy.OnClose = function(self)
  if self._buttonUpHandle then
    local gameInst = GetGameInstance()
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  self:RemoveAllLuaEvent()
end

return ShopMerchantIntimacy
