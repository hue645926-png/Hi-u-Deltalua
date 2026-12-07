-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet
-- Debug sources: @ItemDetailContentBullet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentBullet = {}

-- Original source @ItemDetailContentBullet.lua, lines 17-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:Ctor]
ItemDetailContentBullet.Ctor = function(self)
  self._itemInfo = nil
  self._piercingLevel = 0
  self._wtArmorPiercingLevelText = self:Wnd("DFTextBlock", UITextBlock)
  self._wBuffListPanel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wBuffWrap = self:Wnd("wBuffWrap", UIWidgetBase)
  self._wEffetListPanel = self:Wnd("WBP_ItemDetailContent_ListContent", UIWidgetBase)
  self._wEffetWrap = self:Wnd("DFVerticalBox_212", UIWidgetBase)
  self._wtBasicDamageAdd = self:Wnd("wBasicAddition", UIWidgetBase)
  self._wtBasicDamageAdd:SelfHitTestInvisible()
  self._wtArmorDamageAdd = self:Wnd("wArmorAddition", UIWidgetBase)
  self._wtArmorDamageAdd:Collapsed()
  self._wtTipsPanel = self:Wnd("WBP_ItemDetailContent_Item", UIWidgetBase)
  self._wtTipsCheckbox = self:Wnd("wtCommonCheckInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
  self._wtArmorDamageLevelText = self:Wnd("DFTextBlock_108", UITextBlock)
  self._wtPiercingTipsPanel = self:Wnd("WBP_ItemDetailContent_Item_1", UIWidgetBase)
  self._wtPiercingTipsCheckbox = self:Wnd("wTipsCheckbox", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtPiercingTipsCheckbox:Event("OnCheckedHovered", self.OnPiercingBtnTipsHoverd, self)
    self._wtPiercingTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtPiercingTipsCheckbox:Event("OnUncheckedHovered", self.OnPiercingBtnTipsHoverd, self)
    self._wtPiercingTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtPiercingTipsCheckbox:Event("OnCheckStateChanged", self.OnPiercingBtnTipsClicked, self)
  end
  self._wAccessoryTypeText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtAccessoryPanel = self:Wnd("WBP_ItemDetailContent_Item_8", UIWidgetBase)
  self._wtAccessoryCheckbox = self:Wnd("wtCommonCheckInstruction_1", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtAccessoryCheckbox:Event("OnCheckedHovered", self.OnAcceBtnTipsHoverd, self)
    self._wtAccessoryCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtAccessoryCheckbox:Event("OnUncheckedHovered", self.OnAcceBtnTipsHoverd, self)
    self._wtAccessoryCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtAccessoryCheckbox:Event("OnCheckStateChanged", self.OnAcceBtnTipsClicked, self)
  end
  self._wAccessoryTypeText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._weaponNameList = ""
  self._accessoryTipConfig = {}
  self._wtDamegePanel = self:Wnd("WBP_ItemDetailContent_Item_2", UIWidgetBase)
  self._wtDamegeText = self:Wnd("wAccessoryTypeText_1", UITextBlock)
  self._wtArmorDamegePanel = self:Wnd("WBP_ItemDetailContent_Item_3", UIWidgetBase)
  self._wtArmorDamegeText = self:Wnd("wAccessoryTypeText_2", UITextBlock)
  self._wtPiercingReduceLevelTipsPanel = self:Wnd("WBP_ItemDetailContent_Item_4", UIWidgetBase)
  self._wtPiercingReduceLevelText = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtPiercingReduceFactorTipsPanel = self:Wnd("WBP_ItemDetailContent_Item_5", UIWidgetBase)
  self._wtPiercingReduceFactorText = self:Wnd("DFTextBlock_3", UITextBlock)
end

-- Original source @ItemDetailContentBullet.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnAcceBtnTipsHoverd]
ItemDetailContentBullet.OnAcceBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsCfg(self._accessoryTipConfig, self._wtAccessoryCheckbox, self._wtAccessoryPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailContentBullet.lua, lines 98-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnAcceBtnTipsClicked]
ItemDetailContentBullet.OnAcceBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsCfg(self._accessoryTipConfig, self._wtAccessoryCheckbox, self._wtAccessoryPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentBullet.lua, lines 106-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnPiercingBtnTipsHoverd]
ItemDetailContentBullet.OnPiercingBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenArmorPiercingTips(self._itemInfo.id, self._piercingLevel, self._wtPiercingTipsCheckbox, self._wtPiercingTipsPanel, 40)
end

-- Original source @ItemDetailContentBullet.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnPiercingBtnTipsClicked]
ItemDetailContentBullet.OnPiercingBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenArmorPiercingTips(self._itemInfo.id, self._piercingLevel, self._wtPiercingTipsCheckbox, self._wtPiercingTipsPanel, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentBullet.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:InitTipData]
ItemDetailContentBullet.InitTipData = function(self, uiType, tipsConfig, title)
  self._uiType = uiType
  self._tipsConfig = tipsConfig or {}
  self._title = title
end

-- Original source @ItemDetailContentBullet.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnBtnTipsHoverd]
ItemDetailContentBullet.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtTipsCheckbox, self._wtTipsPanel, 40, self._tipsConfig, self._title)
end

