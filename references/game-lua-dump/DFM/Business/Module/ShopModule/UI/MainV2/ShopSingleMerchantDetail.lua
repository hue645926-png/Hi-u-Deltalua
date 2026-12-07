-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail
-- Debug sources: @ShopSingleMerchantDetail.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopSingleMerchantDetail = {}

-- Original source @ShopSingleMerchantDetail.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:Ctor]
ShopSingleMerchantDetail.Ctor = function(self)
  self._wtTbName = self:Wnd("TextBlock_name", UITextBlock)
  self._wtTbDes = self:Wnd("TextBlock_des", UITextBlock)
  self._wtBtnPrestige = self:Wnd("Button_Prestige", UIButton)
  self._wtBtnPrestige:Event("OnClicked", self._OnPrestigeBtnClicked, self)
  self._wtImgPrestige = self:Wnd("Image_prestige", UIImage)
  self._wtTbPrestigeLv = self:Wnd("TextBlock_prestigeLv", UITextBlock)
  self._wtCanvasMerchantGift = self:Wnd("CanvasPanel_receive", UIWidgetBase)
  self._wtSlotForGiveItemView = self:Wnd("NamedSlot_itemView", UINamedSlot)
  self._wtMerchantDialog = self:Wnd("WBP_DialogueContent", UIWidgetBase)
  self._wtTbDialogContent = self._wtMerchantDialog:Wnd("Content", UITextBlock)
  self._wtBtnReceiveGift = self:Wnd("WBP_CommonButtonV2S2", CommonButton)
  self._wtBtnReceiveGift:BindClickEvent(self.OnBtnReceiveClicked, self)
  self._wtCanvasMerchantGift:Collapsed()
  self._wtMerchantDialog:Collapsed()
  self._curMerchantId = -1
end

-- Original source @ShopSingleMerchantDetail.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnOpen]
ShopSingleMerchantDetail.OnOpen = function(self)
  self._curMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
  self:FreshMerchantByMid(self._curMerchantId)
  self._wtTbDes:SetJustification(ETextJustify.Center)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnShowBegin]
ShopSingleMerchantDetail.OnShowBegin = function(self)
  local merchantId = Module.Shop.Field:GetCurTargetMerchantId()
  if self._curMerchantId ~= merchantId then
    self._curMerchantId = merchantId
  end
  self:FreshMerchantByMid(self._curMerchantId)
  self._wtTbDes:SetJustification(ETextJustify.Center)
  self:AddLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self._OnTargetMerchantChanged, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtRoleQualityUpdate, self.OnPrestigeInfoUpdate, self)
  local bArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
  self._wtTbPrestigeLv:SetVisibility(bArenaShop and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnHideBegin]
ShopSingleMerchantDetail.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self._OnTargetMerchantChanged)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtRoleQualityUpdate, self.OnPrestigeInfoUpdate)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:_OnTargetMerchantChanged]
ShopSingleMerchantDetail.OnTargetMerchantChanged = function(self, targetMerchantId)
  if targetMerchantId and targetMerchantId ~= self._curMerchantId then
    self._curMerchantId = targetMerchantId
    self:FreshMerchantByMid(self._curMerchantId)
  end
end

-- Original source @ShopSingleMerchantDetail.lua, lines 84-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnPrestigeInfoUpdate]
ShopSingleMerchantDetail.OnPrestigeInfoUpdate = function(self)
  self:FreshMerchantByMid(self._curMerchantId)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 92-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:FreshMerchantByMid]
ShopSingleMerchantDetail.FreshMerchantByMid = function(self, merchantId)
  if merchantId then
    self.merchantId = merchantId
    local merchantStruct = Server.ShopServer:GetMerchantStructById(merchantId)
    local merchantConfig = merchantStruct.traderConfig
    local sectorInfo = ShopSectorLogic.GetSectorInfoByMid(merchantId)
    if sectorInfo.TraderSectorTypeName then
      self._wtTbDes:SetText(sectorInfo.TraderSectorTypeName)
    end
    local prestigeConfig = merchantStruct:GetPrestigeConfig()
    local prestigePath = prestigeConfig.sprite_path
    self._wtImgPrestige:AsyncSetImagePath(prestigePath)
    local lvStr = StringUtil.SequentialFormat(Module.Shop.Config.Loc.LvStr, merchantStruct:GetCurPrestigeLv())
    self._wtTbPrestigeLv:SetText(lvStr)
  else
    self:Collapsed()
  end
end

-- Original source @ShopSingleMerchantDetail.lua, lines 121-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:SetNameTitleJustification]
ShopSingleMerchantDetail.SetNameTitleJustification = function(self, bLeft)
  if bLeft then
    self._wtTbName:SetJustification(ETextJustify.Left)
    self._wtTbDes:SetJustification(ETextJustify.Left)
  else
    self._wtTbName:SetJustification(ETextJustify.Right)
    self._wtTbDes:SetJustification(ETextJustify.Right)
  end
end

-- Original source @ShopSingleMerchantDetail.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:HideEnterGiftBtn]
ShopSingleMerchantDetail.HideEnterGiftBtn = function(self)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 138-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:SetIsShowNewGifts]
ShopSingleMerchantDetail.SetIsShowNewGifts = function(self, giftItem, bShowNewGifts, bGifts)
  if bShowNewGifts then
    self:PlayWidgetAnim(self.Anim_ReturnGift)
  else
    self:PlayWidgetAnimAt(self.Anim_ReturnGift, self.Anim_ReturnGift:GetEndTime())
  end
  if bGifts and giftItem then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForGiveItemView)
    local weakUIIns, instanceId = Module.CommonWidget:CreateIVCommonItemTemplate(self, self._wtSlotForGiveItemView, nil, nil)
    local itemView = getfromweak(weakUIIns)
    itemView:InitItem(giftItem)
    itemView:Visible()
    self._wtCanvasMerchantGift:SelfHitTestInvisible()
  else
    self._wtCanvasMerchantGift:Collapsed()
  end
end

-- Original source @ShopSingleMerchantDetail.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnBtnReceiveClicked]
ShopSingleMerchantDetail.OnBtnReceiveClicked = function(self)
  local targetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
  Server.ShopServer:DoReceiveGiftsReq(targetMerchantId, CreateCallBack(self.OnReceiveGiftsFinished, self))
end

-- Original source @ShopSingleMerchantDetail.lua, lines 165-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnReceiveGiftsFinished]
ShopSingleMerchantDetail.OnReceiveGiftsFinished = function(self, res)
  if res.result == 0 then
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.ReceiveGiftSuccess)
    self:PlayWidgetAnim(self.AniGiftReceiveOut)
  end
end

-- Original source @ShopSingleMerchantDetail.lua, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:_OnPrestigeImgClicked]
ShopSingleMerchantDetail.OnPrestigeImgClicked = function(self)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return
  end
  Module.Shop:ShowPrestigeUsagePanel(self.merchantId)
  return {}
end

-- Original source @ShopSingleMerchantDetail.lua, lines 183-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:_OnPrestigeBtnClicked]
ShopSingleMerchantDetail.OnPrestigeBtnClicked = function(self)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return
  end
  Module.Shop:ShowPrestigeUsagePanel(self.merchantId)
end

-- Original source @ShopSingleMerchantDetail.lua, lines 190-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopSingleMerchantDetail][string:OnAnimFinished]
ShopSingleMerchantDetail.OnAnimFinished = function(self, anim)
  if anim == self.AniGiftReceiveOut then
    self._wtCanvasMerchantGift:Collapsed()
    self._wtMerchantDialog:Collapsed()
  end
end

return ShopSingleMerchantDetail
