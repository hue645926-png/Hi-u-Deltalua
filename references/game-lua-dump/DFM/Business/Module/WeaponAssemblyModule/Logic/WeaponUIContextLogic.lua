-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic
-- Debug sources: @WeaponUIContextLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponUIContextLogic = {}

-- Original source @WeaponUIContextLogic.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetContextFromItemBase]
WeaponUIContextLogic.SetContextFromItemBase = function(itemBase)
  WeaponUIContextLogic.SetWeaponDataFromItemBase(itemBase)
  WeaponUIContextLogic.SnapshotLocalWeaponDescFromServer()
  WeaponUIContextLogic.SetUIDefaultState()
end

-- Original source @WeaponUIContextLogic.lua, lines 27-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:OverrideFromSolution]
WeaponUIContextLogic.OverrideFromSolution = function()
  local bSimulating = WeaponUIContextLogic.GetUIStateSimulating()
  WeaponUIContextLogic.OverrideFromInventory(not bSimulating)
  WeaponUIContextLogic.Inspector("[override inventory]")
  if not bSimulating then
    WeaponUIContextLogic.SnapshotLocalWeaponDescFromServer()
    return
  end
  local snapshot = WeaponUIContextLogic.GetSnapshot4Local()
  WeaponUIContextLogic.WriteWeaponDesc(snapshot)
  WeaponUIContextLogic.Inspector("[override finish]")
end

-- Original source @WeaponUIContextLogic.lua, lines 49-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:OverrideFromInventory]
WeaponUIContextLogic.OverrideFromInventory = function(bSyncWeaponDesc)
  local guid = WeaponUIContextLogic.GetWeaponGUID()
  local slotGroup = WeaponUIContextLogic.GetSlotGoupID()
  local item = Server.InventoryServer:GetItemByGid(guid, slotGroup)
  if item == nil then
    return
  end
  WeaponUIContextLogic.SetWeaponDataFromItemBase(item, bSyncWeaponDesc)
end

-- Original source @WeaponUIContextLogic.lua, lines 61-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:OverrideFromServetDataUpdated]
WeaponUIContextLogic.OverrideFromServetDataUpdated = function(res)
  if res == nil then
    return
  end
  WeaponUIContextLogic.LogPropinfo(string.format("server res: %s", res.simulate_string), res.local_prop)
  local pass_through = res.pass_through
  local simulate_string = tostring(EWeaponNodeSimulateState.Simulate)
  local bSimulating = pass_through == simulate_string
  if not bSimulating then
    return
  end
  local local_prop = res.local_prop
  WeaponUIContextLogic.SnapshotLocalFromPropinfo(local_prop)
  WeaponUIContextLogic.Inspector("[sync from res]")
end

-- Original source @WeaponUIContextLogic.lua, lines 81-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:FlushUISceneObject]
WeaponUIContextLogic.FlushUISceneObject = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  local param = uiContext:Read()
  Module.UISceneObject:Process(EUISceneObjectSocket.Weapon, param)
  uiContext:Flush()
  WeaponUIContextLogic.Inspector("[FLUSH]")
end

-- Original source @WeaponUIContextLogic.lua, lines 97-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:Sync2Server]
WeaponUIContextLogic.Sync2Server = function(callback)
  WeaponUIContextLogic.SceneCameraActorPlayBracketShakeAnim()
  local propinfo4Sync, propinfo4Local, pass = WeaponUIContextLogic.GetSync2ServerData()
  WeaponUIContextLogic.LogPropinfo("server", propinfo4Sync)
  WeaponUIContextLogic.LogPropinfo("local", propinfo4Local)
  local bagID = WeaponUIContextLogic.GetBagID()
  Server.WeaponAssemblyServer:ReqAssembleGun(propinfo4Sync, callback, nil, nil, bagID, nil, propinfo4Local, pass)
end

