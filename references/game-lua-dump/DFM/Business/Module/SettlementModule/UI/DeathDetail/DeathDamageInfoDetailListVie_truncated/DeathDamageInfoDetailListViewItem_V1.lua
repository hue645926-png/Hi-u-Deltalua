-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>
-- Debug sources: @DeathDamageInfoDetailListViewItem_V1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeathDamageInfoDetailListVie_truncated = {}

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 25-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:Ctor]
DeathDamageInfoDetailListVie_truncated.Ctor = function(self)
  print("DeathDamageInfoDetailListViewItem_V1:Ctor()")
  self.wtPlayerNameTxt = self.PlayerNameTxt
  self.wtSecondLineTxt = self.SecondLineTxt
  self.wtThirdLineTxt = self.ThirdLineTxt
  self.wtFourthLineTxt = self.FourthLineTxt
  self.wtButtonSelf = self.DFButton_0
  self.wtDamageTxt = self.WBP_SettlementDetailHealth.DamageTxt
  self.wtHelmetArmorDamageTxt = self.WBP_SettlementDetailHealth.DamageTxt_1
  self.wtBodyArmorDamageTxt = self.WBP_SettlementDetailHealth.DamageTxt_2
  self.wtHelmetArmorDamageTxtContainer = self.WBP_SettlementDetailHealth.DFHorizontalBox_1
  self.wtBodyArmorDamageTxtContainer = self.WBP_SettlementDetailHealth.DFHorizontalBox
  self.wtButtonSelf.OnClicked:Add(CreateCPlusCallBack(self._OnClickSelf, self))
  self.wtDetailBox = self.DetailBox
  self.wtCanvas_Health = self.Canvas_Health
  self.wtText_HealthValue = self.Text_HealthValue
  self.wtRadialImage_HealthBar = self.RadialImage_HealthBar
  self.currentShowDetailBox = false
  self.wtPartImgs = {}
  self.wtPartImgs[CharacterPart.Head] = self.WBP_SettlementDetailHealth.HeadImg
  self.wtPartImgs[CharacterPart.Thorax] = self.WBP_SettlementDetailHealth.ThroaxImg
  self.wtPartImgs[CharacterPart.Abdomen] = self.WBP_SettlementDetailHealth.AbdomenImg
  self.wtPartImgs[CharacterPart.LeftArm] = self.WBP_SettlementDetailHealth.LeftArmImg
  self.wtPartImgs[CharacterPart.RightArm] = self.WBP_SettlementDetailHealth.RightArmImg
  self.wtPartImgs[CharacterPart.LeftLeg] = self.WBP_SettlementDetailHealth.LeftLegImg
  self.wtPartImgs[CharacterPart.RightLeg] = self.WBP_SettlementDetailHealth.RightLegImg
  self.wtIconAndName = self.DFHorizontalBox_1
  self._wtExpertIcon = self:Wnd("wtExpertIcon", UIImage)
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
    self._wtPlatformIcon:Collapsed()
  end
  self._bFirstOpen = true
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:OnOpen]
DeathDamageInfoDetailListVie_truncated.OnOpen = function(self)
  if self._bFirstOpen then
    self._bFirstOpen = false
    if self.WBP_SettlementUnderAttack_V1_in then
      self:PlayWidgetAnim(self.WBP_SettlementUnderAttack_V1_in)
    end
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 79-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:BindData]
DeathDamageInfoDetailListVie_truncated.BindData = function(self, ViewItemData, bAttacker)
  self.bAttacker = bAttacker
  self.bCanExpand = true
  local playerUin = Facade.GameFlowManager:GetPlayerUin()
  local bAttacker = ViewItemData.bAttacker
  local bIsAI = ViewItemData.MakerIsAILabAI
  local bCrossPlay = not Server.RoleInfoServer:IsCrossPlayDisabled()
  local PlayerName = ViewItemData.MakerInstigatorPlayerNameTEXT
  local PlayerUid = ViewItemData.MakerInstigatorUin
  local PlatID = ViewItemData.MakerPlatId
  if bAttacker then
    PlayerName = ViewItemData.TakerInstigatorPlayerNameTEXT
    PlayerUid = ViewItemData.TakerUin
    PlatID = ViewItemData.TakerPlatId
    bIsAI = ViewItemData.TakerIsAILabAI
  end
  logerror("DeathDamageInfoDetailListViewItem_V1:BindData bAttacker, PlayerName, PlayerUid, IsRobotAI, MakerPlatId, TakerPlatId, PlatID, bCrossPlay", bAttacker, PlayerName, PlayerUid, bIsAI, ViewItemData.MakerPlatId, ViewItemData.TakerPlatId, PlatID, bCrossPlay)
  if ViewItemData.MakerInstigatorUin == 0 then
    self.wtIconAndName:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtIconAndName:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if IsConsole() then
      if bCrossPlay then
        if PlatID then
          self:_SetPlatformIcon(PlatID, bIsAI)
        else
          self:_RequestAndSetPlatform(PlayerUid, bIsAI)
        end
      end
      if IsPS5Family() then
        local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
        local OnlineIdManager = UDFMOnlineIdentityManager.Get(GetWorld())
        if OnlineIdManager then
          local onlineId = OnlineIdManager:GetPlayerPlatformIdByOpenId(PlayerUid)
          if not string.isempty(onlineId) then
            PlayerName = onlineId
          end
        end
      end
    end
  end
  self.AttackerTitleTxt:SetText(PlayerName)
  if ViewItemData.MakerHeroId ~= 0 then
    local expertIcon = HeroHelperTool.GetHeroExpertIcon(ViewItemData.MakerHeroId)
    self._wtExpertIcon:AsyncSetImagePath(expertIcon, false)
    self._wtExpertIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtExpertIcon:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:RefreshDetailBox()
  self:SetDamage(ViewItemData, bAttacker)
  self:SetDamageBodyPart(ViewItemData, bAttacker)
  if ViewItemData.SkillId ~= 0 then
    self:BindDataWithSkill(ViewItemData, bAttacker)
  elseif ViewItemData.WeaponId ~= 0 and ViewItemData.BuffId == 0 then
    self:BindDataWithWeapon(ViewItemData, bAttacker)
  elseif ViewItemData.BuffId ~= 0 then
    self:BindDataWithBuff(ViewItemData, bAttacker)
  else
    self:BindDataWithOtherDamage(ViewItemData)
  end
  self:SetPenetrationInfo(ViewItemData, bAttacker)
  self:SetMakerHealth(ViewItemData, bAttacker)
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 168-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:_RequestAndSetPlatform]
DeathDamageInfoDetailListVie_truncated.RequestAndSetPlatform = function(self, playerId, bIsAI)
  if IsConsole() then
    local req = pb.CSAccountGetPlayerProfileReq:New()
    req.player_id = playerId
    req.client_flag = 0
    req:Request(function(res)
      if not self:IsValid() then
        return
      end
      self:_SetPlatformIcon(res.plat_id, bIsAI)
    end, {bEnableHighFrequency = true})
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 183-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:_SetPlatformIcon]
DeathDamageInfoDetailListVie_truncated.SetPlatformIcon = function(self, plat_id, bIsAI)
  if IsConsole() and Server.AccountServer:IsCrossPlat() then
    local platIconPath = Module.Friend:GetPlatformIconPath(plat_id)
    if bIsAI and not platIconPath then
      if Server.MatchServer:GetClientGroup() == 1 then
        platIconPath = Module.Friend:GetPlatformIconPath(PlatIDType.Plat_PC)
      else
        platIconPath = Module.Friend:GetGamepadIconPath()
      end
    end
    if platIconPath then
      self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
      self._wtPlatformIcon:SelfHitTestInvisible()
    end
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 202-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:BindDataWithWeapon]
DeathDamageInfoDetailListVie_truncated.BindDataWithWeapon = function(self, ViewItemData, bAttacker)
  local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
  self:SetName(ViewItemData, false, bAttacker)
  local bMeleeWeapon = false
  local bEmptyHand = false
  local MainType = ItemHelperTool.GetSubTypeById(ViewItemData.WeaponId)
  if MainType == ItemConfig.EWeaponItemType.Melee then
    bMeleeWeapon = true
  end
  if MainType == ItemConfig.EWeaponItemType.EmptyHand then
    bEmptyHand = true
  end
  local WeaponName = ItemConfigTool.GetItemName(ViewItemData.WeaponId)
  local AttackStr = ""
  if bAttacker then
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr02", ECommonTextType.InGame)
  else
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr01", ECommonTextType.InGame)
  end
  if bMeleeWeapon then
    local TextKey_WeaponDamageArmor = "DeathDamageInfoDetail_Melee"
    local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageArmor, ECommonTextType.InGame)
    local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {
      AttackLevel = ViewItemData.AttackerLevel,
      WeaponName = WeaponName
    })
    self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
  elseif bEmptyHand then
    if ViewItemData.AttackerValueId ~= 0 then
      local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
      self.wtSecondLineTxt:SetText(AttackStr .. AttackValueData.DisplayName)
    end
  elseif ViewItemData.AmmoId ~= 0 then
    local TextKey_WeaponDamageArmor = "DeathDamageInfoDetail_EmemyAmmo"
    local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageArmor, ECommonTextType.InGame)
    local AmmoDataRow = UAmmoDataManager:Get():GetRow(ViewItemData.AmmoId)
    local AmmoLevel = AmmoDataRow.PenetrateLevel
    local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {
      AmmoLevel = AmmoLevel,
      AmmoName = ItemConfigTool.GetItemName(ViewItemData.AmmoId),
      WeaponName = WeaponName
    })
    self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
  elseif ViewItemData.AttackerValueId ~= 0 then
    if AttackValueData.DamageType == EDamageSystemDamageType.Point then
      local TextKey_WeaponDamageArmor = "DeathDamageInfoDetail_EmemyNoAmmo"
      local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageArmor, ECommonTextType.InGame)
      local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {
        AttackLevel = ViewItemData.AttackerLevel,
        WeaponName = WeaponName
      })
      self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
    elseif AttackValueData.DamageType == EDamageSystemDamageType.Radial then
      local TextKey_WeaponDamageArmor = "DeathDamageInfoDetail_Radial"
      local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageArmor, ECommonTextType.InGame)
      local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {WeaponName = WeaponName})
      self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
    else
      local TextKey_WeaponDamageArmor = "DeathDamageInfoDetail_Other"
      local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageArmor, ECommonTextType.InGame)
      local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {WeaponName = WeaponName})
      self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
    end
  end
  self:SetArmorInfo(ViewItemData, bAttacker)
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 291-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:BindDataWithBuff]
DeathDamageInfoDetailListVie_truncated.BindDataWithBuff = function(self, ViewItemData, bAttacker)
  local AttackStr = ""
  if bAttacker then
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr02", ECommonTextType.InGame)
  else
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr01", ECommonTextType.InGame)
  end
  self.wtThirdLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  if ViewItemData.MakerInstigatorUin ~= 0 then
    self:SetName(ViewItemData, true, bAttacker)
    if ViewItemData.BuffId ~= 0 then
      local BuffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(ViewItemData.BuffId)
      if BuffEffectRow then
        local BuffName = BuffEffectRow.DisplayName
        if BuffEffectRow.DisplayName == "" then
          BuffName = string.format("（未配置）%s", BuffEffectRow.RowDescription)
        end
        local SecondLineFormatText = LocalizeTool.GetCommonText("DeathDamageInfoDetail_BuffDamage2", ECommonTextType.InGame)
        local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {
          BuffName = BuffName,
          Damage = MathUtil.GetNumPrecisionOne(ViewItemData.Damage)
        })
        self.wtSecondLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
      end
    end
  elseif ViewItemData.BuffId ~= 0 then
    local BuffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(ViewItemData.BuffId)
    if BuffEffectRow then
      local BuffName = BuffEffectRow.DisplayName
      if BuffEffectRow.DisplayName == "" then
        BuffName = string.format("（未配置）%s", BuffEffectRow.RowDescription)
      end
      self.wtPlayerNameTxt:SelfHitTestInvisible()
      self.wtPlayerNameTxt:SetText(BuffName)
      self.bCanExpand = false
    end
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 343-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:BindDataWithOtherDamage]
DeathDamageInfoDetailListVie_truncated.BindDataWithOtherDamage = function(self, ViewItemData)
  self:SetName(ViewItemData, true)
  local AttackStr = ""
  if ViewItemData.bAttacker then
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr02", ECommonTextType.InGame)
  else
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr01", ECommonTextType.InGame)
  end
  if ViewItemData.AttackerValueId ~= 0 then
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
    self.wtPlayerNameTxt:SelfHitTestInvisible()
    self.wtPlayerNameTxt:SetText(AttackValueData.DisplayName)
    self.wtSecondLineTxt:SetText(AttackStr .. AttackValueData.DisplayName)
    self.wtSecondLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.wtSecondLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:SetArmorInfo(ViewItemData, ViewItemData.bAttacker)
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 369-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:BindDataWithSkill]
DeathDamageInfoDetailListVie_truncated.BindDataWithSkill = function(self, ViewItemData, bAttacker)
  self:SetName(ViewItemData, false, bAttacker)
  local AttackStr = ""
  if bAttacker then
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr02", ECommonTextType.InGame)
  else
    AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr01", ECommonTextType.InGame)
  end
  if ViewItemData.SkillId ~= 0 then
    local SkillConfig = USkillConfigUtils.GetSkillConfigDataRowBySkillID(ViewItemData.SkillId)
    if SkillConfig.SkillID ~= 0 then
      local SkillName = SkillConfig.Name
      local TextKey_SkillDamage = "DeathDamageInfoDetail_Skill"
      local SecondLineFormatText = LocalizeTool.GetCommonText(TextKey_SkillDamage, ECommonTextType.InGame)
      local SecondLineTxt = StringUtil.PluralTextFormat(SecondLineFormatText, {
        SkillName = SkillName,
        AttackLevel = ViewItemData.AttackerLevel
      })
      self.wtSecondLineTxt:SetText(AttackStr .. SecondLineTxt)
    else
      self.wtSecondLineTxt:SetText(string.format("SkillId %d 未配置", ViewItemData.SkillId))
    end
  end
  self:SetArmorInfo(ViewItemData, bAttacker)
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 400-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetName]
DeathDamageInfoDetailListVie_truncated.SetName = function(self, ViewItemData, bHideDist, bAttacker)
  local TextKey_WeaponDamageFirstLine = "DeathDamageInfoDetailNew_PlayerName"
  if bHideDist then
    TextKey_WeaponDamageFirstLine = "DeathDamageInfoDetailNew_PlayerName_NoDist"
  end
  local FirstLineFormatText = LocalizeTool.GetCommonText(TextKey_WeaponDamageFirstLine, ECommonTextType.InGame)
  local Distance = math.floor(ViewItemData.Distance * 0.01)
  local WeaponName = ItemConfigTool.GetItemName(ViewItemData.WeaponId)
  local Name = ViewItemData.MakerInstigatorPlayerNameTEXT
  if bAttacker then
    Name = ViewItemData.TakerInstigatorPlayerNameTEXT
  end
  local ActionName = ""
  local bAttacker = ViewItemData.bAttacker
  if bAttacker then
    ActionName = Module.Settlement.Config.Loc.DeathDamageInfoView_AttackerTitle01
  else
    ActionName = Module.Settlement.Config.Loc.DeathDamageInfoView_AttackerTitle02
  end
  local FirstLineTxt = StringUtil.PluralTextFormat(FirstLineFormatText, {PlayeName = ActionName, Dist = Distance})
  self.wtPlayerNameTxt:SetText(FirstLineTxt)
  if bHideDist then
    self.wtPlayerNameTxt:Collapsed()
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 433-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetArmorInfo]
DeathDamageInfoDetailListVie_truncated.SetArmorInfo = function(self, ViewItemData, bAttacker)
  local ArmorStr = ""
  if bAttacker then
    ArmorStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_ArmorStr01", ECommonTextType.InGame)
  else
    ArmorStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_ArmorStr02", ECommonTextType.InGame)
  end
  if ViewItemData.ArmorItemId ~= 0 then
    local ArmorName = ItemConfigTool.GetItemName(ViewItemData.ArmorItemId)
    local itemSubType = ItemHelperTool.GetSubTypeById(ViewItemData.ArmorItemId)
    local ArmorLevel = 0
    if itemSubType == EEquipmentType.Helmet then
      local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(ViewItemData.ArmorItemId)
      ArmorLevel = HelmetFunctionRow.ArmorLevel
    elseif itemSubType == EEquipmentType.BreastPlate then
      local BodyArmorRow = UBodyArmorMgr.Get():GetRow(ViewItemData.ArmorItemId)
      ArmorLevel = BodyArmorRow.ArmorLevel
    end
    local TextKey_ArmorDetail = "DeathDamageInfoDetail_ArmorInfo"
    if 0 >= ViewItemData.ArmorDamage then
      TextKey_ArmorDetail = "DeathDamageInfoDetail_ArmorInfoNoDamage"
    end
    local ThirdLineFormatText = LocalizeTool.GetCommonText(TextKey_ArmorDetail, ECommonTextType.InGame)
    local ArmorHealthAfterDamage = math.max(0, ViewItemData.ArmorHealth - ViewItemData.ArmorDamage)
    local ThirdLineTxt = StringUtil.PluralTextFormat(ThirdLineFormatText, {
      ArmorLevel = ArmorLevel,
      ArmorName = ArmorName,
      ArmorDamage = MathUtil.GetNumPrecisionOne(ViewItemData.ArmorDamage),
      ArmorHealth = MathUtil.GetNumPrecisionOne(ArmorHealthAfterDamage),
      ArmorHealthMax = MathUtil.GetNumPrecisionOne(ViewItemData.ArmorHealthMax)
    })
    self.wtThirdLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtThirdLineTxt:SetText(ArmorStr .. ThirdLineTxt)
  else
    self.wtThirdLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 476-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetPenetrationInfo]
