-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic
-- Debug sources: @AssemblySceneLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySceneLogic = {}

-- Original source @AssemblySceneLogic.lua, lines 29-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:InitAssemblerObj]
AssemblySceneLogic.InitAssemblerObj = function()
  local weaponActor = UWeaponAssembleSubsystem.Get():GetGunsmithWeapon()
  local cameraActor = UWeaponAssembleSubsystem.Get().AssemblerCameraCtrl
  WeaponUIContextLogic.SetSceneWeaponActor(weaponActor)
  WeaponUIContextLogic.SetSceneCameraActor(cameraActor)
  Module.WeaponAssembly:GetSceneViewData():InitSceneActor(weaponActor, cameraActor)
end

-- Original source @AssemblySceneLogic.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:Reset]
AssemblySceneLogic.Reset = function()
  if Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor() then
    Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():Reset()
  end
  AssemblySceneLogic.evtOnRefreshSocketListEvent:RemoveAllListener()
end

-- Original source @AssemblySceneLogic.lua, lines 49-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:RevertPreview]
AssemblySceneLogic.RevertPreview = function(bForceRevert)
  bForceRevert = setdefault(bForceRevert, false)
  if not Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor() then
    return
  end
  Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():SetActorHiddenInGame(false)
  AssemblySceneLogic.SetPartOutLine(nil)
  if not bForceRevert and not Module.WeaponAssembly:GetSceneViewData():GetIsPreviewSocket() and Module.WeaponAssembly:GetSceneViewData():GetPreviewGun() == nil then
    return
  end
  Module.WeaponAssembly:GetSceneViewData():SetIsPreviewSocket(false)
  Module.WeaponAssembly:GetWeaponPresetData():ResetPreviewGun()
  local modularDesc = Module.WeaponAssembly:GetSceneViewData():GetCurGun():GetModularDesc()
  Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():CreateWeaponFromDesc(modularDesc, true)
  AssemblySceneLogic.CreateWeaponWithCallback(Module.WeaponAssembly:GetSceneViewData():GetCurGun(), function()
  end)
end

-- Original source @AssemblySceneLogic.lua, lines 73-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SetPartOutLine]
AssemblySceneLogic.SetPartOutLine = function(partIndex)
  if partIndex == Module.WeaponAssembly:GetSceneViewData():GetLastOutlineIndex() then
    return
  end
  if Module.WeaponAssembly:GetSceneViewData():GetLastOutlineIndex() then
    Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():SetSkeletalOutLine(Module.WeaponAssembly:GetSceneViewData():GetLastOutlineIndex(), 0)
  end
  Module.WeaponAssembly:GetSceneViewData():SetLastOutlineIndex(partIndex)
  if Module.WeaponAssembly:GetSceneViewData():GetLastOutlineIndex() then
    Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():SetSkeletalOutLine(Module.WeaponAssembly:GetSceneViewData():GetLastOutlineIndex(), 2)
  end
end

-- Original source @AssemblySceneLogic.lua, lines 87-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SwitchCameraToSocketPoint]
AssemblySceneLogic.SwitchCameraToSocketPoint = function(socketInfo, bCameraJump)
  if socketInfo == nil then
    return false
  end
  AssemblySceneLogic.RevertPreview()
  AssemblySceneLogic.SetPartOutLine(nil)
  Module.WeaponAssembly:GetSceneViewData():SetCurCameraPoint(socketInfo.SocketToSwitchPoint)
  if bCameraJump then
    Module.WeaponAssembly:GetSceneViewData():GetCameraCtrlActor():SetTargetPoint(Module.WeaponAssembly:GetSceneViewData():GetCurCameraPoint(), true)
  end
  return true
end

-- Original source @AssemblySceneLogic.lua, lines 99-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SwitchToCamPoint]
AssemblySceneLogic.SwitchToCamPoint = function(point, bTouch, bCameraJump)
  local socketName
  for key, value in pairs(SocketToPointType) do
    if value == point then
      socketName = key
      break
    end
  end
  if not socketName then
    return false
  end
  Module.WeaponAssembly:GetSceneViewData():SetCurCameraPoint(point)
  if bCameraJump then
    Module.WeaponAssembly:GetSceneViewData():GetCameraCtrlActor():SetTargetPoint(point, true)
  end
  AssemblySceneLogic.RevertPreview()
  AssemblySceneLogic.SetPartOutLine(nil)
  for index, value in ipairs(Module.WeaponAssembly:GetSceneViewData():GetCurGunSocketList()) do
    if value.SocketName == socketName then
      return value
    end
  end
  return nil
