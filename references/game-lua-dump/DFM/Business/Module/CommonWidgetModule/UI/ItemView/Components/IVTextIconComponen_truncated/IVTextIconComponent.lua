-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>
-- Debug sources: @IVTextIconComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTextIconComponen_truncated = {}

-- Original source @IVTextIconComponent.lua, lines 40-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:Ctor]
IVTextIconComponen_truncated.Ctor = function(self)
  self._textStyle = CommonWidgetConfig.EIVIconTextStyle.None
  self._wtMainText = self:Wnd("wtMainText", UITextBlock)
  self._wtMainText_1 = self:Wnd("wtMainText_1", UITextBlock)
  self._wtMainIcon = self:Wnd("wtMainIcon", UIImage)
  self._wtMainPanel = self:Wnd("wtMainPanel", UIWidgetBase)
  self._cornerTextStyle = 0
  self._bForceShowStackNum = false
  self:_GenerateStyleFunctionMapping()
  self._IconImagePath = ""
  self._curTweener = nil
  self._selfPosition = nil
  self._selfIVMode = nil
  self._timer = nil
  self._coolDownTimer = nil
  self._coolDownTimestamp = nil
end

-- Original source @IVTextIconComponent.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:Destroy]
IVTextIconComponen_truncated.Destroy = function(self)
  releaseobject(self.shadingQuality)
  self.shadingQuality = nil
end

-- Original source @IVTextIconComponent.lua, lines 72-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:RefreshComponent]
IVTextIconComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:SetCornerStyle()
  self:SetCppValue("bHandleClick", false)
  self:SetCppValue("bHandleClickR", false)
  self:SetCppValue("bHandleClickMid", false)
  self:_StopUsingAnim()
  local fRefreshFunc = self:_GetStyleRefreshFunction(self._textStyle)
  if not fRefreshFunc then
    if self._textStyle ~= CommonWidgetConfig.EIVIconTextStyle.Custom then
      self:Collapsed()
    end
    return
  end
  self:SelfHitTestInvisible()
  self._wtMainText:SelfHitTestInvisible()
  self._wtMainIcon:SelfHitTestInvisible()
  self._wtMainText_1:Collapsed()
  fRefreshFunc(self)
end

-- Original source @IVTextIconComponent.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetStyle]
IVTextIconComponen_truncated.SetStyle = function(self, style)
  self._textStyle = style
end

-- Original source @IVTextIconComponent.lua, lines 120-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowIconOnly]
IVTextIconComponen_truncated.ShowIconOnly = function(self, iconPath)
  self._wtMainIcon:SelfHitTestInvisible()
  self._wtMainText:Collapsed()
  self._wtMainText_1:Collapsed()
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  self._IconImagePath = iconPath
end

-- Original source @IVTextIconComponent.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowTextOnly]
IVTextIconComponen_truncated.ShowTextOnly = function(self, txt)
  self._wtMainIcon:Collapsed()
  self._wtMainText:SelfHitTestInvisible()
  self._wtMainText_1:Collapsed()
  self._wtMainText:SetText(txt)
end

-- Original source @IVTextIconComponent.lua, lines 136-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowTwoTextOnly]
IVTextIconComponen_truncated.ShowTwoTextOnly = function(self, txt1, txt2)
  self._wtMainIcon:Collapsed()
  self._wtMainText:SelfHitTestInvisible()
  self._wtMainText_1:SelfHitTestInvisible()
  self._wtMainText:SetText(txt1)
  self._wtMainText_1:SetText(txt2)
end

-- Original source @IVTextIconComponent.lua, lines 145-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowIconAndText]
IVTextIconComponen_truncated.ShowIconAndText = function(self, iconPath, txt)
  self._wtMainText_1:Collapsed()
  self._wtMainIcon:SelfHitTestInvisible()
  self._wtMainText:SelfHitTestInvisible()
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  self._wtMainText:SetText(txt)
end

-- Original source @IVTextIconComponent.lua, lines 154-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowSecondText]
IVTextIconComponen_truncated.ShowSecondText = function(self, txt)
  self._wtMainText_1:Visible()
  self._wtMainText_1:SetText(txt)
end

-- Original source @IVTextIconComponent.lua, lines 159-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:bShowIcon]
IVTextIconComponen_truncated.bShowIcon = function(self, bShow, iconPath)
  if bShow then
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
    self._IconImagePath = iconPath
  else
    self._wtMainIcon:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetTextStyle]
IVTextIconComponen_truncated.SetTextStyle = function(self, style)
  self:SetCppValue("Type", style)
  self:BP_SetStyle()
end

-- Original source @IVTextIconComponent.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetTextColorAndOpacity]
IVTextIconComponen_truncated.SetTextColorAndOpacity = function(self, slateColor)
  self._wtMainText:SetColorAndOpacity(slateColor)
end

-- Original source @IVTextIconComponent.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetSecTextColorAndOpacity]
IVTextIconComponen_truncated.SetSecTextColorAndOpacity = function(self, slateColor)
  self._wtMainText_1:SetColorAndOpacity(slateColor)
end

-- Original source @IVTextIconComponent.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:ShowStackNum]
IVTextIconComponen_truncated.ShowStackNum = function(self, bForecShow)
  self._bForceShowStackNum = bForecShow
end

-- Original source @IVTextIconComponent.lua, lines 185-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetCornerStyle]
IVTextIconComponen_truncated.SetCornerStyle = function(self)
  if self._textStyle == CommonWidgetConfig.EIVIconTextStyle.NeedBuy then
    return
  end
  if self._compPos == self._selfPosition and self._itemview == self._selfIVMode then
    self:SetTextStyle(self._cornerTextStyle)
  else
    self:SetStyleCorner()
  end
