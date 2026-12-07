-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailGunStability.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailGunStability.lua, lines 17-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtExtDesc = self:Wnd("DFTextBlock_175", UITextBlock)
  self._wtBreathPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_0", UIWidgetBase)
  self._wtGunSwayPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C", UIWidgetBase)
  self._wtRecoilPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_1", UIWidgetBase)
  self._wtBreathHoldingPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_2", UIWidgetBase)
  self._wtMoveStablePanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_3", UIWidgetBase)
  self._wtFireStablePanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_4", UIWidgetBase)
  self._ratio = 200
  self._wtYellowImg = self:Wnd("DFImage_3", UIImage)
  self._wtGreenImg = self:Wnd("DFImage_4", UIImage)
  self._wtRedImg = self:Wnd("DFImage_5", UIImage)
  self._wtStabilityItem = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Attribute", UIWidgetBase)
end

-- Original source @SubSecondWeaponDetailGunStability.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Destroy]
SubSecondWeaponDetail_truncated.Destroy = function(self)
  self._lhsWeaponAttribute = nil
  self._rhsWeaponAttribute = nil
end

-- Original source @SubSecondWeaponDetailGunStability.lua, lines 58-286.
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
    self._wtExtDesc:SetVisibility(ESlateVisibility.Collapsed)
    slateNegative = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
    slatePositive = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
  end
  local leftWeaponDataAttr = self._lhsWeaponAttribute
  local rightWeaponDataAttr = self._rhsWeaponAttribute
  local leftBreathRange = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("BreathRange", true, leftWeaponDesc), 2) or 1
  local rightBreathRange = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("BreathRange", true, rightWeaponDesc), 2) or 1
  self._wtBreathPanel:SetItemStyle(leftBreathRange, rightBreathRange, true, slateNegative, slatePositive)
  self._wtBreathPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(leftBreathRange)))
  self._wtBreathPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(rightBreathRange)))
  local LuaDisplayBreathFactor = UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("LuaDisplayBreathFactor", false, leftWeaponDesc)
  local LuaDisplayBreathUnstableFactor = UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("LuaDisplayBreathUnstableFactor", false, leftWeaponDesc)
  self._wtYellowImg.Slot:SetSize(FVector2D(rightBreathRange * self._ratio, rightBreathRange * self._ratio))
  self._wtGreenImg.Slot:SetSize(FVector2D(rightBreathRange * self._ratio * LuaDisplayBreathFactor, rightBreathRange * self._ratio * LuaDisplayBreathFactor))
  self._wtRedImg.Slot:SetSize(FVector2D(rightBreathRange * self._ratio * LuaDisplayBreathUnstableFactor, rightBreathRange * self._ratio * LuaDisplayBreathUnstableFactor))
  local leftBeHitScale = MathUtil.GetPreciseDecimal(leftWeaponDataAttr.GunSwayBeHitScale, 2) or 1
  local rightBeHitScale = MathUtil.GetPreciseDecimal(rightWeaponDataAttr.GunSwayBeHitScale, 2) or 1
  self._wtGunSwayPanel:SetItemStyle(leftBeHitScale, rightBeHitScale, true, slateNegative, slatePositive)
  self._wtGunSwayPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(leftBeHitScale)))
  self._wtGunSwayPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(rightBeHitScale)))
  local leftRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("RecoilScale", true, leftWeaponDesc), 2) or 1
  local rightRecoilScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("RecoilScale", true, rightWeaponDesc), 2) or 1
  self._wtRecoilPanel:SetItemStyle(leftRecoilScale, rightRecoilScale, true, slateNegative, slatePositive)
  self._wtRecoilPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(leftRecoilScale)))
  self._wtRecoilPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(rightRecoilScale)))
  local leftHoldingTime = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("BreathHoldingTime", true, leftWeaponDesc), 2) or 1
  local rightHoldingTime = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetHoldBreathTableAttrByWeaponDesc("BreathHoldingTime", true, rightWeaponDesc), 2) or 1
  self._wtBreathHoldingPanel:SetItemStyle(leftHoldingTime, rightHoldingTime, false, slateNegative, slatePositive)
  self._wtBreathHoldingPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(leftHoldingTime)))
  self._wtBreathHoldingPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(rightHoldingTime)))
  local leftMoveCameraScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetAppearanceTableAttrByWeaponDesc("GSMovement_CameraScale", true, leftWeaponDesc), 2) or 1
  local rightMoveCameraScale = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.GetAppearanceTableAttrByWeaponDesc("GSMovement_CameraScale", true, rightWeaponDesc), 2) or 1
  self._wtMoveStablePanel:SetItemStyle(leftMoveCameraScale, rightMoveCameraScale, true, slateNegative, slatePositive)
  self._wtMoveStablePanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
  local postMoveStable = MathUtil.GetPreciseDecimal(rightMoveCameraScale / leftMoveCameraScale, 2)
  self._wtMoveStablePanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postMoveStable)))
  local text = ""
  local tipsCfg = ItemDetailLogic.GetWeaponTipsConfig(ItemDetailConfig.EWeaponDetailTipsType.GunStability)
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
    local rawValue = self._rowAdditionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
    elseif index == 3 then
    elseif index == 4 then
    elseif index == 5 then
    elseif index == 6 then
      self._wtStabilityItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtStabilityItem:SetAttrDiffValue(postVaule, value)
      self._wtStabilityItem:SetCompareProgress(value / 100, postVaule / 100)
      self._wtStabilityItem:SetSliderNum(rawValue)
      self._wtStabilityItem:SetCurProgress(postVaule / 100)
      self._wtFireStablePanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(1)))
      self._wtFireStablePanel:SetItemStyle(postVaule, value, true, slateNegative, slatePositive)
      local deltaValue = postVaule - value
      if deltaValue ~= 0 then
        do
          local FloatCurvePath = "/Game/DataTables/WeaponBase/MainAttributeCurve/RecoilShakeScaleMainAttributeCurveType3.RecoilShakeScaleMainAttributeCurveType3"
          
          local function OnFloatCurveLoadFinished(mapPath2ResIns)
            if mapPath2ResIns and mapPath2ResIns[FloatCurvePath] then
              local realValue = mapPath2ResIns[FloatCurvePath]:GetFloatValue(deltaValue) or 1
              local StrVaule = string.format("%.2f", realValue) or 1
              StrVaule = string.gsub(StrVaule, "%.0+$", "") or 1
              StrVaule = tonumber(StrVaule) or 1
              if StrVaule ~= 0 then
                local postFireStable = MathUtil.GetPreciseDecimal(StrVaule, 2)
                self._wtFireStablePanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.ScaleText, MathUtil.GetNumberFormatStr(postFireStable)))
              end
            end
          end
          
          if not FloatCurvePath or FloatCurvePath == "" then
            logerror("SubSecondWeaponDetailGunStability:UpdateItem FloatCurvePath have no configuration! FloatCurvePath:", FloatCurvePath)
          else
            Facade.ResourceManager:AsyncLoadResource(nil, FloatCurvePath, OnFloatCurveLoadFinished)
          end
        end
      end
    end
  end
end

-- Original source @SubSecondWeaponDetailGunStability.lua, lines 288-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetFireType]
SubSecondWeaponDetail_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self._bSinglePumpFireMode
  if bSinglePumpFireMode == nil then
    bSinglePumpFireMode = false
  end
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @SubSecondWeaponDetailGunStability.lua, lines 310-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnInitExtraData]
SubSecondWeaponDetail_truncated.OnInitExtraData = function(self)
end

return SubSecondWeaponDetail_truncated
