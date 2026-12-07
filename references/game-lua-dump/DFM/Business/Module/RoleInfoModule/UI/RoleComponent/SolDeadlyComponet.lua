-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet
-- Debug sources: @SolDeadlyComponet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SolDeadlyComponet = {}

-- Original source @SolDeadlyComponet.lua, lines 23-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:Ctor]
SolDeadlyComponet.Ctor = function(self)
  self._wtKillName = self:Wnd("KillerNameTxt", UITextBlock)
  self._wtAttackItemName = self:Wnd("wtAttackItemName", UITextBlock)
  self._wtArmorItemName = self:Wnd("wtArmorItemName", UITextBlock)
  self._wtHeroIcon = self:Wnd("wtHeroIcon", UIImage)
  self._wtHeroTypeIcon = self:Wnd("wtHeroTypeIcon", UIImage)
  self._wtFourthLineTxt = self:Wnd("FourthLineTxt", UITextBlock)
  self._wtPlayerId = self:Wnd("wtPlayerId", UITextBlock)
  self._wtKillCompIcon = self:Wnd("WBP_SlotCompIconImage", UIWidgetBase)
  self._wtItemIcon = self._wtKillCompIcon:Wnd("wtMainIcon", UIImage)
  self._wtDetailHealth = self:Wnd("wtDetailHealth", UIWidgetBase)
  self._wtDamageText = self._wtDetailHealth:Wnd("DamageTxt", UITextBlock)
  self._wtHelmetPanel = self._wtDetailHealth:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtHelmetHurt = self._wtDetailHealth:Wnd("DamageTxt_1", UITextBlock)
  self._wtBreastPlatePanel = self._wtDetailHealth:Wnd("DFHorizontalBox", UIWidgetBase)
  self._wtBreastPlateHurt = self._wtDetailHealth:Wnd("DamageTxt_2", UITextBlock)
  self._wtAccidentTxt = self:Wnd("AccidentTxt", UITextBlock)
  self.wtPartImgs = {}
  self.wtPartImgs[CharacterPart.Head] = self._wtDetailHealth.HeadImg
  self.wtPartImgs[CharacterPart.Thorax] = self._wtDetailHealth.ThroaxImg
  self.wtPartImgs[CharacterPart.Abdomen] = self._wtDetailHealth.AbdomenImg
  self.wtPartImgs[CharacterPart.LeftArm] = self._wtDetailHealth.LeftArmImg
  self.wtPartImgs[CharacterPart.RightArm] = self._wtDetailHealth.RightArmImg
  self.wtPartImgs[CharacterPart.LeftLeg] = self._wtDetailHealth.LeftLegImg
  self.wtPartImgs[CharacterPart.RightLeg] = self._wtDetailHealth.RightLegImg
  self._wtCopyCanvas = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._ReportBtn = self:Wnd("ReportBtn", UIButton)
  self._ReportBtn:Event("OnClicked", self.OnReportBtnClick, self)
  self._copyBtn = self:Wnd("DFButton_55", UIButton)
  self._copyBtn:Event("OnClicked", self.OnCopyBtnClicked, self)
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
  end
end

-- Original source @SolDeadlyComponet.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:OnOpen]
SolDeadlyComponet.OnOpen = function(self)
end

-- Original source @SolDeadlyComponet.lua, lines 68-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:OnCopyBtnClicked]
SolDeadlyComponet.OnCopyBtnClicked = function(self)
  if ULuaExtension.RoleInfoCopy2Clipboard then
    if self._playerId then
      ULuaExtension.RoleInfoCopy2Clipboard(self._EncryptionIdStr)
    end
    Module.CommonTips:ShowSimpleTip(Module.RoleInfo.Config.Loc.CopyTips)
  end
end

