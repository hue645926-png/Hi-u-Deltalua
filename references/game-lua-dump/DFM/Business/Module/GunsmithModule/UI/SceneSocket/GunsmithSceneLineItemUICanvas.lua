-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas
-- Debug sources: @GunsmithSceneLineItemUICanvas.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneLineItemUICanvas = {}

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:Ctor]
GunsmithSceneLineItemUICanvas.Ctor = function(self, cavans)
  self._canvas = cavans
  self._lastTime = 0
  self._frequence = 0
  self._alphaSpeed = 12
  self._itemUIDataContainer = ItemUIDataContainer:NewIns(GunsmithSceneLineItemUIData)
  self._bFilterSocket = false
  self._filterSocketGUIDs = {}
  self._bDirty = false
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:Destroy]
GunsmithSceneLineItemUICanvas.Destroy = function(self)
  self._canvas = nil
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:SetFilterSocket]
GunsmithSceneLineItemUICanvas.SetFilterSocket = function(self, bFilterSocket, filterSocketGUIDs)
  self._bFilterSocket = bFilterSocket
  if bFilterSocket then
    self._filterSocketGUIDs = filterSocketGUIDs
  end
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 40-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:UpdateData]
GunsmithSceneLineItemUICanvas.UpdateData = function(self, socketItemUIDataContainer)
  self._itemUIDataContainer:Reset()
  self._lastTime = 0
  self:ClearLine()
  local count = socketItemUIDataContainer:GetCount()
  for i = 1, count do
    local socketUIData = socketItemUIDataContainer:Get(i)
    local socketData = socketUIData:GetSocketData()
    local guid = socketData:GetSocketGUID()
    local lineUIData = self._itemUIDataContainer:Add()
    lineUIData:SetGUID(guid)
    lineUIData:SetEnable(false)
  end
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:UpdateReDrawedFlag]
GunsmithSceneLineItemUICanvas.UpdateReDrawedFlag = function(self)
  self:_SetDirty(true)
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 63-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:UpdateUI]
GunsmithSceneLineItemUICanvas.UpdateUI = function(self, dt, socketCanvas, weaponActor, movementType)
  if self._canvas == nil or socketCanvas == nil or isinvalid(weaponActor) then
    return
  end
  self._lastTime = self._lastTime + dt
  if self._lastTime < self._frequence then
    return
  end
  self._lastTime = 0
  self:_InternalPrepareUIDatas(dt, socketCanvas, weaponActor, movementType)
  self:_InternalDrawLines()
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 78-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_InternalPrepareUIDatas]
GunsmithSceneLineItemUICanvas.InternalPrepareUIDatas = function(self, dt, socketCanvas, weaponActor, movementType)
  self:_InternalDisableLines()
  local itemUIDatas = socketCanvas:GetItemUIs()
  local count = table.nums(itemUIDatas)
  if 0 < count then
    for _, value in pairs(itemUIDatas) do
      self:_InternalPrepareLineItemUIData(dt, value, weaponActor, movementType)
    end
  end
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:ClearLine]
GunsmithSceneLineItemUICanvas.ClearLine = function(self)
  self._canvas:ClearLine()
  self._canvas:DrawLines()
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_InternalDisableLines]
GunsmithSceneLineItemUICanvas.InternalDisableLines = function(self)
  local count = self._itemUIDataContainer:GetCount()
  for i = 1, count do
    local uiData = self._itemUIDataContainer:Get(i)
    uiData:SetEnable(false)
  end
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 103-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_InternalPrepareLineItemUIData]
GunsmithSceneLineItemUICanvas.InternalPrepareLineItemUIData = function(self, dt, socketItemUI, weaponActor, movementType)
  local socketData = socketItemUI:GetSocketData()
  if isinvalid(socketData) then
    socketItemUI:UpdateLineEndVisible(false)
    return
  end
  local guid = socketData:GetSocketGUID()
  local bNotShow = not self._bFilterSocket or table.isempty(self._filterSocketGUIDs) or not table.contains(self._filterSocketGUIDs, guid)
  if bNotShow then
    socketItemUI:UpdateLineEndVisible(false)
    return
  end
  local _, lineUIData = self._itemUIDataContainer:ContainsFromGUID(guid)
  if lineUIData == nil then
    lineUIData = self._itemUIDataContainer:Add()
    lineUIData:SetGUID(guid)
  end
  local socketScreenPosition = socketData:GetScreenPosition(weaponActor)
  if socketScreenPosition.X == 0 or socketScreenPosition.Y == 0 then
    return
  end
  lineUIData:SetEnable(true)
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(self._canvas)
  socketScreenPosition = viewportGeometry:LocalToAbsolute(socketScreenPosition)
  local widgetGeometry = self._canvas:GetCachedGeometry()
  socketScreenPosition = widgetGeometry:AbsoluteToLocal(socketScreenPosition)
  local itemUIPosition = socketItemUI:GetPosition()
  local itemUILinePosition = socketItemUI:GetLineStartPosition()
  local itemUIEndPosition = itemUIPosition + itemUILinePosition
  local lineEndPosition, startPosition, endPosition
  local speed = self._alphaSpeed * dt
  lineUIData:UpdateAlpha(speed)
  local alpha = lineUIData:GetAlpha()
  movementType = setdefault(movementType, EGunsmtihSceneLineMovementType.ScreenPos2UI)
  if movementType == EGunsmtihSceneLineMovementType.UI2ScreenPos then
    startPosition = itemUIEndPosition
    endPosition = self:_InternalGetLine(itemUIEndPosition, socketScreenPosition, alpha)
    lineEndPosition = endPosition - itemUIPosition
  elseif movementType == EGunsmtihSceneLineMovementType.ScreenPos2UI then
    startPosition = socketScreenPosition
    endPosition = self:_InternalGetLine(socketScreenPosition, itemUIEndPosition, alpha)
    lineEndPosition = socketScreenPosition - itemUIPosition
  else
    startPosition = socketScreenPosition
    endPosition = itemUIEndPosition
    lineEndPosition = socketScreenPosition - itemUIPosition
  end
  lineUIData:SetStartPosition(startPosition)
  lineUIData:SetEndPosition(endPosition)
  socketItemUI:UpdateLineEndVisible(true)
  socketItemUI:UpdateLineEndPosition(lineEndPosition)
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 166-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_InternalGetLine]
GunsmithSceneLineItemUICanvas.InternalGetLine = function(self, startPosition, endPosition, alpha)
  local endPosition3D = UKismetMathLibrary.VLerp(FVector(startPosition.X, startPosition.Y, 0), FVector(endPosition.X, endPosition.Y, 0), alpha)
  local endPosition = FVector2D(endPosition3D.X, endPosition3D.Y)
  return endPosition
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 172-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_InternalDrawLines]
GunsmithSceneLineItemUICanvas.InternalDrawLines = function(self)
  self._canvas:ClearLine()
  local bAllDrawed = true
  local count = self._itemUIDataContainer:GetCount()
  for i = 1, count do
    local uiData = self._itemUIDataContainer:Get(i)
    local bEnable = uiData:GetIsEnable()
    if bEnable then
      local alpha = uiData:GetAlpha()
      if 0 < alpha then
        local startPosition = uiData:GetStartPosition()
        local endPosition = uiData:GetEndPosition()
        self._canvas:AddLine(startPosition, endPosition)
      end
      if alpha < 1 then
        bAllDrawed = false
      end
    end
  end
  self._canvas:DrawLines()
  if not bAllDrawed then
    return
  end
  local bDirty = self:_GetDirty()
  if not bDirty then
    return
  end
  self:_SetDirty(false)
  Module.Gunsmith.Config.Events.evtGunsmithSceneLineItemUICanvasLineDrawed:Invoke()
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_SetDirty]
GunsmithSceneLineItemUICanvas.SetDirty = function(self, bDirty)
  self._bDirty = bDirty
end

-- Original source @GunsmithSceneLineItemUICanvas.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneLineItemUICanvas][string:_GetDirty]
GunsmithSceneLineItemUICanvas.GetDirty = function(self)
  return self._bDirty
end

return GunsmithSceneLineItemUICanvas
