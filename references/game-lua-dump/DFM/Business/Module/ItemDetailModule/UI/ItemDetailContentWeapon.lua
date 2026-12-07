-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon
-- Debug sources: @ItemDetailContentWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentWeapon = {}

-- Original source @ItemDetailContentWeapon.lua, lines 32-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:Ctor]
ItemDetailContentWeapon.Ctor = function(self)
  self._itemInfo = nil
  self._wtWeaponBox = self:Wnd("WeaponVerticalBox", UIWidgetBase)
  self._wtSizeBox = self:Wnd("DFSizeBox_0", UIWidgetBase)
  self._wtWeaponDropDown = UIUtil.WndDropDownBox(self, "wtWeaponDropDown", self.OnWeaponCheckedIndexChanged)
  self._wtAddition = self:Wnd("WBP_WBP_ItemDetailContent_attribute", UIWidgetBase)
  self._wtAddition:Event("OnCheckedBoxStateChangedNative", self._OnAdditionBtnClick, self)
  self._wtAddition:Collapsed()
  self._wtAddition2 = self:Wnd("WBP_WBP_ItemDetailContent_attribute_1", UIWidgetBase)
  self._wtAddition2:Event("OnCheckedBoxStateChangedNative", self._OnAdditionBtnClick2, self)
  self._wtAddition2:Collapsed()
  self.wtEffectiveRange = self:Wnd("WBP_ItemDetailContent_LimitGroup_1", UIWidgetBase)
  self.wtEffectiveRange:SetAttributeType(ItemDetailConfig.WeaponAttributeType.FireRange)
  self._wtRecoilControlItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_2", UIWidgetBase)
  self._wtRecoilControlItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.recoilControl)
  self._wtHandlingItem = self:Wnd("WBP_ItemDetailContent_LimitGroup", UIWidgetBase)
  self._wtHandlingItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.ControlSpeed)
  self._wtStabilityItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_4", UIWidgetBase)
  self._wtStabilityItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Control)
  self._wtWaistItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_3", UIWidgetBase)
  self._wtWaistItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Waist)
  self._wtHarmItem = self:Wnd("WBP_ItemDetailContent_LimitGroup_7", UIWidgetBase)
  self._wtHarmItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Damage)
  self._wtArmorDamageEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
  self._wtArmorDamageEffect = self._wtArmorDamageEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtFireSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireSpeedEffect = self._wtFireSpeedEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtBulletCapacityEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase)
  self._wtBulletCapacityEffect = self._wtBulletCapacityEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtFireModeEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase)
  self._wtFireModeEffect = self._wtFireModeEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtInitialSpeedEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase)
  self._wtInitialSpeedEffect = self._wtInitialSpeedEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtShotDistanceEffectPanel = self:Wnd("WBP_ItemDetailContent_Effect_5", UIWidgetBase)
  self._wtShotDistanceEffect = self._wtShotDistanceEffectPanel:Wnd("DFTextBlock", UITextBlock)
  self._wtArmorDamageLevel = self:Wnd("WBP_ItemDetailContent_Effect_6", UIWidgetBase)
  self._wtArmorDamageLevelText = self._wtArmorDamageLevel:Wnd("DFTextBlock", UITextBlock)
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", ItemDetailContent_ListContent)
  self._wtWeaponAdaptsWrapBox = self:Wnd("wWeaponAdaptsWrapBox", UIWidgetBase)
  self._wtBullet = self:Wnd("wArmorPiercingLevel", UIWidgetBase)
  self._bIsItemOnWeaponRack = false
  self._fUnEquipWeaponBulletCallback = nil
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._allAdapterWeakUI = {}
  self._sortedSocketArray = {}
  self._pendingUnEquipAdapterItemId = nil
  self._pendingUnEquipAdapterGids = {}
  self._pendingUnEquipAdapterSocketID = nil
  self._needFocusAfterRefresh = false
  self._focusTargetSocketID = nil
  self._focusExcludeGids = {}
  self._weaponAttrOffset = nil
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._isTearAdapter = false
  self._weaponTipsShowDirection = nil
  self._weaponTipsAlignWidget = nil
  self._partSocketdataContainer = RecycleContainer:NewIns(GunsmithWeaponSocketBaseData)
  self._curWeaponFireTypeIndex = 0
end

-- Original source @ItemDetailContentWeapon.lua, lines 147-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:Destroy]
ItemDetailContentWeapon.Destroy = function(self)
  releaseobject(self._partSocketdataContainer)
  self._partSocketdataContainer = nil
  self._weaponAttribute = nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 153-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_Reset]
ItemDetailContentWeapon.Reset = function(self)
  self._usedAdapterWeakUIPointer = 0
  for _, weakUI in ipairs(self._allAdapterWeakUI) do
    local uIIns = getfromweak(weakUI)
    if uIIns and isvalid(uIIns) and uIIns.IsValid and uIIns:IsValid() then
      uIIns:Collapsed()
    end
  end
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._partSocketdataContainer:Reset()
  self._sortedSocketArray = {}
end

-- Original source @ItemDetailContentWeapon.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnShow]
ItemDetailContentWeapon.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentWeapon.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnHide]
ItemDetailContentWeapon.OnHide = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemDetailContentWeapon.lua, lines 174-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_AddEventListener]
ItemDetailContentWeapon.AddEventListener = function(self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtWeaponPrepareEquip, self._SetWeaponPrepareDetail, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtWeaponNoPrepareEquip, self._NoWeaponPrepare, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._CancelDrop, self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnUnEquipAmmoResult:Add(self._OnBulletUnEquip, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyDepositPropUpdateRes, self._OnAdapterUnEquipResult, self)
end

-- Original source @ItemDetailContentWeapon.lua, lines 182-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_RemoveEventListener]
ItemDetailContentWeapon.RemoveEventListener = function(self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnUnEquipAmmoResult:Remove(self._OnBulletUnEquip, self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContentWeapon.lua, lines 187-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_CancelDrop]
ItemDetailContentWeapon.CancelDrop = function(self)
  loginfo("ItemDetailContentWeapon:_CancelDrop")
  self._isTearAdapter = false
  self:_NoWeaponPrepare()
end

-- Original source @ItemDetailContentWeapon.lua, lines 193-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnWeaponCheckedIndexChanged]
ItemDetailContentWeapon.OnWeaponCheckedIndexChanged = function(self, idx)
  loginfo("ItemDetailContentWeapon:OnWeaponCheckedIndexChanged idx =", idx)
  if self._curWeaponFireTypeIndex ~= idx then
    self._curWeaponFireTypeIndex = idx
    local optionText = ItemDetailConfig.FireTypeList
    local fireTypeText = optionText[self._curWeaponFireTypeIndex + 1]
    self._wtWeaponDropDown:BP_SetMainTabText(fireTypeText)
    self:_SetWeaponDetail()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 219-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_OnAdditionBtnClick]