-- Original source @WeaponUIContextLogic.lua, lines 109-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSync2ServerData]
WeaponUIContextLogic.GetSync2ServerData = function()
  local propinfo4Sync, propinfo4Local
  local snapshot4Sync = WeaponUIContextLogic.GetSnapshot4Sync(false)
  propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(snapshot4Sync)
  local uistate = WeaponUIContextLogic.GetUIState()

  local function callback()
    return propinfo4Sync, propinfo4Local, tostring(uistate)
  end

  local bSimulating = WeaponUIContextLogic.GetUIStateSimulating()
  if not bSimulating then
    return callback()
  end
  local snapshot4Local = WeaponUIContextLogic.GetSnapshot4Local()
  propinfo4Local = WeaponAssemblyTool.Desc_To_PropInfo(snapshot4Local)
  return callback()
end

-- Original source @WeaponUIContextLogic.lua, lines 132-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:RevertFromSocketGUID]
WeaponUIContextLogic.RevertFromSocketGUID = function(socketGUID)
  local servetID, servertGUID = WeaponUIContextLogic.GetNodeIDFromSnapshot4Server(socketGUID)
  if servetID == 0 and servertGUID == 0 then
    WeaponUIContextLogic.RemovePartFromSocketGUID(socketGUID)
    return
  end
  WeaponUIContextLogic.AddNodeToDescFromSocketGUID(servetID, servertGUID, socketGUID)
end

-- Original source @WeaponUIContextLogic.lua, lines 156-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetWeaponDataFromItemBase]
WeaponUIContextLogic.SetWeaponDataFromItemBase = function(itemBase, bSyncWeaponDesc)
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return
  end
  weaponData:ResetFromItemBase(itemBase)
  WeaponUIContextLogic.SyncWeaponDescFromWeaponData()
  WeaponUIContextLogic.SnapshotServerWeaponDesc()
end

-- Original source @WeaponUIContextLogic.lua, lines 171-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponData]
WeaponUIContextLogic.GetWeaponData = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetWeaponData()
end

-- Original source @WeaponUIContextLogic.lua, lines 179-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponPropInfo]
WeaponUIContextLogic.GetWeaponPropInfo = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return nil
  end
  return weaponData:GetPropInfo()
end

-- Original source @WeaponUIContextLogic.lua, lines 187-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponName]
WeaponUIContextLogic.GetWeaponName = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return nil
  end
  return weaponData:GetWeaponName()
end

-- Original source @WeaponUIContextLogic.lua, lines 195-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponID]
WeaponUIContextLogic.GetWeaponID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return 0
  end
  return weaponData:GetItemID()
end

-- Original source @WeaponUIContextLogic.lua, lines 203-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponGUID]
WeaponUIContextLogic.GetWeaponGUID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return 0
  end
  return weaponData:GetGUID()
end

-- Original source @WeaponUIContextLogic.lua, lines 211-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSkinID]
WeaponUIContextLogic.GetWeaponSkinID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return 0
  end
  return weaponData:GetSkinID()
end

-- Original source @WeaponUIContextLogic.lua, lines 219-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSkinIDFromPreview]
WeaponUIContextLogic.GetWeaponSkinIDFromPreview = function()
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  if preview == nil then
    return 0
  end
  return preview.SkinId
end

-- Original source @WeaponUIContextLogic.lua, lines 227-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSkinFancyColorID]
WeaponUIContextLogic.GetWeaponSkinFancyColorID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return 0
  end
  return weaponData:GetSkinFancyColorID()
end

-- Original source @WeaponUIContextLogic.lua, lines 235-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSkinFancyColorIDFromPreview]
WeaponUIContextLogic.GetWeaponSkinFancyColorIDFromPreview = function()
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  if preview == nil then
    return 0
  end
  return preview.FancyColorID
end

-- Original source @WeaponUIContextLogic.lua, lines 243-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSkinInfo]
WeaponUIContextLogic.GetWeaponSkinInfo = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return nil
  end
  return weaponData:GetSkinInfo()
end

