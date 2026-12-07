-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>
-- Debug sources: @IVCommercializeShadingComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCommercializeSha_truncated = {}

-- Original source @IVCommercializeShadingComponent.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:Ctor]
IVCommercializeSha_truncated.Ctor = function(self)
  self._wtShading = self:Wnd("wtShading", UIImage)
  self._commercializeType = 0
end

-- Original source @IVCommercializeShadingComponent.lua, lines 25-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:RefreshComponent]
IVCommercializeSha_truncated.RefreshComponent = function(self)
  if not self._item then
    return
  end
  self:_SetShadingComp()
  self:_SetShadingType()
end

-- Original source @IVCommercializeShadingComponent.lua, lines 36-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_GetShadingBrush]
IVCommercializeSha_truncated.GetShadingBrush = function(self)
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Adapter)
  if itemFeature and itemFeature:IsPendant() then
    return self:GetMysticalPendantShading()
  else
    return self:GetCommercializeItemShading()
  end
end

-- Original source @IVCommercializeShadingComponent.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_SetShadingComp]
IVCommercializeSha_truncated.SetShadingComp = function(self)
  local shading = self:_GetShadingBrush()
  if shading and shading ~= "" then
    self._wtShading:AsyncSetImagePath(shading)
    self:SelfHitTestInvisible()
  else
    self:Collapsed()
  end
end

-- Original source @IVCommercializeShadingComponent.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_IsSquareBox]
IVCommercializeSha_truncated.IsSquareBox = function(self)
  if self._parentWidget and self._parentWidget.wtRootSizeBox then
    local itemviewSizeX = self._parentWidget.wtRootSizeBox.WidthOverride
    local itemviewSizeY = self._parentWidget.wtRootSizeBox.HeightOverride
    if itemviewSizeX and itemviewSizeY then
      return itemviewSizeX == itemviewSizeY
    end
  end
end

-- Original source @IVCommercializeShadingComponent.lua, lines 65-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_SetShadingType]
IVCommercializeSha_truncated.SetShadingType = function(self)
  if self:_JudgeIsMysticalPendantShading() then
    if self:_IsSquareBox() then
      self:Bp_SetType(2)
    else
      self:Bp_SetType(1)
    end
  else
    self:Bp_SetType(0)
  end
end

-- Original source @IVCommercializeShadingComponent.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_JudgeShadingType]
IVCommercializeSha_truncated.JudgeShadingType = function(self)
  local type = tostring(self._commercializeType)
  local typeSting = string.sub(type, 1, 3)
  return typeSting == "100"
end

-- Original source @IVCommercializeShadingComponent.lua, lines 90-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:GetMysticalPendantShading]
IVCommercializeSha_truncated.GetMysticalPendantShading = function(self)
  local iconPath = ""
  local level = ItemHelperTool.GetQualityTypeById(self._item.id)
  local pendantDataRow = CollectionLogic.GetPendantDataRow(self._item.id)
  if pendantDataRow and level == Module.ItemDetail.Config.MysticalPendantPlusId then
    local mysticalPendantSuitRow = CollectionLogic.GetMysticalPendantSuitRow(pendantDataRow.SeasonID)
    if mysticalPendantSuitRow then
      iconPath = mysticalPendantSuitRow.SeasonImg
    end
  end
  return iconPath
end

-- Original source @IVCommercializeShadingComponent.lua, lines 103-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:GetCommercializeItemShading]
IVCommercializeSha_truncated.GetCommercializeItemShading = function(self)
  local iconPath = ""
  local itemConfig = ItemConfigTool.GetItemConfigById(self._item.id)
  if itemConfig and itemConfig.CommercializeType then
    self._commercializeType = itemConfig.CommercializeType
    local softPath = ItemConfigTool.GetCommercializeIconPath(itemConfig.CommercializeType)
    iconPath = softPath and softPath.CommercializeImage.AssetPathName or ""
    return iconPath
  end
end

-- Original source @IVCommercializeShadingComponent.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVCommercializeSha<truncated>][string:_JudgeIsMysticalPendantShading]
IVCommercializeSha_truncated.JudgeIsMysticalPendantShading = function(self)
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Adapter)
  return itemFeature and itemFeature:IsPendant()
end

return IVCommercializeSha_truncated
