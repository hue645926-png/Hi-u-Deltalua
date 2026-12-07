-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PartSocket.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PartSocket = {}

-- Original source @PartSocket.lua, lines 10-20.
-- First live path: PRIMARY._G[string:PartSocket][string:Create]
PartSocket.PartSocket_Create = function(self, socket, allNodes)
  if socket == nil or not socket.SocketId then
    return nil
  end
  local tableRow = UPartSocketTableManager.Get():GetRow(socket.SocketId)
  if not tableRow then
    logerror("PartSocket .. TableRow = nil SocketId ", socket.SocketId)
    return nil
  end
  return PartSocket:NewIns(socket, allNodes)
end

-- Original source @PartSocket.lua, lines 24-38.
-- First live path: PRIMARY._G[string:PartSocket][string:Init]
PartSocket.PartSocket_Init = function(self, socket, allNodes)
  if socket == nil or not socket.SocketId then
    return
  end
  local tableRow = UPartSocketTableManager.Get():GetRow(socket.SocketId)
  if not tableRow then
    logerror("PartSocket .. TableRow = nil SocketId ", socket.SocketId)
    return
  end
  self:UpdateInfo(socket, allNodes)
  self._bLocked = false
end

-- Original source @PartSocket.lua, lines 41-43.
-- First live path: PRIMARY._G[string:PartSocket][string:IsUpgardeSocket]
PartSocket.PartSocket_IsUpgardeSocket = function(socket)
  return socket.SocketId == 23 and socket.SocketName == "Upgrade_point"
end

-- Original source @PartSocket.lua, lines 45-54.
-- First live path: PRIMARY._G[string:PartSocket][string:Ctor]
PartSocket.PartSocket_Ctor = function(self, socket, allNodes)
  if socket == nil then
    return
  end
  self:UpdateInfo(socket, allNodes)
  self._bLocked = false
end

-- Original source @PartSocket.lua, lines 58-152.
-- First live path: PRIMARY._G[string:PartSocket][string:UpdateInfo]
PartSocket.PartSocket_UpdateInfo = function(self, socket, allNodes)
  self._socketGUID = socket.SocketGUID
  self.PartIndex = socket.ParentPartIndex
  self.SocketIndex = socket.SocketIndex
  self.SocketName = socket.SocketName
  self.SocketId = socket.SocketId
  self.bVirtualPart = false
  self.validPartItemList = {}
  self.durability = 0
  for i, ValidItem in pairs(socket.ValidPartItemList) do
    self.validPartItemList[i] = ValidItem
  end
  self.AttachPartIndex = socket.AttachPartIndex
  self._tableRow = self:GetTableRow()
  if self._tableRow == nil then
    logerror("PartSocket .. TableRow = nil SocketId ", self.SocketId)
    return
  end
  self.IconPath = self._tableRow.SocketPartIcon
  self.SocketDisplayName = self._tableRow.SocketDisplayName
  self.PartType = self._tableRow.SocketPartType
  self.SocketToSwitchPoint = self._tableRow.CamPoint
  self.modularPartNodeType = EModularPartNodeType.None
  local bStyle = false
  if self:HasAttachItem() then
    local partNode = allNodes:Get(self.AttachPartIndex)
    self.AttachItemId = partNode.ItemId
    self.AttachGid = partNode.GUID
    self.modularPartNodeType = partNode.NodeType
    bStyle = partNode.NodeType == EModularPartNodeType.Style
    self.durability = partNode.Durability
    local itemRow = ItemConfigTool.GetItemConfigById(self.AttachItemId)
    if itemRow and itemRow.IsModelOnly ~= nil then
      self.bVirtualPart = itemRow.IsModelOnly
    end
  else
    self.AttachItemId = -1
    self.AttachGid = -1
  end
  if self.PartIndex >= 0 then
    local parentPartNode = allNodes:Get(self.PartIndex)
    self.PartItemId = parentPartNode.ItemId
    self.PartGid = parentPartNode.GUID
  end
  self.SocketPartType = self._tableRow.SocketPartType
