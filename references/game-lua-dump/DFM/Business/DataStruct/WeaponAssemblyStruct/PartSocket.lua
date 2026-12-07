-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.WeaponAssemblyStruct.PartSocket
-- Debug source: @PartSocket.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/WeaponAssemblyStruct/PartSocket.lua
-- Native chunk: module_bytecode/000130_PartSocket.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

PartSocket = class("PartSocket", LuaObject)
local UPartSocketTableManager = import("PartSocketTableManager")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local EModularPartNodeType = import("EModularPartNodeType")

function PartSocket:Create(socket, allNodes)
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

function PartSocket:Init(socket, allNodes)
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

function PartSocket.IsUpgardeSocket(socket)
  return socket.SocketId == 23 and socket.SocketName == "Upgrade_point"
end

function PartSocket:Ctor(socket, allNodes)
  if socket == nil then
    return
  end
  self:UpdateInfo(socket, allNodes)
  self._bLocked = false
end

function PartSocket:UpdateInfo(socket, allNodes)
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

function PartSocket:CheckValidInstall(itemId)
  return table.contains(self.validPartItemList, itemId)
end

function PartSocket:GetTableRow()
  if self.SocketId > 0 then
    return UPartSocketTableManager.Get():GetRow(self.SocketId)
  end
  return nil
end

function PartSocket.GetSocketType(socket)
  local dataRow = UPartSocketTableManager.Get():GetRow(self.SocketId)
end

function PartSocket:GetSocketRealName()
  return self.SocketDisplayName
end

function PartSocket:IsSameWith(otherSocket)
  if not otherSocket then
    return false
  end
  if self.SocketId == otherSocket.SocketId and self.SocketName == otherSocket.SocketName and self.PartIndex == otherSocket.PartIndex then
    return true
  end
  return false
end

function PartSocket:IsEqual(lhs)
  if lhs == nil then
    return false
  end
  if self:GetSocketGUID() == lhs:GetSocketGUID() then
    return true
  end
  return false
end

function PartSocket:IsShowPart()
  return self:HasAttachItem() and not self.bVirtualPart
end

function PartSocket:CanBeInteraction()
  if self.modularPartNodeType == EModularPartNodeType.Style or self.modularPartNodeType == EModularPartNodeType.ExtraModel then
    return false
  end
  if not self._tableRow or self._tableRow.bHideForPlayer then
    return false
  end
  return not self._tableRow.bDefaultHide
end

function PartSocket:HasAttachItem()
  return self.AttachPartIndex >= 0
end

function PartSocket:GetIconPath()
  return self.IconPath
end

function PartSocket:GetAttachPartIndex()
  return self.AttachPartIndex
end

function PartSocket:GetAttachItemId()
  return self.AttachItemId
end

function PartSocket:GetSocketDisplayName()
  return self.SocketDisplayName
end

function PartSocket:GetSocketPartType()
  return self.PartType
end

function PartSocket:GetSocketToSwitchPoint()
  return self.SocketToSwitchPoint
end

function PartSocket:GetAttachItemId()
  return self.AttachItemId
end

function PartSocket:GetAttachGid()
  return self.AttachGid
end

function PartSocket:GetParentPartIndex()
  return self.PartIndex
end

function PartSocket:GetParentPartItemId()
  return self.PartItemId
end

function PartSocket:GetStyleIds()
  return self.styleIds
end

function PartSocket:GetDurability()
  return self.durability
end

function PartSocket:GetSocketGUID()
  return self._socketGUID
end

function PartSocket:SetAttachItemLocked(bLocked)
  self._bLocked = bLocked
end

function PartSocket:GetAttachItemLocked()
  return self._bLocked
end

function PartSocket:CopyValue(socket)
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
