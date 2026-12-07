-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView
-- Debug sources: @ShopSingleMerchantView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopSingleMerchantView = {}

-- Original source @ShopSingleMerchantView.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:Ctor].<upvalue:SingleMerchantViewItem>[string:Ctor]
ShopSingleMerchantView.Ctor_Ctor = function(self)
  self._wtUnlockText = self:Wnd("wQuestUnlockTxt", UITextBlock)
end

-- Original source @ShopSingleMerchantView.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:Ctor].<upvalue:SingleMerchantViewItem>[string:SetUnlockText]
ShopSingleMerchantView.Ctor_SetUnlockText = function(self, unlockStr)
  self._wtUnlockText:SetText(unlockStr)
end

-- Original source @ShopSingleMerchantView.lua, lines 29-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:Ctor]
ShopSingleMerchantView.Ctor = function(self)
  self._wtCanvasRed = self:Wnd("DFCanvas_Red", UIWidgetBase)
  self._wtTbCenterType = self:Wnd("wtTextBlock_CenterType", UITextBlock)
  self._wtTbName = self:Wnd("wtTextBlock_name", UITextBlock)
  self._wtImgMerchant = self:Wnd("wtImage_merchant", UIImage)
  self._wtButtonMerchant = self:Wnd("wtButton_Merchant", UIButton)
  self._wtButtonMerchant:Event("OnClicked", self.OnMerchantBtnClicked, self)
  self._wtButtonMerchant:Event("OnPressed", self.OnMerchantBtnPressed, self)
  self._wtButtonMerchant:Event("OnReleased", self.OnMerchantBtnReleased, self)
  self._wtImgPrestige = self:Wnd("wtImage_prestige", UIImage)
  self._wtTextPrestigeLv = self:Wnd("wtTextPrestigeLv", UITextBlock)
  self._wtBtnPrestige = self:Wnd("wtBtn_prestige", UIButton)
  self._wtBtnPrestige:Event("OnClicked", self._OnPrestigeBtnClicked, self)
  self._wtHbTypeList = self:Wnd("wtHB_typeList", UIWidgetBase)
  self._wtSingleMerchantViewItem = SingleMerchantViewItem:NewOn(self.WBP_Shop_SingleMerchantView_Item_C_3)
end

-- Original source @ShopSingleMerchantView.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnShowBegin]
ShopSingleMerchantView.OnShowBegin = function(self)
  self:SetTextHeight(Module.LobbySOLChallenge:CheckInSOLChallengeMode())
end

-- Original source @ShopSingleMerchantView.lua, lines 58-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnHideBegin]
ShopSingleMerchantView.OnHideBegin = function(self)
  if self.unlockAnimHandler ~= nil then
    self:StopAnimation(self.WBP_Shop_SingleMerchantView_Unlock)
    Module.Shop.Field:SetIsMerchantUnlockNew(self.merchantId, false)
    self.unlockAnimHandler = nil
  end
end

-- Original source @ShopSingleMerchantView.lua, lines 66-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:FreshMerchantByMid]
ShopSingleMerchantView.FreshMerchantByMid = function(self, merchantId)
  if merchantId then
    local merchantStruct = Server.ShopServer:GetMerchantStructById(merchantId)
    if merchantStruct and merchantStruct.traderConfig then
      self._wtTbName:SetText(merchantStruct.traderConfig.TraderName)
      local sectorInfo = ShopSectorLogic.GetSectorInfoByMid(merchantId)
      if sectorInfo then
        logwarning("ShopSingleMerchantView:FreshMerchantByMid sectorInfo TraderSectorTypeName, mid=", sectorInfo.TraderSectorTypeName, merchantId)
        self._wtTbCenterType:SetText(sectorInfo.TraderSectorTypeName or "")
        if self._wtTbCenterType.PlayAnim_ComputeTextBlock then
          self._wtTbCenterType:PlayAnim_ComputeTextBlock()
        end
        self:BP_SetType((sectorInfo.TraderSectorID or 1) - 1)
      else
        logwarning("ShopSingleMerchantView:FreshMerchantByMid sectorInfo nil, mid=", merchantId)
        self._wtTbCenterType:SetText("")
        self:BP_SetType(0)
      end
      local maxIdx = 0
      for idx, typeID in ipairs(merchantStruct.typeIDList) do
        maxIdx = idx
        local typeIcon = self._wtHbTypeList:GetChildAt(idx - 1)
        if typeIcon then
          typeIcon:RefreshByTypeID(typeID)
        else
          local typeIconItem, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.ShopTypeIconView, self._wtHbTypeList, nil, typeID)
          typeIconItem = getfromweak(typeIconItem)
          if typeIconItem then
            typeIconItem:SetPadding(FMargin(10, 0, 10, 0))
          end
        end
      end
      if maxIdx < self._wtHbTypeList:GetChildrenCount() then
        for i = maxIdx, self._wtHbTypeList:GetChildrenCount() do
          local iconType = self._wtHbTypeList:GetChildAt(i - 1)
          iconType:SetVisibility(ESlateVisibility.Collapsed)
        end
      end
      local prestigeConfig = merchantStruct:GetPrestigeConfig()
      local prestigePath = prestigeConfig.sprite_path
      self._wtImgPrestige:AsyncSetImagePath(prestigePath)
      local prestigeData = merchantStruct:GetPrestigeData()
      local lvStr = StringUtil.SequentialFormat(Module.Shop.Config.Loc.LvStr, prestigeData.level)
      self._wtTextPrestigeLv:SetText(lvStr)
    end
    self.merchantId = merchantId
    self:FreshUnlockMask()
  end
end