-- Original source @WeaponUIContextLogic.lua, lines 251-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetBagID]
WeaponUIContextLogic.GetBagID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return 0
  end
  return weaponData:GetBagID()
end

-- Original source @WeaponUIContextLogic.lua, lines 259-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSlotGoupID]
WeaponUIContextLogic.GetSlotGoupID = function()
  local weaponData = WeaponUIContextLogic.GetWeaponData()
  if weaponData == nil then
    return ESlotGroup.None
  end
  return weaponData:GetGroupID()
end

-- Original source @WeaponUIContextLogic.lua, lines 267-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetIsMPSlotGroup]
WeaponUIContextLogic.GetIsMPSlotGroup = function()
  local groupID = WeaponUIContextLogic.GetSlotGoupID()
  return groupID == ESlotGroup.MPApply
end

-- Original source @WeaponUIContextLogic.lua, lines 275-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:ResetSceneData]
WeaponUIContextLogic.ResetSceneData = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  sceneData:Reset()
end

-- Original source @WeaponUIContextLogic.lua, lines 283-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSceneWeaponActor]
WeaponUIContextLogic.SetSceneWeaponActor = function(actor)
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  return sceneData:SetWeaoponActor(actor)
end

-- Original source @WeaponUIContextLogic.lua, lines 291-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSceneCameraActor]
WeaponUIContextLogic.SetSceneCameraActor = function(actor)
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  return sceneData:SetCameraActor(actor)
end

-- Original source @WeaponUIContextLogic.lua, lines 299-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSceneFocusSocket]
WeaponUIContextLogic.SetSceneFocusSocket = function(socket)
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  return sceneData:SetFocusSocket(socket)
end

-- Original source @WeaponUIContextLogic.lua, lines 307-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSceneCameraType]
WeaponUIContextLogic.SetSceneCameraType = function(type)
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  return sceneData:SetCameraType(type)
end

-- Original source @WeaponUIContextLogic.lua, lines 315-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSceneCameraDefaultPoint]
WeaponUIContextLogic.SetSceneCameraDefaultPoint = function(point)
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return
  end
  return sceneData:SetCameraDefaultPoint(point)
end

-- Original source @WeaponUIContextLogic.lua, lines 323-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneData]
WeaponUIContextLogic.GetSceneData = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetSceneData()
end

-- Original source @WeaponUIContextLogic.lua, lines 331-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneWeaponActor]
WeaponUIContextLogic.GetSceneWeaponActor = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetWeaponActor()
end

-- Original source @WeaponUIContextLogic.lua, lines 339-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneCameraActor]
WeaponUIContextLogic.GetSceneCameraActor = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraActor()
end

-- Original source @WeaponUIContextLogic.lua, lines 347-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneFocuseSocket]
WeaponUIContextLogic.GetSceneFocuseSocket = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetFocusSocket()
end

-- Original source @WeaponUIContextLogic.lua, lines 355-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneFocuseSocketID]
WeaponUIContextLogic.GetSceneFocuseSocketID = function()
  local socket = WeaponUIContextLogic.GetSceneFocuseSocket()
  if socket == nil then
    return -1
  end
  return socket.SocketId
end

-- Original source @WeaponUIContextLogic.lua, lines 363-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneFocusSocketGUID]
WeaponUIContextLogic.GetSceneFocusSocketGUID = function()
  local socket = WeaponUIContextLogic.GetSceneFocuseSocket()
  if socket == nil then
    return SOCKET_GUID_INVALID
  end
  return socket:GetSocketGUID()
end

-- Original source @WeaponUIContextLogic.lua, lines 371-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneCameraType]
WeaponUIContextLogic.GetSceneCameraType = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraType()
end

-- Original source @WeaponUIContextLogic.lua, lines 379-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSceneCameraDefaultPoint]
WeaponUIContextLogic.GetSceneCameraDefaultPoint = function()
  local sceneData = WeaponUIContextLogic.GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraDefaultPoint()
end

