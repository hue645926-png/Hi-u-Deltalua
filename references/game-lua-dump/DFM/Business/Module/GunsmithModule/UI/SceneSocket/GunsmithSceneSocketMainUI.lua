-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI
-- Debug sources: @GunsmithSceneSocketMainUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketMainUI = {}

-- Original source @GunsmithSceneSocketMainUI.lua, lines 40-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:Ctor]
GunsmithSceneSocketMainUI.Ctor = function(self, uiParam)
  self._wt_SocketCanvas = self:Wnd("SocketCanvas", UIWidgetBase)
  self._wt_LineCanvas = self:Wnd("LineCanvas", UIWidgetBase)
  self._wt_SocketCanvas:SetActive(false)
  local itemSizeX, itemSizeY, targetDistance
  local bIsValid = isvalid(uiParam)
  if bIsValid then
    itemSizeX = uiParam:GetItemSizeX()
    itemSizeY = uiParam:GetItemSizeY()
    targetDistance = uiParam:GetTargetDistance()
  end
  itemSizeX = setdefault(itemSizeX, defaultItemSizeX)
  itemSizeY = setdefault(itemSizeY, defaultItemSizeY)
  targetDistance = setdefault(targetDistance, defaultTargetDistance)
  self._itemSizeX = itemSizeX
  self._itemSizeY = itemSizeY
  self._targetDistance = targetDistance
  self._lastTime = 0
  self._frequence4Socket = 0
  self._lastRefreshGeometryTime = 0
  self._long = 0
  self._short = 0
  self._focue = 0
  self._centerPosition = nil
  self._widgetGeometry = nil
  self._widgetSize = nil
  self._eplliseObject = nil
  self._ellpiseItemsContainer = RecycleContainer:NewIns(EllpiseItemData)
  self._socketsUICanvas = GunsmithSceneSocketItemUICanvas:NewIns(self._wt_SocketCanvas, self._itemSizeX, self._itemSizeY)
  self._lineUICanvas = GunsmithSceneLineItemUICanvas:NewIns(self._wt_LineCanvas)
  self._weaponActor = nil
  self._socketUIDataContainer = ItemUIDataContainer:NewIns(GunsmithSceneSocketItemUIData)
  self._eplliseView = EplliseView:NewIns()
  self._weaponSnapshot = GunsmithWeaponSocketSnapshotData:NewIns()
  self._bUpdateSocketUIData = true
  self._bShowDebugInfo = false
  self._debugSocketItemNum = 5
  self._updateDebugTime = 40
  self._lastDebugTime = 0
  if not self._bShowDebugInfo then
    if self._wt_DebugCanvas then
      self._wt_DebugCanvas:Collapsed()
    end
  else
    if self._wt_SocketCanvas then
      self._wt_SocketCanvas:Collapsed()
    end
    self._debugSocketsUICanvas = GunsmithSceneSocketItemUICanvas:NewIns(self._wt_DebugCanvas, self._itemSizeX, self._itemSizeY)
    self._debugEllpiseItemsContainer = RecycleContainer:NewIns(EllpiseItemData)
    self:_InitDebugSocketItemData()
  end
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 108-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:OnInitExtraData]
GunsmithSceneSocketMainUI.OnInitExtraData = function(self, uiParam)
  local bIsValid = isvalid(uiParam)
  if not bIsValid then
    return
  end
  local itemSizeX = uiParam:GetItemSizeX()
  local itemSizeY = uiParam:GetItemSizeY()
  local targetDistance = uiParam:GetTargetDistance()
  local subUINavID = uiParam:GetSubUINavID()
  itemSizeX = setdefault(itemSizeX, defaultItemSizeX)
  itemSizeY = setdefault(itemSizeY, defaultItemSizeY)
  targetDistance = setdefault(targetDistance, defaultTargetDistance)
  self._itemSizeX = itemSizeX
  self._itemSizeY = itemSizeY
  self._targetDistance = targetDistance
  if subUINavID then
    self._socketsUICanvas:SetSubUINavID(subUINavID)
  end
  self._socketsUICanvas:SetItemSize(self._itemSizeX, self._itemSizeY)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 132-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:Destroy]
