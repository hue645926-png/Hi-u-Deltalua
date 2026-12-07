-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailRecoilControl.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 19-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtExtDesc = self:Wnd("DFTextBlock_175", UITextBlock)
  self._wtAutoVerPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_0", UIWidgetBase)
  self._wtAutoHoriPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C", UIWidgetBase)
  self._wtSingleVerPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_1", UIWidgetBase)
  self._wtSingleHoriPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_2", UIWidgetBase)
  self._wtFirePanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_3", UIWidgetBase)
  self._wtDescPre = self:Wnd("DFTextBlock_70", UITextBlock)
  self._wtDescPost = self:Wnd("DFTextBlock_33", UITextBlock)
  self._wtLeftDropPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_BallisticDistribution_80", UIWidgetBase)
  self._wtLeftDropPoints = self._wtLeftDropPanel:MultiWnd("dropPoint_", UIImage)
  self._wtRightDropPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_BallisticDistribution", UIWidgetBase)
  self._wtRightDropPoints = self._wtRightDropPanel:MultiWnd("dropPoint_", UIImage)
  self._wtRecoilControlItem = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Attribute", UIWidgetBase)
end

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Destroy]
SubSecondWeaponDetail_truncated.Destroy = function(self)
  self._lhsWeaponAttribute = nil
  self._rhsWeaponAttribute = nil
