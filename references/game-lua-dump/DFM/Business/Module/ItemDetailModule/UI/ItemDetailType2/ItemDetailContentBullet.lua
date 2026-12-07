-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet
-- Debug sources: @ItemDetailContentBullet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentBullet = {}

-- Original source @ItemDetailContentBullet.lua, lines 14-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:Ctor]
ItemDetailContentBullet.Ctor = function(self)
  self._itemInfo = nil
  self._wtArmorPiercingLevel = self:Wnd("WBP_Level", UIWidgetBase):Wnd("wValueText", UITextBlock)
  self._wAccessoryTypeText = self:Wnd("wAccessoryTypeText", UITextBlock)
  self._wBuffListPanel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wBuffWrap = self:Wnd("wBuffWrap", UIWidgetBase)
  self._wtBasicAddition = self:Wnd("wBasicAddition", UIWidgetBase)
  self._wtBasicAddition:SelfHitTestInvisible()
  self._wtArmorAddition = self:Wnd("wArmorAddition", UIWidgetBase)
  self._wtArmorAddition:SelfHitTestInvisible()
end

-- Original source @ItemDetailContentBullet.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:Reset]
ItemDetailContentBullet.Reset = function(self)
  self._wBuffListPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentBullet.lua, lines 36-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:SetItem]
ItemDetailContentBullet.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetDetail()
end

-- Original source @ItemDetailContentBullet.lua, lines 41-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:_SetDetail]
ItemDetailContentBullet.SetDetail = function(self)
  local bulletFeature = self._itemInfo:GetFeature(EFeatureType.Bullet)
  if not bulletFeature then
    return
  end
  self._wtArmorPiercingLevel:SetText(string.format(ItemDetailConfig.Loc.levelText, bulletFeature.penetrateLevel))
  self:_SetDamageAddition()
  local weaponDesc
  if bulletFeature.specRecIds and #bulletFeature.specRecIds > 0 then
    local weaponId = bulletFeature.specRecIds[1]
    local weaponCfg = ItemConfigTool.GetItemConfigById(weaponId)
    if weaponCfg then
      weaponDesc = weaponCfg.Name
    end
  else
    weaponDesc = ItemDetailConfig.BulletType2Weapon[bulletFeature.bulletType]
  end
  if weaponDesc then
    self._wAccessoryTypeText:SetText(weaponDesc)
  else
    logerror("ItemDetailContentBullet use weapon err", self._itemInfo.id)
  end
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
end

-- Original source @ItemDetailContentBullet.lua, lines 86-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:_SetDamageAddition]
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
  end
  self._wtBasicAddition:SetDescText(MathUtil.GetTheSecondDecimal(damageRate))
  self._wtBasicAddition:SetProgress(damageRate / 3)
  self._wtArmorAddition:SetDescText(MathUtil.GetTheSecondDecimal(armorDamageRate))
  self._wtArmorAddition:SetProgress(armorDamageRate / 3)
end

-- Original source @ItemDetailContentBullet.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentBullet][string:OnClose]
ItemDetailContentBullet.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wBuffWrap)
end

return ItemDetailContentBullet