ItemDetailContentWeapon.OnAdditionBtnClick = function(self, bChecked)
  if bChecked then
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.WeaponCompared)
    self:_SetBtnWeaponPrepareDetail()
  else
    self:_NoWeaponPrepare()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 229-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_OnAdditionBtnClick2]
ItemDetailContentWeapon.OnAdditionBtnClick2 = function(self)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetail_SecondWeaponDetaill, nil, nil, self._itemInfo, nil, bSinglePumpFireMode)
end

-- Original source @ItemDetailContentWeapon.lua, lines 234-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_NoWeaponPrepare]
ItemDetailContentWeapon.NoWeaponPrepare = function(self)
  loginfo("ItemDetailContentWeapon:_NoWeaponPrepare")
  for index, value in pairs(self._additionalInfo) do
    local preValue = self._namalAdditionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self.wtEffectiveRange:SetVisibility(ESlateVisibility.Visible)
      self.wtEffectiveRange:SetDescText(string.format(ItemDetailConfig.Loc.weaponRange, MathUtil.GetRoundingNum(value)))
      self.wtEffectiveRange:SetProgress(math.clamp(value / 150, 0, 1))
      self.wtEffectiveRange:SetSliderScope(0, 150)
      self.wtEffectiveRange:SetSliderNum(preValue)
    elseif index == 3 then
      self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Visible)
      self._wtRecoilControlItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtRecoilControlItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtRecoilControlItem:SetSliderNum(preValue)
    elseif index == 4 then
      self._wtWaistItem:SetVisibility(ESlateVisibility.Visible)
      self._wtWaistItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtWaistItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtWaistItem:SetSliderNum(preValue)
    elseif index == 5 then
      self._wtHandlingItem:SetVisibility(ESlateVisibility.Visible)
      self._wtHandlingItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtHandlingItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtHandlingItem:SetSliderNum(preValue)
    elseif index == 6 then
      self._wtStabilityItem:SetVisibility(ESlateVisibility.Visible)
      self._wtStabilityItem:SetDescText(tostring(MathUtil.GetRoundingNum(value)))
      self._wtStabilityItem:SetProgress(math.clamp(value / 100, 0, 1))
      self._wtStabilityItem:SetSliderNum(preValue)
    end
  end
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailContentWeapon.lua, lines 285-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetWeaponPrepareDetail]
ItemDetailContentWeapon.SetWeaponPrepareDetail = function(self, additionalInfo)
  additionalInfo = setdefault(additionalInfo, self._additionalInfo)
  loginfo("[_SetWeaponPrepareDetail]")
  for index, value in pairs(self._additionalInfo) do
    local preValue = additionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
      self.wtEffectiveRange:SetVisibility(ESlateVisibility.Visible)
      self.wtEffectiveRange:SetDescText(string.format(ItemDetailConfig.Loc.weaponRange, MathUtil.GetRoundingNum(preValue)))
      self.wtEffectiveRange:SetCompareProgress(math.clamp(value / 150, 0, 1), preValue / 150, 0, 1)
    elseif index == 3 then
      self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Visible)
      self._wtRecoilControlItem:SetDescText(string.format("%d", MathUtil.GetRoundingNum(preValue)))
      self._wtRecoilControlItem:SetCompareProgress(math.clamp(value / 100, 0, 1), preValue / 100, 0, 1)
    elseif index == 4 then
      self._wtWaistItem:SetVisibility(ESlateVisibility.Visible)
      self._wtWaistItem:SetDescText(string.format("%d", MathUtil.GetRoundingNum(preValue)))
      self._wtWaistItem:SetCompareProgress(math.clamp(value / 100, 0, 1), preValue / 100, 0, 1)
    elseif index == 5 then
      self._wtHandlingItem:SetVisibility(ESlateVisibility.Visible)
      self._wtHandlingItem:SetDescText(tostring(MathUtil.GetRoundingNum(preValue)))
      self._wtHandlingItem:SetCompareProgress(math.clamp(value / 100, 0, 1), preValue / 100, 0, 1)
    elseif index == 6 then
      self._wtStabilityItem:SetVisibility(ESlateVisibility.Visible)
      self._wtStabilityItem:SetDescText(string.format("%d", MathUtil.GetRoundingNum(preValue)))
      self._wtStabilityItem:SetCompareProgress(math.clamp(value / 100, 0, 1), preValue / 100, 0, 1)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 321-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetBtnWeaponPrepareDetail]
ItemDetailContentWeapon.SetBtnWeaponPrepareDetail = function(self, additionalInfo)
  additionalInfo = setdefault(additionalInfo, self._additionalInfo)
  loginfo("[_SetWeaponPrepareDetail]")
  self._wtHandlingItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self.wtEffectiveRange:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetSliderVisible(ESlateVisibility.Collapsed)
  self._wtHarmItem:SetSliderVisible(ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailContentWeapon.lua, lines 333-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_OnBulletUnEquip]
ItemDetailContentWeapon.OnBulletUnEquip = function(self, itemId, gunGid, resultCode)
  if self._itemInfo and self._itemInfo.gid == gunGid then
    self:_SetWeaponDetail()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetWeaponAttributes]
ItemDetailContentWeapon.SetWeaponAttributes = function(self)
end

-- Original source @ItemDetailContentWeapon.lua, lines 343-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnDrop]
ItemDetailContentWeapon.OnDrop = function(self, InGeometry, InDragDropEvent, operation)
  if self._isTearAdapter then
    return
  end
  if operation and operation.DefaultDragVisual and operation.DefaultDragVisual.item then
    local item = operation.DefaultDragVisual.item
    local adapterFeature = item:GetFeature(EFeatureType.Adapter)
    if not adapterFeature then
      return
    end
    if Module.FastEquip:CheckFastEquip(item, self._itemInfo, false) and adapterFeature and adapterFeature:IsAdapter() then
      Module.FastEquip:FastEquip(item, self._itemInfo)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 362-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnDragEnter]
