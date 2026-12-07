-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.CollectionRoomModule
-- Debug sources: @CollectionRoomModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomModule = {}

-- Original source @CollectionRoomModule.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnInitModule]
CollectionRoomModule.OnInitModule = function(self)
end

-- Original source @CollectionRoomModule.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnDestroyModule]
CollectionRoomModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CollectionRoomModule.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnGameFlowChangeEnter]
CollectionRoomModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  CollectionRoomLogic._OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @CollectionRoomModule.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnGameFlowChangeLeave]
CollectionRoomModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  CollectionRoomLogic._OnGameFlowChangeLeave(gameFlowType)
end

-- Original source @CollectionRoomModule.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnSubStageChangeEnter]
CollectionRoomModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    CollectionRoomLogic._OnSubStageChangeEnter(curSubStageType)
  end
end

-- Original source @CollectionRoomModule.lua, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnSubStageChangeLeave]
CollectionRoomModule.OnSubStageChangeLeave = function(self, preSubStageType)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    CollectionRoomLogic._OnSubStageChangeLeave(preSubStageType)
  end
end

-- Original source @CollectionRoomModule.lua, lines 70-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnLoadingLogin2Frontend]
CollectionRoomModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("CollectionRoomModule.OnLoadingLogin2Frontend", gameFlowType)
  UInventoryDataCenter.Get(GetWorld()):ClearItemInfo()
end

-- Original source @CollectionRoomModule.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnLoadingGame2Frontend]
CollectionRoomModule.OnLoadingGame2Frontend = function(self, gameFlowType)
end

-- Original source @CollectionRoomModule.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:OnLoadingFrontend2Game]
CollectionRoomModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  loginfo("CollectionRoomModule.OnLoadingFrontend2Game", gameFlowType)
  CollectionRoomLogic.LeaveCollectionRoom(nil, true)
  CollectionRoomLogic._StopCollectionRoomProcess("LoadingFrontend2Game")
  CollectionRoomLogic._SetIsInCollectionRoom(false)
  UInventoryDataCenter.Get(GetWorld()):ClearItemInfo()
  self.Field:ResetField()
end

-- Original source @CollectionRoomModule.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:ShowMainPanel]
CollectionRoomModule.ShowMainPanel = function(self, pageId, enterMethod, floor)
  CollectionRoomLogic.ShowMainPanel(pageId, enterMethod, floor)
end

-- Original source @CollectionRoomModule.lua, lines 96-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:EnterCollectionRoom]
CollectionRoomModule.EnterCollectionRoom = function(self, enterFrom, floor)
  if enterFrom == ECollectionRoomEnterFrom.Interactor then
    if self.Field.bLockEnterSceneBtnClick then
      logerror("CollectionRoomModule:EnterCollectionRoom bLockEnterSceneBtnClick=true")
      return
    end
    Module.IrisSafeHouse:LockOrUnLockLeave3DSafeHouseBtnClick(true)
  end
  CollectionRoomLogic.EnterCollectionRoom(enterFrom, floor)
end

-- Original source @CollectionRoomModule.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:LeaveCollectionRoom]
CollectionRoomModule.LeaveCollectionRoom = function(self, leaveFrom)
  CollectionRoomLogic.LeaveCollectionRoom(leaveFrom)
end

-- Original source @CollectionRoomModule.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:ShowWeaponRackPanel]
CollectionRoomModule.ShowWeaponRackPanel = function(self)
  CollectionRoomLogic.ShowWeaponRackPanel()
end

-- Original source @CollectionRoomModule.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:WithdrawShowCabinet]
CollectionRoomModule.WithdrawShowCabinet = function(self, cabinetId, gridId, itemLocation, cabinetInfo)
  CollectionRoomLogic.WithdrawShowCabinet(cabinetId, gridId, itemLocation, cabinetInfo)
end

-- Original source @CollectionRoomModule.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:IsInCollectionRoomSubStage]
CollectionRoomModule.IsInCollectionRoomSubStage = function(self)
  return Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.CollectionRoom
end

-- Original source @CollectionRoomModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:DoPlaceItemToCabinet]
CollectionRoomModule.DoPlaceItemToCabinet = function(self, itemStruct)
  CollectionRoomLogic.DoPlaceItemToCabinet(itemStruct)
end

-- Original source @CollectionRoomModule.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:UnShelveDIYCabinet]
CollectionRoomModule.UnShelveDIYCabinet = function(self, itemStruct, targetSlot)
  CollectionRoomLogic.UnShelveDIYCabinet(itemStruct, targetSlot)
end

-- Original source @CollectionRoomModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:AddPickupTimes]
CollectionRoomModule.AddPickupTimes = function(self, delta)
  self.Field.pickupTimes = self.Field.pickupTimes + delta
end

