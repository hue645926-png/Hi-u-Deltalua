-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithWeaponSocketBaseData
-- Debug source: @GunsmithWeaponSocketBaseData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithWeaponSocketBaseData.lua
-- Native chunk: module_bytecode/000062_GunsmithWeaponSocketBaseData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMGunsmith)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local UPartSocketTableManager = import("PartSocketTableManager")
local EModularPartNodeType = import("EModularPartNodeType")
local GunsmithWeaponSocketBaseData = class("GunsmithWeaponSocketBaseData", LuaObject)

function GunsmithWeaponSocketBaseData:Ctor()
  self._itemID = 0
  self._itemGUID = 0
  self._socketID = 0
  self._socketGUID = 0
  self._socketName = nil
  self._socketIndex = -1
  self._attachPartIndex = -1
  self._parentPartIndex = -1
  self._validPartItemList = {}
  self._socketDisplayName = nil
  self._iconPath = nil
  self._cameraPoint = nil
  self._lastPosition = FVector2D(0, 0)
  self._bAttachValidItem = false
  self._bAttachVirtualItem = false
  self._bVirualNode = false
  self._bHiddenNode = false
  self._bHiddenNodeDirty = false
end

function GunsmithWeaponSocketBaseData:Equal(data)
  if data == nil then
    return false
  end
  if self._itemID ~= data._itemID or self._socketID ~= data._socketID then
    return false
  end
  return true
end

function GunsmithWeaponSocketBaseData.IsUpgradeSocket(socketID)
  return socketID == EPartSocketID.Upgrade_point
end

function GunsmithWeaponSocketBaseData:SetData(socket, node, flag, allNodes)
  socket = ULuautils.CopyStruct(socket)
  self._socket = socket
  self._socketGUID = socket.SocketGUID
  self._socketID = socket.SocketId
  self._socketName = socket.SocketName
  self._socketIndex = socket.SocketIndex
  self._attachPartIndex = socket.AttachPartIndex
  self._parentPartIndex = socket.ParentPartIndex
  self._flag = flag
  self._lastGetPositionFrameIndex = nil
  self._lastPosition = FVector2D(0, 0)
  self._modularPartNodeType = EModularPartNodeType.None
  table.empty(self._validPartItemList)
  for index, id in pairs(socket.ValidPartItemList) do
    self._validPartItemList[index] = id
  end
  local itemID = 0
  local itemGUID = -1
  self._durability = 0
  if node ~= nil then
    itemID = node.ItemId
    itemGUID = node.GUID
    if self:HasAttachItem() then
      self._durability = node.Durability
      self._modularPartNodeType = node.NodeType
    end
  end
  self._itemID = itemID
  self._itemGUID = itemGUID
  if allNodes and self._parentPartIndex >= 0 then
    local parentPartNode = allNodes:Get(self._parentPartIndex)
    self._PartItemId = parentPartNode.ItemId
    self._PartGid = parentPartNode.GUID
  end
  self:_InternalSetFromSocketConfig()
  self:_InternalSetFromLogic()
end

function GunsmithWeaponSocketBaseData:CheckValidInstall(itemId)
  return table.contains(self._validPartItemList, itemId)
end

function GunsmithWeaponSocketBaseData:CanBeInteraction()
  if self._modularPartNodeType == EModularPartNodeType.Style or self._modularPartNodeType == EModularPartNodeType.ExtraModel then
    return false
  end
  if self._bHideForPlayer then
    return false
  end
  return not self._bDefaultHide
end

function GunsmithWeaponSocketBaseData:GetParentPartIndex()
  return self._parentPartIndex
end

function GunsmithWeaponSocketBaseData:GetSocketIndex()
  return self._socketIndex
end

function GunsmithWeaponSocketBaseData:GetSocketPartType()
  return self._partType
end

function GunsmithWeaponSocketBaseData:HasAttachItem()
  return self._attachPartIndex >= 0
end

function GunsmithWeaponSocketBaseData:IsShowPart()
  return self:HasAttachItem() and not self:GetIsAttachVirtualItem()
end

function GunsmithWeaponSocketBaseData:GetDurability()
  return self._durability
end

function GunsmithWeaponSocketBaseData:GetAttachItemId()
  return self._itemID
end

function GunsmithWeaponSocketBaseData:GetItemID()
  return self._itemID
end

function GunsmithWeaponSocketBaseData:GetAttachGid()
  return self._itemGUID
end

function GunsmithWeaponSocketBaseData:GetPartGid()
  return self._PartGid
end

function GunsmithWeaponSocketBaseData:GetItemGUID()
  return self._itemGUID