GunsmithSceneSocketMainUI.Destroy = function(self)
  releaseobject(self._ellpiseItemsContainer)
  self._ellpiseItemsContainer = nil
  releaseobject(self._socketsUICanvas)
  self._socketsUICanvas = nil
  releaseobject(self._eplliseView)
  self._eplliseView = nil
  releaseobject(self._weaponSnapshot)
  self._weaponSnapshot = nil
  if self._debugSocketsUICanvas then
    releaseobject(self._debugSocketsUICanvas)
    self._debugSocketsUICanvas = nil
  end
  if self._debugEllpiseItemsContainer then
    releaseobject(self._debugEllpiseItemsContainer)
    self._debugEllpiseItemsContainer = nil
  end
  releaseobject(self._lineUICanvas)
  self._lineUICanvas = nil
  self._widgetGeometry = nil
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:OnShowBegin]
GunsmithSceneSocketMainUI.OnShowBegin = function(self)
  self:_InternalOnInitialize()
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._InternalOnInitialize, self)
  LuaTickController:Get():RegisterTick(self)
  self:AddLuaEvent(Module.Gunsmith.Config.Events.evtGunsmithSceneLineItemUICanvasLineDrawed, self.OnGunsmithSceneLineItemUICanvasLineDrawed, self)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 169-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:OnHideBegin]
GunsmithSceneSocketMainUI.OnHideBegin = function(self)
  LuaTickController:Get():RemoveTick(self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._InternalOnInitialize, self)
  self:RemoveLuaEvent(Module.Gunsmith.Config.Events.evtGunsmithSceneLineItemUICanvasLineDrawed)
  self._weaponActor = nil
  self._socketUIDataContainer:Reset()
  self._socketsUICanvas:Reset()
  self._eplliseView:Reset()
  self._lineUICanvas:ClearLine()
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:OnGunsmithSceneLineItemUICanvasLineDrawed]
GunsmithSceneSocketMainUI.OnGunsmithSceneLineItemUICanvasLineDrawed = function(self)
  if isinvalid(self._wt_SocketCanvas) then
    return
  end
  self._wt_SocketCanvas:SetActive(true)
  self._socketsUICanvas:PlayAnimation_In()
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 190-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:Update]
GunsmithSceneSocketMainUI.Update = function(self, dt)
  local bIsWidgetSizeNotReady = self:_IsWidgetSizeNotReady(dt)
  if bIsWidgetSizeNotReady then
    self:_InternalOnInitialize()
    return
  end
  if self._socketUIDataContainer == nil or self._socketUIDataContainer:GetCount() < 1 then
    return
  end
  self._lastTime = self._lastTime + dt
  self:_InternalUpdateSocketsUI(dt, self._weaponActor)
  self:_InternalUpdateLinesUI(dt, self._weaponActor, false)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 209-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:UpdateUIByWeaponDesc]
GunsmithSceneSocketMainUI.UpdateUIByWeaponDesc = function(self, uiParam)
  local weaponActor = uiParam:GetWeaponActor()
  local weaponDesc = uiParam:GetWeaponDesc()
  local partIndexs = uiParam:GetPartIndexs()
  local groupID = uiParam:GetGroupID()
  self._weaponActor = weaponActor
  self._lastTime = 0
  self._weaponSnapshot:ReBuildByPartIndexs(weaponDesc, weaponActor, partIndexs, groupID)
  self:_InternalUpdateSocketsUIData(self._weaponSnapshot, true, groupID, true)
  local bIsWidgetSizeNotReady = self:_IsWidgetSizeNotReady()
  if bIsWidgetSizeNotReady then
    self:_InternalOnInitialize()
    self:_InternalUpdateLinesUIReDrawedFlag()
    return
  end
  self:_InternalUpdateSocketsUI(0, weaponActor)
  self:_InternalUpdateLinesUI(0, weaponActor, true)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 235-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:UpdateUI]
