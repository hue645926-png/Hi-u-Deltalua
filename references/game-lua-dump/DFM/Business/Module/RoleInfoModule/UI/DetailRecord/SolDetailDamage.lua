-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage
-- Debug sources: @SolDetailDamage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SolDetailDamage = {}

-- Original source @SolDetailDamage.lua, lines 16-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:Ctor]
SolDetailDamage.Ctor = function(self)
  self._wtProtection_Head = self.HelmetImg
  self._wtProtection_Thorax = self.ArmorImg
  self._wtHelmetHurt = self:Wnd("wtHelmetHurt", UIWidgetBase)
  self._wtBreastPlateHurt = self:Wnd("wtBreastPlateHurt", UIWidgetBase)
  self._wtHurtListPanel = self:Wnd("wtHurtList", UIWidgetBase)
  self._wtFalldown = self:Wnd("DFCanvasPanel_86", UIWidgetBase)
  self._wtFalldownTxt = self:Wnd("DFTextBlock_52", UITextBlock)
  self._wtLBtn = self:Wnd("DFButton_SwitchLeft", UIButton)
  self._wtRBtn = self:Wnd("DFButton_SwitchRight", UIButton)
  self._wtLBtn:Event("OnClicked", self.OnBtnClicked, self)
  self._wtRBtn:Event("OnClicked", self.OnBtnClicked, self)
  if IsHD() then
    self._wtHurtScrollBox = self:Wnd("DFScrollBox_0", UIWidgetBase)
  end
  self._healthPartWidgetMap = {}
  self._healthPartWidgetMap[ECharacterPart.Head] = self.Healthy_Head
  self._healthPartWidgetMap[ECharacterPart.Thorax] = self.Healthy_Thorax
  self._healthPartWidgetMap[ECharacterPart.Abdomen] = self.Healthy_Abdomen
  self._healthPartWidgetMap[ECharacterPart.RightArm] = self.Healthy_RightArm
  self._healthPartWidgetMap[ECharacterPart.LeftArm] = self.Healthy_LeftArm
  self._healthPartWidgetMap[ECharacterPart.RightLeg] = self.Healthy_RightLeg
  self._healthPartWidgetMap[ECharacterPart.LeftLeg] = self.Healthy_LeftLeg
  self._wtHeadImage = self:Wnd("Healthy_Head", UIWidgetBase):Wnd("WBP_SettlementFeedback", UIImage):Wnd("TipsIcon", UIImage)
  self._wtHeadImage:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Armor_Icon_0102.HUD_Armor_Icon_0102'")
  self.ProtectPart = {}
  self.bShowFinal = true
end

-- Original source @SolDetailDamage.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnOpen]
SolDetailDamage.OnOpen = function(self)
  self._wtFalldownTxt:SetText(Module.RoleInfo.Config.Loc.FinallyFallDown)
end

-- Original source @SolDetailDamage.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnHideBegin]
SolDetailDamage.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @SolDetailDamage.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnHide]
SolDetailDamage.OnHide = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtHurtListPanel)
end

-- Original source @SolDetailDamage.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnInitExtraData]
SolDetailDamage.OnInitExtraData = function(self, key, matchInfo, solInfo, playerId)
  self.bShowFinal = true
  self._matchInfo = matchInfo
  self._matchMode = self._matchInfo.match_mode
  self._roomId = self._matchInfo.room_id
  Server.RoleInfoServer:GetSolRecordDamageData(playerId, self._matchInfo.room_id, CreateCallBack(self.RefreshDamagePanel, self))
end

-- Original source @SolDetailDamage.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnBtnClicked]
SolDetailDamage.OnBtnClicked = function(self)
  self.bShowFinal = not self.bShowFinal
  self:ShowDamagePanel()
end