end

-- Original source @PartSocket.lua, lines 154-156.
-- First live path: PRIMARY._G[string:PartSocket][string:CheckValidInstall]
PartSocket.PartSocket_CheckValidInstall = function(self, itemId)
  return table.contains(self.validPartItemList, itemId)
end

-- Original source @PartSocket.lua, lines 159-164.
-- First live path: PRIMARY._G[string:PartSocket][string:GetTableRow]
PartSocket.PartSocket_GetTableRow = function(self)
  if self.SocketId > 0 then
    return UPartSocketTableManager.Get():GetRow(self.SocketId)
  end
  return nil
end

-- Original source @PartSocket.lua, lines 166-168.
-- First live path: PRIMARY._G[string:PartSocket][string:GetSocketType]
PartSocket.PartSocket_GetSocketType = function(socket)
  local dataRow = UPartSocketTableManager.Get():GetRow(self.SocketId)
end

-- Original source @PartSocket.lua, lines 175-185.
-- First live path: PRIMARY._G[string:PartSocket][string:IsSameWith]
PartSocket.PartSocket_IsSameWith = function(self, otherSocket)
  if not otherSocket then
    return false
  end
  if self.SocketId == otherSocket.SocketId and self.SocketName == otherSocket.SocketName and self.PartIndex == otherSocket.PartIndex then
    return true
  end
  return false
end

-- Original source @PartSocket.lua, lines 187-195.
-- First live path: PRIMARY._G[string:PartSocket][string:IsEqual]
PartSocket.PartSocket_IsEqual = function(self, lhs)
  if lhs == nil then
    return false
  end
  if self:GetSocketGUID() == lhs:GetSocketGUID() then
    return true
  end
  return false
end

-- Original source @PartSocket.lua, lines 198-200.
-- First live path: PRIMARY._G[string:PartSocket][string:IsShowPart]
PartSocket.PartSocket_IsShowPart = function(self)
  return self:HasAttachItem() and not self.bVirtualPart
end

-- Original source @PartSocket.lua, lines 202-215.
-- First live path: PRIMARY._G[string:PartSocket][string:CanBeInteraction]
PartSocket.PartSocket_CanBeInteraction = function(self)
  if self.modularPartNodeType == EModularPartNodeType.Style or self.modularPartNodeType == EModularPartNodeType.ExtraModel then
    return false
  end
  if not self._tableRow or self._tableRow.bHideForPlayer then
    return false
  end
  return not self._tableRow.bDefaultHide
end

-- Original source @PartSocket.lua, lines 217-219.
-- First live path: PRIMARY._G[string:PartSocket][string:HasAttachItem]
PartSocket.PartSocket_HasAttachItem = function(self)
  return self.AttachPartIndex >= 0
end

-- Original source @PartSocket.lua, lines 223-225.
-- First live path: PRIMARY._G[string:PartSocket][string:GetIconPath]
PartSocket.PartSocket_GetIconPath = function(self)
  return self.IconPath
end

-- Original source @PartSocket.lua, lines 227-229.
-- First live path: PRIMARY._G[string:PartSocket][string:GetAttachPartIndex]
PartSocket.PartSocket_GetAttachPartIndex = function(self)
  return self.AttachPartIndex
end

-- Original source @PartSocket.lua, lines 235-237.
-- First live path: PRIMARY._G[string:PartSocket][string:GetSocketDisplayName]
PartSocket.PartSocket_GetSocketDisplayName = function(self)
  return self.SocketDisplayName
end

-- Original source @PartSocket.lua, lines 239-241.
-- First live path: PRIMARY._G[string:PartSocket][string:GetSocketPartType]
PartSocket.PartSocket_GetSocketPartType = function(self)
  return self.PartType
