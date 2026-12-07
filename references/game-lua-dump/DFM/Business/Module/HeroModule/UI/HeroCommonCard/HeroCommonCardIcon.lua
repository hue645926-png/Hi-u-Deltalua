-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon
-- Debug sources: @HeroCommonCardIcon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroCommonCardIcon = {}

-- Original source @HeroCommonCardIcon.lua, lines 20-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:Ctor]
HeroCommonCardIcon.Ctor = function(self)
  self._wtBgImage = self:Wnd("Image_43", UIImage)
  self._wtBadgeImage = self:Wnd("DFImage", UIImage)
  self._wtUnEquipBtn = self:Wnd("DFButton_0", UIButton)
  self._wtTipsUnEquipBtn = self:Wnd("WBP_SlotCompDecBtn", UIWidgetBase)
  self._wtTipsUnEquipBtn2 = self._wtTipsUnEquipBtn:Wnd("DispensingBtn", UIButton)
  self._wtUnEquipBtn:Collapsed()
  self._wtTipsUnEquipBtn:Collapsed()
  self._wtHightLight = self:Wnd("WVP_Common_DragSelectedBox", CommonItemHighlight)
  self._recordBadgeSlotStates = {
    [0] = ButtonIdConfig.Enum.HeroBadeSlot1,
    [1] = ButtonIdConfig.Enum.HeroBadeSlot2,
    [2] = ButtonIdConfig.Enum.HeroBadeSlot3
  }
  if IsHD() then
    self:SetCppValue("bIsFocusable", true)
    self:Event("OnFocusReceivedEvent", self._SetSelectedSlot, self)
    self.bReadyEquipBadge = false
  end
  self._wtTipsBagdeBtn = self:Wnd("DFButton", UIWidgetBase)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._OnHover, self._OnUnhovered)
  self._wtTipsSlotCompSelected = self:Wnd("WBP_SlotCompSelected_1", UIWidgetBase)
  self._wtTipsSlotCompSelected:Collapsed()
end

-- Original source @HeroCommonCardIcon.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:BadgeTipsCreateFinCallback]
HeroCommonCardIcon.BadgeTipsCreateFinCallback = function(self, uiIns)
  if uiIns and uiIns.SelfHitTestInvisible then
    uiIns:SelfHitTestInvisible()
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 63-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnHover]
HeroCommonCardIcon.OnHover = function(self)
  if not self._itemData then
    logerror("BadgeItemTable error, self.badgeId %d", self.badgeId)
    return
  end
  if self._wtDFTipsAnchor then
    local datas = {}
    table.insert(datas, {
      id = UIName2ID.Assembled_CommonMessageTips_V6,
      data = {
        name = self._itemData.BadgeName,
        desc = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.HeroBadgeTips, {
          time = TimeUtil.TransTimestamp2MMDDHHMMStr(self.unlock_time or 0, "YYMMDDHHMM"),
          desc = self._itemData.BadgeDescription
        }),
        IsHide = true
      }
    })
    if not self.hoverHandle then
      self.hoverHandle = Module.CommonTips:ShowAssembledTips(datas, self._wtDFTipsAnchor, nil, CreateCallBack(self.BadgeTipsCreateFinCallback, self))
    end
  end
  if not IsHD() and self._wtTipsSlotCompSelected.SelfHitTestInvisible then
    self._wtTipsSlotCompSelected:SelfHitTestInvisible()
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 85-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnUnhovered]
HeroCommonCardIcon.OnUnhovered = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  if not IsHD() and self._wtTipsSlotCompSelected.Collapsed then
    self._wtTipsSlotCompSelected:Collapsed()
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 96-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:RemoveBadgeTipsEvent]
HeroCommonCardIcon.RemoveBadgeTipsEvent = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  if self._wtDFTipsAnchor then
    UIUtil.RemoveTipsAnchorEvent(self._wtDFTipsAnchor)
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 113-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnShow]
HeroCommonCardIcon.OnShow = function(self)
end

-- Original source @HeroCommonCardIcon.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnHide]
HeroCommonCardIcon.OnHide = function(self)
  self:_OnUnhovered()
end