-- Original source @WeaponUIContextLogic.lua, lines 387-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SceneCameraActorPlayBracketShakeAnim]
WeaponUIContextLogic.SceneCameraActorPlayBracketShakeAnim = function(self)
  local cameraActor = WeaponUIContextLogic.GetSceneCameraActor()
  if isinvalid(cameraActor) then
    return
  end
  cameraActor:PlayBracketShakeAnim()
end

-- Original source @WeaponUIContextLogic.lua, lines 397-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetWeaponDesc]
WeaponUIContextLogic.SetWeaponDesc = function(desc)
  if not isvalid(desc) then
    return
  end
  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  if not isvalid(weaponDesc) then
    return
  end
  weaponDesc:BuildFromModularWeaponDesc(desc)
end

-- Original source @WeaponUIContextLogic.lua, lines 410-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetWeaponDescSocketFlag]
WeaponUIContextLogic.SetWeaponDescSocketFlag = function(flag)
  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  if not isvalid(weaponDesc) then
    return
  end
  local socketGUID = WeaponUIContextLogic.GetSceneFocusSocketGUID()
  weaponDesc:SetSockeetFlagFromSocketGUID(socketGUID, flag)
end

-- Original source @WeaponUIContextLogic.lua, lines 419-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetSnapshotSocketFlag]
WeaponUIContextLogic.SetSnapshotSocketFlag = function(flag)
  local snapshot = WeaponUIContextLogic.GetSnapshot4Local()
  if not isvalid(snapshot) then
    return
  end
  local socketGUID = WeaponUIContextLogic.GetSceneFocusSocketGUID()
  snapshot:SetSockeetFlagFromSocketGUID(socketGUID, flag)
end

-- Original source @WeaponUIContextLogic.lua, lines 428-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:WriteWeaponDesc]
WeaponUIContextLogic.WriteWeaponDesc = function(desc)
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  uiContext:SetWeaponDesc(desc)
  WeaponUIContextLogic.SyncWeaponPartSockets()
end

-- Original source @WeaponUIContextLogic.lua, lines 437-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetWeaponSkinID]
WeaponUIContextLogic.SetWeaponSkinID = function(skinID)
end

-- Original source @WeaponUIContextLogic.lua, lines 440-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetWeaponSkinColorID]
WeaponUIContextLogic.SetWeaponSkinColorID = function(colorID)
end

-- Original source @WeaponUIContextLogic.lua, lines 444-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponDesc]
WeaponUIContextLogic.GetWeaponDesc = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetWeaponDesc()
end

-- Original source @WeaponUIContextLogic.lua, lines 452-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSocketFlagFromLocalSnapshot]
WeaponUIContextLogic.GetSocketFlagFromLocalSnapshot = function(socketGUID)
  local node = WeaponUIContextLogic.GetWeaponDescNodeFromLocalSnapshot(socketGUID)
  if isinvalid(node) then
    return 0
  end
  return node.Flag
end

-- Original source @WeaponUIContextLogic.lua, lines 460-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSnapshot4Local]
WeaponUIContextLogic.GetSnapshot4Local = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetSnapshot4Local()
end

-- Original source @WeaponUIContextLogic.lua, lines 468-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSnapshot4Server]
WeaponUIContextLogic.GetSnapshot4Server = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetSnapshot4Server()
end

-- Original source @WeaponUIContextLogic.lua, lines 476-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSnapshot4Sync]
WeaponUIContextLogic.GetSnapshot4Sync = function(bSyncSnapshot4Server)
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  bSyncSnapshot4Server = setdefault(bSyncSnapshot4Server, true)
  local snapshot4Sync = uiContext:GetSnapshot4Sync()
  if bSyncSnapshot4Server then
    local snapshot4Server = WeaponUIContextLogic.GetSnapshot4Server()
    snapshot4Sync:BuildFromModularWeaponDesc(snapshot4Server)
  end
  return snapshot4Sync
end

