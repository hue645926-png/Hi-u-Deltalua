-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage
-- Debug sources: @ItemDetailViewImage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailViewImage = {}

-- Original source @ItemDetailViewImage.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:Ctor]
ItemDetailViewImage.Ctor = function(self)
  self._bRotatable = true
  self._itemStruct = nil
end

-- Original source @ItemDetailViewImage.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnOpen]
ItemDetailViewImage.OnOpen = function(self)
end

-- Original source @ItemDetailViewImage.lua, lines 21-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnClose]
ItemDetailViewImage.OnClose = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    PartsDisplayTool.ClearSceneCaptureAndAttachedComp()
  end
  PartsDisplayTool.ClearSceneCaptureAndAttachedComp()
end

-- Original source @ItemDetailViewImage.lua, lines 28-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnShow]
ItemDetailViewImage.OnShow = function(self)
  self:_AddEventListener()
  self:UpdateItem(self._itemStruct)
  if self._bRotatable then
    PartsDisplayTool.TickRotateModel()
  end
end

-- Original source @ItemDetailViewImage.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnHide]
ItemDetailViewImage.OnHide = function(self)
  self:_RemoveEventListener()
  if self._bRotatable then
    PartsDisplayTool.DestroyTickRotateModel()
  end
end

-- Original source @ItemDetailViewImage.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnNativeOnTouchStarted]
ItemDetailViewImage.OnNativeOnTouchStarted = function(self, inGeometry, inGestureEvent)
  local absolutePoint = inGestureEvent:GetScreenSpacePosition()
  local rootGeometry = self:GetCachedGeometry()
  local tmpInitPos = rootGeometry:AbsoluteToLocal(absolutePoint)
  self._posX = tmpInitPos.X
  self._fixPosX = self._posX
end

-- Original source @ItemDetailViewImage.lua, lines 54-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnNativeOnTouchMoved]
ItemDetailViewImage.OnNativeOnTouchMoved = function(self, inGeometry, inGestureEvent)
  local absolutePoint = inGestureEvent:GetScreenSpacePosition()
  local rootGeometry = self:GetCachedGeometry()
  local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
  local deltaPosX = self._posX - targetPos.X
  local deltaYaw = deltaPosX / 3.0
  self._posX = targetPos.X
  PartsDisplayTool.RotateDisplayItem(deltaYaw)
end

-- Original source @ItemDetailViewImage.lua, lines 67-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnNativeOnMouseButtonDown]
ItemDetailViewImage.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGeometry) then
    local absolutePoint = inGestureEvent:GetScreenSpacePosition()
    local rootGeometry = self:GetCachedGeometry()
    local tmpInitPos = rootGeometry:AbsoluteToLocal(absolutePoint)
    self._posX = tmpInitPos.X
    self._fixPosX = self._posX
  end
end

-- Original source @ItemDetailViewImage.lua, lines 77-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:OnNativeOnMouseMove]
ItemDetailViewImage.OnNativeOnMouseMove = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGeometry) then
    local absolutePoint = inGestureEvent:GetScreenSpacePosition()
    local rootGeometry = self:GetCachedGeometry()
    local targetPos = rootGeometry:AbsoluteToLocal(absolutePoint)
    local deltaPosX = self._posX - targetPos.X
    local deltaYaw = deltaPosX / 3.0
    self._posX = targetPos.X
    PartsDisplayTool.RotateDisplayItem(deltaYaw)
  end
end

-- Original source @ItemDetailViewImage.lua, lines 101-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:ResetDynamicMaterial]
ItemDetailViewImage.ResetDynamicMaterial = function(self)
  PartsDisplayTool.CreateSceneCaptureAndChangeDynamicMaterial(self._wtModelImg)
  PartsDisplayTool.TickRotateModel()
  self:UpdateItem(self._itemStruct)
end

-- Original source @ItemDetailViewImage.lua, lines 108-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:_AddEventListener]
ItemDetailViewImage.AddEventListener = function(self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtTreasureMapClose, self.ResetDynamicMaterial, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtForceResetPartDisplayMaterial, self.ResetDynamicMaterial, self)
  self:AddLuaEvent(Module.ItemDetail.Config.extForceResetDetailImg, self.ResetDynamicMaterial, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
end

-- Original source @ItemDetailViewImage.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:_RemoveEventListener]
ItemDetailViewImage.RemoveEventListener = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailViewImage.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:_ReturnInitRotation]
ItemDetailViewImage.ReturnInitRotation = function(self)
  local deltaPosX = self._posX - self._fixPosX
  local deltaYaw = deltaPosX / 3.0
  PartsDisplayTool.RotateDisplayItem(deltaYaw)
end

-- Original source @ItemDetailViewImage.lua, lines 125-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:_OnItemMoved]
ItemDetailViewImage.OnItemMoved = function(self, moveInfo)
  local item = moveInfo.item
  local reason = moveInfo.Reason
  if self._itemStruct and self._itemStruct.gid == item.gid then
    self:UpdateItem(self._itemStruct)
  end
end

-- Original source @ItemDetailViewImage.lua, lines 136-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:UpdateItem]
ItemDetailViewImage.UpdateItem = function(self, itemStruct)
  self._itemStruct = itemStruct
  logwarning("[BlackIronDlId][Fallback] ItemDetailViewImage:UpdateItem, itemId=", itemStruct and itemStruct.id)
  local ItemDetailLogic = require("DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic")
  local renderItem = ItemDetailLogic.ResolveWarehouseRenderItem(itemStruct)
  PartsDisplayTool.RefreshPartsDisplayObj(renderItem)
end

-- Original source @ItemDetailViewImage.lua, lines 147-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewImage][string:SetImageRotatable]
ItemDetailViewImage.SetImageRotatable = function(self, bRotatable)
  if self._bRotatable == bRotatable then
    return
  end
  self._bRotatable = bRotatable
  if self._bRotatable then
    PartsDisplayTool.TickRotateModel()
  else
    PartsDisplayTool.DestroyTickRotateModel()
  end
end

return ItemDetailViewImage
