-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.UISceneObjectField
-- Debug sources: @UISceneObjectField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectField = {}

-- Original source @UISceneObjectField.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectField][string:Ctor]
UISceneObjectField.Ctor = function(self)
  self._globalServices = nil
end

-- Original source @UISceneObjectField.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectField][string:OnDeclareField]
UISceneObjectField.OnDeclareField = function(self)
  self._globalServices = UISceneObjectGlobalServices:NewIns()
end

-- Original source @UISceneObjectField.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectField][string:OnClearField]
UISceneObjectField.OnClearField = function(self)
end

-- Original source @UISceneObjectField.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectField][string:OnDestroyField]
UISceneObjectField.OnDestroyField = function(self)
  if isvalid(self._globalServices) and not hasdestroy(self._globalServices) then
    self._globalServices:Release()
    self._globalServices = nil
  end
end

-- Original source @UISceneObjectField.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.UISceneObjectField][string:GetGlobalServices]
UISceneObjectField.GetGlobalServices = function(self)
  return self._globalServices
end

return UISceneObjectField
