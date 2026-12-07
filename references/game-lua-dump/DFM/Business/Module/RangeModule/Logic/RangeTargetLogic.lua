-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeTargetLogic
-- Debug sources: @RangeTargetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeTargetLogic = {}

-- Original source @RangeTargetLogic.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:DestroyAllRangeTargets].<upvalue:log>
RangeTargetLogic.DestroyAllRangeTargets = function(...)
  loginfo("[RangeTargetLogic]", ...)
end

-- Original source @RangeTargetLogic.lua, lines 36-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:SpawnRangeTargets]
RangeTargetLogic.SpawnRangeTargets = function()
  local rangeData = Server.IrisSafeHouseServer.rangeDataCfg
  local oldRangeTargets = RangeTargetLogic.allRangeTargets
  RangeTargetLogic.healthRanges = rangeData.AllHealthRanges:AsTable()
  RangeTargetLogic.allRangeTargets = {}
  RangeTargetLogic.allRangeCars = {}
  RangeTargetLogic.allRTConfigs = {}
  local rtClass = rangeData.RangeTargetClass
  local rtLoc = rangeData.RangeTargetAttachLoc
  local rtRot = rangeData.RangeTargetAttachRot
  local attachBoneName = rangeData.RangeTargetAttachBoneName
  local tempHitResult = FHitResult()
  for index, rtConfig in ipairs(rangeData.AllNormalRangeTargetConfigs) do
    rtConfig = ULuautils.CopyStruct(rtConfig)
    table.insert(RangeTargetLogic.allRTConfigs, rtConfig)
    local rt
    local parent = rtConfig.RangeTargetParent
    if parent then
      table.insert(RangeTargetLogic.allRangeCars, parent)
      if not IsHD() then
        local spotLight = parent:GetComponentByClass(USpotLightComponent)
        if spotLight then
          spotLight:SetVisibility(false, false)
        end
      end
      local oldRT = oldRangeTargets[index]
      if isvalid(oldRT) then
        oldRT:K2_DestroyActor()
      end
      rt = GetWorld():SpawnActor(rtClass, RangeTargetLogic.tempSpawnLoc, RangeTargetLogic.tempSpawnRot)
      table.insert(RangeTargetLogic.allRangeTargets, rt)
      rt.Index = index
      rt.OnRangeTargetDead:Bind(RangeTargetLogic._OnRangeTargetDead)
      rt.OnRangeTargetReborn:Bind(RangeTargetLogic._OnRangeTargetReborn)
      local moveComp = rt:GetComponentByClass(UCharacterMovementComponent)
      moveComp:SetComponentTickEnabled(false)
      local attachComp = UGameplayBlueprintHelper.GetComponentByName(parent, USkeletalMeshComponent, "RangeCarSKM")
      rt:K2_AttachToComponent(attachComp, attachBoneName, EAttachmentRule.SnapToTarget, EAttachmentRule.SnapToTarget, EAttachmentRule.SnapToTarget, false)
      local capsuleComp = rt.CapsuleComponent
      capsuleComp:K2_SetRelativeLocation(rtLoc, false, tempHitResult, false)
      capsuleComp:K2_SetRelativeRotation(rtRot, false, tempHitResult, false)
      local previewComp = UGameplayBlueprintHelper.GetComponentByName(parent, USkeletalMeshComponent, "PreviewCharacterSKM")
      if previewComp then
        previewComp:SetHiddenInGame(false, false)
        previewComp:SetVisibility(false, false)
      end
    end
  end
end

-- Original source @RangeTargetLogic.lua, lines 108-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:InitRangeTargets]
RangeTargetLogic.InitRangeTargets = function()
  local rangeData = Server.IrisSafeHouseServer.rangeDataCfg
  local targetConfigs = rangeData.AllNormalRangeTargetConfigs
  for index, rtConfig in ipairs(targetConfigs) do
    rtConfig = ULuautils.CopyStruct(rtConfig)
    local spline = rtConfig.RefSplinePath
    if spline then
      local splineComp = spline.Spline
      splineComp:SetLocationAtSplinePoint(0, FVector(rtConfig.StartDistance, 0, 0), 0, true)
      splineComp:SetLocationAtSplinePoint(1, FVector(rtConfig.EndDistance, 0, 0), 0, true)
      local defaultDistanceVal = RangeSaveLoadLogic.LoadRangeTargetDistance(index)
      if not defaultDistanceVal then
        defaultDistanceVal = rtConfig.DefaultDistance / (rtConfig.EndDistance - rtConfig.StartDistance)
        defaultDistanceVal = math.clamp(defaultDistanceVal, 0, 1)
      end
      RangeTargetLogic.UpdateRTPosition(index, defaultDistanceVal)
    end
    local defaultHealth = RangeSaveLoadLogic.LoadRangeTargetHP(index)
    if not defaultHealth then
      local defaultHealthLvl = rtConfig.HealthLvl + 1
      defaultHealth = RangeTargetLogic.GetRTHealthByHealthIndex(defaultHealthLvl)
    end
    RangeTargetLogic.UpdateRTHealth(index, defaultHealth)
    local defaultHelmet = RangeSaveLoadLogic.LoadRangeTargetHelmet(index, rtConfig.DefaultHelmet)
    RangeTargetLogic.UpdateRTHelmet(index, defaultHelmet)
    local defaultBreastPlate = RangeSaveLoadLogic.LoadRangeTargetArmor(index, rtConfig.DefaultBreastPlate)
    RangeTargetLogic.UpdateRTBreastPlate(index, defaultBreastPlate)
  end