end

-- Original source @AssemblySceneLogic.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SaveLastGunData]
AssemblySceneLogic.SaveLastGunData = function()
  Module.WeaponAssembly:GetWeaponPresetData():ResetPreviewGun()
end

-- Original source @AssemblySceneLogic.lua, lines 128-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SetCurrentGun]
AssemblySceneLogic.SetCurrentGun = function(gun, callback)
  if not gun then
    return
  end
  Module.WeaponAssembly:GetSceneViewData():SetCurGun(gun)
  Module.WeaponAssembly:GetWeaponPresetData():SetCurPresets(gun.Rec)

  local function fCreateWeaponCallback()
    if callback ~= nil then
      callback()
    end
    AssemblySceneLogic.SaveLastGunData()
  end

  AssemblySceneLogic.CreateWeaponWithCallback(gun, fCreateWeaponCallback)
end

-- Original source @AssemblySceneLogic.lua, lines 147-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:SetPreviewGun]
AssemblySceneLogic.SetPreviewGun = function(gun, callback)
  if not gun then
    return
  end
  Module.WeaponAssembly:GetSceneViewData():SetPreviewGun(gun)

  local function fCreateWeaponCallback()
    if callback then
      callback()
    end
  end

  AssemblySceneLogic.CreateWeaponWithCallback(gun, fCreateWeaponCallback)
end

-- Original source @AssemblySceneLogic.lua, lines 161-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:CreateWeaponWithCallback]
AssemblySceneLogic.CreateWeaponWithCallback = function(gun, callback, isAsync)
  Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():SetActorHiddenInGame(false)
  local async = true

  local function LoadMeshCompete(isComplete)
    AssemblySceneLogic.Refresh_SocketList()
    Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().OnDynamicLoadMeshesComplete:Clear()
    if callback then
      callback(isComplete)
    end
  end

  Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().OnDynamicLoadMeshesComplete:Bind(LoadMeshCompete)
  Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():CreateWeaponFromDesc(gun:GetModularDesc(), true)
end

-- Original source @AssemblySceneLogic.lua, lines 178-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:RefreshGunList]
AssemblySceneLogic.RefreshGunList = function()
  local inventoryGunList = {}
  local sortedRecList = {}
  Server.WeaponAssemblyServer:ReqGetPresetData()
  local allRecParts = Server.InventoryServer:GetAllRecParts()
  if allRecParts then
    for key, itembase in pairs(allRecParts) do
      local gid = key
      local recItemId = itembase.id
      local itemConfig = ItemConfigTool.GetItemConfigById(recItemId)
      if itemConfig then
        local recFuncRow = URecFunctionTableManager.Get():GetRow(recItemId)
        local gun = AssembleGunData.CreateGunByItemBase(itembase)
        inventoryGunList[gid] = gun
        table.insert(sortedRecList, {
          Gid = gid,
          Rec = recItemId,
          SortKey = recFuncRow.SortKey
        })
      end
    end
  end
  Module.WeaponAssembly:GetSceneViewData():SetInventoryGunList(inventoryGunList)
  table.sort(sortedRecList, function(a, b)
    return a.SortKey < b.SortKey
  end)
  Module.WeaponAssembly:GetSceneViewData():SetSortInventoryRecList(sortedRecList)
end

-- Original source @AssemblySceneLogic.lua, lines 208-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:GunsmithWP_AddPartByPropInfo]
AssemblySceneLogic.GunsmithWP_AddPartByPropInfo = function(itemPropInfo, parentIndexInDesc, socketId)
  if not itemPropInfo then
    return
  end
  local tempItem = ItemBase:NewIns(itemPropInfo.id, itemPropInfo.num, itemPropInfo.gid)
  tempItem:SetRawPropInfo(itemPropInfo)
  local index
  AssemblySceneLogic.GunsmithWP_AddPartByItemBase(tempItem, parentIndexInDesc, socketId)
  return index
end

-- Original source @AssemblySceneLogic.lua, lines 219-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:GunsmithWP_AddPartByItemBase]
AssemblySceneLogic.GunsmithWP_AddPartByItemBase = function(itemBase, parentIndexInDesc, socketId)
  local styleIds = {}
  local durabilty = 0
  local adapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    local attackInfo = adapterFeature:GetAttackerInfo()
    if attackInfo then
      durabilty = attackInfo.durabilty
    end
  end
  local itemId = itemBase.id
  local guid = itemBase.gid
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContext(durabilty)
  local index = AssemblySceneLogic.GunsmithWP_AddPart(itemId, ItemInfo, parentIndexInDesc, socketId, guid)
  AssemblySceneLogic.Refresh_SocketList()
  return index
