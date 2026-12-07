-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic
-- Debug sources: @BaseSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BaseSettingLogic = {}

-- Original source @BaseSettingLogic.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAimAssist]
BaseSettingLogic.ProcessAimAssist = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bIsAimAssistOpen = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAimMagnify]
BaseSettingLogic.ProcessAimMagnify = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting:SetScopeUseRT(bIsOpen)
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAimMagnifyAssist]
BaseSettingLogic.ProcessAimMagnifyAssist = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bSceneFOVCalcOpenCameraFOV = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessInventory]
BaseSettingLogic.ProcessInventory = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bIsInventoryAutoOrganize = bIsOpen
    clientBaseSetting:SaveDataConfig()
    Module.Inventory:SwitchAutoSortMode(bIsOpen)
  end
end

-- Original source @BaseSettingLogic.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuicklySwitchWeapon]
BaseSettingLogic.ProcessQuicklySwitchWeapon = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.OpenQuicklySwitchButton = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcesslutterOption]
BaseSettingLogic.ProcesslutterOption = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.OpenFlutter = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 62-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:Onreset]
BaseSettingLogic.Onreset = function()
  if clientBaseSetting then
    local bIsOpen = clientBaseSetting.bIsInventoryAutoOrganize
    Module.Inventory:SwitchAutoSortMode(bIsOpen)
    bIsOpen = clientBaseSetting.bIsAuctionAutoOrganize
    Module.Auction:SwitchAutoSortMode(bIsOpen)
  end
end

-- Original source @BaseSettingLogic.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFireOnQuickScopeOpen]
BaseSettingLogic.ProcessFireOnQuickScopeOpen = function(bIsOpen)
  if clientBaseSetting and clientBaseSetting.bCanFireOnQuickScopeOpen ~= bIsOpen then
    clientBaseSetting.bCanFireOnQuickScopeOpen = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 78-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessShotGunFireMode]
BaseSettingLogic.ProcessShotGunFireMode = function(fireMode)
  if clientBaseSetting and clientBaseSetting.ShotGunFireMode ~= fireMode then
    clientBaseSetting.ShotGunFireMode = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessSRFireMode]
BaseSettingLogic.ProcessSRFireMode = function(fireMode)
  if clientBaseSetting and clientBaseSetting.SRFireMode ~= fireMode then
    clientBaseSetting.SRFireMode = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 93-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessompoundBowFireMode]
BaseSettingLogic.ProcessompoundBowFireMode = function(fireMode)
  if clientBaseSetting then
    clientBaseSetting.CompoundBowFireMode = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 100-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAbilityItemFireMode]
BaseSettingLogic.ProcessAbilityItemFireMode = function(fireMode)
  if clientBaseSetting then
    clientBaseSetting.AbilityItemFireMode = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessScopeOpenMode]
BaseSettingLogic.ProcessScopeOpenMode = function(scopeOpenMode)
  if clientBaseSetting then
    clientBaseSetting.ScopeOpenMode = scopeOpenMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessReloadBreakMirror]
BaseSettingLogic.ProcessReloadBreakMirror = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bReloadBreakMirror = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 121-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessHoldRunBreakMirror_Sol]
BaseSettingLogic.ProcessHoldRunBreakMirror_Sol = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bCanSprintBreakZoom = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessHoldRunBreakMirror_MP]
BaseSettingLogic.ProcessHoldRunBreakMirror_MP = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bCanSprintBreakZoomMP = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessSprintBreakUsingItem]
BaseSettingLogic.ProcessSprintBreakUsingItem = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bCanSprintBreakUsingItem = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoReleaseDebuff]
BaseSettingLogic.ProcessAutoReleaseDebuff = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bAutoCancel = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 149-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessRepairMerge]
BaseSettingLogic.ProcessRepairMerge = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bRepairMerge = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessCompleteArmorFirst]
BaseSettingLogic.ProcessCompleteArmorFirst = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bCompleteArmorFirst = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoFire]
BaseSettingLogic.ProcessAutoFire = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bEnableAutoFire = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 170-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoHoldBreath]
BaseSettingLogic.ProcessAutoHoldBreath = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bAutoHoldBreathOnZoom = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 177-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoDropGrenade]
BaseSettingLogic.ProcessAutoDropGrenade = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bAutoDropGrenade = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 184-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessThrowMode]
BaseSettingLogic.ProcessThrowMode = function(index, throwMode)
  if clientBaseSetting then
    if index == 1 then
      clientBaseSetting.SkillWeaponThrowMode_support = throwMode
    elseif index == 2 then
      clientBaseSetting.SkillWeaponThrowMode_active = throwMode
    else
      clientBaseSetting.SkillWeaponThrowMode_BattleField = throwMode
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 197-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessSRInstantFire]
BaseSettingLogic.ProcessSRInstantFire = function(bOpen)
  if clientBaseSetting then
    clientBaseSetting.bSRInstantFire = bOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 204-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpen]
