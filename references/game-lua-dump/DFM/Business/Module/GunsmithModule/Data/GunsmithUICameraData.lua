-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData
-- Debug sources: @GunsmithUICameraData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUICameraData = {}

-- Original source @GunsmithUICameraData.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:Ctor]
GunsmithUICameraData.Ctor = function(self)
  self._cameraType = nil
  self._cameraDefaultPoint = nil
  self._cameraFocusCenterPoint = EGunsmithEnvironmentCameraFocusCenterPoint.Offset
end

-- Original source @GunsmithUICameraData.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:Destroy]
GunsmithUICameraData.Destroy = function(self)
end

-- Original source @GunsmithUICameraData.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:SetCameraType]
GunsmithUICameraData.SetCameraType = function(self, type)
  self._cameraType = type
end

-- Original source @GunsmithUICameraData.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:SetCameraDefaultPoint]
GunsmithUICameraData.SetCameraDefaultPoint = function(self, point)
  self._cameraDefaultPoint = point
end

-- Original source @GunsmithUICameraData.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:SetCameraFocusCenterPoint]
GunsmithUICameraData.SetCameraFocusCenterPoint = function(self, point)
  self._cameraFocusCenterPoint = point
end

-- Original source @GunsmithUICameraData.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:GetCameraType]
GunsmithUICameraData.GetCameraType = function(self)
  if isvalid(self._cameraType) then
    return self._cameraType
  end
  return EAssemblerCameraType.ROTATE_ARROUND
end

-- Original source @GunsmithUICameraData.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:GetCameraDefaultPoint]
GunsmithUICameraData.GetCameraDefaultPoint = function(self)
  if isvalid(self._cameraDefaultPoint) then
    return self._cameraDefaultPoint
  end
  return EAssemblerCamPoint.POINT_GUN_DISPLAY
end

-- Original source @GunsmithUICameraData.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUICameraData][string:GetCameraFocusCenterPoint]
GunsmithUICameraData.GetCameraFocusCenterPoint = function(self)
  return self._cameraFocusCenterPoint
end

return GunsmithUICameraData