end

-- Original source @IVTextIconComponent.lua, lines 200-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetStyleCorner]
IVTextIconComponen_truncated.SetStyleCorner = function(self)
  if self._cornerTextStyle == 0 then
    local itemviewConfig = Module.CommonWidget.Field.itemviewConfig[self._itemview]
    local compPos = self._compPos
    local StyleType = itemviewConfig.TextStyle
    for _, textStyle in ipairs(StyleType) do
      if textStyle.pos == compPos then
        self._cornerTextStyle = textStyle.Style
        break
      end
    end
  end
  self:SetTextStyle(self._cornerTextStyle)
  self._selfPosition = self._compPos
  self._selfIVMode = self._itemview
end

-- Original source @IVTextIconComponent.lua, lines 228-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetCurMaxStyle]
IVTextIconComponen_truncated.SetCurMaxStyle = function(self, curNum, maxNum)
  self:ShowTextOnly(string.format("%s/%s", curNum, maxNum))
  if curNum < maxNum then
    self:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
end

-- Original source @IVTextIconComponent.lua, lines 243-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_GenerateStyleFunctionMapping]
IVTextIconComponen_truncated.GenerateStyleFunctionMapping = function(self)
  if table.getkeynum(IVTextIconComponent.StyleFuncMapping) > 0 then
    return
  end
  IVTextIconComponent.StyleFuncMapping = {
    [CommonWidgetConfig.EIVIconTextStyle.None] = nil,
    [CommonWidgetConfig.EIVIconTextStyle.ItemName] = IVTextIconComponent._RefreshItemName,
    [CommonWidgetConfig.EIVIconTextStyle.Weight] = IVTextIconComponent._RefreshWeight,
    [CommonWidgetConfig.EIVIconTextStyle.Armor] = IVTextIconComponent._RefreshArmor,
    [CommonWidgetConfig.EIVIconTextStyle.Helmet] = IVTextIconComponent._RefreshHelmet,
    [CommonWidgetConfig.EIVIconTextStyle.Stack] = IVTextIconComponent._RefreshStack,
    [CommonWidgetConfig.EIVIconTextStyle.Binding] = IVTextIconComponent._RefreshBinding,
    [CommonWidgetConfig.EIVIconTextStyle.InSafebox] = IVTextIconComponent._RefreshInSafebox,
    [CommonWidgetConfig.EIVIconTextStyle.WeaponAmmo] = IVTextIconComponent._RefreshWeaponAmmo,
    [CommonWidgetConfig.EIVIconTextStyle.SubWeaponAmmo] = IVTextIconComponent._RefreshSubWeaponAmmo,
    [CommonWidgetConfig.EIVIconTextStyle.Mark] = IVTextIconComponent._RefreshMark,
    [CommonWidgetConfig.EIVIconTextStyle.IsEquippedSafebox] = IVTextIconComponent._RefreshIsEquippedSafebox,
    [CommonWidgetConfig.EIVIconTextStyle.UseNum] = IVTextIconComponent._RefreshUseNum,
    [CommonWidgetConfig.EIVIconTextStyle.NeedBuy] = IVTextIconComponent._RefreshNeedBuy,
    [CommonWidgetConfig.EIVIconTextStyle.Insurance] = IVTextIconComponent._RefreshInsurance,
    [CommonWidgetConfig.EIVIconTextStyle.InsuranceNum] = IVTextIconComponent._RefreshInsuranceNum,
    [CommonWidgetConfig.EIVIconTextStyle.BagCapacityExtend] = IVTextIconComponent._RefreshCapacityExtend,
    [CommonWidgetConfig.EIVIconTextStyle.Durability] = IVTextIconComponent._RefreshDurability,
    [CommonWidgetConfig.EIVIconTextStyle.BulletHint] = IVTextIconComponent._RefreshBulletHint,
    [CommonWidgetConfig.EIVIconTextStyle.WeaponBlueprintName] = IVTextIconComponent._RefreshWeaponBlueprintName,
    [CommonWidgetConfig.EIVIconTextStyle.DamagedMark] = IVTextIconComponent._ShowDamagedIcon,
    [CommonWidgetConfig.EIVIconTextStyle.LockIcon] = IVTextIconComponent._ShowLockIcon,
    [CommonWidgetConfig.EIVIconTextStyle.Countdown] = IVTextIconComponent._RefreshContainerCutdown,
    [CommonWidgetConfig.EIVIconTextStyle.SkinRarity] = IVTextIconComponent._RefreshMysticalSkin,
    [CommonWidgetConfig.EIVIconTextStyle.SpecialRarity] = IVTextIconComponent._RefreshSpecialMysticalSkin,
    [CommonWidgetConfig.EIVIconTextStyle.GunStar] = IVTextIconComponent._RefreshGunStar,
    [CommonWidgetConfig.EIVIconTextStyle.RedEnvelope] = IVTextIconComponent._RefreshRedEnvelope,
    [CommonWidgetConfig.EIVIconTextStyle.StashExpire] = IVTextIconComponent._RefreshStashExpire,
    [CommonWidgetConfig.EIVIconTextStyle.SafeboxUnCarryable] = IVTextIconComponent._RefreshSafeboxUnCarryable,
    [CommonWidgetConfig.EIVIconTextStyle.PoorWeapon] = IVTextIconComponent._RefreshPoorWeapon,
    [CommonWidgetConfig.EIVIconTextStyle.Fallout] = IVTextIconComponent._RefreshFallout,
    [CommonWidgetConfig.EIVIconTextStyle.WeaponDownload] = IVTextIconComponent._RefreshWeaponDownload,
    [CommonWidgetConfig.EIVIconTextStyle.Custom] = nil,
    [CommonWidgetConfig.EIVIconTextStyle.BulletCoolDown] = IVTextIconComponent._RefreshBulletCoolDown,
    [CommonWidgetConfig.EIVIconTextStyle.PokerBox] = IVTextIconComponent._RefreshPokerBox
  }