end

function GunsmithWeaponSocketBaseData:GetSocketID()
  return self._socketID
end

function GunsmithWeaponSocketBaseData:GetSocketGUID()
  return self._socketGUID
end

function GunsmithWeaponSocketBaseData:GetSocket()
  return self._socket
end

function GunsmithWeaponSocketBaseData:GetSocketName()
  return self._socketName
end

function GunsmithWeaponSocketBaseData:GetAttachPartIndex()
  return self._attachPartIndex
end

function GunsmithWeaponSocketBaseData:GetFlag()
  return self._flag
end

function GunsmithWeaponSocketBaseData:GetValidPartItemList()
  return self._validPartItemList
end

function GunsmithWeaponSocketBaseData:GetSocketDisplayName()
  return self._socketDisplayName
end

function GunsmithWeaponSocketBaseData:GetIconPath()
  return self._iconPath
end

function GunsmithWeaponSocketBaseData:GetCameraPoint()
  return self._cameraPoint
end

function GunsmithWeaponSocketBaseData:GetIsAttachItem()
  return self._itemID > 0
end

function GunsmithWeaponSocketBaseData:GetIsAttachValidItem()
  return self._bAttachValidItem
end

function GunsmithWeaponSocketBaseData:GetIsAttachVirtualItem()
  return self._bAttachVirtualItem
end

function GunsmithWeaponSocketBaseData:GetIsVirtualNode()
  return self._bVirualNode
end

function GunsmithWeaponSocketBaseData:GetIsHiddenNode(groupID, weaponID)
  if self._bHiddenNodeDirty then
    self:_InternalSetHiddenNode(groupID, weaponID)
    self._bHiddenNodeDirty = false
  end
  return self._bHiddenNode
end

function GunsmithWeaponSocketBaseData:GetSocketConfig()
  if self._socketID > 0 then
    return UPartSocketTableManager.Get():GetRow(self._socketID)
  end
  return nil
end

function GunsmithWeaponSocketBaseData:GetScreenPosition(weaponActor)
  local curFrameIndex = LuaTickController:Get():GetFrameIndex()
  if self._lastGetPositionFrameIndex ~= nil and self._lastGetPositionFrameIndex == curFrameIndex then
    return self._lastPosition
  end
  return self:_InternalGetScreenPosition(weaponActor)
end

function GunsmithWeaponSocketBaseData:_InternalGetScreenPosition(weaponActor)
  self._lastGetPositionFrameIndex = LuaTickController:Get():GetFrameIndex()
  local position = FVector2D(0, 0)
  if isinvalid(weaponActor) then
    self._lastPosition = position
    return position
  end
  position = weaponActor:GetSocketLocationOnViewportBySocketGUID(self._socketGUID)
  self._lastPosition = position
  return position
end

function GunsmithWeaponSocketBaseData:_InternalSetFromSocketConfig()
  self._socketDisplayName = nil
  self._iconPath = nil
  self._cameraPoint = nil
  if self._socketID == nil or self._socketID == 0 then
    return
  end
  local config = self:GetSocketConfig()
  if config == nil then
    logerror("GunsmithWeaponSocketBaseData::SetData, the socket config is null.", self._socketID, self._socketGUID)
    return
  end
  self._socketDisplayName = config.SocketDisplayName
  self._iconPath = config.SocketPartIcon
  self._cameraPoint = config.CamPoint
  self._bHideForPlayer = config.bHideForPlayer
  self._bDefaultHide = config.bDefaultHide
  self._partType = config.SocketPartType
end

function GunsmithWeaponSocketBaseData:_InternalSetFromLogic()
  self._bAttachValidItem = false
  self._bAttachVirtualItem = false
  self:_InternalSetVirtualNode()
  self._bHiddenNodeDirty = true
  local bAttachItem = self:GetIsAttachItem()
  if not bAttachItem then
    return
  end
  local itemConfig = ItemConfigTool.GetItemConfigById(self._itemID)
  if itemConfig == nil or itemConfig.IsModelOnly == true then
    self._bAttachVirtualItem = true
    return
  end
  self._bAttachValidItem = true
end

function GunsmithWeaponSocketBaseData:_InternalSetVirtualNode()
  self._bVirualNode = Module.Gunsmith:GetIsVirtualNode(self._validPartItemList)
end

function GunsmithWeaponSocketBaseData:_InternalSetHiddenNode(groupID, weaponID)
  self._bHiddenNode = Module.Gunsmith:GetIsHiddenNode(self._validPartItemList, groupID, weaponID)
end

return GunsmithWeaponSocketBaseData
