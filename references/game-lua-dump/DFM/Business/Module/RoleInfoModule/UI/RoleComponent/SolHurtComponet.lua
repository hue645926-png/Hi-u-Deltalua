-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet
-- Debug sources: @SolHurtComponet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SolHurtComponet = {}

-- Original source @SolHurtComponet.lua, lines 18-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:Ctor]
SolHurtComponet.Ctor = function(self)
  self._wtPlayerName = self:Wnd("wtPlayerName", UITextBlock)
  self._wtAttackDistance = self:Wnd("wtAttackDistance", UIWidgetBase)
  self._wtAttackItemName = self:Wnd("wtAttackItemName", UITextBlock)
  self._wtFourthLineTxt = self:Wnd("wtDamageFalloff", UITextBlock)
  self._wtArmorItemName = self:Wnd("wtArmorItemName", UITextBlock)
  self._wtHeroTypeIcon = self:Wnd("wtHeroTypeIcon", UIImage)
  self._wtDetailHealth = self:Wnd("wtDetailHealth", UIWidgetBase)
  self._wtDamageText = self._wtDetailHealth:Wnd("DamageTxt", UITextBlock)
  self._wtHelmetPanel = self._wtDetailHealth:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtHelmetHurt = self._wtDetailHealth:Wnd("DamageTxt_1", UITextBlock)
  self._wtBreastPlatePanel = self._wtDetailHealth:Wnd("DFHorizontalBox", UIWidgetBase)
  self._wtBreastPlateHurt = self._wtDetailHealth:Wnd("DamageTxt_2", UITextBlock)
  self._wtKillCompIcon = self:Wnd("WBP_SlotCompIconImage", UIWidgetBase)
  self._wtItemIcon = self._wtKillCompIcon:Wnd("wtMainIcon", UIImage)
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

-- Original source @SolHurtComponet.lua, lines 54-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:OnOpen]
SolHurtComponet.OnOpen = function(self)
end