end

-- Original source @IVTextIconComponent.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_GetStyleRefreshFunction]
IVTextIconComponen_truncated.GetStyleRefreshFunction = function(self, style)
  return IVTextIconComponent.StyleFuncMapping[style]
end

-- Original source @IVTextIconComponent.lua, lines 291-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshInsuranceNum]
IVTextIconComponen_truncated.RefreshInsuranceNum = function(self)
  self._wtMainIcon:Collapsed()
  if self._item.num > 1 then
    self._wtMainText:Visible()
    self._wtMainText:SetText(Module.Insurance.Config.Loc.MaxStackCount .. self._item.num)
  else
    self._wtMainText:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 302-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshCapacityExtend]
IVTextIconComponen_truncated.RefreshCapacityExtend = function(self)
  local inSlot = self._item and self._item.InSlot
  if inSlot and inSlot:IsEquipChestAndBagSlot() then
    self:Collapsed()
  end
  local iconPath
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsBag() or equipmentFeature:IsChestHanging()) then
    if equipmentFeature:IsChestHanging() then
      iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Merchant_Icon_0102.Common_Merchant_Icon_0102'"
    elseif equipmentFeature:IsBag() then
      iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_EquipClass_Icon_0001.Common_EquipClass_Icon_0001'"
    end
    local totalCapacity = ItemBaseTool.GetCapacityByEquipmentId(self._item.id)
    self._wtMainText:SetText(string.format("%d", totalCapacity))
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
    if not IsHD() then
      self._wtMainIcon:SetBrushSize(FVector2D(34, 34))
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 331-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshInsurance]
IVTextIconComponen_truncated.RefreshInsurance = function(self)
  self._wtMainIcon:Collapsed()
  if not string.isempty(self._item.shortName) then
    self._wtMainText:SetText(self._item.shortName)
  else
    self._wtMainText:SetText(self._item.name)
  end
end

-- Original source @IVTextIconComponent.lua, lines 356-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshItemName]
IVTextIconComponen_truncated.RefreshItemName = function(self)
  self._wtMainIcon:Collapsed()
  local bShowShadingQuality = true
  local shortName = self._item and self._item.shortName or ""
  local itemName = self._item and self._item.name or ""
  if not string.isempty(shortName) or not string.isempty(itemName) then
    local showStr = self:IsWHItemView() and shortName or itemName
    self:ShowTextOnly(showStr)
  else
    self:Collapsed()
  end
  local itemFeature = self._item and self._item:GetFeature()
  local isWeapon = itemFeature and itemFeature.IsWeapon and itemFeature:IsWeapon()
  local isAdapter = itemFeature and itemFeature.IsAdapter and itemFeature:IsAdapter()
  local isVehicle = self._item and self._item:GetFeature(EFeatureType.Vehicle)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow == EGameFlowStageType.Lobby and isAdapter and isVehicle then
    self:Collapsed()
    return
  end
  local quality = self._item.quality
  if isWeapon then
    local weaponDesc = self._item:GetRawDescObj()
    local skinid = weaponDesc and weaponDesc:GetSkinInfo() and weaponDesc:GetSkinInfo().SkinId
    bShowShadingQuality = skinid and skinid ~= 0
    quality = skinid ~= 0 and ItemHelperTool.GetQualityTypeById(skinid) or quality
  end
  if self:IsSpecialQuality() and 0 < quality and bShowShadingQuality then
    if self.shadingQuality then
      self.shadingQuality:SelfHitTestInvisible()
    else
      local shadingCompWeakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.IVShadingQualityComponent, self._wtMainPanel)
      self.shadingQuality = getfromweak(shadingCompWeakUIIns)
    end
    if self.shadingQuality then
      self._wtMainPanel:AddChild(self.shadingQuality)
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.shadingQuality)
      canvasSlot:SetAutoSize(false)
      local commonAnchor = FAnchors()
      local commonOffset = FMargin(0, 0, 0, 0)
      commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
      commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
      canvasSlot:SetAnchors(commonAnchor)
      canvasSlot:SetOffsets(commonOffset)
      canvasSlot:SetZOrder(1)
      self.shadingQuality:SetCppValue("BpType", self._item.quality)
      self.shadingQuality:BP_SetType()
      self._wtMainText:SetAutoWrapText(false)
    end
  elseif self.shadingQuality then
    self.shadingQuality:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 420-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshWeight]
IVTextIconComponen_truncated.RefreshWeight = function(self)
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0012.Common_ItemProp_Icon_0012'"
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  if Module.CommonWidget:GetIsItemShowWeight() then
    self._wtMainText:SetText(string.format("%.1f", self._item.weight))
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 434-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshArmor]
IVTextIconComponen_truncated.RefreshArmor = function(self)
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_ItemProp_Icon_0017.CommonHall_ItemProp_Icon_0017'"
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsBreastPlate() then
    if equipmentFeature:IsDamaged() then
      self._wtMainText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
    end
    if ItemOperaTool.CheckRunWarehouseLogic() then
      self._wtMainText:SetText(string.format("%d", math.floor(equipmentFeature.maxArmorHealth)))
    else
      self._wtMainText:SetText(string.format("%d/%d", math.floor(equipmentFeature.curArmorHealth), math.floor(equipmentFeature.maxArmorHealth)))
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 457-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshHelmet]
IVTextIconComponen_truncated.RefreshHelmet = function(self)
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0018.Common_ItemProp_Icon_0018'"
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsHelmet() then
    self._wtMainText:SetText(string.format("%d%%", equipmentFeature.headDamagesReduction))
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 471-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshStack]
IVTextIconComponen_truncated.RefreshStack = function(self)
  self._wtMainIcon:Collapsed()
  if self._item.previousNum > self._item.num then
    if self._item:CheckItemBeingUsed() then
      self:_SetShowNum(self._item.previousNum)
    else
      self:_PlayUsingItemAnim()
    end
  elseif self._item.num > 1 or self._bForceShowStackNum then
    self:_SetShowNum(self._item.num)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 486-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_SetShowNum]
