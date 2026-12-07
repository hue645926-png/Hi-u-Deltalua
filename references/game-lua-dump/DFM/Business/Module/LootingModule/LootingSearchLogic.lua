-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingSearchLogic
-- Debug sources: @LootingSearchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingSearchLogic = {}

-- Original source @LootingSearchLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupOperationBegin].<upvalue:getField>
LootingSearchLogic.OnPickupOperationBegin = function()
  return Module.Looting.Field
end

-- Original source @LootingSearchLogic.lua, lines 28-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:BindLuaEvents]
LootingSearchLogic.BindLuaEvents = function()
  local gameInst = GetGameInstance()
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupOperationBegin:Add(LootingSearchLogic.OnPickupOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupBoxOperationBegin:Add(LootingSearchLogic.OnPickupBoxOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupContainerOperationBegin:Add(LootingSearchLogic.OnPickupContainerOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupDeadBodyOperationBegin:Add(LootingSearchLogic.OnDeadbodyOperationBegin)
end

-- Original source @LootingSearchLogic.lua, lines 45-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:UnBindLuaEvents]
LootingSearchLogic.UnBindLuaEvents = function()
  local gameInst = GetGameInstance()
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupOperationBegin:Remove(LootingSearchLogic.OnPickupOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupBoxOperationBegin:Remove(LootingSearchLogic.OnPickupBoxOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupContainerOperationBegin:Remove(LootingSearchLogic.OnPickupContainerOperationBegin)
  UDFMGameplayGlobalDelegates.Get(gameInst).OnGamePickupDeadBodyOperationBegin:Remove(LootingSearchLogic.OnDeadbodyOperationBegin)
end

-- Original source @LootingSearchLogic.lua, lines 63-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupOperationBegin].<upvalue:tryAutoEquipPVEWeapon>
LootingSearchLogic.OnPickupOperationBegin__L63_82 = function(pickups)
  local pveWps = {}
  local newItemDatas = Server.LootingServer:InitNearbyPickupData(pickups)
  local bEquiped = false
  if isvalid(newItemDatas) then
    for index = 1, #pickups do
      local ItemData = newItemDatas[index]
      if ItemData and ItemData:IsPVEWeapon() then
        if not bEquiped then
          bEquiped = true
          Server.LootingServer:EquipPveWeapon(newItemDatas[index])
        end
        table.insert(pveWps, index)
      end
    end
    for idx = #pveWps, 1, -1 do
      pickups:Remove(pveWps[idx] - 1)
    end
  end
end

-- Original source @LootingSearchLogic.lua, lines 84-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupOperationBeginForUnknownPickup]
LootingSearchLogic.OnPickupOperationBeginForUnknownPickup = function(pickup)
  local playerInvMgr = Server.LootingServer:GetCharacterInventoryMgr()
  if not isvalid(playerInvMgr) then
    return
  end
  local itemMoveCmd = ItemMoveCmd:NewIns()
  itemMoveCmd.bIsForUnknownPickup = true
  Server.LootingServer:AddMoveCmdCache(itemMoveCmd)
  local cppMoveCmd = FItemMoveCmd()
  cppMoveCmd.CmdGid = itemMoveCmd.gid
  Server.LootingServer.lastSendCmdGid = itemMoveCmd.gid
  cppMoveCmd.SourcePos = ESlotType.NearbyPickups
  cppMoveCmd.SourceLootObj = pickup
  cppMoveCmd.TargetLootObjs = {playerInvMgr}
  local character = Facade.GameFlowManager:GetCharacter()
  local interatorComponent = character and character.InteractorComponent
  if interatorComponent then
    local originPos, originForward, bHitInteractor = interatorComponent:Get1PInteractOrginPosAndForwardForDSByLSI(cppMoveCmd.SourceLootObj, FVector.ZeroVector, FVector.ZeroVector, false)
    cppMoveCmd.OriginPos1P = originPos
    cppMoveCmd.OriginForward1P = originForward
    cppMoveCmd.bHitInteractor1P = bHitInteractor
  end
  logerror("LootingSearchLogic.OnPickupOperationBeginForUnknownPickup", pickup, itemMoveCmd.gid)
  playerInvMgr:ClientSendItemMoveCmd(cppMoveCmd, true)
end

-- Original source @LootingSearchLogic.lua, lines 111-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupOperationBegin]
LootingSearchLogic.OnPickupOperationBegin__L111_195 = function(pickups)
  logerror("OnPickupOperationBegin pickups num =", #pickups)
  if ItemOperaTool.bIsInCollectionRoom and getField().allowPickupTime ~= nil and TimeUtil.GetCurrentTimeMillis() < getField().allowPickupTime then
    return
  end
  if not LootingLogic.CheckLootStateValid() then
    return
  end
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.InteractionBtnClick)
  if InGameController:Get():IsRaid() then
    tryAutoEquipPVEWeapon(pickups)
  end
  local pickupsArr = {}
  local unknownPickupArr = {}
  for i = 1, #pickups do
    if isvalid(pickups[i]) then
      local id = UItemIDUtil.ToUint64(pickups[i]:GetPickupItemInfo().ItemId)
      if 0 < id then
        table.insert(pickupsArr, pickups[i])
      else
        table.insert(unknownPickupArr, pickups[i])
      end
    end
  end
  local num = #pickupsArr
  local unknownNum = #unknownPickupArr
  if 0 < unknownNum then
    logerror("LootingSearchLogic.OnPickupOperationBegin unknown pickups num =", unknownNum)
  end
  if num == 0 then
    if unknownNum ~= 1 then
      return
    end
    LootingSearchLogic.OnPickupOperationBeginForUnknownPickup(unknownPickupArr[1])
    return
  end
  if num == 1 then
    local newItemDatas = Server.LootingServer:InitNearbyPickupData(pickupsArr)
    local targetItem = newItemDatas[1]
    if not targetItem then
      return
    end
    if targetItem.gid then
      local nowTime = TimeUtil.GetCurrentTimeMillis()
      local itemLastPickupTime = getField().gid2LastPickupTime[targetItem.gid]
      if itemLastPickupTime and nowTime - itemLastPickupTime < 0.3 then
        loginfo("LootingSearchLogic.OnPickupOperationBegin too frequent Pickup", targetItem.name, targetItem.gid, itemLastPickupTime, nowTime)
        return
      end
      getField().gid2LastPickupTime[targetItem.gid] = nowTime
    end
    local result = LootingOperaLogic.AutoProcessItem_Loot(targetItem, false)
    if result then
      return
    else
      Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootingFail_NeedManageYourSpace)
      local pickup = pickupsArr[1]
      if pickup.IsEquipContainerEmpty and not pickup:IsEquipContainerEmpty() then
        return
      else
      end
    end
  end
  LootingLogic.OpenPickupPanel(pickupsArr, EGamePickupType.NearbyPickups)
end

-- Original source @LootingSearchLogic.lua, lines 197-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupBoxOperationBegin]
LootingSearchLogic.OnPickupBoxOperationBegin = function(box)
  logerror("OnPickupBoxOperationBegin", box)
  LootingLogic.OpenPickupPanel({box}, EGamePickupType.SceneBox)
end

-- Original source @LootingSearchLogic.lua, lines 203-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnPickupContainerOperationBegin]
LootingSearchLogic.OnPickupContainerOperationBegin = function(container)
  logerror("OnPickupContainerOperationBegin", container)
  LootingLogic.OpenPickupPanel({container}, EGamePickupType.DropContainer)
end

-- Original source @LootingSearchLogic.lua, lines 209-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingSearchLogic][string:OnDeadbodyOperationBegin]
LootingSearchLogic.OnDeadbodyOperationBegin = function(deadbody)
  logerror("OnDeadbodyOperationBegin", deadbody)
  LootingLogic.OpenPickupPanel({deadbody}, EGamePickupType.NearbyDeadBody)
end

return LootingSearchLogic