-- Original source @HeroCommonCardIcon.lua, lines 120-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:EnableEquip]
HeroCommonCardIcon.EnableEquip = function(self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragSelect, self)
  self:Visible()
  self._wtBgImage:SelfHitTestInvisible()
  self._wtTipsUnEquipBtn2:Event("OnClicked", self._Unequipped, self)
  if not self.badgeId then
    self._wtBadgeImage:Collapsed()
    self._wtUnEquipBtn:Collapsed()
    self._wtTipsUnEquipBtn:Collapsed()
  else
    self._wtBadgeImage:SelfHitTestInvisible()
    if DFHD_LUA == 1 then
      self:SetCppValue("bHandleHover", true)
      self:Event("OnHovered", self._OnButtonHovered, self)
      self:Event("OnUnhovered", self._OnButtonUnhovered, self)
    elseif Server.HeroServer:IsAccessoryUsed(self.heroIdStr, self.badgeId) then
      if IsHD() and WidgetUtil.IsGamepad() and self.bReadyEquipBadge then
        self._wtUnEquipBtn:Collapsed()
        self._wtTipsUnEquipBtn:Collapsed()
      else
        self._wtUnEquipBtn:SelfHitTestInvisible()
        self._wtTipsUnEquipBtn:SelfHitTestInvisible()
      end
    end
  end
  self._showBtn = true
end

-- Original source @HeroCommonCardIcon.lua, lines 155-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnInitExtraData]
HeroCommonCardIcon.OnInitExtraData = function(self, badgeId, bagdeSlotType, unlock_time)
  self.heroIdStr = Module.Hero:GetCurShowHeroId()
  self._isEquippingReq = false
  self.badgeId = badgeId
  self.item = ItemBase:NewIns(self.badgeId)
  self.unlock_time = unlock_time or 0
  self._itemData = BadgeItemTable[tostring(self.badgeId)] or {}
  self:SetBadgeImgPathByBadgeId(badgeId)
  self._bagdeSlotType = bagdeSlotType
  self:SelfHitTestInvisible()
end

-- Original source @HeroCommonCardIcon.lua, lines 171-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:SetBadgeImgPathByBadgeId]
HeroCommonCardIcon.SetBadgeImgPathByBadgeId = function(self, badgeId)
  loginfo("HeroCommonCardIcon:SetBadgeImgPathByBadgeId", badgeId)
  if badgeId then
    local BadgeImagePath = HeroHelperTool.GetHeroBadgePathByBadgeId(badgeId)
    loginfo("HeroCommonCardIcon:SetBadgeImgPathByBadgeId BadgeImagePath", BadgeImagePath and BadgeImagePath.AssetPathName)
    if BadgeImagePath then
      self:SetBadgeImage(BadgeImagePath)
    end
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 182-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:SetBadgeImage]
HeroCommonCardIcon.SetBadgeImage = function(self, badgeImagePath)
  if badgeImagePath then
    self._wtBadgeImage:AsyncSetImagePath(badgeImagePath)
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 189-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnButtonHovered]
HeroCommonCardIcon.OnButtonHovered = function(self)
  if self._showBtn and Server.HeroServer:IsAccessoryUsed(self.heroIdStr, self.badgeId) then
    if IsHD() and WidgetUtil.IsGamepad() and self.bReadyEquipBadge then
      self._wtUnEquipBtn:Collapsed()
      self._wtTipsUnEquipBtn:Collapsed()
    else
      self._wtUnEquipBtn:SelfHitTestInvisible()
      self._wtTipsUnEquipBtn:SelfHitTestInvisible()
    end
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnButtonUnhovered]
HeroCommonCardIcon.OnButtonUnhovered = function(self)
  self._wtUnEquipBtn:Collapsed()
  self._wtTipsUnEquipBtn:Collapsed()
end

-- Original source @HeroCommonCardIcon.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnDoubleClicked]
HeroCommonCardIcon.OnDoubleClicked = function(self)
  self:_Unequipped()
end

-- Original source @HeroCommonCardIcon.lua, lines 213-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_Unequipped]
HeroCommonCardIcon.Unequipped = function(self)
  if not self._bagdeSlotType then
    return
  end
  if self._isEquippingReq then
    return
  end
  if not self.badgeId then
    return
  end
  if not Server.HeroServer:IsAccessoryUnlocked(self.heroIdStr, self.badgeId) then
    return
  end
  if not Server.HeroServer:IsAccessoryUsed(self.heroIdStr, self.badgeId) then
    return
  end
  if table.contains(Module.Hero.Config.EBadgeSlotType, self._bagdeSlotType) then
    Server.HeroServer:DoUseAccessory(self.heroIdStr, self.badgeId, self._bagdeSlotType, true)
  else
    logerror("self._bagdeSlotType error, %d", self._bagdeSlotType)
  end
  self.badgeId = nil
  self._isEquippingReq = true
end

