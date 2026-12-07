-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>
-- Debug sources: @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectProcessorForWeaponWai_truncated = {}

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:Ctor]
UISceneObjectProcessorForWeaponWai_truncated.Ctor = function(self)
  self._onCameraLerpFinishCallback = CreateCPlusCallBack(self._OnCameraLerpFinish, self)
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:Destroy]
UISceneObjectProcessorForWeaponWai_truncated.Destroy = function(self)
  self._onCameraLerpFinishCallback = nil
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:OnInvoke]
UISceneObjectProcessorForWeaponWai_truncated.OnInvoke = function(self)
  local param = self:GetParam()
  local state = self:_InternalProcessInvoke(param)
  return state
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:OnRevoke]
UISceneObjectProcessorForWeaponWai_truncated.OnRevoke = function(self)
  self:_OnUnBindCameraLerpFinish()
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 30-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:OnParam2InvokeCode]
UISceneObjectProcessorForWeaponWai_truncated.OnParam2InvokeCode = function(self, param)
  if param == nil then
    return 1
  end
  local cameraActor = param:GetCameraActor()
  if isinvalid(cameraActor) then
    return 1
  end
  return 0
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:_OnCameraLerpFinish]
UISceneObjectProcessorForWeaponWai_truncated.OnCameraLerpFinish = function(self)
  self:_OnUnBindCameraLerpFinish()
  self:OnFinish()
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 47-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:_OnBindCameraFinish]
UISceneObjectProcessorForWeaponWai_truncated.OnBindCameraFinish = function(self)
  local param = self:GetParam()
  if param == nil then
    return
  end
  local cameraActor = param:GetCameraActor()
  if isinvalid(cameraActor) then
    return
  end
  cameraActor.OnCameraLerpEnd:Add(self._onCameraLerpFinishCallback)
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 60-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:_OnUnBindCameraLerpFinish]
UISceneObjectProcessorForWeaponWai_truncated.OnUnBindCameraLerpFinish = function(self)
  local param = self:GetParam()
  if param == nil then
    return
  end
  local cameraActor = param:GetCameraActor()
  if isinvalid(cameraActor) then
    return
  end
  cameraActor.OnCameraLerpEnd:Remove(self._onCameraLerpFinishCallback)
end

-- Original source @UISceneObjectProcessorForWeaponWaitCameraFocuser.lua, lines 73-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponWai<truncated>][string:_InternalProcessInvoke]
UISceneObjectProcessorForWeaponWai_truncated.InternalProcessInvoke = function(self, param)
  local param = self:GetParam()
  local bWaitCameraLerpEnd = param:GetWaitCameraLerpFinish()
  if not bWaitCameraLerpEnd then
    return EUISceneObjectInvokeState.Finish
  end
  self:_OnBindCameraFinish()
  return EUISceneObjectInvokeState.WaitFinish
end

return UISceneObjectProcessorForWeaponWai_truncated