end

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 61-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:UpdateItem]
SubSecondWeaponDetail_truncated.UpdateItem = function(self, item, bPreview, bSinglePumpFireMode)
  self._itemInfo = item
  self._bPreview = bPreview
  self._bSinglePumpFireMode = bSinglePumpFireMode
  if not self._lhsWeaponAttribute then
    self._lhsWeaponAttribute = FWeaponDataAttribute()
  end
  if not self._rhsWeaponAttribute then
    self._rhsWeaponAttribute = FWeaponDataAttribute()
  end
  local leftWeaponDesc, rightWeaponDesc, slateNegative, slatePositive, rowItem, weaponRecId
  if self._bPreview then
    leftWeaponDesc = GunsmithUIContextLogic.GetWeaponDescription4Backup()
    self:SetFireType(leftWeaponDesc)
    self._lhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._lhsWeaponAttribute, leftWeaponDesc)
    rightWeaponDesc = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
    self:SetFireType(rightWeaponDesc)
    self._rhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._rhsWeaponAttribute, rightWeaponDesc)
    weaponRecId = self._rhsWeaponAttribute.RecId
    rowItem = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(weaponRecId)
    local mainType = ItemHelperTool.GetMainTypeById(weaponRecId)
    if mainType == EItemType.Weapon and not rowItem then
      rowItem = ItemBase:New(weaponRecId)
    end
    local bIsValid = isvalid(rowItem)
    if bIsValid then
      local rowWeaponDesc = rowItem:GetRawDescObj()
      self:SetFireType(rowWeaponDesc)
    end
    self._wtDescPre:SetText(ItemDetailConfig.Loc.SecondWeapon.installPre)
    self._wtDescPost:SetText(ItemDetailConfig.Loc.SecondWeapon.installPost)
    self._wtExtDesc:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
    weaponRecId = weaponFeature:GetWeaponRecId()
    local leftItem
    local leftItemId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponRecId, nil, true)
    local mainType = ItemHelperTool.GetMainTypeById(weaponRecId)
    if mainType == EItemType.Weapon and (not leftItemId or leftItemId == 0) then
      leftItem = ItemBase:New(weaponRecId)
    else
      leftItem = ItemBase:New(leftItemId)
    end
    rowItem = leftItem
    leftWeaponDesc = leftItem:GetRawDescObj()
    self:SetFireType(leftWeaponDesc)
    self._lhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._lhsWeaponAttribute, leftWeaponDesc)
    rightWeaponDesc = item:GetRawDescObj()
    self:SetFireType(rightWeaponDesc)
    self._rhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._rhsWeaponAttribute, rightWeaponDesc)
    self._wtDescPre:SetText(ItemDetailConfig.Loc.SecondWeapon.modifiedPre)
    self._wtDescPost:SetText(ItemDetailConfig.Loc.SecondWeapon.modifiedPost)
    self._wtExtDesc:SetVisibility(ESlateVisibility.Collapsed)
    slateNegative = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
    slatePositive = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
  end
  local leftWeaponDataAttr = self._lhsWeaponAttribute
  local rightWeaponDataAttr = self._rhsWeaponAttribute
  self:InitDropPoints(leftWeaponDataAttr, rightWeaponDataAttr)
  local leftAimSingleHorizontalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimSingleHorizontalRecoilScale", leftWeaponDataAttr), 2) or 1
  local rightAimSingleHorizontalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimSingleHorizontalRecoilScale", rightWeaponDataAttr), 2) or 1
  self._wtSingleHoriPanel:SetItemStyle(leftAimSingleHorizontalRecoilScale, rightAimSingleHorizontalRecoilScale, true, slateNegative, slatePositive)
  self._wtSingleHoriPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postSingleHori = MathUtil.GetPreciseDecimal(rightAimSingleHorizontalRecoilScale / leftAimSingleHorizontalRecoilScale, 2)
  self._wtSingleHoriPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postSingleHori)))
  local leftAimSingleVerticalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimSingleVerticalRecoilScale", leftWeaponDataAttr), 2) or 1
  local rightAimSingleVerticalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimSingleVerticalRecoilScale", rightWeaponDataAttr), 2) or 1
  self._wtSingleVerPanel:SetItemStyle(leftAimSingleVerticalRecoilScale, rightAimSingleVerticalRecoilScale, true, slateNegative, slatePositive)
  self._wtSingleVerPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postSingleVer = MathUtil.GetPreciseDecimal(rightAimSingleVerticalRecoilScale / leftAimSingleVerticalRecoilScale, 2)
  self._wtSingleVerPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postSingleVer)))
  local leftAimContinueHorizontalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimContinueHorizontalRecoilScale", leftWeaponDataAttr), 2) or 1
  local rightAimContinueHorizontalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimContinueHorizontalRecoilScale", rightWeaponDataAttr), 2) or 1
  self._wtAutoHoriPanel:SetItemStyle(leftAimContinueHorizontalRecoilScale, rightAimContinueHorizontalRecoilScale, true, slateNegative, slatePositive)
  self._wtAutoHoriPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postAutoHori = MathUtil.GetPreciseDecimal(rightAimContinueHorizontalRecoilScale / leftAimContinueHorizontalRecoilScale, 2)
  self._wtAutoHoriPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postAutoHori)))
  local leftAimContinueVerticalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimContinueVerticalRecoilScale", leftWeaponDataAttr), 2) or 1
  local rightAimContinueVerticalRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimContinueVerticalRecoilScale", rightWeaponDataAttr), 2) or 1
  self._wtAutoVerPanel:SetItemStyle(leftAimContinueVerticalRecoilScale, rightAimContinueVerticalRecoilScale, true, slateNegative, slatePositive)
  self._wtAutoVerPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postAutoVer = MathUtil.GetPreciseDecimal(rightAimContinueVerticalRecoilScale / leftAimContinueVerticalRecoilScale, 2)
  self._wtAutoVerPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postAutoVer)))
  local leftRandomKickIntensity = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetAppearanceTableAttrByWeaponDesc("RandomKickIntensity", true, leftWeaponDesc), 2) or 1
  local rightRandomKickIntensity = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetAppearanceTableAttrByWeaponDesc("RandomKickIntensity", true, rightWeaponDesc), 2) or 1
  self._wtFirePanel:SetItemStyle(leftRandomKickIntensity, rightRandomKickIntensity, true, slateNegative, slatePositive)
  self._wtFirePanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postFire = MathUtil.GetPreciseDecimal(rightRandomKickIntensity / leftRandomKickIntensity, 2)
  self._wtFirePanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postFire)))
  local text = ""
  local tipsCfg = ItemDetailLogic.GetWeaponTipsConfig(ItemDetailConfig.EWeaponDetailTipsType.RecoilControl)
  if tipsCfg then
    local title = tipsCfg.Title
    if 0 < tipsCfg.Texts:Num() then
      text = tipsCfg.Texts:Get(0)
    end
    self._wtDesc:SetText(text)
  end
  self._additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(leftWeaponDesc)
  self._namalAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(rightWeaponDesc)
  self._rowAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(rowItem:GetRawDescObj())
  for index, value in pairs(self._additionalInfo) do
    local postVaule = self._namalAdditionalInfo:Get(index)
    local rowValue = self._rowAdditionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
    elseif index == 3 then
      self._wtRecoilControlItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtRecoilControlItem:SetAttrDiffValue(postVaule, value)
      self._wtRecoilControlItem:SetCompareProgress(value / 100, postVaule / 100)
      self._wtRecoilControlItem:SetSliderNum(rowValue)
      self._wtRecoilControlItem:SetCurProgress(postVaule / 100)
    elseif index == 4 then
    elseif index == 5 then
    elseif index == 6 then
    end
  end
