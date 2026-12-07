-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase
-- Debug sources: @HeroCommonCardBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroCommonCardBase = {}

-- Original source @HeroCommonCardBase.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetCardInfoByPlayerState].<upvalue:GetInGameController>
HeroCommonCardBase.Imp_SetCardInfoByPlayerState = function()
  return InGameController:Get()
end

-- Original source @HeroCommonCardBase.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Ctor].<upvalue:getEnableHeroCardVideo>
HeroCommonCardBase.Ctor = function()
  local UGPUserInterfaceUtil = import("GPUserInterfaceUtil")
  return UGPUserInterfaceUtil.FindConsoleVariable_Int32("r.Hero.EnableHeroCardVideo") ~= 0
end

-- Original source @HeroCommonCardBase.lua, lines 39-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Ctor]
HeroCommonCardBase.Ctor__L39_126 = function(self)
  loginfo("[georgecgong] HeroCommonCardBase:Ctor()")
  self:InjectLua()
  self._wtCardImage = self:Wnd("ArmedForceImg", UIImage)
  self._curVideoName = nil
  self._wtCardVideoSlot = self:Wnd("DFNamedSlot_96", UIWidgetBase)
  self._wtCardVideo = nil
  self._bEnableCardVideo = getEnableHeroCardVideo() and self._wtCardVideoSlot ~= nil
  self._bCustomEnableCardVideo = true
  self._bInitialized = false
  self._wtTitleItem = self:Wnd("WBP_RoleInfo_TitleItem", CommonSocialTitleItem_Big)
  self._wtTitleRoot = self:Wnd("DFSizeBox_1", UIWidgetBase)
  self._wtIdentityIcon = self:Wnd("DFImage_TeamIdentity", UIWidgetBase)
  self._wtBadgesContainer = self:Wnd("PlatformPaddingBox_0", UIWidgetBase)
  self._ListBadgeUI = {
    [0] = self:Wnd("WBP_Common_CardIcon", UIWidgetBase),
    [1] = self:Wnd("WBP_Common_CardIcon_1", UIWidgetBase),
    [2] = self:Wnd("WBP_Common_CardIcon_2", UIWidgetBase)
  }
  for k, widget in pairs(self._ListBadgeUI) do
    widget:Hidden()
  end
  self._wtIdxTB = self:Wnd("DFTextBlock_132", UITextBlock)
  self._wtIdxImg = self:Wnd("DFImage_218", UIImage)
  self._wtGameStateTB = self:Wnd("DFTextBlock_266", UITextBlock)
  self._wtCarryOutProfitPriceTB = self:Wnd("TotalPriceTB_1", UITextBlock)
  self._wtKillCountTB = self:Wnd("TotalKillTB_1", UITextBlock)
  self._wtRescueCountTB = self:Wnd("TotalSaveTB_1", UITextBlock)
  self._wtResurgenceCountTB = self:Wnd("TotalResurrectTB_1", UITextBlock)
  self._wtHonorMark = self:Wnd("WBP_Common_Card_HonorMark", UIWidgetBase)
  self._wtHonorMarkImg = self._wtHonorMark:Wnd("DFImage_honorMark", UIImage)
  self._wtHonorMarkLeftImg = self._wtHonorMark:Wnd("DFImage_51", UIImage)
  self._wtHonorMarkRightImg = self._wtHonorMark:Wnd("DFImage", UIImage)
  self._wtTeamCardSlot = self:Wnd("TeamCardSlot", UIWidgetBase)
  self._wtTeamFxPanel = self:Wnd("loopsFxPanel", UIWidgetBase)
  self._teamWidget = nil
  if self._wtTeamCardSlot then
    self._wtTeamCardSlot:Collapsed()
  end
  if IsHD() then
    self._heroIdStr = nil
  end
end

-- Original source @HeroCommonCardBase.lua, lines 128-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:OnInitExtraData]
HeroCommonCardBase.OnInitExtraData = function(self, needHoverAnim)
  loginfo("HeroCommonCardBase:OnInitExtraData", needHoverAnim)
  self._needHoverAnim = needHoverAnim
  if self._needHoverAnim then
    self:Visible()
    self:SetCppValue("bHandleHover", true)
    self:Event("OnHovered", self._OnHovered, self)
    self:Event("OnUnHovered", self._OnUnHovered, self)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetSelfCardImgPath]
HeroCommonCardBase.SetSelfCardImgPath = function(self, heroIdStr)
  local cardImagePath = HeroHelperTool.GetSelectedHeroCardPath(tostring(heroIdStr))
  self:SetCardImgPath(cardImagePath)