BaseSettingLogic.ProcessQuickScopeOpen = function(quickScopeOpenMode)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeOpen = quickScopeOpenMode
    else
      clientBaseSetting.QuickScopeOpen_Overseas = quickScopeOpenMode
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 221-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:SetQuickScopeOpenModeForAll]
BaseSettingLogic.SetQuickScopeOpenModeForAll = function(bIsAllOpen)
  if clientBaseSetting then
    for weaponItemType, _ in pairs(clientBaseSetting.QuickScopeOpenMap) do
      clientBaseSetting.QuickScopeOpenMap:Add(weaponItemType, bIsAllOpen)
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 230-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpenMap]
BaseSettingLogic.ProcessQuickScopeOpenMap = function(gunType, bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.QuickScopeOpenMap:Add(gunType, bIsOpen)
    loginfo("Set QuickScopeOpenMap[", gunType, "] to ", clientBaseSetting.QuickScopeOpenMap:Get(gunType))
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 241-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpenAbilityItem]
BaseSettingLogic.ProcessQuickScopeOpenAbilityItem = function(bIsOpen)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeOpenAbilityItem = bIsOpen
    else
      clientBaseSetting.QuickScopeOpenAbilityItem_Overseas = bIsOpen
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 253-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFixedWeaponQuickScope]
BaseSettingLogic.ProcessFixedWeaponQuickScope = function(bIsOpen)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeOpenFixedWeapon = bIsOpen
    else
      clientBaseSetting.QuickScopeOpenFixedWeapon_Overseas = bIsOpen
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 264-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFPPViewRange]
BaseSettingLogic.ProcessFPPViewRange = function(value)
  if clientBaseSetting then
    clientBaseSetting.FPPViewRange = math.ceil(value)
    clientBaseSetting:SaveDataConfig()
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VT.DefaultFOVTan " .. math.tan(value / 360.0 * math.pi))
  end
end

-- Original source @BaseSettingLogic.lua, lines 272-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:InitFPPViewRange]
BaseSettingLogic.InitFPPViewRange = function()
  if clientBaseSetting then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VT.DefaultFOVTan " .. math.tan(clientBaseSetting.FPPViewRange / 360.0 * math.pi))
  end
end

-- Original source @BaseSettingLogic.lua, lines 278-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessTPPViewRange]
BaseSettingLogic.ProcessTPPViewRange = function(value)
  if clientBaseSetting then
    clientBaseSetting.TPPViewRange = math.ceil(value)
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 285-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessCanSwitchXPP]
BaseSettingLogic.ProcessCanSwitchXPP = function(bOpen)
  if clientBaseSetting then
    clientBaseSetting.bCanSwitchXPP = bOpen
    clientBaseSetting:SaveDataConfig()
    clientBaseSetting:Lua_CameraModeChangeBroadcast()
  end
end

-- Original source @BaseSettingLogic.lua, lines 294-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFireBreakReload]
BaseSettingLogic.ProcessFireBreakReload = function(mode)
  if clientBaseSetting then
    clientBaseSetting.FireBreakReload = mode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 302-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessObstacleCrossing]
BaseSettingLogic.ProcessObstacleCrossing = function(mode)
  if clientBaseSetting then
    clientBaseSetting.AutoCrossMode = mode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 311-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessRunBreakReload]
BaseSettingLogic.ProcessRunBreakReload = function(isOpen)
  if clientBaseSetting then
    clientBaseSetting.bRunBreakReload = isOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 319-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessMixedLoading]
BaseSettingLogic.ProcessMixedLoading = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bMixedLoading = bIsOpen
    DFMSystemSettingHelper:MixLoadingChange()
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 329-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessReloadOption]
BaseSettingLogic.ProcessReloadOption = function(bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.bReloadOption = bIsOpen
    if DFMSystemSettingHelper.ReloadOptionSettingChangeBroadcast then
      DFMSystemSettingHelper:ReloadOptionSettingChangeBroadcast()
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 341-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpen_MP]
BaseSettingLogic.ProcessQuickScopeOpen_MP = function(quickScopeOpenMode)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeopen_MP = quickScopeOpenMode
    else
      clientBaseSetting.QuickScopeopen_MP_Overseas = quickScopeOpenMode
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 357-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpenMap_MP]
BaseSettingLogic.ProcessQuickScopeOpenMap_MP = function(gunType, bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.QuickScopeOpenMap_MP:Add(gunType, bIsOpen)
    loginfo("Set QuickScopeOpenMap[", gunType, "] to ", clientBaseSetting.QuickScopeOpenMap_MP:Get(gunType))
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 366-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessScopeBreathMode]
BaseSettingLogic.ProcessScopeBreathMode = function(scopeBreathMode)
  if clientBaseSetting then
    clientBaseSetting.ScopeBreathMode_SOL = scopeBreathMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 373-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessScopeBreathMode_MP]
BaseSettingLogic.ProcessScopeBreathMode_MP = function(scopeBreathMode)
  if clientBaseSetting then
    clientBaseSetting.ScopeBreathMode_MP = scopeBreathMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 380-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoBreathOpenMap]
