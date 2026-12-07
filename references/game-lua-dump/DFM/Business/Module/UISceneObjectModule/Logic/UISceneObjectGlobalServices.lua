-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices
-- Debug sources: @UISceneObjectGlobalServices.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectGlobalServices = {}

-- Original source @UISceneObjectGlobalServices.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices][string:Ctor]
UISceneObjectGlobalServices.Ctor = function(self)
  self._services = {}
end

-- Original source @UISceneObjectGlobalServices.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices][string:Destroy]
UISceneObjectGlobalServices.Destroy = function(self)
  for key, value in pairs(self._services) do
    value:Process(false)
    value:Release()
  end
  self._services = nil
end

-- Original source @UISceneObjectGlobalServices.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices][string:ResetParam]
UISceneObjectGlobalServices.ResetParam = function(self)
  for key, value in pairs(self._services) do
    value:ResetParam()
  end
end

-- Original source @UISceneObjectGlobalServices.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices][string:Process]
UISceneObjectGlobalServices.Process = function(self, socket, param)
  self:_InternalPrepare(socket)
  for key, value in pairs(self._services) do
    local bInvoke = key == socket
    value:Process(bInvoke, param)
  end
end

-- Original source @UISceneObjectGlobalServices.lua, lines 40-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectGlobalServices][string:_InternalPrepare]
UISceneObjectGlobalServices.InternalPrepare = function(self, socket)
  local service = self._services[socket]
  if service ~= nil then
    return
  end
  service = UISceneObjectService:NewIns(socket)
  UISceneObjectServicesRegister.BindProcessor(service, socket)
  self._services[socket] = service
  return service
end

return UISceneObjectGlobalServices