end

-- Original source @HeroCommonCardBase.lua, lines 149-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetTeamByCardId]
HeroCommonCardBase.SetTeamByCardId = function(self, heroId, cardId, cardLevel)
  loginfo("HeroCommonCardBase:SetTeamByCardId", heroId, cardId, cardLevel)
  if cardId == nil then
    cardId = Server.HeroServer:GetSelectedBusinessCard(tostring(heroId))
  end
  if cardId == nil then
    logerror("HeroCommonCardBase:SetTeamByCardId ,My cardId is nil")
    return
  end
  local teamIdx = HeroHelperTool.ConvertCardId2TeamIndex(cardId)
  if not teamIdx then
    if HeroHelperTool.IsGeneralCard(cardData) then
      logerror("HeroCommonCardBase:SetTeamByCardId, card is general card but not have teamId" .. cardId)
    end
    self:HideTeam()
    return
  end
  if cardLevel == nil then
    local teamCardInfo = Server.EsportsServer:GetTeamCardInfoByCardID(cardId)
    cardLevel = teamCardInfo and teamCardInfo.level or 1
  end
  self:SetTeam(heroId, teamIdx, cardLevel)
end

-- Original source @HeroCommonCardBase.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardImgPathByCardId]
HeroCommonCardBase.SetCardImgPathByCardId = function(self, cardId)
  loginfo("HeroCommonCardBase:SetCardImgPathByCardId", cardId)
  if cardId then
    local CardImagePath = HeroHelperTool.GetHeroCardPathByCardId(cardId)
    self:SetCardImgPath(CardImagePath)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 193-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardImgPath]
HeroCommonCardBase.SetCardImgPath = function(self, CardImagePath)
  loginfo("HeroCommonCardBase:SetCardImgPath", CardImagePath and CardImagePath.AssetPathName)
  if CardImagePath and CardImagePath.AssetPathName ~= "None" then
    self._wtCardImage:AsyncSetImagePath(CardImagePath)
  else
    logerror("HeroCommonCardBase:SetCardImgPath, CardImagePath is nil!!!")
    self._wtCardImage:AsyncSetImagePath(Module.Hero.Config.DefaultCardPath)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:EnableCardVideoFeature]
HeroCommonCardBase.EnableCardVideoFeature = function(self, bInValue)
  self._bCustomEnableCardVideo = bInValue
end

-- Original source @HeroCommonCardBase.lua, lines 219-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:IsCardVideoFeatureEnabled]
HeroCommonCardBase.IsCardVideoFeatureEnabled = function(self, videoName)
  local UDFCommonMediaView = import("DFCommonMediaView")
  loginfo("HeroCommonCardBase:IsCardVideoFeatureEnabled ", " bEnableCardVideo: ", self._bEnableCardVideo, " bCustomEnableCardVideo: ", self._bCustomEnableCardVideo, " EnableCGMediaPlay: ", UDFCommonMediaView.EnableCGMediaPlay(), " CheckIsInFrontEnd: ", Facade.GameFlowManager:CheckIsInFrontEnd(), " videoName: ", videoName)
  return self._bEnableCardVideo and self._bCustomEnableCardVideo and UDFCommonMediaView.EnableCGMediaPlay() and Facade.GameFlowManager:CheckIsInFrontEnd() and videoName and videoName ~= "" and videoName ~= "None"
end

-- Original source @HeroCommonCardBase.lua, lines 238-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardVideoName]
HeroCommonCardBase.SetCardVideoName = function(self, cardVideoName)
  self._curVideoName = nil
  if self:IsCardVideoFeatureEnabled(cardVideoName) then
    self._curVideoName = cardVideoName
    if not self._wtCardVideo and self._bInitialized then
      self:_InitHeroCardVideoComp()
    end
    if iscppvalid(self._wtCardVideo) then
      self._wtCardVideo:Visible()
      self._wtCardVideo:Play(cardVideoName)
    end
  elseif iscppvalid(self._wtCardVideo) then
    self._wtCardVideo:Stop()
    self._wtCardVideo:Collapsed()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 259-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardVideoByCardId]
HeroCommonCardBase.SetCardVideoByCardId = function(self, cardId)
  if self._bEnableCardVideo then
    local cardVideoName = HeroHelperTool.GetHeroCardVideoNameByCardId(cardId)
    self:SetCardVideoName(cardVideoName)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 268-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetSelfCardVideo]