DeathDamageInfoDetailListVie_truncated.SetPenetrationInfo = function(self, ViewItemData, bAttacker)
  print("DeathDamageInfoDetailListViewItem_V1:SetPenetrationInfo")
  if ViewItemData.bIsPenetratingDamage then
    local PenetrationStr = ""
    if ViewItemData.PenetrationLevelDecrease > 0 then
      PenetrationStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_PenetrationInfo", ECommonTextType.InGame)
    else
      PenetrationStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_PenetrationInfoNoDecrease", ECommonTextType.InGame)
    end
    local FourthLineTxt = StringUtil.PluralTextFormat(PenetrationStr, {
      DecreaseLevel = ViewItemData.PenetrationLevelDecrease
    })
    self.wtFourthLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtFourthLineTxt:SetText(FourthLineTxt)
  else
    self.wtFourthLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 499-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetDamage]
DeathDamageInfoDetailListVie_truncated.SetDamage = function(self, ViewItemData)
  if ViewItemData.Damage <= 0 then
    self.wtDamageTxt:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtDamageTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.Damage))
  end
  if 0 >= ViewItemData.HelmetArmorDamage then
    self.wtHelmetArmorDamageTxtContainer:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtHelmetArmorDamageTxtContainer:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtHelmetArmorDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.HelmetArmorDamage))
  end
  if 0 >= ViewItemData.BodyArmorDamage then
    self.wtBodyArmorDamageTxtContainer:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtBodyArmorDamageTxtContainer:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtBodyArmorDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.BodyArmorDamage))
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 526-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetDamageBodyPart]
DeathDamageInfoDetailListVie_truncated.SetDamageBodyPart = function(self, ViewItemData)
  for _, wtPartImg in pairs(self.wtPartImgs) do
    wtPartImg:SetVisibility(ESlateVisibility.Collapsed)
  end
  for _, Part in pairs(ViewItemData.CharacterParts) do
    if self.wtPartImgs[Part] then
      self.wtPartImgs[Part]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 539-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:SetMakerHealth]