-- Original source @WeaponUIContextLogic.lua, lines 491-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetNodeIDFromSnapshot4Server]
WeaponUIContextLogic.GetNodeIDFromSnapshot4Server = function(socketGUID)
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return 0, 0
  end
  local snapshot = uiContext:GetSnapshot4Server()
  if isinvalid(snapshot) then
    return 0, 0
  end
  local node = snapshot:GetWeaponPartNodeFromSocketGUID(socketGUID)
  if isinvalid(node) then
    return 0, 0
  end
  return node.ItemId, node.GUID
end

-- Original source @WeaponUIContextLogic.lua, lines 510-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SnapshotLocalWeaponDesc]
WeaponUIContextLogic.SnapshotLocalWeaponDesc = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  uiContext:SetSnapshot4Local(preview)
  WeaponUIContextLogic.OnSnapshotLocalUpdate()
end

-- Original source @WeaponUIContextLogic.lua, lines 521-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SnapshotLocalWeaponDescFromServer]
WeaponUIContextLogic.SnapshotLocalWeaponDescFromServer = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  local server = WeaponUIContextLogic.GetSnapshot4Server()
  uiContext:SetSnapshot4Local(server)
  WeaponUIContextLogic.OnSnapshotLocalUpdate()
end

-- Original source @WeaponUIContextLogic.lua, lines 532-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SnapshotLocalFromPropinfo]
WeaponUIContextLogic.SnapshotLocalFromPropinfo = function(propinfo)
  if propinfo == nil then
    return
  end
  local snapshot4Local = WeaponUIContextLogic.GetSnapshot4Local()
  local dirtys = {}
  local allParts = snapshot4Local:GetAllParts()
  for _, value in pairs(allParts) do
    if value.Flag > EWeaponNodeSimulateState.Default then
      table.insert(dirtys, value.SocketGUID)
    end
  end
  WeaponAssemblyTool.PropInfo_To_Desc(propinfo, snapshot4Local)
  for _, socketGUID in ipairs(dirtys) do
    snapshot4Local:SetSockeetFlagFromSocketGUID(socketGUID, EWeaponNodeSimulateState.Simulate)
  end
  WeaponUIContextLogic.OnSnapshotLocalUpdate()
end

-- Original source @WeaponUIContextLogic.lua, lines 555-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:OnSnapshotLocalUpdate]
WeaponUIContextLogic.OnSnapshotLocalUpdate = function(self)
  WeaponUIContextLogic.SnapshotWeaponPartSockets()
  WeaponUIContextLogic.SetUIStateFromLocalSnapshot()
end

-- Original source @WeaponUIContextLogic.lua, lines 560-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SnapshotServerWeaponDesc]
WeaponUIContextLogic.SnapshotServerWeaponDesc = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  uiContext:SetSnapshot4Server(preview)
end

-- Original source @WeaponUIContextLogic.lua, lines 570-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetFocusSocketItemIDFromLocalSnapshot]
WeaponUIContextLogic.GetFocusSocketItemIDFromLocalSnapshot = function()
  local socketGUID = WeaponUIContextLogic.GetSceneFocusSocketGUID()
  local node = WeaponUIContextLogic.GetWeaponDescNodeFromLocalSnapshot(socketGUID)
  if isinvalid(node) then
    return 0, 0
  end
  return node.Flag, node.ItemId, node.GUID
end

-- Original source @WeaponUIContextLogic.lua, lines 579-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetFocusSocketItemIDFromServerSnapshot]
WeaponUIContextLogic.GetFocusSocketItemIDFromServerSnapshot = function()
  local socketGUID = WeaponUIContextLogic.GetSceneFocusSocketGUID()
  local server4Snapshot = WeaponUIContextLogic.GetSnapshot4Server()
  local node = WeaponUIContextLogic.GetWeaponDescNodeFromSocketGUID(server4Snapshot, socketGUID)
  if isinvalid(node) then
    return 0, 0, 0
  end
  return node.Flag, node.ItemId, node.GUID