GunsmithSceneSocketMainUI.UpdateUI = function(self, weaponActor, frontEndSnapshot)
  self:Show(true, true)
  self._weaponActor = weaponActor
  self._lastTime = 0
  self._bUpdateSocketUIData = true
  local groupID = GunsmithUIContextLogic.GetGroupID()
  self:_InternalUpdateSocketsUIData(frontEndSnapshot, false, groupID)
  local bIsWidgetSizeNotReady = self:_IsWidgetSizeNotReady()
  if bIsWidgetSizeNotReady then
    self:_InternalOnInitialize()
    self:_InternalUpdateLinesUIReDrawedFlag()
    return
  end
  self:_InternalUpdateSocketsUI(0, weaponActor)
  self:_InternalUpdateLinesUI(0, weaponActor, true)
  self._wt_SocketCanvas:SetActive(false)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 259-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:GetGamepadLastFocusWidget]
GunsmithSceneSocketMainUI.GetGamepadLastFocusWidget = function(self)
  local bIsHD = IsHD()
  if not bIsHD then
    return nil
  end
  local lastFocusSocket = GunsmithUIContextLogic.GetLastFocusSocket()
  local bIsValid = isvalid(lastFocusSocket)
  if not bIsValid then
    return nil
  end
  local focusSocketGUID = lastFocusSocket:GetSocketGUID()
  local focusWidget = self._socketsUICanvas:GetItemUIBySocketGUID(focusSocketGUID)
  return focusWidget
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 275-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalSetGamepadFocusWidget]
GunsmithSceneSocketMainUI.InternalSetGamepadFocusWidget = function(self)
  local bIsHD = IsHD()
  if not bIsHD then
    return
  end
  local lastFocusSocket = GunsmithUIContextLogic.GetLastFocusSocket()
  local bIsValid = isvalid(lastFocusSocket)
  if not bIsValid then
    return
  end
  local focusSocketGUID = lastFocusSocket:GetSocketGUID()
  local focusWidget = self._socketsUICanvas:GetItemUIBySocketGUID(focusSocketGUID)
  bIsValid = isvalid(focusWidget)
  if not bIsValid then
    return
  end
  WidgetUtil.SetUserFocusToWidget(focusWidget, true)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:GetItemUIBySocketGUID]
GunsmithSceneSocketMainUI.GetItemUIBySocketGUID = function(self, guid)
  return self._socketsUICanvas:GetItemUIBySocketGUID(guid)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 300-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:DisableUI]
GunsmithSceneSocketMainUI.DisableUI = function(self)
  self._lineUICanvas:ClearLine()
  self:Hide(true, true)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 305-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalOnInitialize]
GunsmithSceneSocketMainUI.InternalOnInitialize = function(self)
  if not self.GetCachedGeometry then
    return
  end
  local widgetGeometry = self:GetCachedGeometry()
  if self._widgetGeometry ~= nil and widgetGeometry == self._widgetGeometry then
    return
  end
  self._widgetGeometry = widgetGeometry
  self._widgetSize = self._widgetGeometry:GetLocalSize()
  local bIsWidgetSizeNotReady = self:_IsWidgetSizeNotReady()
  if bIsWidgetSizeNotReady then
    return
  end
  self._long = self._widgetSize.X * 0.5
  self._short = self._widgetSize.Y * 0.5
  self._focue = UKismetMathLibrary.Sqrt(self._long * self._long - self._short * self._short)
  self._eplliseObject = EplliseObject:NewIns(self._long, self._short, 40)
  self._centerPosition = self._widgetSize * 0.5
  self:_InternalUpdateCameraCenter()
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 331-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_OnProcessMissionStateUpdated]
GunsmithSceneSocketMainUI.OnProcessMissionStateUpdated = function(self)
  self._bUpdateSocketUIData = true
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 335-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalUpdateCameraCenter]
GunsmithSceneSocketMainUI.InternalUpdateCameraCenter = function(self)
  local centerAbsolutePosition = self._widgetGeometry:LocalToAbsolute(self._centerPosition)
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local centerViewportPosition = viewportGeometry:AbsoluteToLocal(centerAbsolutePosition)
  Module.Gunsmith.Config.Events.evtGunsmithOnGunsmithSceneSocketMainUIUpdateCenterPosition:Invoke(centerViewportPosition)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_IsWidgetSizeNotReady]
