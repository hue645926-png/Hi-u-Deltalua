-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>
-- Debug sources: @ItemDetailEquipContentBullet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentBu_truncated = {}

-- Original source @ItemDetailEquipContentBullet.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:Ctor]
ItemDetailEquipContentBu_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._targetGun = nil
  self._wtArmorPiercingLevel = self:Wnd("wAccessoryTypeText_1", UITextBlock)
  self._wAccessoryTypeText = self:Wnd("wAccessoryTypeText", UITextBlock)
  self._wBuffListPanel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wBuffWrap = self:Wnd("wBuffWrap", UIWidgetBase)
  self._wEffetListPanel = self:Wnd("WBP_ItemDetailContent_ListContent", UIWidgetBase)
  self._wEffetWrap = self:Wnd("DFVerticalBox_212", UIWidgetBase)
  self._wtBasicAddition = self:Wnd("wBasicAddition", UIWidgetBase)
  self._wtBasicAddition:SelfHitTestInvisible()
  self._wtArmorAddition = self:Wnd("wArmorAddition", UIWidgetBase)
  self._wtArmorAddition:SelfHitTestInvisible()
end

-- Original source @ItemDetailEquipContentBullet.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:Reset]
ItemDetailEquipContentBu_truncated.Reset = function(self)
  self._wBuffListPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._targetGun = nil
end

-- Original source @ItemDetailEquipContentBullet.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:SetItem]
ItemDetailEquipContentBu_truncated.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetDetail()
end

-- Original source @ItemDetailEquipContentBullet.lua, lines 51-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:_SetDetail]
ItemDetailEquipContentBu_truncated.SetDetail = function(self)
  local bulletFeature = self._itemInfo:GetFeature(EFeatureType.Bullet)
  if not bulletFeature then
    return
  end
  self:_SetDamageAddition()
  self._wtArmorPiercingLevel:SetText(string.format(ItemDetailConfig.Loc.levelText, bulletFeature.penetrateLevel))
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
    logerror("ItemDetailEquipContentBullet use weapon err", self._itemInfo.id)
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
end

-- Original source @ItemDetailEquipContentBullet.lua, lines 117-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:_SetDamageAddition]
ItemDetailEquipContentBu_truncated.SetDamageAddition = function(self)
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

-- Original source @ItemDetailEquipContentBullet.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:SetTargetGun]
ItemDetailEquipContentBu_truncated.SetTargetGun = function(self, gunItem)
  self._targetGun = gunItem
  self:_SetDamageAddition()
end

-- Original source @ItemDetailEquipContentBullet.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:OnClose]
ItemDetailEquipContentBu_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wBuffWrap)
end

return ItemDetailEquipContentBu_truncated