-- Original source @HeroCommonCardIcon.lua, lines 247-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnDragDetected]
HeroCommonCardIcon.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  if not self._showBtn then
    return
  end
  if not Server.HeroServer:IsAccessoryUnlocked(self.heroIdStr, self.badgeId) then
    return
  end
  if not Server.HeroServer:IsAccessoryUsed(self.heroIdStr, self.badgeId) then
    return
  end
  local weakUins = Facade.UIManager:AddSubUI(self, UIName2ID.DragBadgeItemPreview)
  local previewItem = getfromweak(weakUins)
  local geometry = self:GetCachedGeometry()
  local viewSize = geometry:GetLocalSize()
  if previewItem then
    local itemData = BadgeItemTable[tostring(self.badgeId)]
    if itemData then
      previewItem:SetItem(self.item, itemData.BadgeImage)
    end
  end
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
  return operation
end

-- Original source @HeroCommonCardIcon.lua, lines 277-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:OnDrop]
HeroCommonCardIcon.OnDrop = function(self, InGeometry, InDragDropEvent, operation)
  if not operation.DefaultDragVisual then
    return
  end
  local item = operation.DefaultDragVisual.item
  if not item then
    return
  end
  if not self._bagdeSlotType then
    return
  end
  if self._isEquippingReq then
    return
  end
  if item.id == self.badgeId then
    return
  end
  if not Server.HeroServer:IsAccessoryUnlocked(self.heroIdStr, item.id) then
    return
  end
  local DescAccessoryData = Server.HeroServer:GetSelectedAccessory(self.heroIdStr, item.id)
  local SrcAccessoryData = Server.HeroServer:GetSelectedAccessory(self.heroIdStr, self.badgeId)
  if DescAccessoryData and DescAccessoryData.is_selected and SrcAccessoryData and SrcAccessoryData.is_selected then
    Server.HeroServer:DoUseAccessory(self.heroIdStr, SrcAccessoryData.item.prop_id, DescAccessoryData.item.slot, false)
    if self._recordBadgeSlotStates[SrcAccessoryData.item.slot] then
      LogAnalysisTool.SignButtonClicked(self._recordBadgeSlotStates[SrcAccessoryData.item.slot])
    end
  end
  if table.contains(Module.Hero.Config.EBadgeSlotType, self._bagdeSlotType) then
    Server.HeroServer:DoUseAccessory(self.heroIdStr, item.id, self._bagdeSlotType, false)
    if self._recordBadgeSlotStates[self._bagdeSlotType] then
      LogAnalysisTool.SignButtonClicked(self._recordBadgeSlotStates[self._bagdeSlotType])
    end
  else
    logerror("self._bagdeSlotType error, %d", self._bagdeSlotType)
  end
  self._isEquippingReq = true
  self._wtUnEquipBtn:SelfHitTestInvisible()
  self._wtTipsUnEquipBtn:SelfHitTestInvisible()
end

-- Original source @HeroCommonCardIcon.lua, lines 328-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnGlobalItemDragCancelled]
HeroCommonCardIcon.OnGlobalItemDragCancelled = function(self)
  self._wtHightLight:Collapsed()
  self._dropIsMe = false
  self._isDrag = false
end

-- Original source @HeroCommonCardIcon.lua, lines 335-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_OnGlobalItemDragSelect]
HeroCommonCardIcon.OnGlobalItemDragSelect = function(self, itemInfo)
  local itemFeature = itemInfo.item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if self._isEquippingReq then
    return
  end
  if self:_isInvalid(itemInfo.item.id) then
    return
  end
  self._wtHightLight:Visible()
  if self.badgeId == itemInfo.item.id then
    self._wtHightLight:PlayDropReplaceInvalidAnim()
    return
  end
  if self:_isInvalid(self.badgeId) then
    self._wtHightLight:PlayDropValidAnim()
  else
    self._wtHightLight:PlayDropReplaceValidAnim()
  end
end

-- Original source @HeroCommonCardIcon.lua, lines 364-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_isInvalid]
HeroCommonCardIcon.isInvalid = function(self, badgeId)
  if ItemHelperTool.GetMainTypeById(badgeId) == EItemType.HeroAccessory and ItemHelperTool.GetSubTypeById(badgeId) == EHeroAccessroy.Badge then
    return false
  end
  return true
end

-- Original source @HeroCommonCardIcon.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:Reset]
HeroCommonCardIcon.Reset = function(self)
  self._isEquippingReq = false
end

-- Original source @HeroCommonCardIcon.lua, lines 376-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardIcon][string:_SetSelectedSlot]
HeroCommonCardIcon.SetSelectedSlot = function(self)
  if IsHD() then
    Module.Hero.Config.Events.evtOnBadgeSlotSelected:Invoke(self)
  end
end

return HeroCommonCardIcon
