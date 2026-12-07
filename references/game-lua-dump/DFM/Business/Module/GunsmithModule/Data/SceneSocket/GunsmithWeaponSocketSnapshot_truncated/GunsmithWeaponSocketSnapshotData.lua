-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>
-- Debug sources: @GunsmithWeaponSocketSnapshotData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithWeaponSocketSnapshot_truncated = {}

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:Ctor]
GunsmithWeaponSocketSnapshot_truncated.Ctor = function(self)
  self._socketsContainer = RecycleContainer:NewIns(GunsmithWeaponSocketData)
  self._weaponID = nil
  self._lastweaponDescription = nil
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:Destroy]
GunsmithWeaponSocketSnapshot_truncated.Destroy = function(self)
  releaseobject(self._socketsContainer)
  self._socketsContainer = nil
  self._weaponID = nil
  self._lastweaponDescription = nil
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:Reset]
GunsmithWeaponSocketSnapshot_truncated.Reset = function(self)
  self._socketsContainer:Reset()
  self._weaponID = nil
  self._lastweaponDescription = nil
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 43-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:ReBuildByPartIndexs]
GunsmithWeaponSocketSnapshot_truncated.ReBuildByPartIndexs = function(self, weaponDescription, weaponActor, partIndexs, groupID)
  self:Reset()
  if isinvalid(weaponDescription) then
    return
  end
  if isinvalid(weaponActor) then
    return
  end
  if partIndexs == nil or #partIndexs == 0 then
    return
  end
  weaponActor:PrepareSnapshotNodeTreeFromDesc(weaponDescription, false)
  if isinvalid(weaponActor.SnapshotNodeTree) or isinvalid(weaponActor.SnapshotNodeTree.AllNodes) then
    return
  end
  self._weaponID = WeaponAssemblyTool.GetWeaponIDFromWeaponDescription(weaponDescription)
  local allNodes = weaponActor.SnapshotNodeTree.AllNodes
  for _, part in pairs(allNodes) do
    if 0 < part.ItemId then
      for _, socket in pairs(part.AllSocketList) do
        self:_InternalAddSocketByPartIndexs(socket, groupID, allNodes, weaponDescription, partIndexs)
      end
    end
  end
  weaponActor:ClearSnapshotNodeTree()
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 78-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:ReBuild]
GunsmithWeaponSocketSnapshot_truncated.ReBuild = function(self, weaponDescription, bRefreshSocketNodeFlag)
  local bEqual = self:_InternalEqualWeaponDescription(weaponDescription)
  if bEqual then
    return
  end
  self:Reset()
  if isinvalid(weaponDescription) then
    return
  end
  local weaponActor = GunsmithUIContextLogic.GetWeaponAcator()
  if isinvalid(weaponActor) then
    return
  end
  bRefreshSocketNodeFlag = setdefault(bRefreshSocketNodeFlag, false)
  weaponActor:PrepareSnapshotNodeTreeFromDesc(weaponDescription, bRefreshSocketNodeFlag)
  if isinvalid(weaponActor.SnapshotNodeTree) or isinvalid(weaponActor.SnapshotNodeTree.AllNodes) then
    return
  end
  self._weaponID = WeaponAssemblyTool.GetWeaponIDFromWeaponDescription(weaponDescription)
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local allNodes = weaponActor.SnapshotNodeTree.AllNodes
  for _, part in pairs(allNodes) do
    if part.ItemId > 0 then
      for _, socket in pairs(part.AllSocketList) do
        self:_InternalAddSocket(socket, groupID, allNodes, weaponDescription)
      end
    end
  end
  weaponActor:ClearSnapshotNodeTree()
  self._lastweaponDescription = weaponDescription
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 117-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:_InternalEqualWeaponDescription]
GunsmithWeaponSocketSnapshot_truncated.InternalEqualWeaponDescription = function(self, weaponDescription)
  local flag = Module.Gunsmith.Config.Const.GUNSMITH_ENABLE_COMPAREWEAPON
  if not flag then
    return false
  end
  if isinvalid(self._lastweaponDescription) then
    return false
  end
  if isinvalid(weaponDescription) then
    return false
  end
  local bEqual = WeaponHelperTool.CompareWeaponDescription(self._lastweaponDescription, lastWeaponDesc)
  return bEqual
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:GetSockets]
GunsmithWeaponSocketSnapshot_truncated.GetSockets = function(self)
  return self._socketsContainer
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:GetWeaponID]
GunsmithWeaponSocketSnapshot_truncated.GetWeaponID = function(self)
  return self._weaponID
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 143-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:GetSocketFromGUID]
GunsmithWeaponSocketSnapshot_truncated.GetSocketFromGUID = function(self, guid)
  local count = self._socketsContainer:GetCount()
  for i = 1, count do
    local socketData = self._socketsContainer:Get(i)
    if socketData:GetSocketGUID() == guid then
      return socketData
    end
  end
  return nil
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 154-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:GetUIState]
GunsmithWeaponSocketSnapshot_truncated.GetUIState = function(self)
  local count = self._socketsContainer:GetCount()
  for i = 1, count do
    local socket = self._socketsContainer:Get(i)
    local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
    local bIsSimulate = GPModularWeaponDescLogic.IsSimulateState(socketFlag)
    if bIsSimulate then
      return EGunsmithUIState.Simulate
    end
  end
  return EGunsmithUIState.Default
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 167-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:GetSocketFromSocketName]
GunsmithWeaponSocketSnapshot_truncated.GetSocketFromSocketName = function(self, socketName)
  local count = self._socketsContainer:GetCount()
  for i = 1, count do
    local socket = self._socketsContainer:Get(i)
    if socket:GetSocketName() == socketName then
      return socket
    end
  end
  return nil
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 178-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:_InternalAddSocket]
GunsmithWeaponSocketSnapshot_truncated.InternalAddSocket = function(self, socket, groupID, allNodes, weaponDescription)
  local socketID = socket.SocketId
  if socketID == 0 then
    return
  end
  local bIsExtraModel = socket.NodeType == EModularPartNodeType.ExtraModel
  local bIsMP = GunsmithUIContextLogic.GetGroupIDIsMP(groupID)
  local bIsNotValid = bIsMP and GunsmithWeaponSocketData.IsUpgradeSocket(socketID)
  if bIsNotValid or bIsExtraModel then
    return
  end
  self:_InternalRealAddSocket(socket, allNodes, weaponDescription)
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 194-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:_InternalAddSocketByPartIndexs]
GunsmithWeaponSocketSnapshot_truncated.InternalAddSocketByPartIndexs = function(self, socket, groupID, allNodes, weaponDescription, partIndexs)
  local socketID = socket.SocketId
  if socketID == 0 then
    return
  end
  local bIsMP = GunsmithUIContextLogic.GetGroupIDIsMP(groupID)
  local bIsNotValid = bIsMP and GunsmithWeaponSocketData.IsUpgradeSocket(socketID)
  if bIsNotValid then
    return
  end
  local attachPartIndex = socket.AttachPartIndex
  if not table.contains(partIndexs, attachPartIndex) or attachPartIndex == 0 then
    return
  end
  self:_InternalRealAddSocket(socket, allNodes, weaponDescription)
end

-- Original source @GunsmithWeaponSocketSnapshotData.lua, lines 214-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketSnapshot<truncated>][string:_InternalRealAddSocket]
GunsmithWeaponSocketSnapshot_truncated.InternalRealAddSocket = function(self, socket, allNodes, weaponDescription)
  local attachPartIndex = socket.AttachPartIndex
  local node
  local socketGUID = socket.SocketGUID
  local flag
  if 0 <= attachPartIndex then
    node = allNodes:Get(attachPartIndex)
  end
  flag = socket.flag
  local socketeData = self._socketsContainer:Add()
  socketeData:SetData(socket, node, flag)
end

return GunsmithWeaponSocketSnapshot_truncated