-- Original source @SolDeadlyComponet.lua, lines 77-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:OnInitExtraData]
SolDeadlyComponet.OnInitExtraData = function(self, deathInfo, hurtInfo, roomId)
  self._roomId = roomId
  self._deathInfo = deathInfo
  self._hurtInfo = hurtInfo
  self._playerId = hurtInfo.maker_player_uin
  self._nickName = hurtInfo.maker_player_name
  self._weaponInfo = deathInfo.last_weapon_info
  self._characterParts = hurtInfo.character_parts
  self._wtDamageText:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(hurtInfo.hp_damage)))
  self._wtBreastPlatePanel:Collapsed()
  self._wtHelmetPanel:Collapsed()
  local playerId = self._playerId
  if deathInfo.maker_is_ailab_ai then
    playerId = deathInfo.robot_id
  end
  self._EncryptionIdStr = Module.RoleInfo:GOpenIdEncryption(ULuautils.GetUInt64String(playerId))
  self._wtPlayerId:SetText(Module.RoleInfo.Config.Loc.PlayerId .. self._EncryptionIdStr)
  local Loc = Module.RoleInfo.Config.Loc
  if hurtInfo.weapon_id > 0 then
    local WeaponName = ItemConfigTool.GetItemName(hurtInfo.weapon_id)
    if 0 < hurtInfo.ammo_id then
      local AmmoName = ItemConfigTool.GetItemName(hurtInfo.ammo_id)
      self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponAmmoItem, WeaponName, AmmoName))
    else
      local subType = ItemHelperTool.GetSubTypeById(self._hurtInfo.weapon_id)
      if subType == ItemConfig.EWeaponItemType.Melee then
        self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponItem, WeaponName))
      elseif subType == ItemConfig.EWeaponItemType.EmptyHand then
        if 0 < self._hurtInfo.attacker_value_id then
          local AttackValueData = UAttackerValueDataManager:Get():GetRow(self._hurtInfo.attacker_value_id)
          self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponItem, AttackValueData.DisplayName))
        end
      else
        self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponItemAI, WeaponName, tostring(hurtInfo.attacker_level)))
      end
    end
  end
  self:SetPenetrationInfo()
  local recRowData = URecFunctionTableManager.Get():GetRow(self._weaponInfo.id)
  local bUseRuntimeIcon = true
  if recRowData and recRowData.RecFunctionId == self._weaponInfo.id then
    bUseRuntimeIcon = recRowData.IsUseRuntimeIcon
  end
  if 0 < self._hurtInfo.skill_id then
    self:RefreshWithSkill()
    self:SetType(0)
  elseif 0 < self._weaponInfo.id and bUseRuntimeIcon then
    local subType = ItemHelperTool.GetSubTypeById(self._weaponInfo.id)
    if subType == ItemConfig.EWeaponItemType.EmptyHand then
      if self._hurtInfo.attacker_value_id ~= 0 then
        local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(self._hurtInfo.attacker_value_id)
        if not string.isempty(IconPath.AssetPathName) then
          self._wtItemIcon:AsyncSetImagePath(IconPath)
        end
      end
    else
      local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(self._hurtInfo.AttackerValueId)
      if IconPath ~= FSoftObjectPath() then
        self._wtItemIcon:AsyncSetImageBySoftObjectPath(IconPath, true, true)
      else
        local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(self._weaponInfo)
        if weaponDesc then
          RuntimeIconTool.SetIconByDesc(weaponDesc, self._wtItemIcon, true)
        end
      end
    end
    self:SetType(0)
  elseif 0 < self._hurtInfo.buff_id then
    local BuffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(self._hurtInfo.buff_id)
    if self._playerId == 0 then
      self:SetType(1)
    else
      self:SetType(0)
    end
    if BuffEffectRow then
      local IconPath = FLuaHelper.SoftObjectPtrToString(BuffEffectRow.BuffIconPath)
      self._wtItemIcon:AsyncSetImagePath(IconPath, true)
      self._wtAccidentTxt:SetText(BuffEffectRow.DisplayName)
      self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponItem, BuffEffectRow.DisplayName))
    else
      self._wtItemIcon:AsyncSetImagePath(Module.RoleInfo.Config.MissKillerPath, true)
      self._wtAccidentTxt:SetText(Loc.OtherDeathSeason)
    end
  elseif 0 < self._hurtInfo.attacker_value_id then
    if self._playerId == 0 then
      self:SetType(1)
    else
      self:SetType(0)
    end
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(self._hurtInfo.attacker_value_id)
    local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(self._hurtInfo.attacker_value_id)
    self._wtItemIcon:AsyncSetImagePath(IconPath, true)
    self._wtAccidentTxt:SetText(AttackValueData.DisplayName)
    self._wtAttackItemName:SetText(string.format(Loc.AttackWeaponItem, AttackValueData.DisplayName))
  else
    self._wtItemIcon:AsyncSetImagePath(Module.RoleInfo.Config.MissKillerPath, true)
    self._wtAccidentTxt:SetText(Loc.OtherDeathSeason)
    self:SetType(1)
  end
  if 0 < hurtInfo.taker_hero_id then
    local expertIcon = HeroHelperTool.GetHeroExpertIcon(hurtInfo.taker_hero_id)
    self._wtHeroTypeIcon:AsyncSetImagePath(expertIcon, false)
  else
    self._wtHeroTypeIcon:Collapsed()
  end
  local heroIcon = HeroHelperTool.GetHeroIcon(hurtInfo.taker_hero_id)
  if 0 < hurtInfo.taker_hero_id then
    self._wtHeroIcon:AsyncSetImagePath(heroIcon, false)
  elseif string.isempty(hurtInfo.maker_player_pool_name) then
    local imagePath = UDFMAINameManager.GetHalfBodyImageByAINameText(hurtInfo.maker_player_name)
    self._wtHeroIcon:AsyncSetImagePath(imagePath, false)
  else
    local imagePath = UDFMAINameManager.GetHalfBodyImageByAIPoolName(hurtInfo.maker_player_pool_name)
    self._wtHeroIcon:AsyncSetImagePath(imagePath, false)
  end
  self:SetDamageBodyPart()
  self._wtKillName:SetText(self._nickName)
  local robotAi = deathInfo.maker_is_robot_ai
  self:ShowCopyBtn(robotAi)
  if IsConsole() then
    logerror("SolDeadlyComponet:OnInitExtraData", robotAi)
    if robotAi then
      self._wtPlatformIcon:Collapsed()
    else
      self:_RequestAndSetPlatform(self._playerId)
    end
  end
  if IsPS5Family() and not robotAi and hurtInfo.maker_player_plat and hurtInfo.maker_player_plat == PlatIDType.Plat_Playstation then
    local function callback(onlineID)
      self._nickName = onlineID
      
      self._wtKillName:SetText(onlineID)
    end
    
    Module.Social:AsyncGetPS5OnlineIdByUID(self._playerId, callback, self)
  end
  if robotAi or self._playerId == Server.AccountServer:GetPlayerId() then
    self._ReportBtn:Collapsed()
  else
    self._ReportBtn:Visible()
  end
  if 0 < hurtInfo.armor_item_id then
    local levelName = ""
    local ArmorName = ItemConfigTool.GetItemName(hurtInfo.armor_item_id)
    local NewItem = ItemBase:New(hurtInfo.armor_item_id)
    local itemFeature = NewItem:GetFeature()
    local ArmorLevel = 0
    local armorDamage = self._hurtInfo.armor_damage
    if itemFeature:IsHelmet() then
      local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(self._hurtInfo.armor_item_id)
      ArmorLevel = HelmetFunctionRow.ArmorLevel
      levelName = string.format(Loc.LevelStr, ArmorLevel) .. ArmorName
      self._wtHelmetPanel:Visible()
      self._wtBreastPlatePanel:Collapsed()
      self._wtHelmetHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(armorDamage)))
      if armorDamage <= 0 then
        self._wtArmorItemName:SetText(string.format(Loc.AmmoItemDataNoArmorText, levelName, RoleInfoLogic.DamageNumber(deathInfo.helmet_health), RoleInfoLogic.DamageNumber(deathInfo.helmet_health_max)))
      else
        self._wtArmorItemName:SetText(string.format(Loc.AmmoItemDataText, levelName, RoleInfoLogic.DamageNumber(deathInfo.helmet_health), RoleInfoLogic.DamageNumber(deathInfo.helmet_health_max), RoleInfoLogic.DamageNumber(-armorDamage)))
      end
    elseif itemFeature:IsBreastPlate() then
      local BodyArmorRow = UBodyArmorMgr.Get():GetRow(self._hurtInfo.armor_item_id)
      ArmorLevel = BodyArmorRow.ArmorLevel
      levelName = string.format(Loc.LevelStr, ArmorLevel) .. ArmorName
      self._wtHelmetPanel:Collapsed()
      self._wtBreastPlatePanel:Visible()
      self._wtBreastPlateHurt:SetText(string.format("-%s", RoleInfoLogic.DamageNumber(armorDamage)))
      if armorDamage <= 0 then
        self._wtArmorItemName:SetText(string.format(Loc.AmmoItemDataNoArmorText, levelName, RoleInfoLogic.DamageNumber(deathInfo.breastplate_health), RoleInfoLogic.DamageNumber(deathInfo.breastplate_health_max)))
      else
        self._wtArmorItemName:SetText(string.format(Loc.AmmoItemDataText, levelName, RoleInfoLogic.DamageNumber(deathInfo.breastplate_health), RoleInfoLogic.DamageNumber(deathInfo.breastplate_health_max), RoleInfoLogic.DamageNumber(-armorDamage)))
      end
    else
      self._wtArmorItemName:SetText(string.format(Loc.AmmoItemNameText, ArmorName))
    end
  else
    self._wtArmorItemName:SetText("")
  end