ItemDetailContentWeapon.OnDragEnter = function(self, InGeometry, InDragDropEvent, operation)
  if self._isTearAdapter then
    return
  end
  if not operation.DefaultDragVisual then
    return
  end
  local item = operation.DefaultDragVisual.item
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if not adapterFeature then
    return
  end
  if Module.FastEquip:CheckFastEquip(item, self._itemInfo, false) then
    local adpaterItemIds = {}
    local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
    weaponFeature:ForEachPropInfo(function(propInfo)
      table.insert(adpaterItemIds, propInfo.id)
    end)
    table.insert(adpaterItemIds, item.id)
    local gunItem = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(weaponFeature:GetPresetWeaponId())
    gunItem = gunItem or WeaponAssemblyTool.CreatePreviewPresetGun(weaponFeature:GetPresetWeaponId())
    if not gunItem then
      loginfo("Can't get gunItem, plz check")
      return
    end
    local tmpDesc = gunItem:GetModularDesc()
    self:SetFireType(tmpDesc)
    local additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(tmpDesc)
    loginfo("ItemDetailContentWeapon:OnDragEnter true")
    self._isOperateEquip = true
    self._dropIsMe = true
    self:_SetWeaponPrepareDetail(additionalInfo)
    Module.CommonWidget:PostNotifyDragEnter(self, InGeometry, InDragDropEvent, operation)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 400-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnDragLeave]
ItemDetailContentWeapon.OnDragLeave = function(self, InGeometry, InDragDropEvent, operation)
  if self._isTearAdapter then
    return
  end
  self:_NoWeaponPrepare()
end

-- Original source @ItemDetailContentWeapon.lua, lines 407-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:Reset]
ItemDetailContentWeapon.Reset__L407_421 = function(self)
  self._bIsItemOnWeaponRack = false
  self._fUnEquipWeaponBulletCallback = nil
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._weaponAttrAlignment = FVector2D(0, 0)
  self._weaponShowState = ItemDetailConfig.ETipsWeaponShowState.Auto
  self._wtHandlingItem:SetVisibility(ESlateVisibility.Collapsed)
  self.wtEffectiveRange:SetVisibility(ESlateVisibility.Collapsed)
  self._wtRecoilControlItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtWaistItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtStabilityItem:SetVisibility(ESlateVisibility.Collapsed)
  self:SetWeaponTipsShowDirection(nil)
end

