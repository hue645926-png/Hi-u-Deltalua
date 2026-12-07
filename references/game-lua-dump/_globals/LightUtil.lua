-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LightUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LightUtil = {}

-- Original source @LightUtil.lua, lines 11-27.
-- First live path: PRIMARY._G[string:LightUtil][string:SetMiniWorld]
LightUtil.LightUtil_SetMiniWorld = function(bEnable, lightGroup)
  logframe("LightUtil.SetMiniWorld", bEnable, lightGroup)
  LightUtil.bMiniWorldEnable = bEnable
  if bEnable then
    LightUtil.SetControllMode(EControllMode.EExposureOnly)
    if lightGroup then
      LightUtil.ActiveLightGroupOnly("Nothing")
      LightUtil.ActiveLightGroupOnly(lightGroup)
    end
  else
    LightUtil.SetControllMode(EControllMode.EFullControll)
    LightUtil.ActiveLightGroupOnly("Nothing")
  end
end

-- Original source @LightUtil.lua, lines 29-31.
-- First live path: PRIMARY._G[string:LightUtil][string:ActiveLightGroupOnly]
LightUtil.LightUtil_ActiveLightGroupOnly = function(lightGroup)
  UDFMLightCoordinateSubsystem.Get(GetWorld()):ActivateLightGroupOnly(lightGroup)
end

-- Original source @LightUtil.lua, lines 33-35.
-- First live path: PRIMARY._G[string:LightUtil][string:ActiveLightGroup]
LightUtil.LightUtil_ActiveLightGroup = function(lightGroup)
  UDFMLightCoordinateSubsystem.Get(GetWorld()):ActivateLightGroup(lightGroup)
end

-- Original source @LightUtil.lua, lines 37-39.
-- First live path: PRIMARY._G[string:LightUtil][string:DeactivateLightGroup]
LightUtil.LightUtil_DeactivateLightGroup = function(lightGroup)
  UDFMLightCoordinateSubsystem.Get(GetWorld()):DeactivateLightGroup(lightGroup)
end

-- Original source @LightUtil.lua, lines 41-48.
-- First live path: PRIMARY._G[string:LightUtil][string:SetTodSuspension]
LightUtil.LightUtil_SetTodSuspension = function(bSuspended)
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    skyBoxActor:SetSuspension(bSuspended)
  else
    logwarning("no sky box actor found!")
  end
end

-- Original source @LightUtil.lua, lines 50-58.
-- First live path: PRIMARY._G[string:LightUtil][string:SetControllMode]
LightUtil.LightUtil_SetControllMode = function(mode)
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    local skyBoxComponent = skyBoxActor:GetComponentByClass(UNZSkyBoxComponent)
    if skyBoxComponent then
      skyBoxComponent.ControllMode = mode
    end
  end
end

-- Original source @LightUtil.lua, lines 61-66.
-- First live path: PRIMARY._G[string:LightUtil][string:SetSafeHouseHeightFog]
LightUtil.LightUtil_SetSafeHouseHeightFog = function(enable)
  local safeHouseLightCtrl = ASafeHouseLightCtrl.Get(GetGameInstance())
  if safeHouseLightCtrl then
    safeHouseLightCtrl.ToggleHeightFog(safeHouseLightCtrl, enable)
  end
end

-- Original source @LightUtil.lua, lines 69-78.
-- First live path: PRIMARY._G[string:LightUtil][string:SetFixedCameraPos]
LightUtil.LightUtil_SetFixedCameraPos = function(bFixed)
  logerror("LightUtil.SetFixedCameraPos", bFixed)
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    local skyBoxComponent = skyBoxActor:GetComponentByClass(UNZSkyBoxComponent)
    if skyBoxComponent then
      skyBoxComponent:SetFixedCameraStatus(bFixed)
    end
  end
end

-- Original source @LightUtil.lua, lines 80-88.
-- First live path: PRIMARY._G[string:LightUtil][string:GetMaxEVLocalLightScale]
LightUtil.LightUtil_GetMaxEVLocalLightScale = function()
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    local skyBoxComponent = skyBoxActor:GetComponentByClass(UNZSkyBoxComponent)
    if skyBoxComponent then
      return skyBoxComponent.GiAdjust.MaxEVLocalLightScale
    end
  end
end

-- Original source @LightUtil.lua, lines 90-98.
-- First live path: PRIMARY._G[string:LightUtil][string:SetMaxEVLocalLightScale]
LightUtil.LightUtil_SetMaxEVLocalLightScale = function(scale)
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    local skyBoxComponent = skyBoxActor:GetComponentByClass(UNZSkyBoxComponent)
    if skyBoxComponent then
      skyBoxComponent.GiAdjust.MaxEVLocalLightScale = scale
    end
  end
end

-- Original source @LightUtil.lua, lines 100-110.
-- First live path: PRIMARY._G[string:LightUtil][string:SetSkyLightEnable]
LightUtil.LightUtil_SetSkyLightEnable = function(bVisible)
  local skyBoxActor = UGameplayStatics.GetActorOfClass(GetWorld(), ANZSkyBoxActor)
  if skyBoxActor then
    local skyBoxComponent = skyBoxActor:GetComponentByClass(UNZSkyBoxComponent)
    if skyBoxComponent then
      skyBoxComponent.bVisible = bVisible
    end
  else
    logwarning("no sky box actor found!")
  end
end

return LightUtil
