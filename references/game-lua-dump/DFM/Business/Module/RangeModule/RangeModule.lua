-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.RangeModule
-- Debug sources: @RangeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeModule = {}

-- Original source @RangeModule.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:_OnMatchStateChanged].<upvalue:log>
RangeModule.OnMatchStateChanged = function(...)
  loginfo("RangeModule", ...)
end

-- Original source @RangeModule.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:Ctor]
RangeModule.Ctor = function(self)
end

-- Original source @RangeModule.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnInitModule]
RangeModule.OnInitModule = function(self)
  self:AddLuaEvent(Server.MatchServer.Events.evtMatchStateChanged, self._OnMatchStateChanged, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnPakDownloadResult, self)
end

-- Original source @RangeModule.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnDestroyModule]
RangeModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @RangeModule.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnGameFlowChangeEnter]
RangeModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  RangeLogic.OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @RangeModule.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnGameFlowChangeLeave]
RangeModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  RangeLogic.OnGameFlowChangeLeave(gameFlowType)
end

-- Original source @RangeModule.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnSubStageChangeEnter]
RangeModule.OnSubStageChangeEnter = function(self, curSubStageType)
  RangeLogic.OnSubStageChangeEnter(curSubStageType)
end

-- Original source @RangeModule.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnSubStageChangeLeave]
RangeModule.OnSubStageChangeLeave = function(self, preSubStageType)
  RangeLogic.OnSubStageChangeLeave(preSubStageType)
end

-- Original source @RangeModule.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:_OnMatchStateChanged]
RangeModule.OnMatchStateChanged__L54_59 = function(self, state)
  if Server.MatchServer:GetIsMatching() or Server.MatchServer:GetIsWaitForGotoGame() then
    log("_OnMatchStateChanged CheckLeaveRange on match state changed.")
    RangeLogic.CheckLeaveRange(true)
  end
end

-- Original source @RangeModule.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:_OnPakDownloadResult]
RangeModule.OnPakDownloadResult = function(self, moduleName, bSuccess)
  RangeLogic.OnPakDownloadResult(moduleName, bSuccess)
end

-- Original source @RangeModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnLoadingLogin2Frontend]
RangeModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  RangeLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @RangeModule.lua, lines 80-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:OnLoadingFrontend2Game]
RangeModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @RangeModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:EnterRange]
RangeModule.EnterRange = function(self, bFromStackUI, weaponProp, selectHeroId)
  RangeLogic.EnterRange(bFromStackUI, weaponProp, selectHeroId)
end

-- Original source @RangeModule.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:LeaveRange]
RangeModule.LeaveRange = function(self, bNormalExit)
  RangeLogic.LeaveRange(bNormalExit)
end

-- Original source @RangeModule.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:EnterGunsmith]
RangeModule.EnterGunsmith = function(self)
  RangeLogic.EnterGunsmith()
end

-- Original source @RangeModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:ShowRangeTargetManageViewByIndex]
RangeModule.ShowRangeTargetManageViewByIndex = function(self, index)
  RangeTargetLogic.ShowRangeTargetManageViewByIndex(index)
end

-- Original source @RangeModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:SetAmmoForWeapon]
RangeModule.SetAmmoForWeapon = function(self, ammoId, weaponSlotType)
  return RangeEquipLogic.SetAmmoForWeapon(ammoId, weaponSlotType)
end

-- Original source @RangeModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:SetWeapon]
RangeModule.SetWeapon = function(self, weapon, weaponSlotType)
  return RangeEquipLogic.SetWeapon(weapon, weaponSlotType)
end

-- Original source @RangeModule.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:SwitchMainWeapons]
RangeModule.SwitchMainWeapons = function(self)
  return RangeEquipLogic.SwitchMainWeapons()
end

-- Original source @RangeModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:SwitchWeapons]
RangeModule.SwitchWeapons = function(self, leftSlotType, rightSlotType)
  return RangeEquipLogic.SwitchWeapons(leftSlotType, rightSlotType)
end

-- Original source @RangeModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:GetAllAvailableWeapons]
RangeModule.GetAllAvailableWeapons = function(self)
  return RangeEquipLogic.GetAllAvailableWeapons()
end

-- Original source @RangeModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:AddAssembleWeapon]
RangeModule.AddAssembleWeapon = function(self, gid, propInfo)
  return RangeEquipLogic.AddAssembleWeapon(gid, propInfo)
end

-- Original source @RangeModule.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:MarkWeaponDirty]
RangeModule.MarkWeaponDirty = function(self)
  RangeEquipLogic.MarkWeaponDirty()
end

-- Original source @RangeModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:IsRangePlayerSlot]
RangeModule.IsRangePlayerSlot = function(self, slotGroup)
  return slotGroup == RangeConfig.RangeReferenceSlotGroup or slotGroup == RangeConfig.RangeReferenceMPSlotGroup or slotGroup == RangeConfig.RangeChallengeReferenceSlotGroup
end

-- Original source @RangeModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:IsRangeRTSlot]
RangeModule.IsRangeRTSlot = function(self, slotGroup)
  return slotGroup == RangeConfig.RangeReferenceRTSlotGroup
end

-- Original source @RangeModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:IsRangeSlot]
RangeModule.IsRangeSlot = function(self, slotGroup)
  return self:IsRangePlayerSlot(slotGroup) or self:IsRangeRTSlot(slotGroup)
end

-- Original source @RangeModule.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:GetRangeSlotGroup]
RangeModule.GetRangeSlotGroup = function(self)
  return RangeEquipLogic.GetRangeSlotGroup()
end

-- Original source @RangeModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:ShowRangeEquipView]
RangeModule.ShowRangeEquipView = function(self)
  RangeEquipLogic.ShowRangeEquipProcess()
end

-- Original source @RangeModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:GetAmmoListForWeapon]
RangeModule.GetAmmoListForWeapon = function(self, weaponId)
  return RangeEquipLogic.GetAmmoListForWeapon(weaponId)
end

-- Original source @RangeModule.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:IsShowRangeTargetAvatar]
RangeModule.IsShowRangeTargetAvatar = function(self)
  return Module.Range.Field:GetShowRangeTargetAvatar()
end

-- Original source @RangeModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeModule][string:GetRangeLoadState]
RangeModule.GetRangeLoadState = function(self)
  return RangeLogic.loadState
end

return RangeModule