IVTextIconComponen_truncated.SetShowNum = function(self, num)
  num = math.floor(num)
  if num <= 1 and not hasdestroy(self) then
    self:Collapsed()
  end
  if num <= 9999 then
    self._wtMainText:SetText(string.format("%s", MathUtil.GetNumberFormatStr(num)))
  elseif num <= 999999 then
    self._wtMainText:SetText(string.format("%sK", MathUtil.GetFristFloatDecimal(num / 1000)))
  elseif num <= 99999999 then
    self._wtMainText:SetText(string.format("%sM", MathUtil.GetFristFloatDecimal(num / 1000000)))
  else
    self._wtMainText:SetText(CommonWidgetConfig.Loc.CollectItemMaxShowNum)
  end
end

-- Original source @IVTextIconComponent.lua, lines 514-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_PlayUsingItemAnim]
IVTextIconComponen_truncated.PlayUsingItemAnim = function(self)
  self:_StopUsingAnim()
  self._timer = Timer.DelayCall(CommonWidgetConfig.USING_ITEM_STACK_NUM_ANIM_DURATION, self._StopUsingAnim, self)
  self._curTweener = Facade.TweenManager:CreateTweener(CommonWidgetConfig.USING_ITEM_STACK_NUM_ANIM_DURATION, {
    showNum = self._item.previousNum
  }, {
    showNum = self._item.num
  }, "linear")
  self._curTweener:OnUpdate(self, self._UpdateShowNum)
  self._item.previousNum = 0
end

-- Original source @IVTextIconComponent.lua, lines 523-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_StopUsingAnim]
IVTextIconComponen_truncated.StopUsingAnim = function(self)
  if self._timer then
    Timer.CancelDelay(self._timer)
    self._timer = nil
  end
  if self._curTweener then
    Facade.TweenManager:RemoveTween(self._curTweener)
    self._curTweener = nil
  end
end

-- Original source @IVTextIconComponent.lua, lines 534-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_UpdateShowNum]
IVTextIconComponen_truncated.UpdateShowNum = function(self, tween)
  local showNum = math.max(math.floor(tween.subject.showNum), self._item.num)
  self:_SetShowNum(showNum)
end

-- Original source @IVTextIconComponent.lua, lines 539-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshWeaponAmmo]
IVTextIconComponen_truncated.RefreshWeaponAmmo = function(self)
  local weawponFeature = self._item:GetFeature(EFeatureType.Weapon)
  if weawponFeature and not weawponFeature:IsMeleeWeapon() then
    local curNum, maxNum
    local currentBulletNum, totalCapacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(self._item:GetRawPropInfo())
    currentBulletNum = currentBulletNum or 0
    totalCapacity = totalCapacity or 0
    if ItemOperaTool.CheckRunWarehouseLogic() then
      if WeaponAssemblyTool.HasDualClipMagByPropinfo(self._item:GetRawPropInfo()) then
        local mainCapacity = math.floor(totalCapacity / 2)
        curNum = currentBulletNum >= mainCapacity and mainCapacity or currentBulletNum
        maxNum = string.format("/%d", mainCapacity)
      else
        curNum, maxNum = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(self._item:GetRawPropInfo())
        maxNum = string.format("/%d", maxNum)
      end
    elseif WeaponAssemblyTool.HasDualClipMagByPropinfo(self._item:GetRawPropInfo()) then
      curNum = WeaponAssemblyTool.GetMainClipAmmoNum(self._item:GetRawPropInfo())
      maxNum = string.format("/%d", math.floor(totalCapacity / 2))
    else
      curNum = weawponFeature:GetWeaponCurAmmoNum()
      maxNum = string.format("/%d", weawponFeature:GetWeaponClipSize())
    end
    self:ShowTwoTextOnly(curNum, maxNum)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 577-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshSubWeaponAmmo]
