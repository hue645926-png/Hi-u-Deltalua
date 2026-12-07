-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic
-- Debug sources: @GunsmithEnvironmentLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithEnvironmentLogic = {}

-- Original source @GunsmithEnvironmentLogic.lua, lines 12-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:Enable]
GunsmithEnvironmentLogic.Enable = function()
  logframe("[Catcher] [Gunsmith] GunsmithEnvironmentLogic::Enable")
  local enviromentData = GunsmithEnvironmentLogic.GetEnvironmentData()
  enviromentData:Reset()
  local serverProcessor = GunsmithEnvironmentLogic.GetServerProcessor()
  serverProcessor:AddListener()
  local weaponAssembleSubsystemInstance = GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem()
  if isinvalid(weaponAssembleSubsystemInstance) then
    logerror("GunsmithEnvironmentLogic::Enable, UWeaponAssembleSubsystem is invalid.")
    return
  end
  weaponAssembleSubsystemInstance.OnOpenGunSmithScene:Clear()

  local function fOpenGunSmithSceneCallBack()
    GunsmithEnvironmentLogic._OnOpenGunSmithScene()
  end

  weaponAssembleSubsystemInstance.OnOpenGunSmithScene:Add(fOpenGunSmithSceneCallBack)
  weaponAssembleSubsystemInstance.OnGunSmithLightEnvPrepareFinsh:Clear()
  weaponAssembleSubsystemInstance.OnGunSmithLightEnvPrepareFinsh:Add(GunsmithEnvironmentLogic._OnGunSmithLightEnvPrepareFinsh)
  local bNotOpen = weaponAssembleSubsystemInstance:OpenGunSmith()
  if bNotOpen then
    return
  end
  GunsmithEnvironmentLogic._BindEnviroment(false)
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 42-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:Disable]
GunsmithEnvironmentLogic.Disable = function()
  logframe("[Catcher] [Gunsmith] GunsmithEnvironmentLogic::Disable")
  local serverProcessor = GunsmithEnvironmentLogic.GetServerProcessor()
  serverProcessor:RemoveListener()
  LightUtil.SetMiniWorld(false)
  local weaponAssembleSubsystemInstance = GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem()
  if isinvalid(weaponAssembleSubsystemInstance) then
    logerror("GunsmithEnvironmentLogic::Disable, UWeaponAssembleSubsystem is invalid.")
    return
  end
  weaponAssembleSubsystemInstance.OnCloseGunSmithScene:Clear()
  weaponAssembleSubsystemInstance.OnCloseGunSmithScene:Add(GunsmithEnvironmentLogic._OnCloseGunSmithScene)
  weaponAssembleSubsystemInstance:CloseGunSmith()
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:GetUWeaponAssembleSubsystem]
GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem = function()
  return UWeaponAssembleSubsystem.Get()
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:GetEnvironmentData]
GunsmithEnvironmentLogic.GetEnvironmentData = function()
  return Module.Gunsmith.Field:GetEnvironmentData()
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:GetServerProcessor]
GunsmithEnvironmentLogic.GetServerProcessor = function()
  return Module.Gunsmith.Field:GetServerProcessor()
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 72-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:_OnOpenGunSmithScene]
GunsmithEnvironmentLogic.OnOpenGunSmithScene = function()
  logframe("[Catcher] [Gunsmith] GunsmithEnvironmentLogic::_OnOpenGunSmithScene")
  local weaponAssembleSubsystemInstance = GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem()
  if isinvalid(weaponAssembleSubsystemInstance) then
    logerror("GunsmithEnvironmentLogic::_OnOpenGunSmithScene, UWeaponAssembleSubsystem is invalid.")
    return
  end
  weaponAssembleSubsystemInstance:InitLightSceneActor()
  weaponAssembleSubsystemInstance:InitSceneActor()
  GunsmithEnvironmentLogic._BindEnviroment(true)
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 89-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:_OnCloseGunSmithScene]
GunsmithEnvironmentLogic.OnCloseGunSmithScene = function()
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 92-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:_BindEnviroment]
GunsmithEnvironmentLogic.BindEnviroment = function(bFirstLoaded)
  logframe("[Catcher] [Gunsmith] GunsmithEnvironmentLogic::_BindEnviroment")
  LightUtil.SetMiniWorld(true)
  UDFMLightCoordinateSubsystem.Get(GetWorld()):ActivateLightGroupOnly(Module.Gunsmith.Config.Const.GUNSMITH_ENVIONMENT_LIGHT_GROUP_NAME)
  local weaponAssembleSubsystemInstance = GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem()
  local weaponActor = weaponAssembleSubsystemInstance:GetGunsmithWeapon()
  local cameraActor = weaponAssembleSubsystemInstance.AssemblerCameraCtrl
  local enviromentData = GunsmithEnvironmentLogic.GetEnvironmentData()
  enviromentData:SetWeaponActor(weaponActor)
  enviromentData:SetCameraActor(cameraActor)
  if bFirstLoaded then
    Module.UISceneObject:ResetParam()
  end
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 111-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:BroadcastSceneLoadedEvent]
GunsmithEnvironmentLogic.BroadcastSceneLoadedEvent = function()
  local bFirstLoaded = false
  Module.Gunsmith.Config.Events.evtGunsmithOnSceneLoaded:Invoke(bFirstLoaded)
end

-- Original source @GunsmithEnvironmentLogic.lua, lines 116-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithEnvironmentLogic][string:CheckCameraViewTarget]
GunsmithEnvironmentLogic.CheckCameraViewTarget = function()
  local weaponAssembleSubsystemInstance = GunsmithEnvironmentLogic.GetUWeaponAssembleSubsystem()
  if isinvalid(weaponAssembleSubsystemInstance) then
    logerror("GunsmithEnvironmentLogic::CheckCameraViewTarget, UWeaponAssembleSubsystem is invalid.")
    return
  end
  local cameraActor = weaponAssembleSubsystemInstance.AssemblerCameraCtrl
  if isinvalid(cameraActor) then
    logerror("GunsmithEnvironmentLogic::CheckCameraViewTarget, cameraActor is invalid.")
    return
  end
  cameraActor:CheckCameraViewTarget()
end

return GunsmithEnvironmentLogic
