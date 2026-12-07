-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet
-- Debug sources: @SolAttackComponet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SolAttackComponet = {}

-- Original source @SolAttackComponet.lua, lines 17-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:Ctor]
SolAttackComponet.Ctor = function(self)
  self._wtPlayerName = self:Wnd("AttackerTitleTxt", UITextBlock)
  self._wtAttackDistance = self:Wnd("wtAttackDistance", UIWidgetBase)
  self._wtAttackItemName = self:Wnd("wtAttackItemName", UITextBlock)
  self._wtArmorItemName = self:Wnd("wtArmorItemName", UITextBlock)
  self._wtFourthLineTxt = self:Wnd("wtDamageFalloff", UITextBlock)
  self._wtHeroTypeIcon = self:Wnd("wtHeroTypeIcon", UIImage)
  self._wtHurtBar = self:Wnd("RadialImage_HealthBar_Remnants", UIWidgetBase)
  self._wtHurtHealthBar = self:Wnd("RadialImage_HealthBar", UIWidgetBase)
  self._wtStripeHealthBar = self:Wnd("ProgressBar_Stripe", UIWidgetBase)
  self._wtHealthValue = self:Wnd("Text_HealthValue", UITextBlock)
  self._wtKillCompIcon = self:Wnd("WBP_SlotCompIconImage", UIWidgetBase)
  self._wtItemIcon = self._wtKillCompIcon:Wnd("wtMainIcon", UIImage)
  self._wtDetailHealth = self:Wnd("wtDetailHealth", UIWidgetBase)
  self._wtDamageText = self._wtDetailHealth:Wnd("DamageTxt", UITextBlock)
  self._wtHelmetPanel = self._wtDetailHealth:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtHelmetHurt = self._wtDetailHealth:Wnd("DamageTxt_1", UITextBlock)
  self._wtBreastPlatePanel = self._wtDetailHealth:Wnd("DFHorizontalBox", UIWidgetBase)
  self._wtBreastPlateHurt = self._wtDetailHealth:Wnd("DamageTxt_2", UITextBlock)
  self.wtPartImgs = {}
  self.wtPartImgs[ECharacterPart.Head] = self._wtDetailHealth.HeadImg
  self.wtPartImgs[ECharacterPart.Thorax] = self._wtDetailHealth.ThroaxImg
  self.wtPartImgs[ECharacterPart.Abdomen] = self._wtDetailHealth.AbdomenImg
  self.wtPartImgs[ECharacterPart.LeftArm] = self._wtDetailHealth.LeftArmImg
  self.wtPartImgs[ECharacterPart.RightArm] = self._wtDetailHealth.RightArmImg
  self.wtPartImgs[ECharacterPart.LeftLeg] = self._wtDetailHealth.LeftLegImg
  self.wtPartImgs[ECharacterPart.RightLeg] = self._wtDetailHealth.RightLegImg
  self._wtSelectBtn = self:Wnd("DFButton_0", UIButton)
  self._wtSelectBtn:Event("OnClicked", self.OnSelectClick, self)
  self._isSelect = false
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
  end
end

-- Original source @SolAttackComponet.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:OnOpen]
SolAttackComponet.OnOpen = function(self)
end