end

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 221-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:InitDropPoints]
SubSecondWeaponDetail_truncated.InitDropPoints = function(self, leftWeaponDataAttr, rightWeaponDataAttr)
  local showNum = 30
  local recoils = WeaponHelperTool.GetWeaponRecoliArray(leftWeaponDataAttr, showNum)
  local xOffset = 0
  local yOffset = 0
  local scaleX = 50
  local scaleY = 50
  local parentSizeX = self._wtLeftDropPanel.slot:getSize().X
  for index, wtdropPoint in ipairs(self._wtLeftDropPoints) do
    local dropPointSizeX = wtdropPoint.Slot:getSize().X
    local limitX = parentSizeX / 2 - dropPointSizeX
    if recoils:Num() > index - 1 then
      local recoil = recoils:Get(index - 1)
      xOffset = recoil.X + xOffset
      yOffset = -recoil.Y + yOffset
      local xPos = xOffset * scaleX
      local yPos = yOffset * scaleY
      if limitX >= math.abs(xPos) and math.abs(yPos) <= 660 then
        wtdropPoint.Slot:SetPosition(FVector2D(xPos, yPos))
        wtdropPoint:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C000"))
      else
        wtdropPoint:Collapsed()
      end
    else
      wtdropPoint:Collapsed()
    end
  end
  xOffset = 0
  yOffset = 0
  recoils = WeaponHelperTool.GetWeaponRecoliArray(rightWeaponDataAttr, showNum)
  for index, wtdropPoint in ipairs(self._wtRightDropPoints) do
    local dropPointSizeX = wtdropPoint.Slot:getSize().X
    local limitX = parentSizeX / 2 - dropPointSizeX
    if recoils:Num() > index - 1 then
      local recoil = recoils:Get(index - 1)
      xOffset = recoil.X + xOffset
      yOffset = -recoil.Y + yOffset
      local xPos = xOffset * scaleX
      local yPos = yOffset * scaleY
      if limitX >= math.abs(xPos) and math.abs(yPos) <= 660 then
        wtdropPoint.Slot:SetPosition(FVector2D(xPos, yPos))
        wtdropPoint:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C005"))
      else
        wtdropPoint:Collapsed()
      end
    else
      wtdropPoint:Collapsed()
    end
  end
end

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 276-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetFireType]
SubSecondWeaponDetail_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self._bSinglePumpFireMode
  if bSinglePumpFireMode == nil then
    bSinglePumpFireMode = false
  end
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @SubSecondWeaponDetailRecoilControl.lua, lines 295-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnHide]
SubSecondWeaponDetail_truncated.OnHide = function(self)
end

return SubSecondWeaponDetail_truncated
