-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>
-- Debug sources: @USHInteractorBaseComponentWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local USHInteractorBaseCompon_truncated = {}

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:Ctor]
USHInteractorBaseCompon_truncated.Ctor = function(self, cppIns)
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:Imp_OnBeginPlay]
USHInteractorBaseCompon_truncated.Imp_OnBeginPlay = function(self)
  Module.IrisSafeHouse.Field:AddInteractor(self)
end

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:Imp_OnEndPlay]
USHInteractorBaseCompon_truncated.Imp_OnEndPlay = function(self)
  Module.IrisSafeHouse.Field:RemoveInteractor(self)
end

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:RemoveMarker]
USHInteractorBaseCompon_truncated.RemoveMarker = function(self, DeployPointPanel)
end

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:RefreshInteractorPanel]
USHInteractorBaseCompon_truncated.RefreshInteractorPanel = function(self, interactorPanel)
  if isvalid(interactorPanel._wtInteractorButton) then
    interactorPanel._wtInteractorButton.TitleText:SetText(self.InteractorName)
  end
end

-- Original source @USHInteractorBaseComponentWrapper.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorBaseCompon<truncated>][string:StartInteract]
USHInteractorBaseCompon_truncated.StartInteract = function(self)
end

return USHInteractorBaseCompon_truncated