-- Original source @CollectionRoomModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:GetCollectionRoomTotalValue]
CollectionRoomModule.GetCollectionRoomTotalValue = function(self)
  return CollectionRoomLogic.GetCollectionRoomTotalValue()
end

-- Original source @CollectionRoomModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:GetLinkSubStageCollectionRoomUIName2IDs]
CollectionRoomModule.GetLinkSubStageCollectionRoomUIName2IDs = function(self)
  return self.Config and self.Config.LinkSubStageCollectionRoomUIName2IDs or nil
end

-- Original source @CollectionRoomModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:GetIsInCollectionRoom]
CollectionRoomModule.GetIsInCollectionRoom = function(self)
  return Module.CollectionRoom.Field.mainPanel
end

-- Original source @CollectionRoomModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:CheckCabinetCanPutInItem]
CollectionRoomModule.CheckCabinetCanPutInItem = function(self, item, cabinetInfo)
  return CollectionRoomLogic.CheckCabinetCanPutInItem(item, cabinetInfo)
end

-- Original source @CollectionRoomModule.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:ShowPlaceDIYFaildTip]
CollectionRoomModule.ShowPlaceDIYFaildTip = function(self, faildReason)
  return CollectionRoomLogic.ShowPlaceDIYFaildTip(faildReason)
end

-- Original source @CollectionRoomModule.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:GetDIYCurCabinetInfo]
CollectionRoomModule.GetDIYCurCabinetInfo = function(self)
  return CollectionRoomField:GetCurCabinetInfo()
end

-- Original source @CollectionRoomModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:SetCurCabinetInfo]
CollectionRoomModule.SetCurCabinetInfo = function(self, curCabinetInfo)
  return CollectionRoomField:SetCurCabinetInfo(curCabinetInfo)
end

-- Original source @CollectionRoomModule.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:IsDisplayByItemId]
CollectionRoomModule.IsDisplayByItemId = function(self, itemID)
  return CollectionRoomLogic.IsDisplayByItemId(itemID)
end

-- Original source @CollectionRoomModule.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:LockOrUnLockEnterSceneBtnClick]
CollectionRoomModule.LockOrUnLockEnterSceneBtnClick = function(self, bLock)
  self.Field:LockOrUnLockEnterSceneBtnClick(bLock)
end

-- Original source @CollectionRoomModule.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:LockOrUnLockBtnClick]
CollectionRoomModule.LockOrUnLockBtnClick = function(self, bLock)
  self.Field:LockOrUnLockBtnClick(bLock)
end

-- Original source @CollectionRoomModule.lua, lines 175-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:IsShowWeaponRackItemDetailData]
CollectionRoomModule.IsShowWeaponRackItemDetailData = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() or ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    if not Server.CollectionRoomServer:IsCabinetUnlocked(EShowCabinetType.WeaponRack) then
      return false
    end
    local curStackUIId = Facade.UIManager:GetCurrentStackUIId()
    if curStackUIId == UIName2ID.WarehouseMain or curStackUIId == UIName2ID.CollectionRoomWeaponRackPanel or curStackUIId == UIName2ID.GunsmithMainUI or curStackUIId == UIName2ID.RoleInfoMainPanelSelf or curStackUIId == UIName2ID.RoleInfoMainPanel or curStackUIId == UIName2ID.EvacuatePrivateTrophyInfoView or curStackUIId == UIName2ID.EvacuatePrivateTrophyInfoViewHD or curStackUIId == UIName2ID.BaseMailView or curStackUIId == UIName2ID.AssemblySelectionMain or curStackUIId == UIName2ID.AssemblySelectionMPMain or ItemOperaTool.bIsInCollectionRoom then
      return true
    end
    return false
  else
    local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
    return isvalid(playerState) and playerState.bWeaponRackUnlocked
  end
end

-- Original source @CollectionRoomModule.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:SetRackDepositIsVisible]
CollectionRoomModule.SetRackDepositIsVisible = function(self, bVisible)
  self.Field:SetRackDepositIsVisible(bVisible)
end

-- Original source @CollectionRoomModule.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:GetRackDepositIsVisible]
CollectionRoomModule.GetRackDepositIsVisible = function(self)
  return self.Field:GetRackDepositIsVisible()
end

-- Original source @CollectionRoomModule.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:SpawnLimitedPickupActorAlwaysVisible]
CollectionRoomModule.SpawnLimitedPickupActorAlwaysVisible = function(self, gridId, itemID)
  CollectionRoomLogic.SpawnLimitedPickupActorAlwaysVisible(gridId, itemID)
end

-- Original source @CollectionRoomModule.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.CollectionRoomModule][string:StopProcedure]
CollectionRoomModule.StopProcedure = function(self, procedureType)
  CollectionRoomLogic._StopProcedure(procedureType)
end

return CollectionRoomModule
