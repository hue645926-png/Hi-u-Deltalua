-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>
-- Debug sources: @UISceneObjectProcessorForWeaponFocuser.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectProcessorForWeaponFoc_truncated = {}

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:Destroy]
UISceneObjectProcessorForWeaponFoc_truncated.Destroy = function(self)
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:OnInvoke]
UISceneObjectProcessorForWeaponFoc_truncated.OnInvoke = function(self)
  local param = self:GetParam()
  param:SetWaitCameraLerpFinish(false)
  self:_InternalProcessInvoke(param)
  return EUISceneObjectInvokeState.Finish
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 25-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:OnRevoke]
UISceneObjectProcessorForWeaponFoc_truncated.OnRevoke = function(self)
  local param = self:GetParam()
  if param == nil then
    return
  end
  local weaponActor = param:GetWeaponActor()
  if isinvalid(weaponActor) then
    return
  end
  local focusIndex = param:GetFocusAttachPartIndex()
  if focusIndex == nil then
    return
  end
  weaponActor:SetSkeletalOutLine(focusIndex, 0)
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 43-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:OnParam2InvokeCode]
UISceneObjectProcessorForWeaponFoc_truncated.OnParam2InvokeCode = function(self, param)
  if param == nil then
    return 0
  end
  local weaponActor = param:GetWeaponActor()
  if isinvalid(weaponActor) then
    return 1
  end
  local cameraActor = param:GetCameraActor()
  if isinvalid(cameraActor) then
    return 2
  end
  return 0
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:OnValideInvokeCode]
UISceneObjectProcessorForWeaponFoc_truncated.OnValideInvokeCode = function(self)
  return 0
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 64-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:_InternalProcessInvoke]
UISceneObjectProcessorForWeaponFoc_truncated.InternalProcessInvoke = function(self, param)
  local cameraActor = param:GetCameraActor()
  local weaponActor = param:GetWeaponActor()
  weaponActor:UpdateFixWorldTransformLocation()
  local cameraType = param:GetCameraType()
  cameraActor:SetCameraType(cameraType)
  local focusCenterOffset = param:GetCameraFocusCenterOffset()
  cameraActor.FocusCenterOffset = focusCenterOffset
  local focuscenterDistanceRatio = param:GetCameraFocusCenterDistanceRatio()
  cameraActor.FocusCenterDistanceRatio = focuscenterDistanceRatio
  local focusCameraPoint = param:GetFocusCameraPoint()
  if focusCameraPoint == nil then
    local cameraDefaultPoint = param:GetCameraDefaultPoint()
    self:_InternalProcessCameraPoint(cameraActor, cameraDefaultPoint, false, param)
    return
  end
  self:_InternalProcessCameraPoint(cameraActor, focusCameraPoint, true, param)
  local focusIndex = param:GetFocusAttachPartIndex()
  weaponActor:SetSkeletalOutLine(focusIndex, 2)
end

-- Original source @UISceneObjectProcessorForWeaponFocuser.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponFoc<truncated>][string:_InternalProcessCameraPoint]
UISceneObjectProcessorForWeaponFoc_truncated.InternalProcessCameraPoint = function(self, cameraActor, focusCameraPoint, bUseCameraPoint, param)
  local bCameraReady = cameraActor:SetTargetPoint(focusCameraPoint, bUseCameraPoint)
  local bWaitCameraLerp = not bCameraReady
  param:SetWaitCameraLerpFinish(bWaitCameraLerp)
end

return UISceneObjectProcessorForWeaponFoc_truncated