-- Original source @ItemDetailContentWeapon.lua, lines 424-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetItem]
ItemDetailContentWeapon.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._curWeaponFireTypeIndex = 0
  if exArgs then
    if exArgs.bCanDragAdapter then
      self._bCanDragAdapter = exArgs.bCanDragAdapter
    end
    if exArgs.bAdapterCanFastUnequip then
      self._bAdapterCanFastUnequip = exArgs.bAdapterCanFastUnequip
    end
    if exArgs.bAdapterTipsShowBtton then
      self._bAdapterTipsShowBtton = exArgs.bAdapterTipsShowBtton
    end
    if exArgs.weaponShowState then
      self._weaponShowState = exArgs.weaponShowState
    end
    if exArgs.fUnEquipWeaponBulletCallback then
      logerror("[DEBUG UnequipBullet] SetItem: exArgs has fUnEquipWeaponBulletCallback, setting it")
      self._fUnEquipWeaponBulletCallback = exArgs.fUnEquipWeaponBulletCallback
    else
      logerror("[DEBUG UnequipBullet] SetItem: exArgs has NO fUnEquipWeaponBulletCallback, clearing it, had callback=", tostring(self._fUnEquipWeaponBulletCallback ~= nil))
      self._fUnEquipWeaponBulletCallback = nil
    end
  end
  self:_Reset()
  self:_InitAttributesItem()
  self:_InternalUpdateWeaponDropDownUI()
  self:_SetWeaponDetail()
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._bIsItemOnWeaponRack = self:IsItemOnWeaponRack() and not ItemOperaTool.CheckRunCollectionRoomLootingLogic()
  local bIsMP = armedForceMode == EArmedForceMode.MP
  local bShowBullet = not bIsMP and not self:IsItemOnWeaponRack()
  self:SetWeaponBulletVisible(bShowBullet)
  if self._bIsItemOnWeaponRack then
    self:SetAdapterDragState(false)
    self:SetAdapterTipsShowButtonState(false)
    self:SetAdapterFastUnequipState(false)
  end
  if bFrontEnd then
    self.bShowBtn = true
    self.btnTypeCfg = {
      fOnClickWithSelf = CreateCallBack(self._OnAdditionBtnClick2, self),
      txt = ItemDetailConfig.Loc.detailAttr,
      pcRightIcon = ItemDetailConfig.pcRightIconList.DetailAttr,
      btnType = ItemDetailConfig.ItemBtnKey.WeaponDetailAttr
    }
  else
    self.bShowBtn = false
    self.btnTypeCfg = nil
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 496-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetWeaponDetail]
ItemDetailContentWeapon.SetWeaponDetail = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  local desc = weaponFeature:GetRawDescObj()
  if not self._weaponAttribute then
    self._weaponAttribute = FWeaponDataAttribute()
  end
  self:SetFireType(desc)
  self._weaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._weaponAttribute, desc)
  local weaponDataAttr = self._weaponAttribute
  weaponDataAttr = WeaponHelperTool.GetWeaponDataAttribute(weaponDataAttr, desc)
  local bPoorWeapon = weaponFeature:IsShowPoorWeapon()
  local bShowPoorWeaponInfo = self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.PoorShowDiff or self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.PoorNotShowDiff or self._weaponShowState == ItemDetailConfig.ETipsWeaponShowState.Auto and bPoorWeapon
  local poorWeaponId = weaponFeature:GetPoorWeaponId()
  local damage, poorDamage, damageStr
  damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
  poorDamage = damage
  if 0 < poorWeaponId then
    local poorDamageStr
    poorDamage, poorDamageStr = WeaponHelperTool.GetPoorWeaponAttDamge(weaponDataAttr, poorWeaponId)
    if bShowPoorWeaponInfo then
      damageStr = poorDamageStr
    end
  end
  local armorDamage = WeaponHelperTool.GetWeaponArmorDamge(weaponDataAttr)
  local weaponPropInfo = self._itemInfo and self._itemInfo.GetRawPropInfo and self._itemInfo:GetRawPropInfo() or nil
  local _, clipAmmoStr = WeaponHelperTool.GetWeaponAttCarriedAmmoCount(weaponDataAttr, weaponPropInfo)
  local _, maxCarriedAmmoStr = WeaponHelperTool.GetWeaponAttMaxCarriedAmmo(weaponDataAttr)
  local initialSpeed, initSpeedStr = WeaponHelperTool.GetFlySpeed(weaponDataAttr)
  local harmValue, armorDamageValue = self:CalcWeaponHarm(damage, armorDamage)
  local fireMode = WeaponHelperTool.GetFireMode(weaponDataAttr)
  local curBulletId = 0
  if desc then
    curBulletId = desc:GetCurrentAmmoItemId()
  end
  local StrHarmValue = tostring(harmValue)
  local StrArmorDamageValue = tostring(armorDamageValue)
  local strProjectileNum
  if self._itemInfo.itemSubType == ItemConfig.EWeaponItemType.Shotgun then
    if curBulletId ~= 0 then
      local AmmoConfig = WeaponHelperTool.GetAmmoConfig(curBulletId)
      if AmmoConfig and AmmoConfig.ProjectileNum > 1 then
        local StrVaule = tostring(AmmoConfig.ProjectileNum)
        StrVaule = string.gsub(StrVaule, "%.0+$", "")
        strProjectileNum = StrVaule
        StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
        StrArmorDamageValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrArmorDamageValue, strProjectileNum)
      end
    else
      strProjectileNum = WeaponAssemblyTool.GetProjectileNumPerShot(weaponFeature:GetWeaponRecId())
      StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
      StrArmorDamageValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrArmorDamageValue, strProjectileNum)
    end
  end
  self._wtHarmItem:SetVisibility(ESlateVisibility.Visible)
  self._wtHarmItem:SetDescText(StrHarmValue)
  self._wtHarmItem:SetProgress(math.clamp(harmValue / 100, 0, 1))
  self._wtHarmItem:SetSliderNum(harmValue)
  self._wtArmorDamageEffect:SetText(tostring(StrArmorDamageValue))
  self._wtBulletCapacityEffect:SetText(clipAmmoStr)
  self._wtInitialSpeedEffect:SetText(initSpeedStr)
  local fireModeStrTable = {}
  for key, value in pairs(fireMode) do
    table.insert(fireModeStrTable, ItemDetailConfig.EFireMode[value])
  end
  if #fireModeStrTable == 1 then
    self._wtFireModeEffect:SetText(fireModeStrTable[1])
  elseif #fireModeStrTable == 2 then
    self._wtFireModeEffect:SetText(string.format(ItemDetailConfig.Loc.FireMode, fireModeStrTable[1], fireModeStrTable[2]))
  elseif 3 <= #fireModeStrTable then
    self._wtFireModeEffect:SetText(string.format(ItemDetailConfig.Loc.FireMode2, fireModeStrTable[1], fireModeStrTable[2], fireModeStrTable[3]))
  end
  local _, fireRateStr = WeaponHelperTool.GetWeaponAttFireRate(weaponDataAttr)
  self._wtFireSpeedEffect:SetText(fireRateStr)
  self._additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(desc)
  local gunItem = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(weaponFeature:GetPresetWeaponId())
  gunItem = gunItem or WeaponAssemblyTool.CreatePreviewPresetGun(weaponFeature:GetPresetWeaponId())
  if not gunItem then
    logerror("Can't get gunItem, plz check")
    return
  end
  local tmpDesc = gunItem:GetModularDesc()
  self:SetFireType(tmpDesc)
  self._namalAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(tmpDesc)
  self:_NoWeaponPrepare()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponAdaptsWrapBox)
  self._allAdapterWeakUI = {}
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(desc)
  local allWeaponPartNodes = allNodeTree.AllNodes
  local socketArray = {}
  local rootNodeSocketList
  local adapterIdArray = {}
  for key, node in pairs(allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater and 0 < node.AllSocketList:Num() then
      if rootNodeSocketList == nil then
        rootNodeSocketList = node.AllSocketList
      end
      for _, socket in pairs(node.AllSocketList) do
        local tempNode
        if 0 <= socket.AttachPartIndex then
          tempNode = allWeaponPartNodes:Get(socket.AttachPartIndex)
        end
        local luaSocket = self._partSocketdataContainer:Add()
        luaSocket:SetData(socket, tempNode, socket.flag, allWeaponPartNodes)
        local bShowable = Module.Gunsmith:GetIsShowSocketNode(luaSocket:GetValidPartItemList())
        if luaSocket:CanBeInteraction() and bShowable then
          table.insert(socketArray, luaSocket)
        end
      end
    end
  end
  if #socketArray == 0 then
    logerror("#socketArray = 0")
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
  else
    local function getSocketIdInRootNode(nodeIdx)
      for idx, socket in ipairs(rootNodeSocketList) do
        if socket.AttachPartIndex == nodeIdx then
          return socket.SocketId
        end
      end
      return 0
    end
    
    local function sortFunc(socket1, socket2)
      if socket1:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return true
      end
      if socket2:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
        return false
      end
      if socket1:GetParentPartIndex() == socket2:GetParentPartIndex() then
        return socket1:GetSocketID() < socket2:GetSocketID()
      end
      if socket1:GetParentPartIndex() == 0 then
        if socket2:GetParentPartIndex() == socket1:GetAttachPartIndex() then
          return true
        end
        return socket1:GetSocketID() < getSocketIdInRootNode(socket2:GetParentPartIndex())
      end
      if socket2:GetParentPartIndex() == 0 then
        if socket1:GetParentPartIndex() == socket2:GetAttachPartIndex() then
          return false
        end
        return getSocketIdInRootNode(socket1:GetParentPartIndex()) < socket2:GetSocketID()
      end
      return getSocketIdInRootNode(socket1:GetParentPartIndex()) < getSocketIdInRootNode(socket2:GetParentPartIndex())
    end
    
    table.sort(socketArray, sortFunc)
    self._sortedSocketArray = socketArray
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    
    local function fLoadFinLogic()
      for idx, socket in ipairs(socketArray) do
        if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker then
          self._usedAdapterWeakUIPointer = self._usedAdapterWeakUIPointer + 1
          local uIIns = getfromweak(self._allAdapterWeakUI[self._usedAdapterWeakUIPointer])
          if uIIns and isvalid(uIIns) and uIIns.IsValid and uIIns:IsValid() then
            uIIns:ReInit(socket, self._itemInfo, self)
            self:OnCreateSubUIFinished(uIIns, bShowPoorWeaponInfo)
          else
            Facade.LuaFramingManager:RegisterFrameTask(self.AddAdapteItem, self, {socket, bShowPoorWeaponInfo})
          end
          if socket:IsShowPart() then
            table.insert(adapterIdArray, socket:GetAttachItemId())
          end
        end
      end
    end
    
    local function fLoadFinCallback(mapPath2ResIns)
      fLoadFinLogic()
    end
    
    if Facade.UIManager:CheckUIHasBeenLoaded(UIName2ID.ItemDetailAdapterItem) then
      fLoadFinLogic()
    else
      Facade.UIManager:AsyncLoadUIResOnly(UIName2ID.ItemDetailAdapterItem, fLoadFinCallback, nil)
    end
  end
  local curBulletId = 0
  if self._fUnEquipWeaponBulletCallback then
    self:SetAssemblyQuickOperationInfo(self._fUnEquipWeaponBulletCallback)
  elseif desc ~= nil then
    curBulletId = desc:GetCurrentAmmoItemId()
    self._wtBullet:SetBullet(curBulletId, self._itemInfo.gid, weaponFeature:GetWeaponRecId())
  end
  if curBulletId and curBulletId ~= 0 then
    local ammoRow = WeaponHelperTool.GetAmmoConfig(curBulletId)
    if ammoRow then
      local AttackLevelCorrection = attackLevelDetailCorrectionMgr:GetRowByGroupId(ammoRow.AttackGroupId)
      local armorDamageAttenuationLevel = AttackLevelCorrection.DisplayLevelTxt
      self._wtArmorDamageLevelText:SetText(armorDamageAttenuationLevel)
      local tipsConfig = {}
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_1,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level1.ArmorDifferenceParam * armorDamageValue, 1))
      })
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_2,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level2.ArmorDifferenceParam * armorDamageValue, 1))
      })
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_3,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level3.ArmorDifferenceParam * armorDamageValue, 1))
      })
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_4,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level4.ArmorDifferenceParam * armorDamageValue, 1))
      })
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_5,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level5.ArmorDifferenceParam * armorDamageValue, 1))
      })
      table.insert(tipsConfig, {
        name = ItemDetailConfig.Loc.ArmorDamageLevel.Level_6,
        value = string.format("%.1f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level6.ArmorDifferenceParam * armorDamageValue, 1))
      })
      self._wtArmorDamageLevel:InitTipData(ItemDetailConfig.EWeaponTipsUIType.BulletDamageLevel, tipsConfig, ItemDetailConfig.Loc.ArmorDamageLevel.Text)
      self._wtArmorDamageLevel:SetVisibility(ESlateVisibility.Visible)
    else
      loginfo("ItemDetailContentWeapon:_SetWeaponDetail() curBulletId not in WeaponPart/AmmoDataTable! curBulletId:", curBulletId)
    end
  else
    self._wtArmorDamageLevel:SetVisibility(ESlateVisibility.Collapsed)
  end
  local recId = weaponFeature:GetWeaponRecId()
  local attributeConfig = WeaponHelperTool.GetWeaponAttributeConfig(recId)
  local shotDistance = ""
  if attributeConfig then
    shotDistance = attributeConfig.ShotDistance or 100
    for idx, adpaterId in ipairs(adapterIdArray) do
      local FunctionParamRow = ItemDetailLogic.GetFunctionParamByAdapterId(adpaterId)
      if FunctionParamRow then
        shotDistance = shotDistance * FunctionParamRow.Param3
      end
    end
    shotDistance = MathUtil.GetRoundingNum(shotDistance)
    shotDistance = string.format(ItemDetailConfig.Loc.weaponRange, shotDistance)
  end
  self._wtShotDistanceEffect:SetText(shotDistance)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtArmorDamageEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtShotDistanceEffectPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 773-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_InitAttributesItem]