IVTextIconComponen_truncated.RefreshSubWeaponAmmo = function(self)
  local weawponFeature = self._item:GetFeature(EFeatureType.Weapon)
  if weawponFeature and not weawponFeature:IsMeleeWeapon() then
    local curNum, maxNum
    local currentBulletNum, totalCapacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(self._item:GetRawPropInfo())
    totalCapacity = totalCapacity or 0
    local subCapacity = math.floor(totalCapacity / 2)
    if ItemOperaTool.CheckRunWarehouseLogic() then
      currentBulletNum = currentBulletNum or 0
      curNum = math.max(currentBulletNum - subCapacity, 0)
      maxNum = string.format("/%d", subCapacity)
    else
      curNum = WeaponAssemblyTool.GetSubClipAmmoNum(self._item:GetRawPropInfo())
      maxNum = string.format("/%d", subCapacity)
    end
    self:ShowTwoTextOnly(curNum, maxNum)
    self:SetCppValue("Type", 10)
    self:BP_SetStyle()
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 601-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshDurability]
IVTextIconComponen_truncated.RefreshDurability = function(self)
  local itemFeature = self._item:GetFeature()
  if itemFeature and itemFeature.isDurabilityItem then
    local curDurability = itemFeature.curDurability or 0
    local maxDurability = itemFeature.maxDurability or 0
    self._wtMainText:SetText(string.format("%d/%d", curDurability, maxDurability))
  elseif itemFeature:IsHelmet() or itemFeature:IsBreastPlate() then
    local curDurability = itemFeature.curDurability or 0
    local maxDurability = itemFeature.maxDurability or 0
    logerror("_RefreshDurability", self._item.name, curDurability, maxDurability)
    local temp_curDurability = math.floor(curDurability)
    local curDurabilityParams = {
      integer = temp_curDurability,
      decimal = string.format("%.1f", curDurability):match("%.(%d+)")
    }
    local temp_maxDurability = math.floor(maxDurability)
    local maxDurabilityParams = {
      integer = temp_maxDurability,
      decimal = string.format("%.1f", maxDurability):match("%.(%d+)")
    }
    local curDurabilityStr = StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.EquipmentDurability, curDurabilityParams)
    local maxDurabilityStr = StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.EquipmentDurability, maxDurabilityParams)
    self:ShowTwoTextOnly(curDurabilityStr, string.format("/%s", maxDurabilityStr))
    if curDurability <= MathUtil.GetRoundingNum(maxDurability / 3) then
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtMainText, "C104")
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 641-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_ShowDamagedIcon]
IVTextIconComponen_truncated.ShowDamagedIcon = function(self)
  self:Collapsed()
end

-- Original source @IVTextIconComponent.lua, lines 653-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_ShowLockIcon]
IVTextIconComponen_truncated.ShowLockIcon = function(self)
  local inSlot = self._item and self._item.InSlot
  if inSlot and Module.Inventory.Config.SlotsNotAllowOperate[inSlot.SlotType] then
    local iconPath = CommonWidgetConfig.ITEM_VIEW_LOCK_ICON_PATH
    self:ShowIconOnly(iconPath)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 663-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshContainerCutdown]
IVTextIconComponen_truncated.RefreshContainerCutdown = function(self)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self:Collapsed()
    return
  end
  local inSlot = self._item and self._item.InSlot
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Equipment)
  if inSlot and (inSlot.SlotType == ESlotType.SafeBox or inSlot.SlotType == ESlotType.KeyChain) and itemFeature and itemFeature._expireTimes and itemFeature._expireTimes > 0 and not itemFeature:GetExpiredStatus() then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0011.Common_ItemProp_Icon_0011'"
    local curDown = CommonWidgetLogic.GetRemainTime(itemFeature._expireTimes)
    self:ShowIconAndText(iconPath, curDown)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 684-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_ShowContainerExpireDate]
IVTextIconComponen_truncated.ShowContainerExpireDate = function(self)
end

-- Original source @IVTextIconComponent.lua, lines 698-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshStashExpire]
IVTextIconComponen_truncated.RefreshStashExpire = function(self)
  if not self._item then
    self:Collapsed()
    return
  end
  local isExpired, expireTime = self._item:IsExpiredItem()
  local finalExpireTime
  if isExpired and expireTime and expireTime ~= 0 then
    finalExpireTime = expireTime
  end
  finalExpireTime = self:_HandleWeaponExpire(finalExpireTime)
  if not finalExpireTime then
    self:Collapsed()
    return
  end
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Time.Common_De_Time'"
  local serverTime = Facade.ClockManager:GetServerTimestamp()
  self:SelfHitTestInvisible()
  if finalExpireTime <= serverTime then
    self:ShowIconOnly(iconPath)
    self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  else
    local itemLength = 1
    local inSlot = self._item.InSlot
    if inSlot then
      local itemLoc = inSlot:GetItemLocation(self._item)
      if itemLoc then
        itemLength = itemLoc.Length or 1
      end
    end
    local itemViewMode = self._parentWidget.itemviewMode
    if 1 < itemLength and ItemOperaTool.CheckRunWarehouseLogic() and itemViewMode == EIVItemViewMode.CommonSlotItemView then
      local remainTime = finalExpireTime - serverTime
      local timeStr = ""
      if 86400 <= remainTime then
        local days = math.floor(remainTime / 86400)
        timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.DayText, {day = days})
      elseif 3600 <= remainTime then
        local hours = math.floor(remainTime / 3600)
        timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.HourText, {hour = hours})
      elseif 60 <= remainTime then
        local mins = math.floor(remainTime / 60)
        timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.MinText, {min = mins})
      else
        timeStr = StringUtil.Key2StrFormat(CommonWidgetConfig.Loc.SecondText, {sec = remainTime})
      end
      self:ShowIconAndText(iconPath, timeStr)
      self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
      self:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    else
      self:ShowIconOnly(iconPath)
      self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
    end
  end
end

-- Original source @IVTextIconComponent.lua, lines 771-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_HandleWeaponExpire]
IVTextIconComponen_truncated.HandleWeaponExpire = function(self, finalExpireTime)
  local itemMainType = ItemHelperTool.GetMainTypeById(self._item.id)
  if itemMainType == EItemType.Receiver or itemMainType == EItemType.Weapon then
    local serverTime = Facade.ClockManager:GetServerTimestamp()
    local weaponAlreadyExpired = finalExpireTime and finalExpireTime <= serverTime
    if not weaponAlreadyExpired then
      local propInfo = self._item:GetRawPropInfo()
      if propInfo then
        local minPartExpireTime = WeaponAssemblyTool.GetMinPartExpireTime(propInfo)
        if minPartExpireTime then
          if finalExpireTime then
            finalExpireTime = math.min(finalExpireTime, minPartExpireTime)
          else
            finalExpireTime = minPartExpireTime
          end
        end
      end
    end
  end
  return finalExpireTime