end

-- Original source @RangeTargetLogic.lua, lines 143-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:InitRangeTargetSlotData]
RangeTargetLogic.InitRangeTargetSlotData = function(index)
  local helmetSlot = Server.InventoryServer:GetSlot(ESlotType.Helmet, RangeConfig.RangeReferenceRTSlotGroup)
  helmetSlot:ResetSlot()
  local breastPlateSlot = Server.InventoryServer:GetSlot(ESlotType.BreastPlate, RangeConfig.RangeReferenceRTSlotGroup)
  breastPlateSlot:ResetSlot()
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  if rt then
    if rt.HelmetID > 0 then
      local helmetItem = ItemBase:NewIns(rt.HelmetID, 1)
      helmetSlot:AddItem(helmetItem)
    end
    if 0 < rt.BreastPlateID then
      local breastPlateItem = ItemBase:NewIns(rt.BreastPlateID, 1)
      breastPlateSlot:AddItem(breastPlateItem)
    end
  end
end

-- Original source @RangeTargetLogic.lua, lines 162-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:OnEnterRangeStage]
RangeTargetLogic.OnEnterRangeStage = function(bEnter)
  for _, rt in ipairs(RangeTargetLogic.allRangeTargets) do
    rt:SetActorHiddenInGame(not bEnter)
    rt:EnableNecessaryTicks(bEnter)
    rt:SetActorEnableCollision(bEnter)
  end
  for _, rtCar in ipairs(RangeTargetLogic.allRangeCars) do
    rtCar:SetActorHiddenInGame(not bEnter)
    local skm = UGameplayBlueprintHelper.GetComponentByName(rtCar, USkeletalMeshComponent, "RangeCarSKM")
    if skm then
      skm:SetComponentTickEnabled(bEnter)
    end
  end
end

-- Original source @RangeTargetLogic.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:GetRangeTargetByIndex]
RangeTargetLogic.GetRangeTargetByIndex = function(index)
  return RangeTargetLogic.allRangeTargets[index]
end

-- Original source @RangeTargetLogic.lua, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:GetRangeTargetParentByIndex]
RangeTargetLogic.GetRangeTargetParentByIndex = function(index)
  local rtConfig = RangeTargetLogic.allRTConfigs[index]
  local parent = rtConfig.RangeTargetParent
  return parent
end

-- Original source @RangeTargetLogic.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:GetDistanceCfgByIndex]
RangeTargetLogic.GetDistanceCfgByIndex = function(index)
  local rtConfig = RangeTargetLogic.allRTConfigs[index]
  return rtConfig.StartDistance, rtConfig.EndDistance
end

-- Original source @RangeTargetLogic.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:GetRTHealthByHealthIndex]
RangeTargetLogic.GetRTHealthByHealthIndex = function(index)
  ensure(0 < index and index <= #RangeTargetLogic.healthRanges)
  return RangeTargetLogic.healthRanges[index]
end

-- Original source @RangeTargetLogic.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:GetAllRTHealths]
RangeTargetLogic.GetAllRTHealths = function()
  return RangeTargetLogic.healthRanges
end

-- Original source @RangeTargetLogic.lua, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:IsMeleeRangeTarget]
RangeTargetLogic.IsMeleeRangeTarget = function(index)
  local rtConfig = RangeTargetLogic.allRTConfigs[index]
  return rtConfig.bMelee
end

-- Original source @RangeTargetLogic.lua, lines 212-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateRT]
RangeTargetLogic.UpdateRT = function(index, posValue, health, helmetId, breastPlateId)
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  if rt then
    RangeTargetLogic.UpdateRTPosition(index, posValue)
    rt.Health = health
    rt.HelmetID = helmetId
    rt.BreastPlateID = breastPlateId
    RangeSaveLoadLogic.SaveRangeTargetHP(index, health)
    RangeSaveLoadLogic.SaveRangeTargetHelmet(index, helmetId)
    RangeSaveLoadLogic.SaveRangeTargetArmor(index, breastPlateId)
    rt:InitRangerTarget(false)
  end
end