end

-- Original source @WeaponUIContextLogic.lua, lines 589-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponDescNodeFromLocalSnapshot]
WeaponUIContextLogic.GetWeaponDescNodeFromLocalSnapshot = function(socketGUID)
  local weaponDesc = WeaponUIContextLogic.GetSnapshot4Local()
  local node = WeaponUIContextLogic.GetWeaponDescNodeFromSocketGUID(weaponDesc, socketGUID)
  return node
end

-- Original source @WeaponUIContextLogic.lua, lines 595-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponDescNodeFromSocketGUID]
WeaponUIContextLogic.GetWeaponDescNodeFromSocketGUID = function(weaponDesc, socketGUID)
  if isinvalid(weaponDesc) then
    return nil
  end
  local node = weaponDesc:GetWeaponPartNodeFromSocketGUID(socketGUID)
  return node
end

-- Original source @WeaponUIContextLogic.lua, lines 603-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SyncWeaponDescFromWeaponData]
WeaponUIContextLogic.SyncWeaponDescFromWeaponData = function()
  local propinfo = WeaponUIContextLogic.GetWeaponPropInfo()
  if propinfo == nil then
    return
  end
  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(propinfo, weaponDesc)
  WeaponUIContextLogic.WriteWeaponDesc(weaponDesc)
end

-- Original source @WeaponUIContextLogic.lua, lines 614-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:Inspector]
WeaponUIContextLogic.Inspector = function(message)
  if not WeaponUIContextLogic._DEBUG then
    return
  end
  local uiContext = WeaponUIContextLogic.GetUIContext()
  local guid = uiContext:Read().guid
  logerror(message, "============================= [DEBUG] inspector =============================")
  logerror("[DEBUG] socket:", WeaponUIContextLogic.GetSceneFocuseSocketID(), WeaponUIContextLogic.GetSceneFocusSocketGUID())
  logerror("[DEBUG] context:", guid)
  logerror("[DEBUG] preview:", uiContext._frontend._weaponDesc)
  if uiContext._backgroud == nil then
  end
  logerror("[DEBUG] backgound:", uiContext._backgroud._weaponDesc)
  logerror("[DEBUG] snapshot:", uiContext._snapshot4Local)

  local function fLogGPModularWeaponPartNode(node)
    local format = string.format("%s itemID:%d, itemGUID:%d, SocketGUID:%d, Flag:%d", message, node.Itemid, node.GUID, node.SocketGUID, node.Flag)
    logerror(format)
  end

  local function fLogGPModularWeaponSkin(desc)
    if desc == nil then
      return
    end
    local format = string.format("%s skin info: skinID:%d, colorID:%d", message, desc.SkinId, desc.FancyColorID)
    logerror(format)
  end

  local weaponDesc = WeaponUIContextLogic.GetWeaponDesc()
  logerror(message, "============================= [DEBUG] preview =============================", weaponDesc)
  local allparts = weaponDesc:GetAllParts()
  for _, value in ipairs(allparts) do
    fLogGPModularWeaponPartNode(value)
  end
  fLogGPModularWeaponSkin(weaponDesc)
  local snapshot = WeaponUIContextLogic.GetSnapshot4Local()
  logerror(message, "============================= [DEBUG] snapshot local =============================", snapshot)
  local allparts = snapshot == nil and {} or snapshot:GetAllParts()
  for _, value in ipairs(allparts) do
    fLogGPModularWeaponPartNode(value)
  end
  fLogGPModularWeaponSkin(snapshot)
  local server = WeaponUIContextLogic.GetSnapshot4Server()
  logerror(message, "============================= [DEBUG] snapshot server =============================", server)
  local allparts = server == nil and {} or server:GetAllParts()
  for _, value in ipairs(allparts) do
    fLogGPModularWeaponPartNode(value)
  end
  fLogGPModularWeaponSkin(server)

  local function fLogPartSocket(socket)
    local format = string.format("%s socket:%d, itemID:%d, itemGUID:%d", message, socket.SocketId, socket.AttachItemId, socket:GetSocketGUID())
    logerror(format)
  end

  local previewSockets = WeaponUIContextLogic.GetWeaponSocketsPreview()
  local serverSockets = WeaponUIContextLogic.GetWeaponSocketsSnapshot()
  logerror(message, "============================= [DEBUG] sockets preview =============================", server)
  for _, value in ipairs(previewSockets) do
    fLogPartSocket(value)
  end
  logerror(message, "============================= [DEBUG] sockets snapshot =============================", server)
  for _, value in ipairs(serverSockets) do
    fLogPartSocket(value)
  end
