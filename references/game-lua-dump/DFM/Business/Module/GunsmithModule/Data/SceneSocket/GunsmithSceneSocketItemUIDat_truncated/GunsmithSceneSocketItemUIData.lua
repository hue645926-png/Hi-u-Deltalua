-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>
-- Debug sources: @GunsmithSceneSocketItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketItemUIDat_truncated = {}

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:Ctor]
GunsmithSceneSocketItemUIDat_truncated.Ctor = function(self)
  self._socketData = nil
  self._itemBase = nil
  self._iconPath = nil
  self._bShowName = false
  self._name = nil
  self._state = EGunsmithSceneSocketItemUIDataState.Normal
  self._missionState = EGunsmithSceneSocketItemMissionState.Unknow
  self._itemSizeX = nil
  self._itemSizeY = nil
  self._bFromOtherModule = false
  self._bIsExpirationItem = false
  self._bIsExpired = false
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 33-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:Equal]
GunsmithSceneSocketItemUIDat_truncated.Equal = function(self, itemUIData)
  if self._socketData == nil or itemUIData == nil then
    return false
  end
  local rhsSocketData = itemUIData:GetSocketData()
  local bEqual = self._socketData:Equal(rhsSocketData)
  if not bEqual then
    return false
  end
  local rhsState = itemUIData:GetState()
  if self._state ~= rhsState then
    return false
  end
  local lhsFocus = self:GetFocus()
  local rhsFocus = itemUIData:GetFocus()
  if lhsFocus ~= rhsFocus then
    return false
  end
  return true
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 58-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetData]
GunsmithSceneSocketItemUIDat_truncated.SetData = function(self, data)
  self._socketData = data
  self:_InternalSetData()
  local guid = self:GetSocketGUID()
  self:SetGUID(guid)
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetShowName]
GunsmithSceneSocketItemUIDat_truncated.SetShowName = function(self, bShowName)
  self._bShowName = bShowName
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetState]
GunsmithSceneSocketItemUIDat_truncated.SetState = function(self, state)
  self._state = state
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetMissionState]
GunsmithSceneSocketItemUIDat_truncated.SetMissionState = function(self, missionState)
  self._missionState = missionState
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetItemSizeX]
GunsmithSceneSocketItemUIDat_truncated.SetItemSizeX = function(self, itemSizeX)
  self._itemSizeX = itemSizeX
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetItemSizeY]
GunsmithSceneSocketItemUIDat_truncated.SetItemSizeY = function(self, itemSizeY)
  self._itemSizeY = itemSizeY
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetFromOtherModule]
GunsmithSceneSocketItemUIDat_truncated.SetFromOtherModule = function(self, bFromOtherModule)
  self._bFromOtherModule = bFromOtherModule
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetIsExpirationItem]
GunsmithSceneSocketItemUIDat_truncated.SetIsExpirationItem = function(self, bIsExpirationItem)
  self._bIsExpirationItem = bIsExpirationItem
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:SetIsExpired]
GunsmithSceneSocketItemUIDat_truncated.SetIsExpired = function(self, bIsExpired)
  self._bIsExpired = bIsExpired
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 98-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:OnReset]
GunsmithSceneSocketItemUIDat_truncated.OnReset = function(self)
  self._itemBase = nil
  self._iconPath = nil
  self._bShowName = false
  self._name = nil
  self._state = EGunsmithSceneSocketItemUIDataState.Normal
  self._missionState = EGunsmithSceneSocketItemMissionState.Unknow
  self._itemSizeX = nil
  self._itemSizeY = nil
  self._bFromOtherModule = false
  self._bIsExpirationItem = false
  self._bIsExpired = false
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetSocketData]
GunsmithSceneSocketItemUIDat_truncated.GetSocketData = function(self)
  return self._socketData
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetIcon]
GunsmithSceneSocketItemUIDat_truncated.GetIcon = function(self)
  return self._itemBase, self._iconPath
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetShowName]
GunsmithSceneSocketItemUIDat_truncated.GetShowName = function(self)
  return self._bShowName
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetName]
GunsmithSceneSocketItemUIDat_truncated.GetName = function(self)
  return self._name
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetState]
GunsmithSceneSocketItemUIDat_truncated.GetState = function(self)
  return self._state
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetMissionState]
GunsmithSceneSocketItemUIDat_truncated.GetMissionState = function(self)
  return self._missionState
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetItemSizeX]
GunsmithSceneSocketItemUIDat_truncated.GetItemSizeX = function(self)
  return self._itemSizeX
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetItemSizeY]
GunsmithSceneSocketItemUIDat_truncated.GetItemSizeY = function(self)
  return self._itemSizeY
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetFromOtherModule]
GunsmithSceneSocketItemUIDat_truncated.GetFromOtherModule = function(self)
  return self._bFromOtherModule
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetIsExpirationItem]
GunsmithSceneSocketItemUIDat_truncated.GetIsExpirationItem = function(self)
  return self._bIsExpirationItem
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetIsExpired]
GunsmithSceneSocketItemUIDat_truncated.GetIsExpired = function(self)
  return self._bIsExpired
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetItemID]
GunsmithSceneSocketItemUIDat_truncated.GetItemID = function(self)
  if self._socketData == nil then
    return 0
  end
  return self._socketData:GetItemID()
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 164-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetSocketID]
GunsmithSceneSocketItemUIDat_truncated.GetSocketID = function(self)
  if self._socketData == nil then
    return 0
  end
  return self._socketData:GetSocketID()
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 171-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetSocketGUID]
GunsmithSceneSocketItemUIDat_truncated.GetSocketGUID = function(self)
  if self._socketData == nil then
    return G_GUNSMITH.SOCKET_GUID_INVALID
  end
  return self._socketData:GetSocketGUID()
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 178-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:_InternalSetData]
GunsmithSceneSocketItemUIDat_truncated.InternalSetData = function(self)
  if isinvalid(self._socketData) then
    return
  end
  local bValidItem = self._socketData:GetIsAttachValidItem()
  if bValidItem then
    local itemID = self._socketData:GetItemID()
    self._itemBase = ItemBase:New(itemID)
  else
    self._iconPath = self._socketData:GetIconPath()
  end
  self._name = self._socketData:GetSocketDisplayName()
  self:_InternalUpdateSocketState()
  self:_InternalUpdateMissionState()
  self:_InternalUpdateExpiredState()
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 200-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:_InternalUpdateSocketState]
GunsmithSceneSocketItemUIDat_truncated.InternalUpdateSocketState = function(self)
  local bIsRange = self:_InternalGetGroupIDIsRange()
  local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(self._socketData)
  local bSimulateNode = GPModularWeaponDescLogic.IsSimulateState(socketFlag)
  local bIsAttachValidItem = self:GetIsAttachValidItem()
  local state = EGunsmithSceneSocketItemUIDataState.Normal
  if bIsRange then
  elseif bSimulateNode then
    state = EGunsmithSceneSocketItemUIDataState.Simualte
  elseif bIsAttachValidItem then
    state = EGunsmithSceneSocketItemUIDataState.Unequipped
  end
  self:SetState(state)
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 216-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:_InternalUpdateMissionState]
GunsmithSceneSocketItemUIDat_truncated.InternalUpdateMissionState = function(self)
  local missionState = GunsmithMissionLogic.GetSocketMissionState(self._socketData)
  self:SetMissionState(missionState)
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 221-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:_InternalUpdateExpiredState]
GunsmithSceneSocketItemUIDat_truncated.InternalUpdateExpiredState = function(self)
  local bValidItem = self._socketData:GetIsAttachValidItem()
  if not bValidItem then
    return
  end
  local itemID = self._socketData:GetItemID()
  local bIsExpirationItem = GunsmithUIContextLogic.IsExpired4PartID(itemID)
  self:SetIsExpirationItem(bIsExpirationItem)
  if not bIsExpirationItem then
    return
  end
  local bIsExpired = GunsmithUIContextLogic.IsExpired4PartID(itemID)
  self:SetIsExpired(bIsExpired)
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 236-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:_InternalGetGroupIDIsRange]
GunsmithSceneSocketItemUIDat_truncated.InternalGetGroupIDIsRange = function(self)
  if self._bFromOtherModule then
    return false
  end
  return GunsmithUIContextLogic.GetGroupIDIsRange()
end

-- Original source @GunsmithSceneSocketItemUIData.lua, lines 243-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneSocketItemUIDat<truncated>][string:GetIsAttachValidItem]
GunsmithSceneSocketItemUIDat_truncated.GetIsAttachValidItem = function(self)
  if self._socketData == nil then
    return false
  end
  return self._socketData:GetIsAttachValidItem()
end

return GunsmithSceneSocketItemUIDat_truncated