ItemDetailContentWeapon.InitAttributesItem = function(self)
  self.wtEffectiveRange:SetAttributeType(ItemDetailConfig.WeaponAttributeType.FireRange)
  self._wtRecoilControlItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.recoilControl)
  self._wtHandlingItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.ControlSpeed)
  self._wtStabilityItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Control)
  self._wtWaistItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Waist)
  self._wtHarmItem:SetAttributeType(ItemDetailConfig.WeaponAttributeType.Damage)
end

-- Original source @ItemDetailContentWeapon.lua, lines 810-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetAdapterDragState]
ItemDetailContentWeapon.SetAdapterDragState = function(self, bCanDrag)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterDragState, {bCanDrag})
end

-- Original source @ItemDetailContentWeapon.lua, lines 814-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetAdapterTipsShowButtonState]
ItemDetailContentWeapon.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterTipsShowButtonState, {bTipsShowBtton})
end

-- Original source @ItemDetailContentWeapon.lua, lines 818-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetAdapterFastUnequipState]
ItemDetailContentWeapon.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterFastUnequipState, {bCanFastUnequip})
end

-- Original source @ItemDetailContentWeapon.lua, lines 822-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetAdapterDragState]
ItemDetailContentWeapon.SetAdapterDragState__L822_835 = function(self, bCanDrag)
  if self._bIsItemOnWeaponRack and bCanDrag then
    bCanDrag = false
  end
  self._bCanDragAdapter = bCanDrag
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:SetDragState(self._bCanDragAdapter)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 837-850.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetAdapterTipsShowButtonState]
ItemDetailContentWeapon.SetAdapterTipsShowButtonState__L837_850 = function(self, bTipsShowBtton)
  if self._bIsItemOnWeaponRack and bTipsShowBtton then
    bTipsShowBtton = false
  end
  self._bAdapterTipsShowBtton = bTipsShowBtton
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:SetTipsShowButtonState(self._bAdapterTipsShowBtton)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 852-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_SetAdapterFastUnequipState]
ItemDetailContentWeapon.SetAdapterFastUnequipState__L852_865 = function(self, bCanFastUnequip)
  if self._bIsItemOnWeaponRack and bCanFastUnequip then
    bCanFastUnequip = false
  end
  self._bAdapterCanFastUnequip = bCanFastUnequip
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:SetFastUnequipState(self._bAdapterCanFastUnequip)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 868-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponAttrOffset]
ItemDetailContentWeapon.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  self._weaponAttrOffset = weaponAttrOffset
  self._weaponAttrAlignment = weaponAttrAlignment