-- Original source @SolHurtComponet.lua, lines 57-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:OnInitExtraData]
SolHurtComponet.OnInitExtraData = function(self, hurtInfo, isAI)
  local Loc = Module.RoleInfo.Config.Loc
  self._hurtInfo = hurtInfo
  self._isAI = isAI or false
  self._characterParts = self._hurtInfo.character_parts
  self._wtPlayerName:SetText(self._hurtInfo.maker_player_name)
  if self._hurtInfo.distance > 0 then
    self._wtAttackDistance:Visible()
    self._wtAttackDistance:SetText(string.format(Loc.AttackDistance, math.floor(self._hurtInfo.distance / 100, 1)))
  else
    self._wtAttackDistance:Collapsed()
  end
  if 0 < self._hurtInfo.hp_damage then
    self._wtDamageText:Visible()
    self._wtDamageText:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(self._hurtInfo.hp_damage)))
  else
    self._wtDamageText:Collapsed()
  end
  self._wtBreastPlatePanel:Collapsed()
  self._wtHelmetPanel:Collapsed()
  if 0 < hurtInfo.taker_hero_id then
    local expertIcon = HeroHelperTool.GetHeroExpertIcon(hurtInfo.taker_hero_id)
    self._wtHeroTypeIcon:AsyncSetImagePath(expertIcon, false)
  else
    self._wtHeroTypeIcon:Collapsed()
  end
  self:SetDamageBodyPart()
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
  local armorItemId = self._hurtInfo.armor_item_id
  if 0 < armorItemId then
    local levelName = ""
    local ArmorName = ItemConfigTool.GetItemName(armorItemId)
    local NewItem = ItemBase:New(armorItemId)
    local itemFeature = NewItem:GetFeature()
    local ArmorLevel = 0
    local armorDamage = self._hurtInfo.armor_damage
    local armorHealth = self._hurtInfo.armor_health
    local armorHealthMax = self._hurtInfo.armor_health_max
    if itemFeature:IsHelmet() then
      local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(armorItemId)
      ArmorLevel = HelmetFunctionRow.ArmorLevel
      levelName = string.format(Loc.LevelStr, ArmorLevel) .. ArmorName
      self._wtHelmetPanel:Visible()
      self._wtBreastPlatePanel:Collapsed()
      self._wtHelmetHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(armorDamage)))
      self:SetArmorItemName(armorDamage, levelName, armorHealth, armorHealthMax)
    elseif itemFeature:IsBreastPlate() then
      local BodyArmorRow = UBodyArmorMgr.Get():GetRow(armorItemId)
      ArmorLevel = BodyArmorRow.ArmorLevel
      levelName = string.format(Loc.LevelStr, ArmorLevel) .. ArmorName
      self._wtHelmetPanel:Collapsed()
      self._wtBreastPlatePanel:Visible()
      self._wtBreastPlateHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(armorDamage)))
      self:SetArmorItemName(armorDamage, levelName, armorHealth, armorHealthMax)
    else
      self._wtArmorItemName:SetText(string.format(Loc.AmmoItemNameText, ArmorName))
    end
  else
    self._wtArmorItemName:Collapsed()
  end
  self:SetPenetrationInfo()
  if IsConsole() then
    logerror("SolHurtComponet:OnInitExtraData", self._hurtInfo.maker_player_name, self._hurtInfo.maker_player_uin, "isAI:", self._isAI, self._hurtInfo.maker_player_plat)
    if self._hurtInfo.maker_player_plat then
      local platIconPath = Module.Friend:GetPlatformIconPath(self._hurtInfo.maker_player_plat)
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
    end
    if Server.RoleInfoServer:IsCrossPlayDisabled() then
      self._wtPlatformIcon:Collapsed()
    end
  end
  if IsPS5Family() and not isBot and self._hurtInfo.maker_player_plat == PlatIDType.Plat_Playstation then
    local function callback(onlineID)
      self._wtPlayerName:SetText(onlineID)
    end
    
    Module.Social:AsyncGetPS5OnlineIdByUID(self._hurtInfo.maker_player_uin, callback, self)
  end
end

-- Original source @SolHurtComponet.lua, lines 196-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:SetArmorItemName]
SolHurtComponet.SetArmorItemName = function(self, armorDamage, levelName, armorHealth, armorHealthMax)
  local Loc = Module.RoleInfo.Config.Loc
  if armorDamage <= 0 then
    self._wtArmorItemName:SetText(string.format(Loc.AmmoItemNameText, levelName))
  elseif 0 < armorHealthMax then
    self._wtArmorItemName:SetText(string.format(Loc.AmmoItemDataText, levelName, RoleInfoLogic.DamageNumber(armorHealth), RoleInfoLogic.DamageNumber(armorHealthMax), RoleInfoLogic.DamageNumber(-armorDamage)))
  else
    self._wtArmorItemName:SetText(string.format(Loc.AmmoItemHurtText, levelName, RoleInfoLogic.DamageNumber(-armorDamage)))
  end
end

-- Original source @SolHurtComponet.lua, lines 213-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:SetDamageBodyPart]
SolHurtComponet.SetDamageBodyPart = function(self)
  for _, wtPartImg in pairs(self.wtPartImgs) do
    wtPartImg:Collapsed()
  end
  for _, Part in pairs(self._characterParts) do
    if self.wtPartImgs[Part] then
      self.wtPartImgs[Part]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @SolHurtComponet.lua, lines 225-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:RefreshWithOthers]
SolHurtComponet.RefreshWithOthers = function(self)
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
end

-- Original source @SolHurtComponet.lua, lines 266-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:OnSelectClick]
SolHurtComponet.OnSelectClick = function(self)
  self._isSelect = not self._isSelect
  self:SetSelected(self._isSelect)
end

-- Original source @SolHurtComponet.lua, lines 271-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolHurtComponet][string:SetPenetrationInfo]
SolHurtComponet.SetPenetrationInfo = function(self)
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

return SolHurtComponet