end

-- Original source @SolDeadlyComponet.lua, lines 298-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:ShowCopyBtn]
SolDeadlyComponet.ShowCopyBtn = function(self, robotAi)
  if robotAi then
    self._wtCopyCanvas:Collapsed()
  else
    self._wtCopyCanvas:SelfHitTestInvisible()
  end
end

-- Original source @SolDeadlyComponet.lua, lines 307-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:_RequestAndSetPlatform]
SolDeadlyComponet.RequestAndSetPlatform = function(self, playerId)
  if IsConsole() then
    local req = pb.CSAccountGetPlayerProfileReq:New()
    req.player_id = playerId
    req.client_flag = 0
    req:Request(function(res)
      if not self:IsValid() then
        return
      end
      local platIconPath = Module.Friend:GetPlatformIconPath(res.plat_id)
      if not platIconPath and self._deathInfo.maker_is_ailab_ai then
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

-- Original source @SolDeadlyComponet.lua, lines 341-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:SetDamageBodyPart]
SolDeadlyComponet.SetDamageBodyPart = function(self)
  for _, wtPartImg in pairs(self.wtPartImgs) do
    wtPartImg:Collapsed()
  end
  for _, Part in pairs(self._characterParts) do
    if self.wtPartImgs[Part] then
      self.wtPartImgs[Part]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @SolDeadlyComponet.lua, lines 353-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:RefreshWithSkill]