-- Original source @SolDetailDamage.lua, lines 83-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:ShowDamagePanel]
SolDetailDamage.ShowDamagePanel = function(self)
  local deadInfo, hurtInfo
  if self.bShowFinal then
    deadInfo = self._deadInfo
    hurtInfo = self._hurtInfo
    self._wtFalldownTxt:SetText(Module.RoleInfo.Config.Loc.FinallyFallDown)
  else
    deadInfo = self._lastDeathInfo
    hurtInfo = self._lastHurtInfo
    self._wtFalldownTxt:SetText(Module.RoleInfo.Config.Loc.FirstFallDown)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHurtListPanel)
  for _, info in ipairs(hurtInfo) do
    if type(info.maker_player_name) == "string" then
      info.maker_player_name = UKismetLocalizationLibrary.Loc_GetTextFromBuffer(info.maker_player_name)
    end
    if type(info.taker_player_name) == "string" then
      info.taker_player_name = UKismetLocalizationLibrary.Loc_GetTextFromBuffer(info.taker_player_name)
    end
  end
  self._deadPartList = {
    deadInfo.damage_part
  }
  self._hurtHash = {}
  self._hurtPartList = {}
  if hurtInfo[1] then
    self._deadPartList = hurtInfo[1].character_parts
  end
  for _, info in ipairs(hurtInfo) do
    for _, parts in ipairs(info.character_parts) do
      self._hurtHash[parts] = 1
    end
  end
  for parts, _ in pairs(self._hurtHash) do
    table.insert(self._hurtPartList, parts)
  end
  self:InitBodyWidget(deadInfo)
  self:RefreshHitParts()
  self:RefreshHurtPanel()
  self:RefreshItemPrecent(deadInfo, hurtInfo)
  local solDeadlyComponetWeakIns
  if hurtInfo[1] then
    solDeadlyComponetWeakIns, _ = Facade.UIManager:AddSubUI(self, UIName2ID.SolDeadlyComponet, self._wtHurtListPanel, nil, deadInfo, hurtInfo[1], self._roomId)
  end
  if IsHD() then
    local bIsAI = isvalid(deadInfo) and deadInfo.maker_is_robot_ai
    self:_DisableGamepadInputs()
    self:_InitGamepadInputs(solDeadlyComponetWeakIns, bIsAI)
  end
  local num = #hurtInfo
  for index = 2, num do
    if hurtInfo[index] then
      local weakIns, instanceID
      if hurtInfo[index].bAttacker then
        local isAI = isvalid(deadInfo) and deadInfo.maker_is_ailab_ai
        weakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SolAttackComponet, self._wtHurtListPanel, nil, hurtInfo[index], isAI)
      else
        local isAI = isvalid(deadInfo) and deadInfo.maker_is_ailab_ai
        weakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SolHurtComponet, self._wtHurtListPanel, nil, hurtInfo[index], isAI)
      end
    end
  end
end

-- Original source @SolDetailDamage.lua, lines 157-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:RefreshDamagePanel]
SolDetailDamage.RefreshDamagePanel = function(self, ntfInfo)
  self._deadInfo = ntfInfo.death_detail_info
  self._hurtInfo = ntfInfo.hurt_detail_info
  self._lastDeathInfo = ntfInfo.last_death_detail_info
  self._lastHurtInfo = ntfInfo.last_hurt_detail_info
  self.bHasLastInfo = ntfInfo.has_last_death_info
  if self.bHasLastInfo then
    self._wtFalldown:Visible()
  else
    self._wtFalldown:Collapsed()
  end
  self:ShowDamagePanel()
end

-- Original source @SolDetailDamage.lua, lines 176-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:RefreshHurtPanel]
SolDetailDamage.RefreshHurtPanel = function(self)
  for _, widget in pairs(self._healthPartWidgetMap) do
    widget:Collapsed()
  end
  for _, part in ipairs(self._hurtPartList) do
    if self._healthPartWidgetMap[part] then
      self._healthPartWidgetMap[part]:Visible()
      self._healthPartWidgetMap[part]:BP_Set_Type(0)
    end
  end
  for _, part in ipairs(self._deadPartList) do
    if self._healthPartWidgetMap[part] then
      self._healthPartWidgetMap[part]:Visible()
      self._healthPartWidgetMap[part]:BP_Set_Type(1)
    end
  end
end

-- Original source @SolDetailDamage.lua, lines 194-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:RefreshItemPrecent]
SolDetailDamage.RefreshItemPrecent = function(self, deadInfo, hurtInfo)
  local HelmetArmorAfterDamage = deadInfo.helmet_health
  local BodyArmorAfterDamage = deadInfo.breastplate_health
  if 0 < #hurtInfo and 0 < hurtInfo[1].armor_item_id then
    local ArmorName = ItemConfigTool.GetItemName(hurtInfo[1].armor_item_id)
    local NewItem = ItemBase:New(hurtInfo[1].armor_item_id)
    local itemFeature = NewItem:GetFeature()
    if itemFeature:IsHelmet() then
      HelmetArmorAfterDamage = math.max(0, deadInfo.helmet_health - hurtInfo[1].armor_damage)
    elseif itemFeature:IsBreastPlate() then
      BodyArmorAfterDamage = math.max(0, deadInfo.breastplate_health - hurtInfo[1].armor_damage)
    end
  end
  self._wtHelmetHurt:SetValueText(tostring(RoleInfoLogic.DamageNumber(HelmetArmorAfterDamage)))
  self._wtBreastPlateHurt:SetValueText(tostring(RoleInfoLogic.DamageNumber(BodyArmorAfterDamage)))
  self._wtHelmetHurt:SetPercent(HelmetArmorAfterDamage / (deadInfo.helmet_health_max + 1.0E-6))
  self._wtBreastPlateHurt:SetPercent(BodyArmorAfterDamage / (deadInfo.breastplate_health_max + 1.0E-6))
  if 0 < deadInfo.helmet_item_id then
    if 0 < HelmetArmorAfterDamage then
      self._wtHelmetHurt:SetType(0)
    else
      self._wtHelmetHurt:SetType(1)
    end
  else
    self._wtHelmetHurt:SetType(2)
  end
  if 0 < deadInfo.breastplate_item_id then
    if 0 < BodyArmorAfterDamage then
      self._wtBreastPlateHurt:SetType(0)
    else
      self._wtBreastPlateHurt:SetType(1)
    end
  else
    self._wtBreastPlateHurt:SetType(2)
  end