HeroCommonCardBase.SetSelfCardVideo = function(self, heroId)
  if self._bEnableCardVideo then
    local cardId = Server.HeroServer:GetSelectedBusinessCard(tostring(heroId))
    local cardVideoName = HeroHelperTool.GetHeroCardVideoNameByCardId(cardId)
    self:SetCardVideoName(cardVideoName)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 277-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:StopCardVideo]
HeroCommonCardBase.StopCardVideo = function(self)
  if iscppvalid(self._wtCardVideo) then
    self._wtCardVideo:Stop()
    self._wtCardVideo:Collapsed()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 287-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:ResumeCardVideo]
HeroCommonCardBase.ResumeCardVideo = function(self)
  if self._curVideoName then
    self:SetCardVideoName(self._curVideoName)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 297-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_InitVideoComp]
HeroCommonCardBase.InitVideoComp = function(self)
  self._bInitialized = true
  if self:IsCardVideoFeatureEnabled(self._curVideoName) and not iscppvalid(self._wtCardVideo) then
    self:_InitHeroCardVideoComp()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 306-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:CloseCardVideo]
HeroCommonCardBase.CloseCardVideo = function(self)
  if iscppvalid(self._wtCardVideo) then
    Facade.UIManager:CloseUI(self._wtCardVideo)
    self._wtCardVideo = nil
  end
end

-- Original source @HeroCommonCardBase.lua, lines 315-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_InitHeroCardVideoComp]
HeroCommonCardBase.InitHeroCardVideoComp = function(self, uniqueIdx)
  local EHorizontalAlignment = import("EHorizontalAlignment")
  local EVerticalAlignment = import("EVerticalAlignment")
  local videoCompId = HeroCardVideoCompIds[setdefault(uniqueIdx, 1)]
  self._wtCardVideo = Facade.UIManager:CreateSubUI(videoCompId)
  if iscppvalid(self._wtCardVideo) then
    self._wtCardVideoSlot:AddChild(self._wtCardVideo)
    self._wtCardVideo:HitTestInvisible()
    local slot = UWidgetLayoutLibrary.SlotAsScaleBoxSlot and UWidgetLayoutLibrary.SlotAsScaleBoxSlot(self._wtCardVideo)
    if slot and slot.SetHorizontalAlignment and slot.SetVerticalAlignment then
      slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
      slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    end
  else
    logerror("HeroCommonCardBase:_InitHeroCardVideoComp [CommonVideocomponent] is nil!", self)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 339-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:DynamicBindBinkMediaPlayers]
HeroCommonCardBase.DynamicBindBinkMediaPlayers = function(heroCardComps)
  if not heroCardComps or #heroCardComps <= 1 then
    return
  end
  loginfo("HeroCommonCardBase.DynamicBindBinkMediaPlayers totalCount:", #heroCardComps)
  local videoCardIdx = #HeroCardVideoCompIds
  for i, comp in ipairs(heroCardComps) do
    if videoCardIdx <= 0 then
      logerror("HeroCommonCardBase.DynamicBindBinkMediaPlayers [videoCardIdx] is out of range!")
      break
    end
    if comp._wtCardVideo and comp:IsCardVideoFeatureEnabled(comp._curVideoName) then
      loginfo("HeroCommonCardBase.DynamicBindBinkMediaPlayers [", i, "] ", comp._curVideoName, " > ", videoCardIdx)
      comp:CloseCardVideo()
      comp:_InitHeroCardVideoComp(videoCardIdx)
      comp:ResumeCardVideo()
      videoCardIdx = videoCardIdx - 1
    end
  end
end

-- Original source @HeroCommonCardBase.lua, lines 369-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetSelfPlayerName]
HeroCommonCardBase.SetSelfPlayerName = function(self, customName)
  if customName or Server.RoleInfoServer.nickName then
    self:SetPlayerName(customName or Server.RoleInfoServer.nickName)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 376-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetPlayerName]
HeroCommonCardBase.SetPlayerName = function(self, playerName)
  loginfo("HeroCommonCardBase:SetPlayerName, name: " .. playerName)
  self._wtTitleItem:SetPlayerName(playerName)
end

-- Original source @HeroCommonCardBase.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetPlayerNameColor]
HeroCommonCardBase.Imp_SetPlayerNameColor = function(self, color)
  self:SetPlayerNameTextColor(color)
end

-- Original source @HeroCommonCardBase.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetPlayerNameTextColor]
HeroCommonCardBase.SetPlayerNameTextColor = function(self, color)
  self._wtTitleItem:SetPlayerNameTextColor(color)
end