-- Original source @RangeTargetLogic.lua, lines 230-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateRTPosition]
RangeTargetLogic.UpdateRTPosition = function(index, posValue)
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  local rtConfig = RangeTargetLogic.allRTConfigs[index]
  if rtConfig.bMelee then
    return
  end
  local spline = rtConfig.RefSplinePath
  local splineComp = spline.Spline
  local parent = rtConfig.RangeTargetParent
  local targetLoc = splineComp:GetLocationAtSplineInputKey(posValue, 1)
  parent:K2_SetActorLocation(targetLoc, false, FHitResult(), false)
  rt.DistanceValue = posValue
  RangeSaveLoadLogic.SaveRangeTargetDistance(index, posValue)
end

-- Original source @RangeTargetLogic.lua, lines 255-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateRTHealth]
RangeTargetLogic.UpdateRTHealth = function(index, health)
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  if rt then
    rt.Health = health
    RangeSaveLoadLogic.SaveRangeTargetHP(index, health)
    rt:InitRangerTarget(false)
  end
end

-- Original source @RangeTargetLogic.lua, lines 266-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateRTHelmet]
RangeTargetLogic.UpdateRTHelmet = function(index, helmetId)
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  if rt then
    rt.HelmetID = helmetId
    RangeSaveLoadLogic.SaveRangeTargetHelmet(index, helmetId)
    rt:InitRangerTarget(false)
  end
end

-- Original source @RangeTargetLogic.lua, lines 277-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateRTBreastPlate]
RangeTargetLogic.UpdateRTBreastPlate = function(index, breastPlateId)
  local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
  if rt then
    rt.BreastPlateID = breastPlateId
    RangeSaveLoadLogic.SaveRangeTargetArmor(index, breastPlateId)
    rt:InitRangerTarget(false)
  end
end

-- Original source @RangeTargetLogic.lua, lines 288-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:InitShowDamage]
RangeTargetLogic.InitShowDamage = function()
  local bShow = RangeSaveLoadLogic.LoadShowDMGHint(false)
  RangeTargetLogic.SetShowDamage(bShow, true)
end

-- Original source @RangeTargetLogic.lua, lines 293-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:SetShowDamage]
RangeTargetLogic.SetShowDamage = function(bShow, bSaveConfig)
  Server.IrisSafeHouseServer.bShowDamageHUD = bShow
  if bSaveConfig then
    RangeSaveLoadLogic.SaveShowDMGHint(bShow)
  end
  RangeTargetLogic.UpdateDamageHUDVisibility()
end

-- Original source @RangeTargetLogic.lua, lines 303-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:UpdateDamageHUDVisibility]
RangeTargetLogic.UpdateDamageHUDVisibility = function()
  local bShowDamageHUD = Server.IrisSafeHouseServer.bShowDamageHUD
  local showDamageConsoleCommand = string.format("EnableDamageHud %d", bShowDamageHUD and 1 or 0)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), showDamageConsoleCommand, nil)
end

-- Original source @RangeTargetLogic.lua, lines 313-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:ShowRangeTargetManageViewByIndex]
RangeTargetLogic.ShowRangeTargetManageViewByIndex = function(index)
  log("ShowRangeTargetManageViewByIndex", index)
  RangeUtil.TryCancelAiming()

  local function fOnUILoaded(uiIns)
    local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
    uiIns:InitFromRangeTarget(rt)
  end

  RangeTargetLogic.InitRangeTargetSlotData(index)
  Facade.UIManager:AsyncShowUI(UIName2ID.RangeTargetManageView, fOnUILoaded)
end

-- Original source @RangeTargetLogic.lua, lines 329-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:DestroyAllRangeTargets]
RangeTargetLogic.DestroyAllRangeTargets__L329_337 = function()
  log("DestroyAllRangeTargets")
  for index, rt in ipairs(RangeTargetLogic.allRangeTargets) do
    if isvalid(rt) then
      rt:K2_DestroyActor()
    end
  end
  RangeTargetLogic.allRangeTargets = {}
end

-- Original source @RangeTargetLogic.lua, lines 339-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:_OnRangeTargetDead]
RangeTargetLogic.OnRangeTargetDead = function(rt)
  local index = rt.Index
  log("_OnRangeTargetDead", index)
  local parent = RangeTargetLogic.GetRangeTargetParentByIndex(index)
  local attachComp = UGameplayBlueprintHelper.GetComponentByName(parent, USkeletalMeshComponent, "RangeCarSKM")
  local rangeData = Server.IrisSafeHouseServer.rangeDataCfg
  local downAnim = rangeData.RangeTargetDownAnim
  if attachComp then
    attachComp:PlayAnimation(downAnim, false)
  end
  local duration = downAnim:GetPlayLength()
  Timer.DelayCall(duration, function()
    local rt = RangeTargetLogic.GetRangeTargetByIndex(index)
    if rt and isvalid(rt) and not rt:IsActorBeingDestroyed() then
      rt:RebornRangeTarget()
    end
  end)
end

-- Original source @RangeTargetLogic.lua, lines 360-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeTargetLogic][string:_OnRangeTargetReborn]
RangeTargetLogic.OnRangeTargetReborn = function(rt)
  local index = rt.Index
  log("_OnRangeTargetReborn", index)
end

return RangeTargetLogic