GunsmithSceneSocketMainUI.IsWidgetSizeNotReady = function(self, dt)
  return self._widgetSize == nil or math.abs(self._widgetSize.X - 0) < 0.01 or 0.01 > math.abs(self._widgetSize.Y - 0) or self:_InternalIsChangeWidgetGeometry(dt)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 347-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalIsChangeWidgetGeometry]
GunsmithSceneSocketMainUI.InternalIsChangeWidgetGeometry = function(self, dt)
  if isinvalid(self._widgetGeometry) or dt == nil then
    return false
  end
  local widgetGeometry = self:GetCachedGeometry()
  local bIsNotValid = isinvalid(widgetGeometry)
  if bIsNotValid then
    return false
  end
  self._lastRefreshGeometryTime = self._lastRefreshGeometryTime + (dt or 0)
  if self._lastRefreshGeometryTime < RefreshGeometryTime then
    return false
  end
  self._lastRefreshGeometryTime = 0
  return self._widgetGeometry ~= widgetGeometry
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 364-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalUpdateSocketsUIData]
GunsmithSceneSocketMainUI.InternalUpdateSocketsUIData = function(self, snapshot, bCheckVirtualItem, groupID, bFromOtherModule)
  self._bUpdateSocketUIData = true
  self._socketUIDataContainer:Reset()
  if snapshot == nil then
    return
  end
  bCheckVirtualItem = setdefault(bCheckVirtualItem, false)
  bFromOtherModule = setdefault(bFromOtherModule, false)
  local weaponID = snapshot:GetWeaponID()
  local sockets = snapshot:GetSockets()
  local count = sockets:GetCount()
  for i = 1, count do
    local socketData = sockets:Get(i)
    local socketID = socketData:GetSocketID()
    local bAttachVirutal = bCheckVirtualItem
    if bCheckVirtualItem then
      local itemID = socketData:GetItemID()
      bAttachVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    end
    local enable = GunsmithWeaponSocketConfig.GetSocketIDEnable(socketID, groupID)
    local bVirtualNode = socketData:GetIsVirtualNode()
    local bHiddenNode = socketData:GetIsHiddenNode(groupID, weaponID)
    local bNeed2Add = enable and not bAttachVirutal and not bVirtualNode and not bHiddenNode
    if bNeed2Add then
      local uiData = self._socketUIDataContainer:Add()
      uiData:SetFromOtherModule(bFromOtherModule)
      uiData:SetData(socketData)
      uiData:SetShowName(true)
    end
  end
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 405-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalUpdateSocketsUI]
GunsmithSceneSocketMainUI.InternalUpdateSocketsUI = function(self, dt, weaponActor)
  if self._lastTime < self._frequence4Socket then
    return
  end
  self._lastTime = 0
  self._socketsUICanvas:OnPreUpdate()
  self._ellpiseItemsContainer:Reset()
  self._eplliseView:Reset()
  if isinvalid(weaponActor) then
    return
  end
  if self._bShowDebugInfo then
    self:_DrawFullSocketItem()
    return
  end
  local count = self._socketUIDataContainer:GetCount()
  local pos = FVector2D()
  for i = 1, count do
    local uiData = self._socketUIDataContainer:Get(i)
    self:_InternalRecaculateItemPosition(weaponActor, uiData, pos)
  end
  local ellpiseItems = self._ellpiseItemsContainer:GetAlloced()
  table.sort(ellpiseItems, function(a, b)
    local lengthA = a:GetLength()
    local lengthB = b:GetLength()
    local socketGUIDA = a:GetSocketGUID()
    local socketGUIDB = b:GetSocketGUID()
    if UKismetMathLibrary.Abs(lengthA - lengthB) * 10 < 1 then
      return socketGUIDA < socketGUIDB
    end
    return lengthA < lengthB
  end)
  self._eplliseView:SpaceOut(ellpiseItems, self._targetDistance, self._eplliseObject.length)
  local viewPortScale = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
  for key, item in pairs(ellpiseItems) do
    local itemLength = item:GetLength()
    local eAngle = self._eplliseObject:AngleFromLength(itemLength)
    local x, y = self._eplliseObject:GetPosFromAngle(eAngle)
    pos.X = x
    pos.Y = -y
    local position = pos + self._centerPosition
    local uiData = item:GetUIData()
    local socketGUID = item:GetSocketGUID()
    local ui = self._socketsUICanvas:AddChild(position, socketGUID)
    if self._bUpdateSocketUIData then
      ui:UpdateUI(uiData)
    end
  end
  if self._bUpdateSocketUIData then
    self._bUpdateSocketUIData = false
  end
  self._socketsUICanvas:OnPostUpdate()
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 471-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalSetItemUISize]
GunsmithSceneSocketMainUI.InternalSetItemUISize = function(self, ui, uiData)
  local itemSizeX = self._itemSizeX
  local itemSizeY = self._itemSizeY
  if not table.isempty(uiData) then
    local sizeX = uiData:GetItemSizeX()
    local sizeY = uiData:GetItemSizeY()
    if sizeX and 0 < sizeX then
      itemSizeX = sizeX
    end
    if sizeY and 0 < sizeY then
      itemSizeY = sizeY
    end
  end
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(ui)
  if slot then
    slot:SetSize(FVector2D(itemSizeX, itemSizeY))
  end
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 490-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalRecaculateItemPosition]
GunsmithSceneSocketMainUI.InternalRecaculateItemPosition = function(self, weaponActor, uiData, pos)
  local socketData = uiData:GetSocketData()
  local socketID = socketData:GetSocketID()
  local socketGUID = socketData:GetSocketGUID()
  pos = socketData:GetScreenPosition(weaponActor)
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  pos = viewportGeometry:LocalToAbsolute(pos)
  pos = self._widgetGeometry:AbsoluteToLocal(pos)
  pos = pos - self._centerPosition
  pos.X, pos.Y = CaculateEllipse(self._long, self._short, pos)
  local eAngle = GetEllipseAngle(self._long, self._short, pos, Axis)
  local length = self._eplliseObject:LengthFromAngle(eAngle)
  local itemData = self._ellpiseItemsContainer:Add()
  itemData:SetSocketID(socketID)
  itemData:SetSocketGUID(socketGUID)
  itemData:SetRawLength(length)
  itemData:SetLength(length)
  itemData:SetEAngle(eAngle)
  itemData:SetName(socketData:GetSocketDisplayName())
  itemData:SetUIData(uiData)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 523-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalUpdateLinesUI]