-- Original source @SolAttackComponet.lua, lines 63-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:OnInitExtraData]
SolAttackComponet.OnInitExtraData = function(self, hurtInfo, isAI)
  local Loc = Module.RoleInfo.Config.Loc
  self._wtBreastPlatePanel:Collapsed()
  self._wtHelmetPanel:Collapsed()
  self._hurtInfo = hurtInfo
  self._isAI = isAI or false
  self._characterParts = self._hurtInfo.character_parts
  self._wtPlayerName:SetText(self._hurtInfo.maker_player_name)
  if self._hurtInfo.distance > 0 then
    self._wtAttackDistance:Visible()
    self._wtAttackDistance:SetText(string.format(Module.RoleInfo.Config.Loc.AttackDistance, math.floor(self._hurtInfo.distance / 100, 1)))
  else
    self._wtAttackDistance:Collapsed()
  end
  if 0 < self._hurtInfo.hp_damage then
    self._wtDamageText:Visible()
    self._wtDamageText:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(self._hurtInfo.hp_damage)))
  else
    self._wtDamageText:Collapsed()
  end
  self:SetDamageBodyPart()
  logerror("SolAttackComponet:OnInitExtraData", hurtInfo.maker_player_name, hurtInfo.maker_player_uin, "isAI:", self._isAI)
  if self._isAI then
    self._wtHeroTypeIcon:Collapsed()
  else
    local expertIcon = HeroHelperTool.GetHeroExpertIcon(hurtInfo.taker_hero_id)
    self._wtHeroTypeIcon:AsyncSetImagePath(expertIcon, false)
  end
  local attackStr = self._hurtInfo.bAttacker and Loc.DeathDamageInfoDetail_AttackStr02 or Loc.DeathDamageInfoDetail_AttackStr01
  if 0 < self._hurtInfo.weapon_id then
    local WeaponName = ItemConfigTool.GetItemName(self._hurtInfo.weapon_id)
    local MainType = ItemHelperTool.GetSubTypeById(self._hurtInfo.weapon_id)
    if MainType == ItemConfig.EWeaponItemType.Melee then
      self._wtAttackItemName:SetText(attackStr .. Loc.DeathDamageInfoDetail_Melee)
    elseif 0 < self._hurtInfo.ammo_id then
      local AmmoName = ItemConfigTool.GetItemName(self._hurtInfo.ammo_id)
      local AmmoDataRow = UAmmoDataManager:Get():GetRow(self._hurtInfo.ammo_id)
      local AmmoLevel = AmmoDataRow.PenetrateLevel
      local SecondLineStr = StringUtil.PluralTextFormat(Loc.DeathDamageInfoDetail_EmemyAmmo, {
        AmmoLevel = AmmoLevel,
        AmmoName = AmmoName,
        WeaponName = WeaponName
      })
      self._wtAttackItemName:SetText(attackStr .. SecondLineStr)
    else
      self._wtAttackItemName:SetText(attackStr .. WeaponName)
    end
  else
    self:RefreshWithOthers()
  end
  if 0 < self._hurtInfo.armor_item_id then
    local ArmorName = ItemConfigTool.GetItemName(self._hurtInfo.armor_item_id)
    local NewItem = ItemBase:New(self._hurtInfo.armor_item_id)
    local ArmorLevel = 0
    local itemFeature = NewItem:GetFeature()
    if itemFeature:IsHelmet() then
      self._wtHelmetPanel:Visible()
      self._wtBreastPlatePanel:Collapsed()
      self._wtHelmetHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(self._hurtInfo.armor_damage)))
      local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(self._hurtInfo.armor_item_id)
      ArmorLevel = HelmetFunctionRow.ArmorLevel
    elseif itemFeature:IsBreastPlate() then
      self._wtHelmetPanel:Collapsed()
      self._wtBreastPlatePanel:Visible()
      self._wtBreastPlateHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(self._hurtInfo.armor_damage)))
      local BodyArmorRow = UBodyArmorMgr.Get():GetRow(self._hurtInfo.armor_item_id)
      ArmorLevel = BodyArmorRow.ArmorLevel
    end
    self._wtArmorItemName:SetText(string.format(Loc.AnmyAmmoItemNameText, string.format(Loc.LevelStr, ArmorLevel) .. ArmorName))
  else
    self._wtArmorItemName:Collapsed()
  end
  self._wtHealthValue:SetText(RoleInfoLogic.DamageNumber(hurtInfo.taker_health_after))
  self._wtHurtBar:SetPercent(hurtInfo.taker_health_percent)
  self._wtHurtHealthBar:SetPercent(hurtInfo.taker_health_percent - hurtInfo.hp_damage_percent)
  self:SetPenetrationInfo()
  if IsConsole() then
    logerror("SolAttackComponet:OnInitExtraData maker_player_plat", self._hurtInfo.maker_player_name, self._hurtInfo.maker_player_uin, self._hurtInfo.maker_player_plat)
    if self._hurtInfo.maker_player_plat and 0 < self._hurtInfo.maker_player_plat then
      local platIconPath = Module.Friend:GetPlatformIconPath(self._hurtInfo.maker_player_plat)
      if platIconPath then
        self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
        self._wtPlatformIcon:SelfHitTestInvisible()
      else
        self._wtPlatformIcon:Collapsed()
      end
    else
      self._wtPlatformIcon:Collapsed()
    end
  end
  if IsPS5Family() and not self._isAI then
    local function callback(onlineID)
      self._wtPlayerName:SetText(onlineID)
    end
    
    Module.Social:AsyncGetPS5OnlineIdByUID(self._hurtInfo.maker_player_uin, callback, self)
  end
end