end

-- Original source @ItemDetailContentWeapon.lua, lines 874-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponShowState]
ItemDetailContentWeapon.SetWeaponShowState = function(self, showState)
  self._weaponShowState = showState
end

-- Original source @ItemDetailContentWeapon.lua, lines 878-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponAdapterVisible]
ItemDetailContentWeapon.SetWeaponAdapterVisible = function(self, bVisible)
  if bVisible then
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtWeaponAdaptsContent:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 886-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponBulletVisible]
ItemDetailContentWeapon.SetWeaponBulletVisible = function(self, bVisible)
  if bVisible then
    self._wtBullet:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBullet:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 895-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponBulletUnEquipVisible]
ItemDetailContentWeapon.SetWeaponBulletUnEquipVisible = function(self, bVisible)
  if bVisible then
    self._wtBullet:SetWeaponBulletUnEquipVisible(bVisible)
  else
    self._wtBullet:SetWeaponBulletUnEquipVisible(bVisible)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 904-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:HideAllTipsBtn]
ItemDetailContentWeapon.HideAllTipsBtn = function(self)
  self:_TryCallSelfWaitLoadFunc(self._HideAllTipsBtn, {})
end

-- Original source @ItemDetailContentWeapon.lua, lines 908-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_HideAllTipsBtn]
ItemDetailContentWeapon.HideAllTipsBtn__L908_917 = function(self)
  self._wtBullet:SetTipsBtnVisible(false)
  for _, weakUIIns in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:SetCanClick(false)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetWeaponTipsShowDirection]
ItemDetailContentWeapon.SetWeaponTipsShowDirection = function(self, direction)
  self._weaponTipsShowDirection = direction
end

-- Original source @ItemDetailContentWeapon.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetBigTipsAlignWidget]
ItemDetailContentWeapon.SetBigTipsAlignWidget = function(self, widget)
  self._weaponTipsAlignWidget = widget
end

-- Original source @ItemDetailContentWeapon.lua, lines 927-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetAssemblyQuickOperationInfo]
ItemDetailContentWeapon.SetAssemblyQuickOperationInfo = function(self, fUnEquipWeaponBulletCallback)
  local curShowBullet = WeaponAssemblyTool.GetCurShowWeaponBullet(self._itemInfo:GetRawPropInfo())
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  if curShowBullet then
    self._wtBullet:SetBullet(curShowBullet.id, self._itemInfo.gid, weaponFeature:GetWeaponRecId())
  else
    self._wtBullet:SetBullet(0, self._itemInfo.gid, weaponFeature:GetWeaponRecId())
  end
  self._wtBullet:SetUnEquipWeaponBulletCallback(fUnEquipWeaponBulletCallback)
end

-- Original source @ItemDetailContentWeapon.lua, lines 939-941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:GetRootItem]
ItemDetailContentWeapon.GetRootItem = function(self)
  return self._itemInfo
end

-- Original source @ItemDetailContentWeapon.lua, lines 943-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:PlayInAnim]
ItemDetailContentWeapon.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentWeapon_in)
end

-- Original source @ItemDetailContentWeapon.lua, lines 947-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:CalcWeaponHarm]
ItemDetailContentWeapon.CalcWeaponHarm = function(self, damageValue, armorDamageValue)
  local curBulletId
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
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

-- Original source @ItemDetailContentWeapon.lua, lines 970-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnClose]
ItemDetailContentWeapon.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self._wtWeaponAdaptsContent, self._wtWeaponAdaptsWrapBox)
  self._allAdapterWeakUI = {}
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._pendingUnEquipAdapterItemId = nil
  self._pendingUnEquipAdapterGids = {}
  self._pendingUnEquipAdapterSocketID = nil
  self._needFocusAfterRefresh = false
  self._focusTargetSocketID = nil
  self._focusExcludeGids = {}
end

-- Original source @ItemDetailContentWeapon.lua, lines 988-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_FindNextAdapterItem]
ItemDetailContentWeapon.FindNextAdapterItem = function(self, targetSocketID, unEquippedGids)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return nil
  end
  unEquippedGids = unEquippedGids or {}

  local function isUnEquipped(uiIns)
    if uiIns and uiIns._adapterItem and uiIns._adapterItem.gid then
      for _, gid in ipairs(unEquippedGids) do
        if uiIns._adapterItem.gid == gid then
          return true
        end
      end
    end
    return false
  end

  if not self._sortedSocketArray or #self._sortedSocketArray == 0 then
    if not targetSocketID then
      for idx, weakUI in ipairs(self._allAdapterWeakUI) do
        local uiIns = getfromweak(weakUI)
        if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() and not isUnEquipped(uiIns) and uiIns._adapterItem and uiIns._adapterItem.id and 0 < uiIns._adapterItem.id then
          return uiIns
        end
      end
    end
    return nil
  end
  local targetSocket
  if targetSocketID then
    for idx, socket in ipairs(self._sortedSocketArray) do
      if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and socket:GetSocketID() == targetSocketID then
        targetSocket = socket
        break
      end
    end
  end

  local function hasAdapterItem(socket)
    if not socket then
      return false
    end
    local socketID = socket:GetSocketID()
    for idx, weakUI in ipairs(self._allAdapterWeakUI) do
      local uiIns = getfromweak(weakUI)
      if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() and uiIns.socketInfo and uiIns.socketInfo:GetSocketID() == socketID then
        if not isUnEquipped(uiIns) and uiIns._adapterItem and uiIns._adapterItem.id and uiIns._adapterItem.id > 0 then
          return true
        end
        return false
      end
    end
    return false
  end

  local nextSocket
  if targetSocket then
    local foundTarget = false
    for idx, socket in ipairs(self._sortedSocketArray) do
      if socket == targetSocket then
        foundTarget = true
      elseif foundTarget and socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and hasAdapterItem(socket) then
        nextSocket = socket
        break
      end
    end
  end
  if not nextSocket and targetSocket then
    local lastSocket
    for idx, socket in ipairs(self._sortedSocketArray) do
      if socket == targetSocket then
        nextSocket = lastSocket
        break
      elseif socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and hasAdapterItem(socket) then
        lastSocket = socket
      end
    end
  end
  if not nextSocket and not targetSocket then
    for idx, socket in ipairs(self._sortedSocketArray) do
      if socket:GetSocketPartType() ~= ItemConfig.EAdapterItemType.Attacker and hasAdapterItem(socket) then
        nextSocket = socket
        break
      end
    end
  end
  if nextSocket then
    local nextSocketID = nextSocket:GetSocketID()
    for idx, weakUI in ipairs(self._allAdapterWeakUI) do
      local uiIns = getfromweak(weakUI)
      if uiIns and isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() and not isUnEquipped(uiIns) and uiIns._adapterItem and uiIns._adapterItem.id and uiIns._adapterItem.id > 0 and uiIns.socketInfo and uiIns.socketInfo:GetSocketID() == nextSocketID then
        return uiIns
      end
    end
  end
  return nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 1114-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_FindAdapterItem]
