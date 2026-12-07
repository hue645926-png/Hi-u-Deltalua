-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.UISceneObjectModule
-- Debug sources: @UISceneObjectModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectModule = {}

-- Original source @UISceneObjectModule.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectModule][string:Ctor]
UISceneObjectModule.Ctor = function(self)
end

-- Original source @UISceneObjectModule.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectModule][string:OnDestroyModule]
UISceneObjectModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @UISceneObjectModule.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectModule][string:OnGameFlowChangeLeave]
UISceneObjectModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @UISceneObjectModule.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectModule][string:ResetParam]
UISceneObjectModule.ResetParam = function(self)
  local services = self.Field:GetGlobalServices()
  if services.ResetParam then
    services:ResetParam()
  end
end

-- Original source @UISceneObjectModule.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectModule][string:Process]
UISceneObjectModule.Process = function(self, socket, param)
  local services = self.Field:GetGlobalServices()
  services:Process(socket, param)
end

return UISceneObjectModule