-- Original source @SolAttackComponet.lua, lines 188-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:_RequestAndSetPlatform]
SolAttackComponet.RequestAndSetPlatform = function(self, playerId)
  if IsConsole() then
    local req = pb.CSAccountGetPlayerProfileReq:New()
    req.player_id = playerId
    req.client_flag = 0
    req:Request(function(res)
      if not self:IsValid() then
        return
      end
      local platIconPath = Module.Friend:GetPlatformIconPath(res.plat_id)
      if not platIconPath and self._isAI then
        if Server.MatchServer:GetClientGroup() == 1 then
          platIconPath = Module.Friend:GetPlatformIconPath(PlatIDType.Plat_PC)
        else
          platIconPath = Module.Friend:GetGamepadIconPath()
        end
      end
      if platIconPath then
        self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
        self._wtPlatformIcon:SelfHitTestInvisible()
      else
        self._wtPlatformIcon:Collapsed()
      end
      if Server.RoleInfoServer:IsCrossPlayDisabled() then
        self._wtPlatformIcon:Collapsed()
      end
    end, {bEnableHighFrequency = true})
  end
end

-- Original source @SolAttackComponet.lua, lines 223-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:SetDamageBodyPart]
SolAttackComponet.SetDamageBodyPart = function(self)
  for _, wtPartImg in pairs(self.wtPartImgs) do
    wtPartImg:Collapsed()
  end
  for _, Part in pairs(self._characterParts) do
    if self.wtPartImgs[Part] then
      self.wtPartImgs[Part]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @SolAttackComponet.lua, lines 235-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:RefreshWithOthers]
SolAttackComponet.RefreshWithOthers = function(self)
  if self._hurtInfo.skill_id > 0 then
    local SkillConfig = USkillConfigUtils.GetSkillConfigDataRowBySkillID(self._hurtInfo.skill_id)
    if 0 < SkillConfig.SkillID then
      self._wtItemIcon:AsyncSetImagePath(SkillConfig.Icon)
      self._wtAttackItemName:SetText(string.format(Module.RoleInfo.Config.Loc.AttackWeaponItem, SkillConfig.Name))
    end
    return
  end
  if 0 < self._hurtInfo.buff_id then
    self._wtAttackDistance:Collapsed()
    local BuffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(self._hurtInfo.buff_id)
    if BuffEffectRow then
      local BuffName = BuffEffectRow.DisplayName
      if BuffEffectRow.DisplayName == "" then
        BuffName = string.format("（未配置）%s", BuffEffectRow.RowDescription)
      end
      if self._hurtInfo.maker_player_name ~= "" then
        self._wtAttackItemName:SetText(string.format(Module.RoleInfo.Config.Loc.AttackWeaponItem, BuffName))
      else
        self._wtPlayerName:SetText(BuffName)
        self._wtAttackItemName:Collapsed()
      end
    end
    return
  end
  if 0 < self._hurtInfo.attacker_value_id then
    self._wtAttackDistance:Collapsed()
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(self._hurtInfo.attacker_value_id)
    if self._hurtInfo.maker_player_name ~= "" then
      self._wtAttackItemName:SetText(string.format(Module.RoleInfo.Config.Loc.AttackWeaponItem, AttackValueData.DisplayName))
    else
      self._wtPlayerName:SetText(AttackValueData.DisplayName)
      self._wtAttackItemName:Collapsed()
    end
  end
  if self._hurtInfo.taker_max_health < self._hurtInfo.taker_base_max_health then
    self._wtStripeHealthBar:Visible()
    self._wtStripeHealthBar:SetPercent(self._hurtInfo.taker_base_max_health / (self._hurtInfo.taker_base_max_health - self._hurtInfo.taker_max_health))
  else
    self._wtStripeHealthBar:Collapsed()
  end
end

-- Original source @SolAttackComponet.lua, lines 284-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:OnSelectClick]
SolAttackComponet.OnSelectClick = function(self)
  self._isSelect = not self._isSelect
  self:SetSelected(self._isSelect)
end

-- Original source @SolAttackComponet.lua, lines 289-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolAttackComponet][string:SetPenetrationInfo]
SolAttackComponet.SetPenetrationInfo = function(self)
  if self._hurtInfo.is_penetrating_damage then
    local PenetrationStr = ""
    if self._hurtInfo.penetration_level_decrease > 0 then
      PenetrationStr = string.format(Module.RoleInfo.Config.Loc.PenetrationInfo, tonumber(self._hurtInfo.penetration_level_decrease))
    else
      PenetrationStr = Module.RoleInfo.Config.Loc.PenetrationInfoNodecrease
    end
    self._wtFourthLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtFourthLineTxt:SetText(PenetrationStr)
  else
    self._wtFourthLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return SolAttackComponet