end

-- Original source @IVTextIconComponent.lua, lines 796-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshBulletHint]
IVTextIconComponen_truncated.RefreshBulletHint = function(self)
  if self._item:CheckShowBulletHint() then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Assembly_Icon_0009.Common_Assembly_Icon_0009'"
    self:ShowIconOnly(iconPath)
    self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 807-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:SetMainIconToBasicWhite]
IVTextIconComponen_truncated.SetMainIconToBasicWhite = function(self)
  self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
end

-- Original source @IVTextIconComponent.lua, lines 811-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshSafeboxUnCarryable]
IVTextIconComponen_truncated.RefreshSafeboxUnCarryable = function(self)
  if self._item:IsInGameUnCarryableToSafeBoxItem() then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0008.Common_ItemProp_Icon_0008'"
    self:ShowIconOnly(iconPath)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 820-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshPoorWeapon]
IVTextIconComponen_truncated.RefreshPoorWeapon = function(self)
  if self._item:CheckIsPoorWeapon() then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0013.Common_ItemProp_Icon_0013'"
    self:ShowIconOnly(iconPath)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 829-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshFallout]
IVTextIconComponen_truncated.RefreshFallout = function(self)
  local falloutType = self._item:GetFalloutType()
  if falloutType == 2 then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Radiation_Icon_0102.HUD_Radiation_Icon_0102'"
    self:ShowIconOnly(iconPath)
  elseif falloutType == 1 then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Radiation_Icon_0101.HUD_Radiation_Icon_0101'"
    self:ShowIconOnly(iconPath)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 848-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshWeaponDownload]
IVTextIconComponen_truncated.RefreshWeaponDownload = function(self)
  if not self._item then
    self:Collapsed()
    return
  end
  local itemMainType = self._item.itemMainType
  local isFirearm = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.WeaponSkin
  if not isFirearm then
    self:Collapsed()
    return
  end
  local bDownloaded = true
  local downloadType
  local itemId = self._item.id
  local bIsWarehouseTemplate = self._parentWidget and self._parentWidget._cname == "IVWarehouseTemplate"
  if bIsWarehouseTemplate then
    local tableItemID = {}
    local rawDescObj = self._item.GetRawDescObj and self._item:GetRawDescObj() or nil
    local equippedPartIDs = rawDescObj and WeaponAssemblyTool.GetAllEquippedPartItemIDs(rawDescObj) or nil
    if equippedPartIDs then
      for _, partID in ipairs(equippedPartIDs) do
        table.insert(tableItemID, partID)
      end
    end
    if itemId then
      table.insert(tableItemID, itemId)
    end
    local tableStatus = LiteDownloadManager:GetModuleStateInfoByItemIDs(tableItemID)
    if tableStatus then
      for _, status in pairs(tableStatus) do
        if status ~= 1 then
          bDownloaded = false
          break
        end
      end
    end
  elseif itemId then
    downloadType = Module.LitePackage:GetDownloadCategary(itemId)
    if downloadType and downloadType ~= "None" then
      bDownloaded = LiteDownloadManager:GetModuleStateByModuleName(downloadType) == 1
    end
  end
  if bDownloaded then
    self:Collapsed()
    self:SetCppValue("bHandleClick", false)
    self.OnClicked = nil
  else
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Download_Icon_0001.CommonHall_Download_Icon_0001'"
    self:ShowIconOnly(iconPath)
    self:Visible()
    self:SetCppValue("bHandleClick", true)
    local moduleName = downloadType
    
    function self.OnClicked()
      if moduleName and moduleName ~= "None" and LiteDownloadManager and LiteDownloadManager.DownloadByModuleName then
        LiteDownloadManager:DownloadByModuleName(moduleName)
      end
    end
  end
end

-- Original source @IVTextIconComponent.lua, lines 931-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshBinding]
IVTextIconComponen_truncated.RefreshBinding = function(self)
  if self._item:CheckItemLocked() then
    local iconPath = CommonWidgetConfig.ITEM_VIEW_LOCK_ICON_PATH
    self:ShowIconOnly(iconPath)
    if DFHD_LUA == 1 then
      self:RemoveEvent("OnMouseEnterEvent")
      self:RemoveEvent("OnMouseLeaveEvent")
      self:Event("OnMouseEnterEvent", self._OnMouseEnterEvent, self)
      self:Event("OnMouseLeaveEvent", self._OnMouseLeaveEvent, self)
      self:Visible()
      self:SetCppValue("bHandleClick", true)
      self:SetCppValue("bHandleClickR", true)
      self:SetCppValue("bHandleClickMid", true)
    end
  elseif self._item:CheckIsTeammateBind() then
    self:SetTextStyle(8)
    local teamBindIconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0007.Common_ItemProp_Icon_0007'"
    self:ShowIconOnly(teamBindIconPath)
    self._wtMainIcon:SetBrushSize(FVector2D(38, 38))
  elseif self._item:CheckIsBind() then
    local bindIconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0001.Common_ItemProp_Icon_0001'"
    self:ShowIconOnly(bindIconPath)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 961-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_OnMouseEnterEvent]
IVTextIconComponen_truncated.OnMouseEnterEvent = function(self)
  CommonWidgetConfig.Events.evtIVTextIconMouseEnter:Invoke(self)
end

-- Original source @IVTextIconComponent.lua, lines 965-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_OnMouseLeaveEvent]
IVTextIconComponen_truncated.OnMouseLeaveEvent = function(self)
  CommonWidgetConfig.Events.evtIVTextIconMouseLeave:Invoke(self)
end