end

-- Original source @WeaponUIContextLogic.lua, lines 690-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:LogPropinfo]
WeaponUIContextLogic.LogPropinfo = function(message, propinfo)
  if not WeaponUIContextLogic._DEBUG then
    return
  end
  logerror(message, "============================= [DEBUG] LogPropinfo =============================")
  if propinfo == nil then
    return
  end
  logerror(string.format("%s itemID:%d, itemGUID:%d", message, propinfo.id, propinfo.gid))

  local function flogcompoments(components)
    if components == nil then
      return
    end
    for _, value in pairs(components) do
      local prop = value.prop_data
      logerror(string.format("%s slot:%d, itemID:%d, itemGUID:%d", message, value.slot, prop.id, prop.gid))
      flogcompoments(prop.components)
    end
  end

  flogcompoments(propinfo.components)
end

-- Original source @WeaponUIContextLogic.lua, lines 716-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:AddNodeToDescFromSocketGUID]
WeaponUIContextLogic.AddNodeToDescFromSocketGUID = function(itemID, itemGUID, socketGUID)
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  if isinvalid(preview) then
    return nil
  end
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContext(nil)
  local result = UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(preview, itemID, itemGUID, ItemInfo, socketGUID, false)
  preview:RelinkSocketGUID()
  WeaponUIContextLogic.WriteWeaponDesc(preview)
  local syncWeaponDesc = WeaponUIContextLogic.GetSnapshot4Sync()
  UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(syncWeaponDesc, itemID, itemGUID, ItemInfo, socketGUID, false)
  syncWeaponDesc:RelinkSocketGUID()
  return result
end

-- Original source @WeaponUIContextLogic.lua, lines 736-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:RemovePartFromSocketGUID]
WeaponUIContextLogic.RemovePartFromSocketGUID = function(socketGUID)
  local preview = WeaponUIContextLogic.GetWeaponDesc()
  if isinvalid(preview) then
    return nil
  end
  local result = UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(preview, socketGUID, false)
  WeaponUIContextLogic.WriteWeaponDesc(preview)
  local syncWeaponDesc = WeaponUIContextLogic.GetSnapshot4Sync()
  UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(syncWeaponDesc, socketGUID, false)
  return result
end

-- Original source @WeaponUIContextLogic.lua, lines 756-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SyncWeaponPartSockets]
WeaponUIContextLogic.SyncWeaponPartSockets = function()
  local socketsData = WeaponUIContextLogic.GetWeaponSocketsData()
  if socketsData == nil then
    return nil
  end
  socketsData:UpdatePreview()
end

-- Original source @WeaponUIContextLogic.lua, lines 764-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SnapshotWeaponPartSockets]
WeaponUIContextLogic.SnapshotWeaponPartSockets = function()
  local socketsData = WeaponUIContextLogic.GetWeaponSocketsData()
  if socketsData == nil then
    return nil
  end
  socketsData:UpdateSnapshot()
end

-- Original source @WeaponUIContextLogic.lua, lines 772-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSocketsData]
WeaponUIContextLogic.GetWeaponSocketsData = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return nil
  end
  return uiContext:GetWeaponSocketsData()
end

