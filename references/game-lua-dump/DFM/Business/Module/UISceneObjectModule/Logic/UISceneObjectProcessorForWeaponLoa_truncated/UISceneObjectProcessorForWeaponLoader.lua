-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>
-- Debug sources: @UISceneObjectProcessorForWeaponLoader.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectProcessorForWeaponLoa_truncated = {}

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:Ctor]
UISceneObjectProcessorForWeaponLoa_truncated.Ctor = function(self)
  self._loadMeshFinish = false
  self._onLoadedCallback = CreateCPlusCallBack(self._OnMeshLoadCallback, self)
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:Destroy]
UISceneObjectProcessorForWeaponLoa_truncated.Destroy = function(self)
  self._onLoadedCallback = nil
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 25-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:OnInvoke]
UISceneObjectProcessorForWeaponLoa_truncated.OnInvoke = function(self)
  local param = self:GetParam()
  local bEqualWithLastParam = self:_InternalPreProcessInvoke(param)
  if bEqualWithLastParam then
    if self._loadMeshFinish then
      return EUISceneObjectInvokeState.Finish
    end
    self:ProcessBindMeshLoadCabllback()
    return EUISceneObjectInvokeState.WaitFinish
  end
  self:_InternalProcessInvoke(param)
  return EUISceneObjectInvokeState.WaitFinish
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:OnRevoke]
UISceneObjectProcessorForWeaponLoa_truncated.OnRevoke = function(self)
  self:_UnBindMeshLoadCabllback()
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 45-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:OnParam2InvokeCode]
UISceneObjectProcessorForWeaponLoa_truncated.OnParam2InvokeCode = function(self, param)
  if param == nil then
    return 1
  end
  local weaponActor = param:GetWeaponActor()
  if isinvalid(weaponActor) then
    return 2
  end
  local weaponDesc = param:GetWeaponDesc()
  if isinvalid(weaponDesc) then
    return 3
  end
  return 0
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 62-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_InternalPreProcessInvoke]
UISceneObjectProcessorForWeaponLoa_truncated.InternalPreProcessInvoke = function(self, param)
  local flag = Module.UISceneObject.Config.Feature.bEnableCompareRenderResultWhenLoadWeapon
  if not flag then
    return false
  end
  local lastParam = self:GetLastParam()
  if lastParam == nil then
    return false
  end
  local weaponDesc = param:GetWeaponDesc()
  if isinvalid(weaponDesc) then
    return false
  end
  local bIsSame = param:IsSameDownloadState(lastParam)
  if not bIsSame then
    return false
  end
  local lastWeaponDesc = lastParam:GetWeaponDesc()
  local bEqual = WeaponHelperTool.CompareWeaponDescription(weaponDesc, lastWeaponDesc)
  return bEqual
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_InternalProcessInvoke]
UISceneObjectProcessorForWeaponLoa_truncated.InternalProcessInvoke = function(self, param)
  self._loadMeshFinish = false
  self:ProcessBindMeshLoadCabllback()
  local weaponActor = param:GetWeaponActor()
  local weaponDesc = param:GetWeaponDesc()
  weaponActor:Reset()
  weaponActor:SetSkinUseScene(EWeaponSkinUseScene.Gunsmith)
  weaponActor:CreateWeaponFromDesc(weaponDesc, true)
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 98-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_OnMeshLoadCallback]
UISceneObjectProcessorForWeaponLoa_truncated.OnMeshLoadCallback = function(self, bSuccess)
  self._loadMeshFinish = true

  local function fFinishCallback()
    self:_UnBindMeshLoadCabllback()
    self:OnFinish()
  end

  Timer.DelayCall(0, function()
    fFinishCallback()
  end)
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:ProcessBindMeshLoadCabllback]
UISceneObjectProcessorForWeaponLoa_truncated.ProcessBindMeshLoadCabllback = function(self)
  self:_UnBindMeshLoadCabllback()
  self:_BindMeshLoadCabllback()
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_BindMeshLoadCabllback]
UISceneObjectProcessorForWeaponLoa_truncated.BindMeshLoadCabllback = function(self)
  local weaponActor = self:_GetWeaponActor()
  if isinvalid(weaponActor) then
    return
  end
  weaponActor.OnDynamicLoadMeshesComplete:Bind(self._onLoadedCallback)
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 122-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_UnBindMeshLoadCabllback]
UISceneObjectProcessorForWeaponLoa_truncated.UnBindMeshLoadCabllback = function(self)
  local weaponActor = self:_GetWeaponActor()
  if isinvalid(weaponActor) then
    return
  end
  weaponActor.OnDynamicLoadMeshesComplete:Clear()
end

-- Original source @UISceneObjectProcessorForWeaponLoader.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectProcessorForWeaponLoa<truncated>][string:_GetWeaponActor]
UISceneObjectProcessorForWeaponLoa_truncated.GetWeaponActor = function(self)
  local param = self:GetParam()
  if param == nil then
    return nil
  end
  local weaponActor = param:GetWeaponActor()
  return weaponActor
end

return UISceneObjectProcessorForWeaponLoa_truncated