-- Original source @IVTextIconComponent.lua, lines 969-971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:GetIconImagePath]
IVTextIconComponen_truncated.GetIconImagePath = function(self)
  return self._IconImagePath
end

-- Original source @IVTextIconComponent.lua, lines 973-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:GetAssignedItemView]
IVTextIconComponen_truncated.GetAssignedItemView = function(self)
  return CommonWidgetModule:GetAssignedItemView(self._item)
end

-- Original source @IVTextIconComponent.lua, lines 977-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshInSafebox]
IVTextIconComponen_truncated.RefreshInSafebox = function(self)
  self._wtMainText:Collapsed()
  local inSlot = self._item.InSlot
  if inSlot and (inSlot:IsEquipSafeBoxAndKeyChain() or inSlot:IsSOLMeleeWeaponSlot()) and ItemOperaTool.CheckIsWarehouseMainPanel() then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_De_Switch.Common_De_Switch'"
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 990-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshMark]
IVTextIconComponen_truncated.RefreshMark = function(self)
  local bMark = Server.InventoryServer:CheckItemMarked(self._item.id)
  if not bMark or ItemOperaTool.CheckRunWarehouseLogic() or self._item.InSlot:GetSlotGroup() == ESlotGroup.Player then
    self:Collapsed()
    return
  end
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0003.Common_ItemProp_Icon_0003'"
  self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  self._wtMainText:Collapsed()
end

-- Original source @IVTextIconComponent.lua, lines 1003-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshIsEquippedSafebox]
IVTextIconComponen_truncated.RefreshIsEquippedSafebox = function(self)
  self._wtMainText:Collapsed()
  local slot = self._item and self._item.InSlot or nil
  if slot and slot.SlotType == ESlotType.SafeBox then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_ItemProp_Icon_0014.CommonHall_ItemProp_Icon_0014'"
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1014-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshUseNum]
IVTextIconComponen_truncated.RefreshUseNum = function(self)
  local healthFeature = self._item and self._item:GetFeature(EFeatureType.Health) or nil
  if healthFeature then
    local maxDurability = healthFeature:GetDurabilityMaxValue()
    if 0 < maxDurability then
      local curDurability = healthFeature:GetDurabilityCurValue()
      if healthFeature:IsDurabilityMedicine() then
        self._wtMainText:SetText(curDurability)
        if healthFeature:IsArmorMedicine() then
          self._wtMainIcon:AsyncSetImagePath(CommonWidgetConfig.ArmorMedicineIconPath, false)
        else
          self._wtMainIcon:AsyncSetImagePath(CommonWidgetConfig.DragMedicineIconPath, false)
        end
        self._wtMainIcon:SelfHitTestInvisible()
      else
        if maxDurability < curDurability then
          logerror("_RefreshUseNum", self._item.name, self._item.gid, curDurability, maxDurability)
        end
        self:ShowTwoTextOnly(curDurability, string.format("/%d", maxDurability))
      end
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1043-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshNeedBuy]
IVTextIconComponen_truncated.RefreshNeedBuy = function(self)
  self._wtMainText:Collapsed()
  local bNeedBuy = self._item.bNeedBuy or Server.ShopStationServer:CheckItemIsBuyPreview(self._item)
  if bNeedBuy then
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_De_Buy.CommonHall_De_Buy'"
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
    self._wtMainIcon:SetBrushSize(FVector2D(38, 38))
    self._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Highlight01"))
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1057-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshWeaponBlueprintName]
IVTextIconComponen_truncated.RefreshWeaponBlueprintName = function(self)
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  local mysticalPropInfo
  if itemFeature and (itemFeature:IsWeapon() or itemFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalPropInfo = weaponDesc:GetSkinInfo()
  else
    loginfo("当前道具不是武器或皮肤")
    return
  end
  local itemInfo, mysticalName
  if mysticalPropInfo and mysticalPropInfo.SkinId ~= 0 then
    itemInfo = ItemConfigTool.GetItemConfigById(mysticalPropInfo.SkinId)
    if not string.isempty(mysticalPropInfo.CustomName) then
      mysticalName = mysticalPropInfo.CustomName
    else
      mysticalName = itemInfo and itemInfo.Name or ""
    end
    self:ShowTextOnly(mysticalName)
  else
    self:Collapsed()
    return
  end
  if itemInfo and 0 < itemInfo.quality then
    if self.shadingQuality then
      self.shadingQuality:SelfHitTestInvisible()
    else
      local shadingCompWeakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.IVShadingQualityComponent, self._wtMainPanel)
      self.shadingQuality = getfromweak(shadingCompWeakUIIns)
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.shadingQuality)
      canvasSlot:SetAutoSize(false)
      local commonAnchor = FAnchors()
      local commonOffset = FMargin(0, 0, 0, 0)
      commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
      commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
      canvasSlot:SetAnchors(commonAnchor)
      canvasSlot:SetOffsets(commonOffset)
      canvasSlot:SetZOrder(1)
    end
    self.shadingQuality:SetCppValue("BpType", itemInfo.quality)
    self.shadingQuality:BP_SetType()
    self._wtMainText:SetAutoWrapText(false)
  else
    loginfo("itemInfo is nil, please check")
  end
end

