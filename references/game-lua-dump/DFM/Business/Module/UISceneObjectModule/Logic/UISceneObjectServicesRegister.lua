-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectServicesRegister
-- Debug sources: @UISceneObjectServicesRegister.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectServicesRegister = {}

-- Original source @UISceneObjectServicesRegister.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectServicesRegister][string:BindProcessor]
UISceneObjectServicesRegister.BindProcessor = function(service, socket)
  if socket == EUISceneObjectSocket.Weapon then
    UISceneObjectServicesRegister._InternalBindProcessorForWeapon(service)
  end
end

-- Original source @UISceneObjectServicesRegister.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectServicesRegister][string:_InternalBindProcessorForWeapon]
UISceneObjectServicesRegister.InternalBindProcessorForWeapon = function(service)
  service:BindProcessor(UISceneObjectProcessorForWeaponLoader)
  service:BindProcessor(UISceneObjectProcessorForWeaponFocuser)
  service:BindProcessor(UISceneObjectProcessorForWeaponWaitCameraFocuser)
end

return UISceneObjectServicesRegister