GunsmithSceneSocketMainUI.InternalUpdateLinesUI = function(self, dt, weaponActor, bUpdateData)
  if self._bShowDebugInfo then
    return
  end
  if bUpdateData then
    self._lineUICanvas:UpdateData(self._socketUIDataContainer)
    self:_InternalUpdateLinesUIReDrawedFlag()
  end
  self._lineUICanvas:UpdateUI(dt, self._socketsUICanvas, weaponActor)
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 534-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InternalUpdateLinesUIReDrawedFlag]
GunsmithSceneSocketMainUI.InternalUpdateLinesUIReDrawedFlag = function(self)
  self._lineUICanvas:UpdateReDrawedFlag()
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 538-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:CheckAbsolutePointInsideSocketItemUIs]
GunsmithSceneSocketMainUI.CheckAbsolutePointInsideSocketItemUIs = function(self, absolutePoint)
  local itemUIDatas = self._socketsUICanvas:GetItemUIs()
  local count = table.nums(itemUIDatas)
  local bInside = false
  if 0 < count then
    for _, socketItemUI in pairs(itemUIDatas) do
      bInside = isvalid(socketItemUI) and socketItemUI.CheckAbsolutePointInsideSocketItemUI and socketItemUI:CheckAbsolutePointInsideSocketItemUI(absolutePoint)
      if bInside then
        return true
      end
    end
  end
  return bInside
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 554-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_InitDebugSocketItemData]
GunsmithSceneSocketMainUI.InitDebugSocketItemData = function(self)
  self._debugSocketItemAngles = {}
  local span = 360 / self._debugSocketItemNum
  local curDrawAngle = 0
  for index = 1, self._debugSocketItemNum do
    local eAngle = curDrawAngle
    table.insert(self._debugSocketItemAngles, curDrawAngle)
    curDrawAngle = curDrawAngle + span
  end
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 566-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_DrawFullSocketItem]
GunsmithSceneSocketMainUI.DrawFullSocketItem = function(self)
  if self._lastDebugTime < self._updateDebugTime then
    self._lastDebugTime = self._lastDebugTime + 1
    return
  end
  self._lastDebugTime = 0
  self._debugEllpiseItemsContainer:Reset()
  self._debugSocketsUICanvas:Reset()
  self:_UpdateDebugSocketItemData()
  local ellpiseItems = self._debugEllpiseItemsContainer:GetAlloced()
  table.sort(ellpiseItems, function(a, b)
    local lengthA = a:GetLength()
    local lengthB = b:GetLength()
    local socketIDA = a:GetSocketID()
    local socketIDB = b:GetSocketID()
    if UKismetMathLibrary.Abs(lengthA - lengthB) * 10 < 1 then
      return socketIDA < socketIDB
    end
    return lengthA < lengthB
  end)
  self._eplliseView:SpaceOut(ellpiseItems, self._targetDistance, self._eplliseObject.length)
  local viewPortScale = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
  for key, item in pairs(ellpiseItems) do
    local itemLength = item:GetLength()
    local eAngle = self._eplliseObject:AngleFromLength(itemLength)
    local x, y = self._eplliseObject:GetPosFromAngle(eAngle)
    local position = FVector2D(x, -y) + self._centerPosition
    local uiData = item:GetUIData()
    local socketGUID = item:GetSocketGUID()
    local ui = self._debugSocketsUICanvas:AddChild(position, socketGUID)
    ui:UpdateUI(uiData)
  end