-- Original source @IVTextIconComponent.lua, lines 1110-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshMysticalSkin]
IVTextIconComponen_truncated.RefreshMysticalSkin = function(self)
  local itemFeature = self._item and self._item:GetFeatureType()
  if itemFeature and itemFeature == EFeatureType.Weapon then
    self:_RefreshMysticalWeaponSkin()
  elseif itemFeature and itemFeature == EFeatureType.Adapter then
    self:_RefreshMysticalPendant()
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1121-1153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshMysticalWeaponSkin]
IVTextIconComponen_truncated.RefreshMysticalWeaponSkin = function(self)
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  local mysticalPropInfo
  if itemFeature and itemFeature:IsMeleeWeapon() then
    self:Collapsed()
    return
  end
  if itemFeature and (itemFeature:IsWeapon() or itemFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalPropInfo = weaponDesc and weaponDesc:GetSkinInfo()
  else
    loginfo("当前道具不是武器")
    self:Collapsed()
    return
  end
  if mysticalPropInfo and ItemHelperTool.GetThirdTypeById(mysticalPropInfo.SkinId) == 0 then
    if mysticalPropInfo.SkinGid ~= 0 then
      local wearAndRatiryTxt = Module.Inventory:GetMysticalRatityInfoBySkinId(mysticalPropInfo)
      self:ShowTextOnly(wearAndRatiryTxt)
    else
      local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
      local txt = Module.Inventory.Config.Loc.MysticalSkinTxt
      self:ShowIconAndText(iconPath, txt)
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1155-1242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshMysticalPendant]
IVTextIconComponen_truncated.RefreshMysticalPendant = function(self)
  local mysticalPendantPropInfo
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Adapter)
  if itemFeature and itemFeature:IsPendant() then
    mysticalPendantPropInfo = self._item and self._item.rawPropInfo and self._item.rawPropInfo.mystical_pendant_data
  else
    loginfo("当前道具不是挂饰")
    self:Collapsed()
    return
  end
  if ItemHelperTool.IsMysticalPendant(self._item.id) then
    if mysticalPendantPropInfo then
      local mystical_pendant_apperanceInfo = mysticalPendantPropInfo.show and mysticalPendantPropInfo.show[1] and mysticalPendantPropInfo.show[1].appearance
      local pendantMysticalId = mystical_pendant_apperanceInfo and mystical_pendant_apperanceInfo.id
      local pendantMysticalRow = ItemConfigTool.GetPendantMysticalTable(pendantMysticalId)
      local detailInfos = {}
      if pendantMysticalRow then
        if pendantMysticalRow.DetailId01 > 0 then
          local detailInfo01 = ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId01)
          table.insert(detailInfos, detailInfo01)
        end
        if 0 < pendantMysticalRow.DetailId02 then
          local detailInfo02 = ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId02)
          table.insert(detailInfos, detailInfo02)
        end
        if 0 < pendantMysticalRow.DetailId03 then
          local detailInfo03 = ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId03)
          table.insert(detailInfos, detailInfo03)
        end
      end
      local itemQuality = self._item.quality
      local ratityTxt = Module.Inventory:GetMysticalPendantInfoByDetailInfos(detailInfos, itemQuality)
      self:ShowTextOnly(ratityTxt)
    else
      local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
      local txt = Module.Inventory.Config.Loc.MysticalSkinTxt
      self:ShowIconAndText(iconPath, txt)
    end
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1245-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshGunStar]
IVTextIconComponen_truncated.RefreshGunStar = function(self)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow == EGameFlowStageType.Lobby then
    self:Collapsed()
  end
  local weaponFeature = self._item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature.GetStarNum and weaponFeature:GetStarNum() >= 1 then
    self:ShowIconAndText("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Arms_Icon_0101.Common_Arms_Icon_0101'", weaponFeature:GetStarNum())
    self:SelfHitTestInvisible()
  else
    self:Collapsed()
  end
end

-- Original source @IVTextIconComponent.lua, lines 1261-1263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshRedEnvelope]
IVTextIconComponen_truncated.RefreshRedEnvelope = function(self)
  self:ShowTextOnly(self._item:GetRedEnvelopeLeftTimes() .. "/" .. self._item:GetRedEnvelopeCostTimes())
end

-- Original source @IVTextIconComponent.lua, lines 1265-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshBulletCoolDown]
IVTextIconComponen_truncated.RefreshBulletCoolDown = function(self)
  local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_EquipClass_Icon_0004.Common_EquipClass_Icon_0004'"
  self:ShowIconOnly(iconPath)
end

-- Original source @IVTextIconComponent.lua, lines 1270-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshPokerBox]
IVTextIconComponen_truncated.RefreshPokerBox = function(self)
  local pokerCount, capacity = self._item:GetPokerCountInPokerBox()
  self:ShowTextOnly(pokerCount .. "/" .. capacity)
end

-- Original source @IVTextIconComponent.lua, lines 1277-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextIconComponen<truncated>][string:_RefreshSpecialMysticalSkin]
IVTextIconComponen_truncated.RefreshSpecialMysticalSkin = function(self)
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  local mysticalPropInfo
  if itemFeature and itemFeature:IsMeleeWeapon() then
    self:Collapsed()
    return
  end
  if itemFeature and (itemFeature:IsWeapon() or itemFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalPropInfo = weaponDesc and weaponDesc:GetSkinInfo()
  else
    loginfo("当前道具不是武器")
    self:Collapsed()
    return
  end
  if mysticalPropInfo and ItemHelperTool.GetThirdTypeById(mysticalPropInfo.SkinId) == 0 then
    if mysticalPropInfo.SkinGid ~= 0 then
      local wearAndRatiryTxt = Module.Inventory:GetMysticalRatityInfoBySkinId(mysticalPropInfo, true)
      self:ShowTextOnly(wearAndRatiryTxt)
    else
      local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Market_Icon_0002.CommonHall_Market_Icon_0002'"
      local txt = Module.Inventory.Config.Loc.MysticalSkinTxt
      self:ShowIconAndText(iconPath, txt)
    end
  else
    self:Collapsed()
  end
end

return IVTextIconComponen_truncated