-- Original source @ShopSingleMerchantView.lua, lines 129-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:FreshUnlockMask]
ShopSingleMerchantView.FreshUnlockMask = function(self)
  local isUnlocked = MerchantLogic.GetIsMerchantUnlocked(self.merchantId)
  isUnlocked = setdefault(isUnlocked, true)
  local isUnlockNew = Module.Shop.Field:GetIsMerchantUnlockNew(self.merchantId)
  if isUnlocked then
    if isUnlockNew then
      self:SetIsLock(true)
      local unlockLev = MerchantLogic.GetMerchantUnlockStringByMId(self.merchantId)
      if unlockLev ~= "" then
        self._wtSingleMerchantViewItem:SetUnlockText(unlockLev)
      end
      self:RegisterReddot()
      return
    end
    self.isUnlock = true
    self:RegisterReddot()
  else
    self.isUnlock = false
    local unlockLev = MerchantLogic.GetMerchantUnlockStringByMId(self.merchantId)
    if unlockLev ~= "" then
      self._wtSingleMerchantViewItem:SetUnlockText(unlockLev)
    end
  end
  self:SetIsLock(not self.isUnlock)
end

-- Original source @ShopSingleMerchantView.lua, lines 157-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:RegisterReddot]
ShopSingleMerchantView.RegisterReddot = function(self)
  if self.curReddotProxy == nil then
    local key = string.format("NewUnlock_Merchant%s", self.merchantId)
    local data2 = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, "DoRaffle")
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, key)
    local isNotArena = not Module.LobbySOLChallenge:CheckInSOLChallengeMode()
    if self.merchantId == Module.Shop.Config.ResearchMerchantId and isNotArena then
      self.curReddotProxy = Module.ReddotTrie:RegisterStaticReddotDot(self._wtCanvasRed, {
        {
          reddotData = data,
          reddotStyle = {
            placeOffset = FVector2D(0, 12)
          }
        },
        {
          reddotData = data2,
          reddotStyle = {
            placeOffset = FVector2D(0, 12)
          }
        }
      })
    else
      self.curReddotProxy = Module.ReddotTrie:RegisterStaticReddotDot(self._wtCanvasRed, {
        {
          reddotData = data,
          reddotStyle = {
            placeOffset = FVector2D(0, 12)
          }
        }
      })
    end
  end
end

-- Original source @ShopSingleMerchantView.lua, lines 176-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:PlayShowAni]
ShopSingleMerchantView.PlayShowAni = function(self, time)
  self:StopWidgetAnim(self.WBP_Shop_SingleMerchantView_out)
  self:Collapsed()
  self:SetRenderOpacity(0)
  Timer.DelayCall(time, function(self)
    self:SetRenderOpacity(1)
    self:SelfHitTestInvisible()
    self:PlayAnimationForward(self.WBP_Shop_SingleMerchantView_in, 1.0, false)
  end, self)
end

-- Original source @ShopSingleMerchantView.lua, lines 187-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:PlayHideAni]
ShopSingleMerchantView.PlayHideAni = function(self, time)
  self:StopWidgetAnim(self.WBP_Shop_SingleMerchantView_in)
  self:HitTestInvisible()
  self:SetRenderOpacity(1)
  Timer.DelayCall(time, function(self)
    self:PlayAnimationForward(self.WBP_Shop_SingleMerchantView_out, 1.0, false)
  end, self)
end

-- Original source @ShopSingleMerchantView.lua, lines 199-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnHide]
ShopSingleMerchantView.OnHide = function(self)
  if self.curReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.curReddotProxy)
    self.curReddotProxy = nil
  end
end

-- Original source @ShopSingleMerchantView.lua, lines 207-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnClose]
ShopSingleMerchantView.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHbTypeList)
end

-- Original source @ShopSingleMerchantView.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:GetMerchantId]
ShopSingleMerchantView.GetMerchantId = function(self)
  return self.merchantId
end

-- Original source @ShopSingleMerchantView.lua, lines 219-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnMerchantBtnClicked]
ShopSingleMerchantView.OnMerchantBtnClicked = function(self)
  ShopLogic:SendLogAnalysis(self.merchantId)
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.merchantId)
  if specGuideItemInfo and self.merchantId == tonumber(specGuideItemInfo[1]) then
    Module.Shop.Config.evtShopSpecMerchanBtnClicked:Invoke()
  end
  Module.Shop:ShowMainPanel(self.merchantId, true)
end

-- Original source @ShopSingleMerchantView.lua, lines 228-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnMerchantBtnPressed]
ShopSingleMerchantView.OnMerchantBtnPressed = function(self)
end

-- Original source @ShopSingleMerchantView.lua, lines 248-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:_OnPrestigeBtnClicked]
ShopSingleMerchantView.OnPrestigeBtnClicked = function(self)
  Module.Shop:ShowPrestigeUsagePanel(self.merchantId)
  return {}
end

-- Original source @ShopSingleMerchantView.lua, lines 253-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantView][string:OnAnimFinished]
ShopSingleMerchantView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_SingleMerchantView_in then
    local isUnlockNew = Module.Shop.Field:GetIsMerchantUnlockNew(self.merchantId)
    if isUnlockNew then
      self.unlockAnimHandler = self:PlayWidgetAnimAt(self.WBP_Shop_SingleMerchantView_Unlock, 0, 1, EUMGSequencePlayMode.Forward, 1)
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopUnlockMerchant)
    end
  elseif anim == self.WBP_Shop_SingleMerchantView_Unlock then
    self.unlockAnimHandler = nil
    Module.Shop.Field:SetIsMerchantUnlockNew(self.merchantId, false)
  end
end

return ShopSingleMerchantView