ItemDetailContentWeapon.FindAdapterItem = function(self, targetSocketGUID)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return nil
  end
  local bIsValidArray = self._sortedSocketArray ~= nil and #self._sortedSocketArray ~= 0
  if not bIsValidArray then
    return nil
  end

  local function fIsFindAdapterItem(uiIns, inSocketGUID)
    local bIsValid = isvalid(uiIns) and uiIns.IsValid and uiIns:IsValid() and uiIns.socketInfo and uiIns.socketInfo.GetSocketGUID and uiIns.socketInfo:GetSocketGUID()
    local socketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
    if bIsValid then
      socketGUID = uiIns.socketInfo:GetSocketID()
    end
    return inSocketGUID == socketGUID
  end

  for _, weakUI in ipairs(self._allAdapterWeakUI) do
    local uiIns = getfromweak(weakUI)
    local bIsFind = fIsFindAdapterItem(uiIns, targetSocketGUID)
    if bIsFind then
      return uiIns
    end
  end
  return nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 1145-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_OnAdapterUnEquipResult]
ItemDetailContentWeapon.OnAdapterUnEquipResult = function(self, res)
  if res.result ~= 0 then
    self._pendingUnEquipAdapterItemId = nil
    self._pendingUnEquipAdapterGids = {}
    self._pendingUnEquipAdapterSocketID = nil
    return
  end
  if not self._pendingUnEquipAdapterItemId then
    return
  end
  local pendingSocketID = self._pendingUnEquipAdapterSocketID
  local pendingGid = self._pendingUnEquipAdapterGids[self._pendingUnEquipAdapterItemId]
  local unEquippedGids = {}
  if pendingGid then
    table.insert(unEquippedGids, pendingGid)
  end
  self._pendingUnEquipAdapterItemId = nil
  self._pendingUnEquipAdapterGids = {}
  self._pendingUnEquipAdapterSocketID = nil
  if not self._itemInfo then
    return
  end
  self._needFocusAfterRefresh = true
  self._focusTargetSocketID = pendingSocketID
  self._focusExcludeGids = unEquippedGids
  Facade.LuaFramingManager:RegisterFrameTask(self._DelayedFindAndFocusNextAdapter, self, {pendingSocketID, unEquippedGids})
end

-- Original source @ItemDetailContentWeapon.lua, lines 1183-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_DelayedFindAndFocusNextAdapter]
ItemDetailContentWeapon.DelayedFindAndFocusNextAdapter = function(self, pendingSocketID, unEquippedGids)
  if not self._itemInfo then
    return
  end
  self._needFocusAfterRefresh = false
  self._focusTargetSocketID = nil
  self._focusExcludeGids = {}
  local nextAdapterItem = self:_FindNextAdapterItem(pendingSocketID, unEquippedGids)
  if nextAdapterItem then
    InventoryNavManager.FocusWithTimer(nextAdapterItem, 0.1)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1199-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetPendingUnEquipAdapter]
ItemDetailContentWeapon.SetPendingUnEquipAdapter = function(self, adapterItemId, adapterGid, socketID)
  if IsHD() and WidgetUtil.IsGamepad() then
    self._pendingUnEquipAdapterItemId = adapterItemId
    if not self._pendingUnEquipAdapterGids then
      self._pendingUnEquipAdapterGids = {}
    end
    self._pendingUnEquipAdapterGids[adapterItemId] = adapterGid
    self._pendingUnEquipAdapterSocketID = socketID
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1210-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:OnCreateSubUIFinished]
ItemDetailContentWeapon.OnCreateSubUIFinished = function(self, uiIns, bShowPoorWeaponInfo)
  uiIns:SetVisibility(ESlateVisibility.Visible)
  uiIns:SetDragState(self._bCanDragAdapter)
  uiIns:SetTipsShowButtonState(self._bAdapterTipsShowBtton)
  uiIns:SetFastUnequipState(self._bAdapterCanFastUnequip)
  uiIns:SetOnPoorWeapon(bShowPoorWeaponInfo)
  self:_AfterLoadSubUI()
  if self._needFocusAfterRefresh then
    Facade.LuaFramingManager:RegisterFrameTask(self._TryExecutePendingFocus, self, {})
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1223-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_TryExecutePendingFocus]
ItemDetailContentWeapon.TryExecutePendingFocus = function(self)
  if not self._needFocusAfterRefresh then
    return
  end
  if not self._itemInfo then
    self._needFocusAfterRefresh = false
    self._focusTargetSocketID = nil
    self._focusExcludeGids = {}
    return
  end
  local targetSocketID = self._focusTargetSocketID
  local excludeGids = self._focusExcludeGids or {}
  self._needFocusAfterRefresh = false
  self._focusTargetSocketID = nil
  self._focusExcludeGids = {}
  local nextAdapterItem = self:_FindNextAdapterItem(targetSocketID, excludeGids)
  if nextAdapterItem then
    InventoryNavManager.FocusWithTimer(nextAdapterItem, 0.1)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1248-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:AddAdapteItem]
ItemDetailContentWeapon.AddAdapteItem = function(self, socket, bShowPoorWeaponInfo)
  local weakUIIns = Facade.UIManager:AddSubUI(self._wtWeaponAdaptsContent, UIName2ID.ItemDetailAdapterItem, self._wtWeaponAdaptsWrapBox, nil, socket, self._itemInfo, self)
  if weakUIIns then
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      table.insert(self._allAdapterWeakUI, weakUIIns)
      self:OnCreateSubUIFinished(uiIns, bShowPoorWeaponInfo)
    else
      logerror("uiIns is nil!")
    end
  else
    logerror("weakUIIns is nil!")
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1263-1275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_InternalUpdateWeaponDropDownUI]
ItemDetailContentWeapon.InternalUpdateWeaponDropDownUI = function(self)
  local bShow = self:_InternalCanChangeFireType()
  self._wtSizeBox:SetActive(bShow)
  if not bShow then
    return
  end
  local optionText = ItemDetailConfig.FireTypeList
  UIUtil.InitDropDownBox(self._wtWeaponDropDown, optionText, {}, self._curWeaponFireTypeIndex)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
  local defaultText = optionText[self._curWeaponFireTypeIndex + 1]
  self._wtWeaponDropDown:BP_SetMainTabText(defaultText)