DeathDamageInfoDetailListVie_truncated.SetMakerHealth = function(self, ViewItemData, bAttacker)
  if bAttacker ~= false then
    self.wtCanvas_Health:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local HealthAfterDamage = math.max(0, ViewItemData.TakerHealthPercent * ViewItemData.TakerHealthMax - ViewItemData.Damage)
    local PercentAfterDamage = HealthAfterDamage / (ViewItemData.TakerBaseHealthMax + 1.0E-6)
    self.wtText_HealthValue:SetText(MathUtil.GetNumPrecisionOne(ViewItemData.TakerHealthAfter))
    self.wtRadialImage_HealthBar:SetPercent(PercentAfterDamage)
  else
    self.wtCanvas_Health:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 552-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:_OnClickSelf]
DeathDamageInfoDetailListVie_truncated.OnClickSelf = function(self)
  if self.bCanExpand then
    self.currentShowDetailBox = not self.currentShowDetailBox
  end
  self:RefreshDetailBox()
end

-- Original source @DeathDamageInfoDetailListViewItem_V1.lua, lines 559-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoDetailListVie<truncated>][string:RefreshDetailBox]
DeathDamageInfoDetailListVie_truncated.RefreshDetailBox = function(self)
  if self.currentShowDetailBox then
    self.wtDetailBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.WBP_CommonHoverBg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.wtDetailBox:SetVisibility(ESlateVisibility.Collapsed)
    self.WBP_CommonHoverBg:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return DeathDamageInfoDetailListVie_truncated