-- Original source @ItemDetailContentBullet.lua, lines 130-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnBtnTipsUnhoverd]
ItemDetailContentBullet.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentBullet.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnBtnTipsClicked]
ItemDetailContentBullet.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtTipsCheckbox, self._wtTipsPanel, 40, self._tipsConfig, self._title)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentBullet.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:Reset]
ItemDetailContentBullet.Reset = function(self)
  self._wBuffListPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentBullet.lua, lines 150-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:SetItem]
ItemDetailContentBullet.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetDetail()
end

-- Original source @ItemDetailContentBullet.lua, lines 155-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:_SetDetail]
ItemDetailContentBullet.SetDetail = function(self)
  local bulletFeature = self._itemInfo:GetFeature(EFeatureType.Bullet)
  if not bulletFeature then
    return
  end
  self._wtArmorPiercingLevelText:SetText(string.format(ItemDetailConfig.Loc.levelText, bulletFeature.penetrateLevel))
  self._piercingLevel = bulletFeature.penetrateLevel
  self:_SetDamageAddition()
  local bulletCaliber = WeaponHelperTool.GetAmmoCaliberByAmmoId(self._itemInfo.id) or ""
  local bulletCaliberStr = StringUtil.SequentialFormat(ItemDetailConfig.Loc.bulletCaliber, bulletCaliber)
  self._weaponNameList = self:GetBulletApplyWeapon(self._itemInfo.id)
  self._accessoryTipConfig = {
    Title = ItemDetailConfig.Loc.applyWeapon,
    TitleIconPath = nil,
    Texts = {
      self._weaponNameList
    }
  }
  self._wAccessoryTypeText:SetText(bulletCaliberStr)
  Facade.UIManager:RemoveSubUIByParent(self, self._wBuffWrap)
  if bulletFeature.buffId then
    local bBuffValid = false
    local buffList = {}
    if type(bulletFeature.buffId) == "number" then
      table.insert(buffList, bulletFeature.buffId)
    else
      buffList = bulletFeature.buffId
    end
    for _, buffId in ipairs(buffList) do
      local buffCfg = ItemConfigTool.GetBuffById(buffId)
      if buffCfg then
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wBuffWrap, nil, buffCfg)
        bBuffValid = true
      end
    end
    self._wBuffListPanel:SetVisibility(bBuffValid and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  else
    self._wBuffListPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wEffetWrap)
  local outInfo = WeaponHelperTool.GetProsAndConsByBulletId(self._itemInfo.id)
  local buffInfo = outInfo.buffInfo
  local debuffInfo = outInfo.debuffInfo
  self._wEffetListPanel:SetVisibility(ESlateVisibility.Collapsed)
  if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP and buffInfo and debuffInfo and (#buffInfo ~= 0 or #debuffInfo ~= 0) then
    self._wEffetListPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    for _, info in ipairs(buffInfo or {}) do
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc, self._wEffetWrap, nil, info.txt, true, info.num)
    end
    for _, info in ipairs(debuffInfo or {}) do
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc, self._wEffetWrap, nil, info.txt, false, info.num)
    end
  end
  local ammoRow = WeaponHelperTool.GetAmmoConfig(self._itemInfo.id)
  if ammoRow then
    local AttackLevelCorrection = attackLevelDetailCorrectionMgr:GetRowByGroupId(ammoRow.AttackGroupId)
    local armorDamageAttenuationLevel = AttackLevelCorrection.DisplayLevelTxt
    self._wtArmorDamageLevelText:SetText(armorDamageAttenuationLevel)
    local tipsConfig = {}
    local value1 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level1.ArmorDifferenceParam * 100)
    local value2 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level2.ArmorDifferenceParam * 100)
    local value3 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level3.ArmorDifferenceParam * 100)
    local value4 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level4.ArmorDifferenceParam * 100)
    local value5 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level5.ArmorDifferenceParam * 100)
    local value6 = MathUtil.GetRoundingNum(AttackLevelCorrection.Level6.ArmorDifferenceParam * 100)
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_1,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value1})
    })
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_2,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value2})
    })
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_3,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value3})
    })
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_4,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value4})
    })
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_5,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value5})
    })
    table.insert(tipsConfig, {
      name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_6,
      value = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.ArmorDamageLevel.DamageRate, {DamageRate = value6})
    })
    self:InitTipData(ItemDetailConfig.EWeaponTipsUIType.BulletDamageLevel, tipsConfig, ItemDetailConfig.Loc.ArmorDamageLevel.Text)
    local bPenetrateAttenuationRatio = ammoRow.AmmoDamageRule.AmmoDamageType == 2
    if bPenetrateAttenuationRatio then
      self._wtPiercingReduceLevelTipsPanel:HitTestInvisible()
      self._wtPiercingReduceFactorTipsPanel:HitTestInvisible()
      self._wtPiercingReduceLevelText:SetText(string.format(ItemDetailConfig.Loc.levelText, ammoRow.AmmoDamageRule.PenetrateAmmoLevelDecrease))
      self._wtPiercingReduceFactorText:SetText(string.format("%.0f %%", tonumber(MathUtil.GetPreciseDecimal(ammoRow.AmmoDamageRule.PenetrateAttenuationRatio, 2) * 100)))
    else
      self._wtPiercingReduceLevelTipsPanel:Collapsed()
      self._wtPiercingReduceFactorTipsPanel:Collapsed()
    end
  else
    loginfo("ItemDetailContentBullet._SetDetail ItemId not in WeaponPart/AmmoDataTable! ItemId:", self._itemInfo.id)
  end
  self._wtDamegePanel:Collapsed()
  self._wtArmorDamegePanel:Collapsed()
