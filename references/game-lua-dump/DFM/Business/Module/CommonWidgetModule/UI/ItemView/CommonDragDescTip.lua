-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip
-- Debug sources: @CommonDragDescTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDragDescTip = {}

-- Original source @CommonDragDescTip.lua, lines 8-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:Ctor]
CommonDragDescTip.Ctor = function(self)
  self._wtLine = self:Wnd("DFImage_9", UIImage)
  self._wtDFVerticalBox = self:Wnd("DFVerticalBox_0", UIWidgetBase)
  self._wtDFImage_LeftDot_01 = self:Wnd("DFImage_LeftDot_01", UIWidgetBase)
  self._wtDFImage_LeftDot_02 = self:Wnd("DFImage_LeftDot_02", UIWidgetBase)
  self._wtDFImage_RightDot_01 = self:Wnd("DFImage_RightDot_01", UIWidgetBase)
  self._wtDFImage_RightDot_02 = self:Wnd("DFImage_RightDot_02", UIWidgetBase)
  self._pooledDescTipItemUI = {}
end

-- Original source @CommonDragDescTip.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:OnClose]
CommonDragDescTip.OnClose = function(self)
  self._pooledDescTipItemUI = {}
end

-- Original source @CommonDragDescTip.lua, lines 23-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:RefreshView]
CommonDragDescTip.RefreshView = function(self, item, tipTypes)
  local children = self._wtDFVerticalBox:GetAllChildren()
  for index = math.max(#tipTypes, #children), 1, -1 do
    if index <= #tipTypes then
      if index > #children then
        local uiIns = self:ObtainFromPoolOrCreateDescTipItem()
        self._wtDFVerticalBox:AddChild(uiIns)
      end
    elseif index <= #children then
      self._wtDFVerticalBox:RemoveChild(children[index])
      self:FreeToPool(children[index])
    end
  end
  children = self._wtDFVerticalBox:GetAllChildren()
  for index = 1, #children do
    children[index]:RefreshView(item, tipTypes[index])
  end
end

-- Original source @CommonDragDescTip.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:PlayShowAnim]
CommonDragDescTip.PlayShowAnim = function(self)
  self:PlayWidgetAnim(self.WBP_Common_DragDescTip_in)
end

-- Original source @CommonDragDescTip.lua, lines 49-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:ObtainFromPoolOrCreateDescTipItem]
CommonDragDescTip.ObtainFromPoolOrCreateDescTipItem = function(self)
  for index = #self._pooledDescTipItemUI, 1, -1 do
    local uiIns = self._pooledDescTipItemUI[index]
    self._pooledDescTipItemUI[index] = nil
    if iscppvalid(uiIns) then
      return uiIns
    end
  end
  local uiIns = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.CommonDragDescTipItem)
  return uiIns
end

-- Original source @CommonDragDescTip.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:FreeToPool]
CommonDragDescTip.FreeToPool = function(self, uiIns)
  if iscppvalid(uiIns) then
    table.insert(self._pooledDescTipItemUI, uiIns)
  end
end

-- Original source @CommonDragDescTip.lua, lines 67-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:SetTipDirection]
CommonDragDescTip.SetTipDirection = function(self, tipDirection)
  if tipDirection == 1 or tipDirection == 2 then
    self._wtDFImage_LeftDot_01:SetRenderOpacity(1)
    self._wtDFImage_LeftDot_02:SetRenderOpacity(1)
    self._wtDFImage_RightDot_01:SetRenderOpacity(0)
    self._wtDFImage_RightDot_02:SetRenderOpacity(0)
  else
    self._wtDFImage_LeftDot_01:SetRenderOpacity(0)
    self._wtDFImage_LeftDot_02:SetRenderOpacity(0)
    self._wtDFImage_RightDot_01:SetRenderOpacity(1)
    self._wtDFImage_RightDot_02:SetRenderOpacity(1)
  end
end

-- Original source @CommonDragDescTip.lua, lines 83-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:GetOneRowSize]
CommonDragDescTip.GetOneRowSize = function(self)
  local children = self._wtDFVerticalBox:GetAllChildren()
  local uiIns = children[1]
  if uiIns then
    return uiIns:GetCachedGeometry():GetLocalSize()
  end
  return FVector2D.ZeroVector
end

-- Original source @CommonDragDescTip.lua, lines 94-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTip][string:GetConnectPointBias]
CommonDragDescTip.GetConnectPointBias = function(self, tipDirection)
  local pointAbsPos
  if tipDirection <= 2 then
    pointAbsPos = self._wtDFImage_LeftDot_01:GetCachedGeometry():GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
  else
    pointAbsPos = self._wtDFImage_RightDot_01:GetCachedGeometry():GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
  end
  if pointAbsPos == nil then
    return
  end
  return self:GetCachedGeometry():AbsoluteToLocal(pointAbsPos)
end

return CommonDragDescTip
