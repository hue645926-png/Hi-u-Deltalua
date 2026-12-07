-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData
-- Debug sources: @GunsmithSceneLineItemUIData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneLineItemUIData = {}

-- Original source @GunsmithSceneLineItemUIData.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:Reset]
GunsmithSceneLineItemUIData.Reset = function(self)
  self._startPosition = nil
  self._endPosition = nil
  self._alpha = 0
  self._bEnable = false
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:UpdateAlpha]
GunsmithSceneLineItemUIData.UpdateAlpha = function(self, speed)
  self._alpha = self._alpha + speed
  self._alpha = self._alpha > 1 and 1 or self._alpha
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:SetStartPosition]
GunsmithSceneLineItemUIData.SetStartPosition = function(self, position)
  self._startPosition = position
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:SetEndPosition]
GunsmithSceneLineItemUIData.SetEndPosition = function(self, position)
  self._endPosition = position
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:SetAlpha]
GunsmithSceneLineItemUIData.SetAlpha = function(self, alpha)
  self._alpha = alpha
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:SetEnable]
GunsmithSceneLineItemUIData.SetEnable = function(self, enable)
  self._bEnable = enable
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:GetStartPosition]
GunsmithSceneLineItemUIData.GetStartPosition = function(self)
  return self._startPosition
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:GetEndPosition]
GunsmithSceneLineItemUIData.GetEndPosition = function(self)
  return self._endPosition
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:GetAlpha]
GunsmithSceneLineItemUIData.GetAlpha = function(self)
  return self._alpha
end

-- Original source @GunsmithSceneLineItemUIData.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithSceneLineItemUIData][string:GetIsEnable]
GunsmithSceneLineItemUIData.GetIsEnable = function(self)
  return self._bEnable
end

return GunsmithSceneLineItemUIData