end

-- Original source @SolDetailDamage.lua, lines 237-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:InitBodyWidget]
SolDetailDamage.InitBodyWidget = function(self, deadInfo)
  local HelmetInfo = ItemConfigTool.GetHelmetArmorFunctionById(deadInfo.helmet_item_id)
  local ArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(deadInfo.breastplate_item_id)
  if ArmorInfo and ArmorInfo.ItemId > 0 then
    local protectName = string.lower(ArmorInfo.ProtectionPart)
    self._wtProtection_Thorax:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local ProtectPart = {}
    local index = 0
    if protectName == "light" then
      index = 0
      table.insert(ProtectPart, ECharacterPart.Thorax)
    elseif protectName == "mid" then
      index = 1
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
    elseif protectName == "heavy" then
      index = 2
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
      table.insert(ProtectPart, ECharacterPart.LeftArm)
      table.insert(ProtectPart, ECharacterPart.RightArm)
    end
    self.ProtectPart = ProtectPart
    local path = FLuaHelper.SoftObjectPtrToString(self.BPArmorImages:Get(index))
    self._wtProtection_Thorax:AsyncSetImagePath(path, true)
  else
    self._wtProtection_Thorax:SetVisibility(ESlateVisibility.Collapsed)
  end
  if HelmetInfo and HelmetInfo.ItemId > 0 then
    table.insert(self.ProtectPart, ECharacterPart.Head)
    self._wtProtection_Head:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtProtection_Head:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SolDetailDamage.lua, lines 275-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:RefreshHitParts]
SolDetailDamage.RefreshHitParts = function(self)
  for key, value in pairs(self._healthPartWidgetMap) do
    value:Hide()
  end
  local bLastDamageTag = true
  self.bSetStyleMap = {}
  for part, value in pairs(self._hurtPartList) do
    if self._healthPartWidgetMap[part] then
      self._healthPartWidgetMap[part]:Show()
      self:SetHitPartStyle(value, bLastDamageTag)
      bLastDamageTag = bLastDamageTag and false
    end
  end
end

-- Original source @SolDetailDamage.lua, lines 292-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:SetHitPartStyle]
SolDetailDamage.SetHitPartStyle = function(self, part, bLastDamageTag)
  if self._healthPartWidgetMap[part] then
    self._healthPartWidgetMap[part]:SetStyle(bLastDamageTag)
  end
  if self.bSetStyleMap[part] == nil and part ~= ECharacterPart.None and self._healthPartWidgetMap[part] then
    if table.contains(self.ProtectPart, part) then
      self._healthPartWidgetMap[part]:SetProtected(true)
    else
      self._healthPartWidgetMap[part]:SetProtected(false)
    end
    self.bSetStyleMap[part] = true
  end
end

-- Original source @SolDetailDamage.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:OnClose]
SolDetailDamage.OnClose = function(self)
  self._healthPartWidgetMap = {}
end

-- Original source @SolDetailDamage.lua, lines 312-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:_InitGamepadInputs]
SolDetailDamage.InitGamepadInputs = function(self, weakIns, bIsAI)
  if not self:IsVisible() then
    return
  end
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self._wtHurtScrollBox, self, "Hittest")
    if self._navGroup then
      self._navGroup:AddNavWidgetToArray(self._wtHurtScrollBox)
      self._navGroup:SetScrollRecipient(self._wtHurtScrollBox)
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
  self:_RefreshGamepadSummaries(weakIns, bIsAI)
end

-- Original source @SolDetailDamage.lua, lines 329-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:_TryRegisterNavWidget]
SolDetailDamage.TryRegisterNavWidget = function(self, weakIns)
  local uiIns = getfromweak(weakIns)
  if uiIns and self._navGroup then
    self._navGroup:AddNavWidgetToArray(uiIns)
  end
end

-- Original source @SolDetailDamage.lua, lines 336-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:_DisableGamepadInputs]
SolDetailDamage.DisableGamepadInputs = function(self)
  if self._inputSummaries then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
    self._inputSummaries = nil
  end
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

-- Original source @SolDetailDamage.lua, lines 349-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.SolDetailDamage][string:_RefreshGamepadSummaries]
SolDetailDamage.RefreshGamepadSummaries = function(self, weakIns, bIsAI)
  self._inputSummaries = {
    {
      actionName = "Select_Gamepad",
      func = nil,
      caller = self,
      bOnlyUI = true
    }
  }
  local deadlyComponent = getfromweak(weakIns)
  local bShowReportBtn = isvalid(deadlyComponent) and not bIsAI
  if bShowReportBtn then
    table.insert(self._inputSummaries, {
      actionName = "Settlement_Report",
      func = deadlyComponent.OnReportBtnClick,
      caller = deadlyComponent
    })
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(self._inputSummaries, false, false)
end

return SolDetailDamage