-- Original source @HeroCommonCardBase.lua, lines 393-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetPlayerPlatformIDType]
HeroCommonCardBase.SetPlayerPlatformIDType = function(self, platID, bIsAI)
  self._wtTitleItem:SetPlatformIDType(platID, bIsAI)
end

-- Original source @HeroCommonCardBase.lua, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetGamepadIcon]
HeroCommonCardBase.SetGamepadIcon = function(self)
  self._wtTitleItem:SetGamepadIcon()
end

-- Original source @HeroCommonCardBase.lua, lines 402-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetPlayerNameFocusable]
HeroCommonCardBase.SetPlayerNameFocusable = function(self, bFocusable)
  if self._wtTitleItem ~= nil then
    self._wtTitleItem:SetButtonFocusable(bFocusable)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 497-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetSelfBadgeImgPath]
HeroCommonCardBase.SetSelfBadgeImgPath = function(self, heroIdStr, uiId)
  heroIdStr = tostring(heroIdStr)
  uiId = navId or UIName2ID.HeroCommonCardIcon
  local curAccessoryDatas = Server.HeroServer:GetUsedAccessory(heroIdStr, EHeroAccessroy.Badge)
  local curAccessoryItemDatas = {}
  for k, v in ipairs(curAccessoryDatas) do
    v.item.unlock_time = v.unlocked_timestamp
    table.insert(curAccessoryItemDatas, v.item)
  end
  self:SetBadgeImgPathByAccessoryDatas(curAccessoryItemDatas, uiId)
end

-- Original source @HeroCommonCardBase.lua, lines 512-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardInfoByAccessories]
HeroCommonCardBase.SetCardInfoByAccessories = function(self, accessories, heroId, inGame)
  loginfo("HeroCommonCardBase:SetCardInfoByAccessories")
  accessories = accessories or {}
  inGame = inGame or false
  local cardId = 0
  local card_level = 0
  local badgeAccessoryDatas = {}
  for key, accessory in pairs(accessories) do
    if accessory.prop_id ~= nil then
      loginfo("HeroCommonCardBase:SetCardInfoByAccessories, prop_id " .. accessory.prop_id, accessory.card_level)
    end
    if ItemHelperTool.GetSubTypeById(accessory.prop_id) == EHeroAccessroy.Card then
      cardId = accessory.prop_id
      card_level = accessory.card_level or 0
    elseif ItemHelperTool.GetSubTypeById(accessory.prop_id) == EHeroAccessroy.Badge then
      table.insert(badgeAccessoryDatas, accessory)
    end
  end
  self:SetCardImgPathByCardId(cardId)
  self:SetCardVideoByCardId(cardId)
  self:SetBadgeImgPathByAccessoryDatas(badgeAccessoryDatas)
  if 0 < card_level then
    self:SetTeamByCardId(heroId, cardId, inGame and card_level == 3 and 2 or card_level)
  else
    self:HideTeam()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 548-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetCardInfoByAccessories2]
HeroCommonCardBase.SetCardInfoByAccessories2 = function(self, accessories, heroId)
  loginfo("HeroCommonCardBase:SetCardInfoByAccessories2", heroId)
  accessories = accessories or {}
  local cardId = 0
  local card_level = 0
  local badgeAccessoryDatas = {}
  for key, accessory in pairs(accessories) do
    if ItemHelperTool.GetSubTypeById(accessory.item.prop_id) == EHeroAccessroy.Card then
      cardId = accessory.item.prop_id
      card_level = accessory.item.card_level or 0
      logerror("HeroCommonCardBase:SetCardInfoByAccessories2 ddh ", cardId, accessory.item.card_level)
    elseif ItemHelperTool.GetSubTypeById(accessory.item.prop_id) == EHeroAccessroy.Badge then
      table.insert(badgeAccessoryDatas, accessory.item)
    end
    accessory.item.unlock_time = accessory.unlocked_timestamp
  end
  self:SetCardImgPathByCardId(cardId)
  self:SetCardVideoByCardId(cardId)
  self:SetBadgeImgPathByAccessoryDatas(badgeAccessoryDatas)
  if card_level == 0 then
    local teamCardInfo = Server.EsportsServer:GetTeamCardInfoByCardID(cardId)
    card_level = teamCardInfo and teamCardInfo.level or 0
    logerror("HeroCommonCardBase:SetCardInfoByAccessories2 ddh 222 ", cardId, card_level)
  end
  if 0 < card_level then
    self:SetTeamByCardId(heroId, cardId, card_level)
  else
    self:HideTeam()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 597-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetBadgeImgPathByAccessoryDatas]
HeroCommonCardBase.SetBadgeImgPathByAccessoryDatas = function(self, curAccessoryDatas, uiId)
  loginfo("HeroCommonCardBase:SetBadgeImgPathByAccessoryDatas", uiId)
  if curAccessoryDatas then
    logtable(curAccessoryDatas, true)
  end
  uiId = navId or UIName2ID.HeroCommonCardIcon
  curAccessoryDatas = curAccessoryDatas or {}
  for k, widget in pairs(self._ListBadgeUI) do
    if widget and widget.Hidden then
      widget:Hidden()
    end
  end
  for k, v in ipairs(curAccessoryDatas) do
    local widget = self._ListBadgeUI[v.slot]
    if widget then
      widget:OnInitExtraData(v.prop_id, v.slot, v.unlock_time)
    end
  end
end

-- Original source @HeroCommonCardBase.lua, lines 631-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:InitBadgeInBadgeUI]
HeroCommonCardBase.InitBadgeInBadgeUI = function(self, heroIdStr)
  heroIdStr = tostring(heroIdStr)
  if IsHD() then
    self._heroIdStr = heroIdStr
  end
  local curAccessoryDatas = Server.HeroServer:GetUsedAccessory(heroIdStr, EHeroAccessroy.Badge)
  local uiId = UIName2ID.HeroCommonCardIcon
  for k, widget in pairs(self._ListBadgeUI) do
    widget:HitTestInvisible()
  end
  local bFindFirstEmptyBadgeSlot = false
  for _, eBadgeSlotType in ipairs(Module.Hero.Config.EBadgeSlotType) do
    local badgeId
    for k, v in ipairs(curAccessoryDatas) do
      if v.item.slot == eBadgeSlotType then
        badgeId = v.item.prop_id
      end
    end
    local widget = self._ListBadgeUI[eBadgeSlotType]
    if widget then
      widget:OnInitExtraData(badgeId, eBadgeSlotType)
      widget:EnableEquip()
      if IsHD() and badgeId == nil and not bFindFirstEmptyBadgeSlot then
        Module.Hero.Field:SetFirstEmptyBadgeSlot(widget)
        bFindFirstEmptyBadgeSlot = true
      end
    end
  end
  if IsHD() and not bFindFirstEmptyBadgeSlot then
    Module.Hero.Field:SetFirstEmptyBadgeSlot(nil)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 675-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:ResetCard]
HeroCommonCardBase.ResetCard = function(self)
  if self._wtCardImage then
    self._wtCardImage:AsyncSetImagePath(Module.Hero.Config.DefaultCardPath)
  end
  self._wtTitleItem:ResetCard()
  if self._ListBadgeUI then
    for k, widget in pairs(self._ListBadgeUI) do
      if widget and widget.Hidden then
        widget:Hidden()
      end
    end
  end
end

-- Original source @HeroCommonCardBase.lua, lines 695-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_PlayCardFadeInAnimation]
HeroCommonCardBase.Imp_PlayCardFadeInAnimation = function(self)
  loginfo("HeroCommonCardBase:Imp_PlayCardFadeInAnimation")
  if IsHD() then
    self:PlayWidgetAnim(self.WBP_Common_CardS2_in)
  else
    self:PlayWidgetAnim(self.WBP_Common_CardS2_in_1)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 704-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_PlayCardFadeOutAnimation]
HeroCommonCardBase.Imp_PlayCardFadeOutAnimation = function(self)
  loginfo("HeroCommonCardBase:Imp_PlayCardFadeOutAnimation")
  self:PlayWidgetAnim(self.WBP_Common_CardS2_out)
end