end

-- Original source @PartSocket.lua, lines 243-245.
-- First live path: PRIMARY._G[string:PartSocket][string:GetSocketToSwitchPoint]
PartSocket.PartSocket_GetSocketToSwitchPoint = function(self)
  return self.SocketToSwitchPoint
end

-- Original source @PartSocket.lua, lines 247-249.
-- First live path: PRIMARY._G[string:PartSocket][string:GetAttachItemId]
PartSocket.PartSocket_GetAttachItemId = function(self)
  return self.AttachItemId
end

-- Original source @PartSocket.lua, lines 251-253.
-- First live path: PRIMARY._G[string:PartSocket][string:GetAttachGid]
PartSocket.PartSocket_GetAttachGid = function(self)
  return self.AttachGid
end

-- Original source @PartSocket.lua, lines 255-257.
-- First live path: PRIMARY._G[string:PartSocket][string:GetParentPartIndex]
PartSocket.PartSocket_GetParentPartIndex = function(self)
  return self.PartIndex
end

-- Original source @PartSocket.lua, lines 259-261.
-- First live path: PRIMARY._G[string:PartSocket][string:GetParentPartItemId]
PartSocket.PartSocket_GetParentPartItemId = function(self)
  return self.PartItemId
end

-- Original source @PartSocket.lua, lines 263-265.
-- First live path: PRIMARY._G[string:PartSocket][string:GetStyleIds]
PartSocket.PartSocket_GetStyleIds = function(self)
  return self.styleIds
end

-- Original source @PartSocket.lua, lines 267-269.
-- First live path: PRIMARY._G[string:PartSocket][string:GetDurability]
PartSocket.PartSocket_GetDurability = function(self)
  return self.durability
end

-- Original source @PartSocket.lua, lines 271-273.
-- First live path: PRIMARY._G[string:PartSocket][string:GetSocketGUID]
PartSocket.PartSocket_GetSocketGUID = function(self)
  return self._socketGUID
end

-- Original source @PartSocket.lua, lines 275-277.
-- First live path: PRIMARY._G[string:PartSocket][string:SetAttachItemLocked]
PartSocket.PartSocket_SetAttachItemLocked = function(self, bLocked)
  self._bLocked = bLocked
end

-- Original source @PartSocket.lua, lines 279-281.
-- First live path: PRIMARY._G[string:PartSocket][string:GetAttachItemLocked]
PartSocket.PartSocket_GetAttachItemLocked = function(self)
  return self._bLocked
end

-- Original source @PartSocket.lua, lines 283-315.
-- First live path: PRIMARY._G[string:PartSocket][string:CopyValue]
PartSocket.PartSocket_CopyValue = function(self, socket)
  if socket == ni then
    return
  end
  self._socketGUID = socket._socketGUID
  self.PartIndex = socket.PartIndex
  self.SocketIndex = socket.SocketIndex
  self.SocketName = socket.SocketName
  self.SocketId = socket.SocketId
  self.bVirtualPart = socket.bVirtualPart
  self.validPartItemList = {}
  self.styleIds = socket.styleIds
  self.durability = socket.durability
  for index, value in pairs(socket.validPartItemList) do
    self.validPartItemList[index] = value
  end
  self.AttachPartIndex = socket.AttachPartIndex
  self._tableRow = socket._tableRow
  self.IconPath = socket.IconPath
  self.SocketDisplayName = socket.SocketDisplayName
  self.PartType = socket.PartType
  self.SocketToSwitchPoint = socket.SocketToSwitchPoint
  self.modularPartNodeType = socket.modularPartNodeType
  self.AttachItemId = socket.AttachItemId
  self.AttachGid = socket.AttachGid
  self.PartItemId = socket.PartItemId
  self.PartGid = socket.PartItemId
  self.SocketPartType = socket.SocketPartType
  self._bLocked = socket._bLocked
end

return PartSocket