end

-- Original source @ItemDetailContentWeapon.lua, lines 1277-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_InternalCanChangeFireType]
ItemDetailContentWeapon.InternalCanChangeFireType = function(self)
  local weaponID = self._itemInfo and self._itemInfo.id or 0
  return ItemDetailLogic.CanChangeFireType(weaponID)
end

-- Original source @ItemDetailContentWeapon.lua, lines 1282-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:SetFireType]
ItemDetailContentWeapon.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self:GetSinglePumpFireMode()
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @ItemDetailContentWeapon.lua, lines 1287-1289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:GetSinglePumpFireMode]
ItemDetailContentWeapon.GetSinglePumpFireMode = function(self)
  return self._curWeaponFireTypeIndex ~= 0
end

-- Original source @ItemDetailContentWeapon.lua, lines 1291-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:IsItemOnWeaponRack]
ItemDetailContentWeapon.IsItemOnWeaponRack = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.gid and self._itemInfo.gid ~= 0
  if not bIsValid then
    return false
  end
  return Server.CollectionRoomServer:IsItemOnWeaponRack(self._itemInfo.gid)
end

-- Original source @ItemDetailContentWeapon.lua, lines 1300-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:InitShortcuts]
ItemDetailContentWeapon.InitShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_EnableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentWeapon.lua, lines 1313-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:RemoveShortcuts]
ItemDetailContentWeapon.RemoveShortcuts = function(self)
  if not IsHD() then
    return
  end
  self:_DisableWeaponDropDownGamepadFeature()
end

-- Original source @ItemDetailContentWeapon.lua, lines 1326-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:InitNavigationDetailContentWeapon]
ItemDetailContentWeapon.InitNavigationDetailContentWeapon = function(self, scrollBox)
  if not IsHD() then
    return
  end
  if not self._NavGroup_VerticalBox then
    self._NavGroup_VerticalBox = WidgetUtil.RegisterNavigationGroup(self._wtWeaponBox, self, "Hittest")
    if self._NavGroup_VerticalBox then
      self._NavGroup_VerticalBox:AddNavWidgetToArray(self._wtWeaponBox)
      if scrollBox then
        self._NavGroup_VerticalBox:SetScrollRecipient(scrollBox)
      end
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1342-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:RemoveNavigationDetailContentWeapon]
ItemDetailContentWeapon.RemoveNavigationDetailContentWeapon = function(self)
  if IsHD() and self._NavGroup_VerticalBox then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup_VerticalBox = nil
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1351-1358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_EnableWeaponDropDownGamepadFeature]
ItemDetailContentWeapon.EnableWeaponDropDownGamepadFeature = function(self)
  if self._wtWeaponDropDown then
    if not self._wtWeaponCheckButton then
      self._wtWeaponCheckButton = self._wtWeaponDropDown:Wnd("DFCommonCheckButton", UIWidgetBase)
    end
    self._wtWeaponCheckButton:Event("OnCheckButtonStateChanged", self._OnWeaponDropDownBoxOpenStateChanged, self)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1360-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_DisableWeaponDropDownGamepadFeature]
ItemDetailContentWeapon.DisableWeaponDropDownGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponCheckButton then
    self._wtWeaponCheckButton:RemoveEvent("OnCheckButtonStateChanged")
  end
  self:_RemoveWeaponDropDownNavGroup()
end

-- Original source @ItemDetailContentWeapon.lua, lines 1372-1384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_OnWeaponDropDownBoxOpenStateChanged]
ItemDetailContentWeapon.OnWeaponDropDownBoxOpenStateChanged = function(self, eCheckButtonState)
  if not IsHD() then
    return
  end
  if eCheckButtonState == ECheckButtonState.UncheckedPressed then
    self:_RegisterWeaponDropDownNavGroup()
    self:_InitDropDownShortcuts()
  elseif eCheckButtonState == ECheckButtonState.Unchecked then
    self:_RemoveWeaponDropDownNavGroup()
    self:_RemoveDropDownShortcuts()
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1386-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_RegisterWeaponDropDownNavGroup]
ItemDetailContentWeapon.RegisterWeaponDropDownNavGroup = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._WeaponDropDownListNavGroup then
    if self._wtWeaponDropDown and self._wtWeaponDropDown.ScrollGridBox then
      self._WeaponDropDownListNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWeaponDropDown.ScrollGridBox, self._wtWeaponDropDown, "Hittest")
    end
    if self._WeaponDropDownListNavGroup then
      self._WeaponDropDownListNavGroup:AddNavWidgetToArray(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:SetScrollRecipient(self._wtWeaponDropDown.ScrollGridBox)
      self._WeaponDropDownListNavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._WeaponDropDownListNavGroup)
    end
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1403-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_RemoveWeaponDropDownNavGroup]
ItemDetailContentWeapon.RemoveWeaponDropDownNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._wtWeaponDropDown then
    WidgetUtil.RemoveNavigationGroup(self._wtWeaponDropDown)
  end
  self._WeaponDropDownListNavGroup = nil
end

-- Original source @ItemDetailContentWeapon.lua, lines 1413-1417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_InitDropDownShortcuts]
ItemDetailContentWeapon.InitDropDownShortcuts = function(self)
  if not self._closeDropDownHandler then
    self._closeDropDownHandler = self:AddInputActionBinding("Back_Gamepad", EInputEvent.IE_Pressed, self._CloseDropDown, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1419-1424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_RemoveDropDownShortcuts]
ItemDetailContentWeapon.RemoveDropDownShortcuts = function(self)
  if self._closeDropDownHandler then
    self:RemoveInputActionBinding(self._closeDropDownHandler)
    self._closeDropDownHandler = nil
  end
end

-- Original source @ItemDetailContentWeapon.lua, lines 1426-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeapon][string:_CloseDropDown]
ItemDetailContentWeapon.CloseDropDown = function(self)
  self._wtWeaponDropDown:BP_SwitchCheckButtonState(ECheckButtonState.Unchecked)
end

return ItemDetailContentWeapon