-- Original source @HeroCommonCardBase.lua, lines 709-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetCardInfoByPlayerState]
HeroCommonCardBase.Imp_SetCardInfoByPlayerState__L709_764 = function(self, playerState)
  self:ResetCard()
  if not self._wtCardImage then
    logerror("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, lua no Ctor!")
    return
  end
  if isvalid(playerState) then
    self:SetPlayerName(playerState:GetPlayerNameOverride())
    local AccessoryItemsArr = playerState:GetCurHeroAccessoryItems()
    loginfo("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, HeroID " .. playerState.HeroID .. " get " .. #AccessoryItemsArr .. " accessory items")
    self:SetCardInfoByAccessories(AccessoryItemsArr, playerState.HeroID, true)
    local PlayerTitleInfo = playerState:GetCurPlayerTitleInfo()
    loginfo("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, titleId " .. PlayerTitleInfo.PlayerTitle)
    self:UpdateTitleInfo(nil, PlayerTitleInfo.PlayerTitle, PlayerTitleInfo.RankAdcode, PlayerTitleInfo.RankNo, PlayerTitleInfo.BattlePassLevel)
    self:SetHonorMark(PlayerTitleInfo.HonorMark)
    self.teamIdentity = playerState:GetTeamIdentity()
    self.bIsCampmate = false
    local localPlayerState = GetInGameController():GetPlayerState()
    if localPlayerState then
      local localCamp = localPlayerState:GetCamp()
      local thisCamp = playerState:GetCamp()
      if localCamp == thisCamp then
        self.bIsCampmate = true
      end
    end
    loginfo("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, teamIdentity " .. self.teamIdentity)
    self:SetMPIdentityIcon(self.teamIdentity, self.bIsCampmate, false)
    self:SetInitStatus()
    local bIsAI = playerState.bIsABot
    if IsConsole() then
      local platID = playerState:GetPlatformID()
      logerror("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, platID", platID)
      self:SetPlayerPlatformIDType(platID, bIsAI)
      if not Server.AccountServer:IsCrossPlat() then
        logerror("HeroCommonCardBase:Imp_SetCardInfoByPlayerState, not crossplat")
        self:SetPlayerPlatformIDType(nil)
      end
    end
  end
end

-- Original source @HeroCommonCardBase.lua, lines 766-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_ShowOrHideHonorMark]
HeroCommonCardBase.Imp_ShowOrHideHonorMark = function(self, bVisible)
  if bVisible then
    self._wtHonorMark:SelfHitTestInvisible()
  else
    self._wtHonorMark:Collapsed()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 774-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_CppHidePlatIcon]
HeroCommonCardBase.Imp_CppHidePlatIcon = function(self)
  self:SetPlayerPlatformIDType(nil)
end

-- Original source @HeroCommonCardBase.lua, lines 778-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetCardInfoPlayerName]
HeroCommonCardBase.Imp_SetCardInfoPlayerName = function(self, playerName)
  self:SetPlayerName(playerName)
end

-- Original source @HeroCommonCardBase.lua, lines 782-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_OnHovered]
HeroCommonCardBase.OnHovered = function(self)
  self:PlayWidgetAnim(self.WBP_Common_CardS2_HoverAni)
end

-- Original source @HeroCommonCardBase.lua, lines 786-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_OnUnHovered]
HeroCommonCardBase.OnUnHovered = function(self)
  self:StopWidgetAnim(self.WBP_Common_CardS2_HoverAni)
end

-- Original source @HeroCommonCardBase.lua, lines 791-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:UpdateFirstEmptySlot]
HeroCommonCardBase.UpdateFirstEmptySlot = function(self)
  if not IsHD() then
    return
  end
  if not self._heroIdStr then
    return
  end
  local curAccessoryDatas = Server.HeroServer:GetUsedAccessory(self._heroIdStr, EHeroAccessroy.Badge)
  local bFindFirstEmptyBadgeSlot = false
  for _, eBadgeSlotType in ipairs(Module.Hero.Config.EBadgeSlotType) do
    local badgeId
    for k, v in ipairs(curAccessoryDatas) do
      if v.item.slot == eBadgeSlotType then
        badgeId = v.item.prop_id
      end
    end
    local widget = self._ListBadgeUI[eBadgeSlotType]
    if widget and badgeId == nil and not bFindFirstEmptyBadgeSlot then
      Module.Hero.Field:SetFirstEmptyBadgeSlot(widget)
      bFindFirstEmptyBadgeSlot = true
    end
  end
  if not bFindFirstEmptyBadgeSlot then
    Module.Hero.Field:SetFirstEmptyBadgeSlot(nil)
  end
end

-- Original source @HeroCommonCardBase.lua, lines 824-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetSlotReadyEquipBadge]
HeroCommonCardBase.SetSlotReadyEquipBadge = function(self, bReady)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i].bReadyEquipBadge = bReady
  end
end

-- Original source @HeroCommonCardBase.lua, lines 833-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:RemoveBadgeTipsEvent]
HeroCommonCardBase.RemoveBadgeTipsEvent = function(self)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i]:RemoveBadgeTipsEvent()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 840-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_CppCloseBadgeTips]
HeroCommonCardBase.Imp_CppCloseBadgeTips = function(self)
  self:CloseBadgeTips()
end