-- Original source @WeaponUIContextLogic.lua, lines 780-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSocketsPreview]
WeaponUIContextLogic.GetWeaponSocketsPreview = function()
  local socketsData = WeaponUIContextLogic.GetWeaponSocketsData()
  if socketsData == nil then
    return nil
  end
  return socketsData:GetPreview()
end

-- Original source @WeaponUIContextLogic.lua, lines 788-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSocketsSnapshot]
WeaponUIContextLogic.GetWeaponSocketsSnapshot = function()
  local socketsData = WeaponUIContextLogic.GetWeaponSocketsData()
  if socketsData == nil then
    return nil
  end
  return socketsData:GetSnapshot()
end

-- Original source @WeaponUIContextLogic.lua, lines 796-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSocketsDiff]
WeaponUIContextLogic.GetWeaponSocketsDiff = function()
  local socketsData = WeaponUIContextLogic.GetWeaponSocketsData()
  if socketsData == nil then
    return nil, nil
  end
  return socketsData:Diff()
end

-- Original source @WeaponUIContextLogic.lua, lines 804-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetWeaponSocketFromPointType]
WeaponUIContextLogic.GetWeaponSocketFromPointType = function(pointType)
  local socketName
  for key, value in pairs(SocketToPointType) do
    if value == pointType then
      socketName = key
      break
    end
  end
  local socketsList = WeaponUIContextLogic.GetWeaponSocketsPreview()
  for _, value in ipairs(socketsList) do
    if value.SocketName == socketName then
      return value
    end
  end
  return nil
end

-- Original source @WeaponUIContextLogic.lua, lines 820-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetSocketFromGUID]
WeaponUIContextLogic.GetSocketFromGUID = function(guid, list)
  if list == nil then
    return
  end
  for _, value in ipairs(list) do
    if value:GetSocketGUID() == guid then
      return value
    end
  end
  return nil
end

-- Original source @WeaponUIContextLogic.lua, lines 836-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetUIState]
WeaponUIContextLogic.SetUIState = function(state)
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return
  end
  uiContext:SetUIState(state)
end

-- Original source @WeaponUIContextLogic.lua, lines 844-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetUIDefaultState]
WeaponUIContextLogic.SetUIDefaultState = function()
  WeaponUIContextLogic.SetUIState(EWeaponUIState.Default)
end

-- Original source @WeaponUIContextLogic.lua, lines 848-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetUIState]
WeaponUIContextLogic.GetUIState = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return EWeaponUIState.Default
  end
  return uiContext:GetUIState()
end

-- Original source @WeaponUIContextLogic.lua, lines 856-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetUIStateSimulating]
WeaponUIContextLogic.GetUIStateSimulating = function()
  local state = WeaponUIContextLogic.GetUIState()
  return state > EWeaponUIState.Default
end

-- Original source @WeaponUIContextLogic.lua, lines 861-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:SetUIStateFromLocalSnapshot]
WeaponUIContextLogic.SetUIStateFromLocalSnapshot = function()
  local uiContext = WeaponUIContextLogic.GetUIContext()
  if uiContext == nil then
    return
  end
  local state = WeaponUIContextLogic.GetUIState()
  if state == EWeaponUIState.Default then
    return
  end
  local weaponDesc = WeaponUIContextLogic.GetSnapshot4Local()
  if isinvalid(weaponDesc) then
    return
  end
  local hadSimulateNode = false
  local weaponParts = weaponDesc:GetAllParts()
  for index, value in ipairs(weaponParts) do
    if value.Flag > EWeaponNodeSimulateState.Default then
      hadSimulateNode = true
      break
    end
  end
  if hadSimulateNode then
    state = EWeaponUIState.Simulate
  else
    state = EWeaponUIState.Default
  end
  WeaponUIContextLogic.SetUIState(state)
end

-- Original source @WeaponUIContextLogic.lua, lines 897-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponUIContextLogic][string:GetUIContext]
WeaponUIContextLogic.GetUIContext = function()
  return Module.WeaponAssembly:GetUIContext()
end

return WeaponUIContextLogic