SolDeadlyComponet.RefreshWithSkill = function(self)
  if self._hurtInfo.skill_id > 0 then
    local SkillConfig = USkillConfigUtils.GetSkillConfigDataRowBySkillID(self._hurtInfo.skill_id)
    if 0 < SkillConfig.SkillID then
      self._wtItemIcon:AsyncSetImagePath(SkillConfig.Icon)
      self._wtAttackItemName:SetText(string.format(Module.RoleInfo.Config.Loc.AttackWeaponItem, SkillConfig.Name))
    end
  end
end

-- Original source @SolDeadlyComponet.lua, lines 363-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:OnReportBtnClick]
SolDeadlyComponet.OnReportBtnClick = function(self)
  local playerInfo = {
    player_id = self._playerId,
    nick_name = self._nickName,
    player_type = Module.Report.Config.ReportPlayerType.Killer
  }
  local reportScene = 3
  local matchId = self._roomId
  local reportStr = ""
  local matchTime = 0
  local reportEntrance = ReportEntrance.ReportMeteriral
  local gameMode = EReportMode.ReportSol
  local reportEndCall
  Module.Report:ReportPlayer(playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall)
end

-- Original source @SolDeadlyComponet.lua, lines 383-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.SolDeadlyComponet][string:SetPenetrationInfo]
SolDeadlyComponet.SetPenetrationInfo = function(self)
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

return SolDeadlyComponet