-- Original source @HeroCommonCardBase.lua, lines 844-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:CloseBadgeTips]
HeroCommonCardBase.CloseBadgeTips = function(self)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i]:CloseBadgeTips()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 851-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:DisableBadgeInteraction]
HeroCommonCardBase.DisableBadgeInteraction = function(self)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i]:HitTestInvisible()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 858-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_CppHideideBadge]
HeroCommonCardBase.Imp_CppHideideBadge = function(self)
  self:SetBadgeInVisible()
end

-- Original source @HeroCommonCardBase.lua, lines 862-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetBadgeInVisible]
HeroCommonCardBase.SetBadgeInVisible = function(self)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i]:Hidden()
  end
  self:CloseBadgeTips()
end

-- Original source @HeroCommonCardBase.lua, lines 869-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_CppShowBadge]
HeroCommonCardBase.Imp_CppShowBadge = function(self)
  self:SetBadgeVisible()
end

-- Original source @HeroCommonCardBase.lua, lines 873-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetBadgeVisible]
HeroCommonCardBase.SetBadgeVisible = function(self)
  for i = 0, #self._ListBadgeUI do
    self._ListBadgeUI[i]:SelfHitTestInvisible()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 879-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_ShowMPIdentityIcon]
HeroCommonCardBase.Imp_ShowMPIdentityIcon = function(self, bShow)
  if bShow and self.teamIdentity ~= nil and self.bIsCampmate ~= nil then
    self:SetMPIdentityIcon(self.teamIdentity, self.bIsCampmate, true)
  else
    self._wtIdentityIcon:Collapsed()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 887-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetGameState]
HeroCommonCardBase.SetGameState = function(self, gameStatusType, resultType)
  if not (self._wtGameStateTB and self._wtIdxTB) or not self._wtIdxImg then
    return
  end
  self._wtIdxTB:Collapsed()
  self._wtIdxImg:Collapsed()
  if gameStatusType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypePlaying then
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeStillInGameTXT)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C002")
  elseif gameStatusType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame then
    if resultType == EGspPlayerResultType.kGspPlayerResultEscaped then
      self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeSuccessTXT)
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C005")
    elseif resultType == EGspPlayerResultType.kGspPlayerResultKilled then
      self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeFailTXT)
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C004")
    else
      self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeMissingTXT)
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C003")
    end
  else
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.QuitGame)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C003")
  end
end

-- Original source @HeroCommonCardBase.lua, lines 915-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetSOLTeammatesIndexAndState]
HeroCommonCardBase.Imp_SetSOLTeammatesIndexAndState = function(self, bIsLocal, index, stateType)
  self:SetType(2)
  if not (self._wtGameStateTB and self._wtIdxTB) or not self._wtIdxImg then
    return
  end
  self._wtIdxTB:SelfHitTestInvisible()
  self._wtIdxImg:SelfHitTestInvisible()
  self._wtIdxTB:SetText(index)
  local color = UDFMGameplayBlueprintHelper.GetCharacterIconColor(self, index - 1, bIsLocal)
  if color then
    self._wtIdxTB:SetColorAndOpacity(FSlateColor(color))
  end
  if stateType == 0 then
    self._wtGameStateTB:Collapsed()
  elseif stateType == 1 then
    self._wtGameStateTB:SelfHitTestInvisible()
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeSuccessTXT)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C005")
  elseif stateType == 2 then
    self._wtGameStateTB:SelfHitTestInvisible()
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.EscapeFailTXT)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C004")
  elseif stateType == 3 then
    self._wtGameStateTB:SelfHitTestInvisible()
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.QuitGame)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C003")
  end
end

-- Original source @HeroCommonCardBase.lua, lines 945-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetMPQuit]
HeroCommonCardBase.SetMPQuit = function(self, bQuit)
  if not (self._wtGameStateTB and self._wtIdxTB) or not self._wtIdxImg then
    return
  end
  self._wtIdxTB:Collapsed()
  self._wtIdxImg:Collapsed()
  if bQuit then
    self._wtGameStateTB:SelfHitTestInvisible()
    self._wtGameStateTB:SetText(Module.Settlement.Config.Loc.QuitGame)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtGameStateTB, "C003")
  else
    self._wtGameStateTB:Collapsed()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 961-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_SetCarryOutProfitPrice]
HeroCommonCardBase.SetCarryOutProfitPrice = function(self, price)
  if not self._wtCarryOutProfitPriceTB then
    return
  end
  self._wtCarryOutProfitPriceTB:SetText(price)
end

-- Original source @HeroCommonCardBase.lua, lines 969-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_SetKillCount]
HeroCommonCardBase.SetKillCount = function(self, kill)
  if not self._wtKillCountTB then
    return
  end
  self._wtKillCountTB:SetText(kill)
  loginfo("HeroCommonCardBase _SetKillCount ", kill)
