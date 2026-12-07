-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc
-- Debug sources: @QuestObjectiveCompoDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestObjectiveCompoDesc = {}

-- Original source @QuestObjectiveCompoDesc.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:Ctor]
QuestObjectiveCompoDesc.Ctor = function(self)
  self._wtQuestObjWeaponInfoIcon = self:Wnd("wQuestObjWeaponInfoIcon", UIImage)
  self._wtQuestObjWeaponInfoDesc = self:Wnd("wQuestObjWeaponInfoDesc", UITextBlock)
  self._wtQuestObjWeaponInfoValue = self:Wnd("wQuestObjWeaponInfoValue", UITextBlock)
  self._meetValue = 0
  self._targetGunItem = nil
  self._componentId = nil
  self._subAttributeIDList = {}
  self._bIsSatisfied = false
  self._formType = 0
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 30-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:OnInitExtraData]
QuestObjectiveCompoDesc.OnInitExtraData = function(self, formType, defaultInfoType, infoText, meetValue, gunItem, callback)
  self._meetValue = 0
  self._componentId = nil
  self._bIsSatisfied = false
  self._subAttributeIDList = {}
  self:SetQuestObjSubmitWeaponInfo(formType, defaultInfoType, infoText, meetValue, gunItem)
  self._callback = callback
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 39-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:OnShow]
QuestObjectiveCompoDesc.OnShow = function(self)
  if self.Slot then
    self.Slot:SetPadding(FMargin(0, 0, 0, 24))
  end
  if self._callback then
    self._callback(self)
  end
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 50-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:SetQuestObjSubmitWeaponInfo]
QuestObjectiveCompoDesc.SetQuestObjSubmitWeaponInfo = function(self, formType, defaultInfoType, infoTab, meetValue, gunItem)
  self:BpSetFormType(formType)
  self._formType = formType
  self._targetGunItem = gunItem
  if formType == 0 and defaultInfoType then
    self:BpSetDefaultInfoType(defaultInfoType - 1)
    if meetValue ~= "" and 0 < tonumber(meetValue) then
      self._meetValue = tonumber(meetValue)
      self._wtQuestObjWeaponInfoValue:SetText("≥" .. self._meetValue)
    else
      self._wtQuestObjWeaponInfoValue:SetText(Module.Quest.Config.Loc.QuestDescNoLimit)
    end
  elseif not (formType ~= 0 or defaultInfoType) or formType == 4 then
    local infoText
    if type(infoTab) == "number" then
      self._componentId = infoTab
      infoText = ItemConfigTool.GetItemName(infoTab)
    else
      infoText = infoTab[1]
      self._subAttributeIDList = infoTab[2]
    end
    self._wtQuestObjWeaponInfoDesc:SetText(infoText)
  elseif formType == 2 then
    self._wtQuestObjWeaponInfoDesc:SetText(infoTab)
    self:BpSetRequiredTermStatus(true)
  end
  self:_RefreshRequiredTermStatus(defaultInfoType)
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:GetSatisfiedState]
QuestObjectiveCompoDesc.GetSatisfiedState = function(self)
  return self._bIsSatisfied
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 87-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:_RefreshRequiredTermStatus]
QuestObjectiveCompoDesc.RefreshRequiredTermStatus = function(self, defaultInfoType)
  if self._targetGunItem then
    local weaponFeature = self._targetGunItem:GetFeature(EFeatureType.Weapon)
    local desc = weaponFeature:GetRawDescObj()
    if not isvalid(desc) then
      return
    end
    if not self._componentId then
      if self._formType == 6 then
        self._bIsSatisfied = true
        self:BpSetRequiredTermStatus(true)
        return
      end
      if #self._subAttributeIDList == 0 then
        local weaponDataAttr = FWeaponDataAttribute()
        weaponDataAttr = WeaponHelperTool.GetWeaponDataAttribute(weaponDataAttr, desc)
        local curValue
        if defaultInfoType == 1 then
          curValue = self:_GetWeaponHarmValue(weaponFeature, weaponDataAttr)
        else
          local additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(desc)
          for index, value in pairs(additionalInfo) do
            if index == defaultInfoTypeList[defaultInfoType] then
              curValue = MathUtil.GetRoundingNum(additionalInfo:Get(index))
              break
            end
          end
        end
        self._bIsSatisfied = false
        if curValue and curValue >= self._meetValue then
          self._bIsSatisfied = true
        end
        self:BpSetRequiredTermStatus(self._bIsSatisfied)
      else
        self._wtQuestObjWeaponInfoValue:Collapsed()
        self._bIsSatisfied = Module.Gunsmith:IsWeaponEquippedWithOneOfTargetComponents(self._subAttributeIDList, desc)
        self:BpSetRequiredTermStatus(self._bIsSatisfied)
      end
    else
      self._wtQuestObjWeaponInfoValue:Collapsed()
      self._bIsSatisfied = Module.Gunsmith:IsWeaponEquippedWithOneOfTargetComponents({
        self._componentId
      }, desc)
      self:BpSetRequiredTermStatus(self._bIsSatisfied)
    end
  end
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 137-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:_GetWeaponHarmValue]
QuestObjectiveCompoDesc.GetWeaponHarmValue = function(self, weaponFeature, weaponDataAttr)
  local damage, poorDamage, damageStr
  damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
  poorDamage = damage
  local poorWeaponId = weaponFeature:GetPoorWeaponId()
  if 0 < poorWeaponId then
    local poorDamageStr
    poorDamage, poorDamageStr = WeaponHelperTool.GetPoorWeaponAttDamge(weaponDataAttr, poorWeaponId)
    if bShowPoorWeaponInfo then
      damageStr = poorDamageStr
    end
  end
  local armorDamage = WeaponHelperTool.GetWeaponArmorDamge(weaponDataAttr)
  local harmValue, armorDamageValue = self:_CalcWeaponHarm(damage, armorDamage)
  local StrharmValue = MathUtil.GetRoundingNum(harmValue)
  if self._targetGunItem.itemSubType == ItemConfig.EWeaponItemType.Shotgun then
    StrharmValue = StrharmValue * WeaponAssemblyTool.GetProjectileNumPerShot(self._targetGunItem.id)
  end
  return StrharmValue
end

-- Original source @QuestObjectiveCompoDesc.lua, lines 160-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestObjectiveCompoDesc][string:_CalcWeaponHarm]
QuestObjectiveCompoDesc.CalcWeaponHarm = function(self, damageValue, armorDamageValue)
  local curBulletId
  local weaponFeature = self._targetGunItem:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:GetRawDescObj() then
    curBulletId = weaponFeature:GetRawDescObj():GetCurrentAmmoItemId()
  else
    return damageValue, armorDamageValue
  end
  local harmValue = damageValue
  local armorDamageValue = armorDamageValue
  if curBulletId ~= 0 then
    local bulletCfg = WeaponHelperTool.GetAmmoConfig(curBulletId)
    if bulletCfg then
      harmValue = harmValue * bulletCfg.DamageRate
      armorDamageValue = armorDamageValue * bulletCfg.ArmorDamageRate
    end
  end
  return math.round(harmValue), math.round(armorDamageValue)
end

return QuestObjectiveCompoDesc
