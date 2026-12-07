-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData
-- Debug sources: @WeaponSocketsData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponSocketsData = {}

-- Original source @WeaponSocketsData.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:Ctor]
WeaponSocketsData.Ctor = function(self)
  self._previews = {}
  self._snapshots = {}
end

-- Original source @WeaponSocketsData.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:Destroy]
WeaponSocketsData.Destroy = function(self)
  self._previews = nil
  self._snapshots = nil
end

-- Original source @WeaponSocketsData.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:GetPreview]
WeaponSocketsData.GetPreview = function(self)
  return self._previews
end

-- Original source @WeaponSocketsData.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:GetSnapshot]
WeaponSocketsData.GetSnapshot = function(self)
  return self._snapshots
end

-- Original source @WeaponSocketsData.lua, lines 32-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:UpdatePreview]
WeaponSocketsData.UpdatePreview = function(self)
  local focus = WeaponUIContextLogic.GetSceneFocuseSocket()
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  self:_InternalUpdateFromContext(self._previews, preview)
  if focus == nil then
    return
  end
  local guid = focus:GetSocketGUID()
  local replace = self:_GetPartSocketFromGUID(guid, self._previews)
  if replace == nil then
    return
  end
  WeaponUIContextLogic.SetSceneFocusSocket(replace)
end

-- Original source @WeaponSocketsData.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:UpdateSnapshot]
WeaponSocketsData.UpdateSnapshot = function(self)
  local snapshot = WeaponUIContextLogic.GetSnapshot4Local()
  self:_InternalUpdateFromContext(self._snapshots, snapshot)
end

-- Original source @WeaponSocketsData.lua, lines 54-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:Diff]
WeaponSocketsData.Diff = function(self)
  local add = {}
  for index, value in ipairs(self._previews) do
    local cached = self:_GetPartSocketFromGUID(value:GetSocketGUID(), self._snapshots)
    if cached == nil then
      table.insert(add, value)
    end
  end
  local rm = {}
  for index, value in ipairs(self._snapshots) do
    local cached = self:_GetPartSocketFromGUID(value:GetSocketGUID(), self._previews)
    if cached == nil then
      table.insert(rm, value)
    else
      local previewItemID = cached:GetAttachItemId()
      local snapshotItemID = value:GetAttachItemId()
      if previewItemID <= 0 and 0 < snapshotItemID then
        table.insert(rm, value)
      end
    end
  end
  return add, rm
end

-- Original source @WeaponSocketsData.lua, lines 81-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:_InternalUpdateFromContext]
WeaponSocketsData.InternalUpdateFromContext = function(self, dest, weaponDesc)
  local weaponActor = WeaponUIContextLogic.GetSceneWeaponActor()
  if isinvalid(weaponActor) or isinvalid(weaponActor.NodeTree) or isinvalid(weaponActor.NodeTree.AllNodes) then
    return
  end
  if isinvalid(weaponDesc) then
    return
  end
  weaponActor:PrepareNodeTreeFromDesc(weaponDesc, false)
  local buff = {}
  local allNodes = weaponActor.NodeTree.AllNodes
  for partIndex, part in pairs(allNodes) do
    if part.ItemId > 0 or 0 < part.StyleId then
      for sokectIndex, socket in pairs(part.AllSocketList) do
        self:_InternalUpdateFromSocket(socket, allNodes, dest, buff)
      end
    end
  end
  local count = #dest
  for index, value in ipairs(buff) do
    dest[index] = value
  end
  local rmstart = #buff + 1
  for i = rmstart, count do
    dest[i] = nil
  end
end

-- Original source @WeaponSocketsData.lua, lines 120-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:_InternalUpdateFromSocket]
WeaponSocketsData.InternalUpdateFromSocket = function(self, socket, allNodes, dest, buff)
  if socket.SocketId == 0 then
    return false
  end
  local isMP = WeaponUIContextLogic.GetIsMPSlotGroup()
  if PartSocket.IsUpgardeSocket(socket) and isMP then
    return false
  end
  local guid = socket.SocketGUID
  local partSocket = self:_GetPartSocketFromGUID(guid, dest)
  if partSocket == nil then
    partSocket = PartSocket:Create(socket, allNodes)
  else
    partSocket:UpdateInfo(socket, allNodes)
  end
  local itemID = partSocket:GetAttachItemId()
  local slotGroup = WeaponUIContextLogic.GetSlotGoupID()
  local locked = Server.InventoryServer:ContainsItemID(itemID, slotGroup)
  partSocket:SetAttachItemLocked(not locked)
  table.insert(buff, partSocket)
  return true
end

-- Original source @WeaponSocketsData.lua, lines 148-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponSocketsData][string:_GetPartSocketFromGUID]
WeaponSocketsData.GetPartSocketFromGUID = function(self, guid, dest)
  for _, value in ipairs(dest) do
    if value:GetSocketGUID() == guid then
      return value
    end
  end
  return nil
end

return WeaponSocketsData