end

-- Original source @HeroCommonCardBase.lua, lines 978-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_SetRescueCount]
HeroCommonCardBase.SetRescueCount = function(self, rescueCount)
  if not self._wtRescueCountTB then
    return
  end
  self._wtRescueCountTB:SetText(rescueCount)
end

-- Original source @HeroCommonCardBase.lua, lines 986-992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:_SetResurgenceCount]
HeroCommonCardBase.SetResurgenceCount = function(self, resurgenceCount)
  if not self._wtResurgenceCountTB then
    return
  end
  self._wtResurgenceCountTB:SetText(resurgenceCount)
end

-- Original source @HeroCommonCardBase.lua, lines 994-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:Imp_SetStatistics]
HeroCommonCardBase.Imp_SetStatistics = function(self, Stat1, Stat2, Stat3, Stat4)
  loginfo("HeroCommonCardBase Imp_SetStatistics", Stat1, Stat2, Stat3, Stat4)
  self:_SetCarryOutProfitPrice(Stat1)
  self:_SetKillCount(Stat2)
  self:_SetRescueCount(Stat3)
  self:_SetResurgenceCount(Stat4)
end

-- Original source @HeroCommonCardBase.lua, lines 1003-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:UpdateTitleInfo]
HeroCommonCardBase.UpdateTitleInfo = function(self, playerName, titleId, adCode, ranking, battlePassLevel)
  loginfo("HeroCommonCardBase:UpdateTitleInfo(playerName, titleId, adCode, ranking,battlePassLevel)", playerName, titleId, adCode, ranking, battlePassLevel)
  self._wtTitleItem:UpdateInfo(playerName, titleId, adCode, ranking, battlePassLevel)
end

-- Original source @HeroCommonCardBase.lua, lines 1009-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:GetBadgeSlotByIndex]
HeroCommonCardBase.GetBadgeSlotByIndex = function(self, index)
  return self._ListBadgeUI[index]
end

-- Original source @HeroCommonCardBase.lua, lines 1013-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetHonorMark]
HeroCommonCardBase.SetHonorMark = function(self, honorMarkId)
  self._wtHonorMark:Collapsed()
end

-- Original source @HeroCommonCardBase.lua, lines 1038-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:SetTeam]
HeroCommonCardBase.SetTeam = function(self, heroId, teamId, bgStage)
  loginfo("HeroCommonCardBase:SetTeam", heroId, teamId, bgStage)
  if not self._wtTeamCardSlot then
    logerror("HeroCommonCardBase:SetTeam, _wtTeamCardSlot is nil!")
    return
  end
  self._wtTeamCardSlot:SelfHitTestInvisible()
  if self._wtCardImage then
    self._wtCardImage:Collapsed()
  end
  self:StopCardVideo()
  local uiID = UIName2ID.HeroCardTeamComponent

  local function fSetInfo()
    if iscppvalid(self._teamWidget) then
      self._teamWidget:SetInfo(heroId, teamId, bgStage - 1)
      if 3 <= bgStage then
        self._wtTeamFxPanel:SelfHitTestInvisible()
      else
        self._wtTeamFxPanel:Collapsed()
      end
    end
  end

  if not iscppvalid(self._teamWidget) then
    local function fLoadFinCallback()
      local uiIns = Facade.UIManager:AddSubUI(self, uiID, self._wtTeamCardSlot)
      
      if uiIns then
        self._teamWidget = getfromweak(uiIns)
        self._wtTeamCardSlot:ClearChildren()
        self._wtTeamCardSlot:AddChild(self._teamWidget)
      else
        logerror("HeroCommonCardBase:SetTeam, AddSubUI HeroCardTeamComponent failed!")
        return
      end
      fSetInfo()
    end
    
    if Facade.UIManager:CheckUIHasBeenLoaded(uiID) then
      fLoadFinCallback()
    else
      Facade.UIManager:AsyncLoadUIResOnly(uiID, fLoadFinCallback, nil)
    end
  else
    fSetInfo()
  end
end

-- Original source @HeroCommonCardBase.lua, lines 1095-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroCommonCard.HeroCommonCardBase][string:HideTeam]
HeroCommonCardBase.HideTeam = function(self)
  loginfo("HeroCommonCardBase:HideTeam")
  self._wtTeamCardSlot:Collapsed()
  self._wtCardImage:SelfHitTestInvisible()
  self._wtTeamFxPanel:Collapsed()
  self:ResumeCardVideo()
end

return HeroCommonCardBase
