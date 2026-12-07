-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips
-- Debug sources: @CommonMessageTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMessageTips = {}

-- Original source @CommonMessageTips.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:Ctor]
CommonMessageTips.Ctor = function(self)
  self._wtDFSizeBox = self:Wnd("DFSizeBox_111", UIWidgetBase)
  self._wtDescParentVB = self:Wnd("_wtDescParentVB", UIWidgetBase)
  self._bKeepParentClickState = true
  self._parentWidget = nil
  self._layerLevel = nil
end

-- Original source @CommonMessageTips.lua, lines 20-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:OnShowBegin]
CommonMessageTips.OnShowBegin = function(self)
  if DFHD_LUA == 1 then
    self:SetRenderScale(FVector2D(PC_SCALE, PC_SCALE))
  end
end

-- Original source @CommonMessageTips.lua, lines 30-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:OnHideBegin]
CommonMessageTips.OnHideBegin = function(self)
  if self._parentWidget and self._bKeepParentClickState then
    if self._parentWidget.SetSelectState then
      self._parentWidget:SetSelectState(false)
      Module.ItemDetail:DeleteHandle(self._parentWidget)
    end
    if self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox) then
      self._parentWidget:Wnd("DFCheckBox_Icon", UICheckBox):SetCheckedState(ECheckBoxState.Unchecked)
    end
  end
  self._parentWidget = nil
end

-- Original source @CommonMessageTips.lua, lines 51-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:OnMouseButtonUp]
CommonMessageTips.OnMouseButtonUp = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  local sceenPos = MouseEvent:GetScreenSpacePosition()
  local isUnder = self:IsHit(sceenPos)
  if not isUnder and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, sceenPos, true) then
    if not Module.ItemDetail:GetMainPanelHandle() then
      Facade.UIManager:CloseUI(self)
    else
      Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, true)
    end
  end
end

-- Original source @CommonMessageTips.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:OnMouseButtonDown]
CommonMessageTips.OnMouseButtonDown = function(self, MouseEvent)
  if not self:IsVisible() then
    return
  end
  Module.ItemDetail:SetIsLastClosed(false)
end

-- Original source @CommonMessageTips.lua, lines 75-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:OnInitExtraData]
CommonMessageTips.OnInitExtraData = function(self, parentWidget, datas, alignWidget)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDescParentVB)
  self.datas = datas
  for index, data in ipairs(self.datas) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMessageTipsText, self._wtDescParentVB, nil)
    local messageTip = getfromweak(weakUIIns)
    if messageTip then
      messageTip:SetData(data)
    else
      loginfo("CommonMessageTips:OnInitExtraData(parentWidget, datas, alignWidget) messageTip is nil, please check")
    end
  end
  self._parentWidget = parentWidget
  if parentWidget and self._parentWidget.SetSelectState then
    self._parentWidget:SetSelectState(true)
  end
  self:_UpdateTipsPos(alignWidget)
end

-- Original source @CommonMessageTips.lua, lines 94-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:_UpdateTipsPos]
CommonMessageTips.UpdateTipsPos = function(self, alignWidget, deltaSpacing)
  if alignWidget == nil then
    return
  end
  local tipPos, detailViewAlignment
  if not IsHD() then
    tipPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPos(self, self._wtDFSizeBox, alignWidget, nil, nil, nil, deltaSpacing)
  else
    tipPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosType2(self, self._wtDFSizeBox, alignWidget, nil, nil, deltaSpacing, 1)
  end
  self._wtDFSizeBox.Slot:SetAlignment(detailViewAlignment)
  self._wtDFSizeBox:SetRenderTransformPivot(detailViewAlignment)
  self._wtDFSizeBox.Slot:SetPosition(tipPos)
end

-- Original source @CommonMessageTips.lua, lines 112-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:UpdateTipsPos]
CommonMessageTips.UpdateTipsPos__L112_119 = function(self, alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
end

-- Original source @CommonMessageTips.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:_OnCloseBtnClicked]
CommonMessageTips.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @CommonMessageTips.lua, lines 126-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:IsHit]
CommonMessageTips.IsHit = function(self, absolutePoint)
  if self._isClosing then
    return false
  end
  local geometry = self._wtDFSizeBox:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  if self._parentWidget and self._bKeepParentClickState then
    geometry = self._parentWidget:GetCachedGeometry()
    isUnder = isUnder or USlateBlueprintLibrary.IsUnderLocation(geometry, absolutePoint)
  end
  return isUnder
end

-- Original source @CommonMessageTips.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips][string:SetTipsLayerLevel]
CommonMessageTips.SetTipsLayerLevel = function(self, layerLevel)
  self._layerLevel = layerLevel
end

return CommonMessageTips
