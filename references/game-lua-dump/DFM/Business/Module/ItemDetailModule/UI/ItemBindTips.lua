-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemBindTips
-- Debug sources: @ItemBindTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBindTips = {}

-- Original source @ItemBindTips.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTips][string:Ctor]
ItemBindTips.Ctor = function(self)
  self._wtTouchBgImage = self:Wnd("wTouchBgImage", UIImage)
  self._wtTouchBgImage:Event("OnMouseButtonDownEvent", self._OnCloseBtnClicked, self)
  self._wItembindTips = self:Wnd("wItembindTips", UIWidgetBase)
  self._wtBindTypeText = self:Wnd("TextBlock_69", UITextBlock)
  self._wtDescBox = self:Wnd("wDescBox", UIScrollBox)
  self._wtAddText = self:Wnd("wAddText", UITextBlock)
end

-- Original source @ItemBindTips.lua, lines 19-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTips][string:OnInitExtraData]
ItemBindTips.OnInitExtraData = function(self, bindType, parentWidget)
  local bindRow
  local cfg = Facade.TableManager:GetTable("ItemBindDesc")
  for _, row in pairs(cfg) do
    if row.BindType == bindType then
      bindRow = row
    end
  end
  if bindRow == nil then
    logerror("Cannot find bindType " .. bindType or "" .. " in ItemBindDesc !")
    return
  end
  self._wItembindTips:SetRenderOpacity(0)
  if bindType == PropBindingType.BindingTeammate then
    self._wtBindTypeText:SetText(Module.ItemDetail.Config.Loc.teamBindStateText)
  else
    self._wtBindTypeText:SetText(Module.ItemDetail.Config.Loc.bindStateText)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDescBox)
  for _, desc in ipairs(bindRow.TypeDesc) do
    local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemBindTipsDescItem, self._wtDescBox, nil, desc)
    if weakUiIns and getfromweak(weakUiIns) then
    else
      logerror("ItemBindTips:OnInitExtraData:UIManager:AddSubUI: weakUiIns is nil!")
    end
  end
  self._wtAddText:SetText(bindRow.TypeAddDesc)
  self:_UpdateTipsPos(parentWidget)
end

-- Original source @ItemBindTips.lua, lines 49-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTips][string:_UpdateTipsPos]
ItemBindTips.UpdateTipsPos = function(self, parentWidget)
  if parentWidget == nil then
    return
  end
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  local targetAbsolutePos, offsetPadding
  if itemLocalPos.X > viewportLocalSize.X * 0.5 then
    targetAbsolutePos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
    self._detailViewAlignment = FVector2D(1, 0)
    offsetPadding = FVector2D(-10, 0)
  else
    targetAbsolutePos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
    self._detailViewAlignment = FVector2D(0, 0)
    offsetPadding = FVector2D(10, 0)
  end
  self._wItembindTips.Slot:SetAlignment(self._detailViewAlignment)
  local targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local yPos = math.min(viewportLocalSize.Y - self._wItembindTips.HeightOverride, targetLocalPosition.Y)
  local tipPos = FVector2D(targetLocalPosition.X, yPos) + offsetPadding
  self._wItembindTips.Slot:SetPosition(tipPos)
  self._wItembindTips:SetRenderOpacity(1)
end

-- Original source @ItemBindTips.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTips][string:_OnCloseBtnClicked]
ItemBindTips.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @ItemBindTips.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTips][string:OnClose]
ItemBindTips.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtDescBox)
end

return ItemBindTips