BaseSettingLogic.ProcessAutoBreathOpenMap = function(gunType, bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.AutoHoldBreathOnZoomOpenMap:Add(gunType, bIsOpen)
    loginfo("Set AutoHoldBreathOnZoomOpenMap[", gunType, "] to ", clientBaseSetting.AutoHoldBreathOnZoomOpenMap:Get(gunType))
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 388-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessAutoBreathOpenMap_MP]
BaseSettingLogic.ProcessAutoBreathOpenMap_MP = function(gunType, bIsOpen)
  if clientBaseSetting then
    clientBaseSetting.AutoHoldBreathOnZoomOpenMap_MP:Add(gunType, bIsOpen)
    loginfo("Set AutoHoldBreathOnZoomOpenMap_MP[", gunType, "] to ", clientBaseSetting.AutoHoldBreathOnZoomOpenMap_MP:Get(gunType))
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 396-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFireOnQuickScopeOpen_MP]
BaseSettingLogic.ProcessFireOnQuickScopeOpen_MP = function(bIsOpen)
  if clientBaseSetting and clientBaseSetting.bCanFireOnQuickScopeOpen_MP ~= bIsOpen then
    clientBaseSetting.bCanFireOnQuickScopeOpen_MP = bIsOpen
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 403-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessShotGunFireMode_MP]
BaseSettingLogic.ProcessShotGunFireMode_MP = function(fireMode)
  if clientBaseSetting and clientBaseSetting.ShotGunFireMode_MP ~= fireMode then
    clientBaseSetting.ShotGunFireMode_MP = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 411-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessSRFireMode_MP]
BaseSettingLogic.ProcessSRFireMode_MP = function(fireMode)
  if clientBaseSetting and clientBaseSetting.SRFireMode_MP ~= fireMode then
    clientBaseSetting.SRFireMode_MP = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 418-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessompoundBowFireMode_MP]
BaseSettingLogic.ProcessompoundBowFireMode_MP = function(fireMode)
  if clientBaseSetting and clientBaseSetting.CompoundBowFireMode_MP ~= fireMode then
    clientBaseSetting.CompoundBowFireMode_MP = fireMode
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 427-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessQuickScopeOpenAbilityItem_MP]
BaseSettingLogic.ProcessQuickScopeOpenAbilityItem_MP = function(bIsOpen)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeOpenAbilityItem_MP = bIsOpen
    else
      clientBaseSetting.QuickScopeOpenAbilityItem_MP_Overseas = bIsOpen
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 438-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessFixedWeaponQuickScope_MP]
BaseSettingLogic.ProcessFixedWeaponQuickScope_MP = function(bIsOpen)
  if clientBaseSetting then
    if UGameplayBlueprintHelper.IsRegionCN() then
      clientBaseSetting.QuickScopeOpenFixedWeapon_MP = bIsOpen
    else
      clientBaseSetting.QuickScopeOpenFixedWeapon_MP_Overseas = bIsOpen
    end
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 451-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:GetMarkingItems]
BaseSettingLogic.GetMarkingItems = function()
  local GameSettings
  if IsHD() then
    GameSettings = import("ClientGameSettingHD").Get()
  else
    GameSettings = import("ClientBaseSetting").Get()
  end
  if GameSettings and GameSettings.SOLMarkingRouletteUseItem then
    if GameSettings.SOLMarkingRouletteUseItem == ERoletteItemNums.FourNum then
      return GameSettings.SOLMarkingItemsFour
    end
    if GameSettings.SOLMarkingRouletteUseItem == ERoletteItemNums.EightNum then
      return GameSettings.SOLMarkingItems
    end
  end
end

-- Original source @BaseSettingLogic.lua, lines 468-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:GetMarkingItemNum]
BaseSettingLogic.GetMarkingItemNum = function()
  local GameSettings
  if IsHD() then
    GameSettings = import("ClientGameSettingHD").Get()
  else
    GameSettings = import("ClientBaseSetting").Get()
  end
  if GameSettings and GameSettings.SOLMarkingRouletteUseItem then
    return GameSettings.SOLMarkingRouletteUseItem
  end
end

-- Original source @BaseSettingLogic.lua, lines 480-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:SetPlayerMarkRolette]
BaseSettingLogic.SetPlayerMarkRolette = function(index, value)
  if clientBaseSetting then
    clientBaseSetting:ChangeMarkItem(index - 1, value)
    Module.SystemSetting.Config.Event.evtSettingBtnClick:Invoke()
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 489-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ProcessMarkerNumber]
BaseSettingLogic.ProcessMarkerNumber = function(value)
  if clientBaseSetting then
    clientBaseSetting.SOLMarkingRouletteUseItem = value
    Module.SystemSetting.Config.Event.evtOnMarkRoletteNumChanged:Invoke(value)
    clientBaseSetting:SaveDataConfig()
  end
end

-- Original source @BaseSettingLogic.lua, lines 497-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.BaseSettingLogic][string:ResetMarkRouletteItem]
BaseSettingLogic.ResetMarkRouletteItem = function()
  if clientBaseSetting then
    clientBaseSetting:ResetChangeMarkItems()
    Module.SystemSetting.Config.Event.evtSettingBtnClick:Invoke()
    Module.SystemSetting.Config.Event.evtOnMarkRoletteChanged:Invoke()
    clientBaseSetting:SaveDataConfig()
  end
end

return BaseSettingLogic