end

-- Original source @GunsmithSceneSocketMainUI.lua, lines 607-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketMainUI][string:_UpdateDebugSocketItemData]
GunsmithSceneSocketMainUI.UpdateDebugSocketItemData = function(self)
  if self._debugSocketItemAngles == nil or next(self._debugSocketItemAngles) == nil then
    return
  end
  local debugSocketItemData = {
    debug = true,
    GetItemSizeX = function()
      return 400
    end,
    GetItemSizeY = function()
      return 140
    end
  }
  local span = 360 / self._debugSocketItemNum
  local floorSpan = math.floor(span / 2)
  for i = 1, #self._debugSocketItemAngles do
    self._debugSocketItemAngles[i] = (self._debugSocketItemAngles[i] + math.random(0, floorSpan)) % 360
    local curRotator = FRotator(0.0, self._debugSocketItemAngles[i], 0.0)
    local dir = UKismetMathLibrary.Conv_RotatorToVector(curRotator)
    local x, y = CaculateEllipse(self._long, self._short, dir)
    local eAngle = GetEllipseAngle(self._long, self._short, FVector2D(x, y), Axis)
    local length = self._eplliseObject:LengthFromAngle(eAngle)
    local itemData = self._debugEllpiseItemsContainer:Add()
    itemData:SetSocketID(i)
    itemData:SetSocketGUID(i)
    itemData:SetRawLength(length)
    itemData:SetLength(length)
    itemData:SetEAngle(eAngle)
    itemData:SetName(i)
    itemData:SetUIData(debugSocketItemData)
  end
end

return GunsmithSceneSocketMainUI