end

-- Original source @AssemblySceneLogic.lua, lines 237-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:GunsmithWP_AddPart]
AssemblySceneLogic.GunsmithWP_AddPart = function(itemId, ItemInfo, parentIndexInDesc, socketId, guid)
  local index = Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor():AddNewPart(itemId, ItemInfo, parentIndexInDesc, socketId, guid)
  AssemblySceneLogic.Refresh_SocketList()
  return index
end

-- Original source @AssemblySceneLogic.lua, lines 244-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:Refresh_SocketList]
AssemblySceneLogic.Refresh_SocketList = function()
  local curSocket = Module.WeaponAssembly:GetSceneViewData()._partChangeCacheData.curSelectSocketInfo
  local bfind = false
  local newSocketList = {}
  local oldSocketList = Module.WeaponAssembly:GetSceneViewData():GetCurGunSocketList()
  local allNodes = Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().NodeTree.AllNodes
  for partIndex, part in pairs(allNodes) do
    if part.ItemId > 0 or 0 < part.StyleId then
      for socketIndex, socket in pairs(part.AllSocketList) do
        if PartSocket.IsUpgardeSocket(socket) and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
        else
          local newSocket = PartSocket:Create(socket, allNodes)
          local oldSocket = AssemblySceneLogic.GetSocketInfo(oldSocketList, newSocket)
          if oldSocket then
            oldSocket:UpdateInfo(socket, allNodes)
            table.insert(newSocketList, oldSocket)
          else
            if newSocket and curSocket and curSocket:IsSameWith(newSocket) then
              curSocket = newSocket
            end
            table.insert(newSocketList, newSocket)
          end
        end
      end
    end
  end
  Module.WeaponAssembly:GetSceneViewData():SetCurGunSocketList(newSocketList)
  AssemblySceneLogic.evtOnRefreshSocketListEvent:Invoke()
  return curSocket
end

-- Original source @AssemblySceneLogic.lua, lines 281-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:GetSocketInfo]
AssemblySceneLogic.GetSocketInfo = function(socketList, socket)
  for index, value in pairs(socketList) do
    if value and socket and value.SocketId == socket.SocketId and value.SocketName == socket.SocketName and value:GetSocketPartType() == socket:GetSocketPartType() then
      return value
    end
  end
  return nil
end

-- Original source @AssemblySceneLogic.lua, lines 295-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:FindExistSocketFromCurSocketList]
AssemblySceneLogic.FindExistSocketFromCurSocketList = function(cppSocket)
  local oldSocketList = Module.WeaponAssembly:GetSceneViewData():GetCurGunSocketList()
  for index, value in pairs(oldSocketList) do
    if value and cppSocket and value.SocketId == cppSocket.SocketId and value.SocketName == cppSocket.SocketName and value.PartIndex == cppSocket.ParentPartIndex then
      return value
    end
  end
  return nil
end

-- Original source @AssemblySceneLogic.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:WeaponDesc_to_PropInfo]
AssemblySceneLogic.WeaponDesc_to_PropInfo = function()
  return WeaponAssemblyTool.Desc_To_PropInfo(Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().Desc)
end

-- Original source @AssemblySceneLogic.lua, lines 316-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:TouchToPartNode]
AssemblySceneLogic.TouchToPartNode = function(touchLocation)
  local partIndex = UWeaponAssemblerUtil.TouchToPartNodeIndex(touchLocation)
  if partIndex <= 0 or partIndex >= Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().NodeTree.AllNodes:Num() then
    return nil
  end
  return Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().NodeTree.AllNodes:Get(partIndex)
end

-- Original source @AssemblySceneLogic.lua, lines 325-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.AssemblySceneLogic][string:TouchToSocketInfo]
AssemblySceneLogic.TouchToSocketInfo = function(touchLocation)
  local partNode = AssemblySceneLogic.TouchToPartNode(touchLocation)
  if partNode ~= nil then
    local parentPartNode = Module.WeaponAssembly:GetSceneViewData():GetSceneWeaponActor().NodeTree.AllNodes:Get(partNode.ParentIndex)
    local parentSocket = parentPartNode.AllSocketList:Get(partNode.ParentSocketIndex)
    local socketInfo = AssemblySceneLogic.FindExistSocketFromCurSocketList(parentSocket)
    return socketInfo
  end
  return nil
end

return AssemblySceneLogic