end

-- Original source @ItemDetailContentBullet.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:PlayInAnim]
ItemDetailContentBullet.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentBullet_in)
end

-- Original source @ItemDetailContentBullet.lua, lines 276-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:_SetDamageAddition]
ItemDetailContentBullet.SetDamageAddition = function(self)
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  local damageRate, armorDamageRate
  if ammoDataTable then
    for _, value in pairs(ammoDataTable) do
      if self._itemInfo.id == value.ItemId then
        damageRate = value.DamageRate
        armorDamageRate = value.ArmorDamageRate
        break
      end
    end
  else
    logerror("datatable WeaponPart/AmmoDataTable not load!")
  end
  if not damageRate then
    damageRate = 0
    armorDamageRate = 0
    logerror("datatable WeaponPart/AmmoDataTable not find Item! itemId: " .. self._itemInfo.id)
  end
  damageRate = MathUtil.GetPreciseDecimal(damageRate, 2)
  local damageRatePer = string.format("%.0f %%", tonumber(damageRate * 100))
  self._wtBasicDamageAdd:SetDescText(damageRatePer)
  self._wtBasicDamageAdd:SetProgress(math.min(damageRate / 2.5, 1))
end

-- Original source @ItemDetailContentBullet.lua, lines 314-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:SetBulletDamge]
ItemDetailContentBullet.SetBulletDamge = function(self, damage, armorDamage)
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  local damageRate, armorDamageRate, projectileNum
  if ammoDataTable then
    for _, value in pairs(ammoDataTable) do
      if self._itemInfo.id == value.ItemId then
        damageRate = value.DamageRate
        armorDamageRate = value.ArmorDamageRate
        projectileNum = value.ProjectileNum
        break
      end
    end
  else
    logerror("datatable WeaponPart/AmmoDataTable not load!")
  end
  if not damageRate then
    damageRate = 1
    armorDamageRate = 1
    logerror("datatable WeaponPart/AmmoDataTable not find Item! itemId: " .. self._itemInfo.id)
  end
  local bulletDamage = math.round(damage * damageRate)
  local bulletArmorDamageRate = math.round(armorDamage * armorDamageRate)
  local StrHarmValue = tostring(bulletDamage)
  local StrArmorDamageValue = tostring(bulletArmorDamageRate)
  local strProjectileNum
  if projectileNum and 1 < projectileNum then
    local StrVaule = tostring(projectileNum)
    strProjectileNum = string.gsub(StrVaule, "%.0+$", "")
    StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
    StrArmorDamageValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrArmorDamageValue, strProjectileNum)
  end
  self._wtDamegePanel:SelfHitTestInvisible()
  self._wtDamegeText:SetText(StrHarmValue)
  self._wtArmorDamegePanel:SelfHitTestInvisible()
  self._wtArmorDamegeText:SetText(StrArmorDamageValue)
end

-- Original source @ItemDetailContentBullet.lua, lines 357-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:GetBulletApplyWeapon]
ItemDetailContentBullet.GetBulletApplyWeapon = function(self, id)
  local weaponNameList = ""
  local AmmoRow = WeaponHelperTool.GetAmmoConfig(id)
  if AmmoRow then
    local WeaponAttributeTable = Facade.TableManager:GetTable("WeaponBase/WeaponAttributeTable")
    for k, Row in pairs(WeaponAttributeTable) do
      if Row.AmmoType == AmmoRow.Type then
        if weaponNameList ~= "" then
          weaponNameList = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.applyWeaponNameList, weaponNameList, ItemConfigTool.GetItemName(Row.RecId))
        else
          weaponNameList = StringUtil.SequentialFormat("{0}", ItemConfigTool.GetItemName(Row.RecId))
        end
      end
    end
  end
  return weaponNameList
end

-- Original source @ItemDetailContentBullet.lua, lines 375-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentBullet][string:OnClose]
ItemDetailContentBullet.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wBuffWrap)
end

return ItemDetailContentBullet
