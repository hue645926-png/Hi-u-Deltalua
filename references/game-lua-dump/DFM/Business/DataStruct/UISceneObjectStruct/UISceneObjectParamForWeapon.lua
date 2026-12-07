-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UISceneObjectStruct.UISceneObjectParamForWeapon
-- Debug source: @UISceneObjectParamForWeapon.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UISceneObjectStruct/UISceneObjectParamForWeapon.lua
-- Native chunk: module_bytecode/000126_UISceneObjectParamForWeapon.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local WeaponUIData = require("DFM.Business.DataStruct.WeaponAssemblyStruct.WeaponUIData")
local WeaponUISceneData = require("DFM.Business.DataStruct.WeaponAssemblyStruct.WeaponUISceneData")
local UISceneObjectParam = require("DFM.Business.DataStruct.UISceneObjectStruct.UISceneObjectParam")
local UISceneObjectParamForWeaponFocusNode = require("DFM.Business.DataStruct.UISceneObjectStruct.UISceneObjectParamForWeaponFocusNode")
local UGPModularWeaponDesc = import("GPModularWeaponDesc")
local UISceneObjectParamForWeapon = class("UISceneObjectParamForWeapon", UISceneObjectParam)

function UISceneObjectParamForWeapon:Ctor()
  self._sceneData = WeaponUISceneData:NewIns()
  self._weaponDesc = nil
  self._focusNode = nil
  self._bWaitCameraLerpFinish = false
  self._bDownload4Weapon = false
  self._bDownload4AllWeapon = false
end

function UISceneObjectParamForWeapon:Destroy()
  releaseobject(self._sceneData)
  self._sceneData = nil
  self._weaponDesc = nil
  releaseobject(self._focusNode)
  self._focusNode = nil
end

function UISceneObjectParamForWeapon:IsValid()
  if self._sceneData == nil or not isvalid(self._weaponDesc) then
    return false
  end
  return true
end

function UISceneObjectParamForWeapon:IsLoadValid()
  if self._weaponDesc == nil or self:GetWeaponActor() == nil then
    return false
  end
  return true
end

function UISceneObjectParamForWeapon:Copy(param)
  if param == nil or self._sceneData == nil then
    return
  end
  self._sceneData:Copy(param:GetSceneData())
  self:SetWeaponDesc(param:GetWeaponDesc())
  self:SetFocusNode(param:GetFocusNode())
  self:SetDownload4Weapon(param:GetDownload4Weapon())
  self:SetDownload4AllWeapon(param:GetDownload4AllWeapon())
end

function UISceneObjectParamForWeapon:SetWeaponDesc(desc)
  if isinvalid(desc) then
    self._weaponDesc = nil
    return
  end
  if isinvalid(self._weaponDesc) then
    self._weaponDesc = UGPModularWeaponDesc()
  end
  if self._weaponDesc == desc then
    return
  end
  self._weaponDesc:BuildFromModularWeaponDesc(desc)
end

function UISceneObjectParamForWeapon:SetSceneData(data)
  self._sceneData = data
end

function UISceneObjectParamForWeapon:SetFocusNode(node)
  self._focusNode = node
end

function UISceneObjectParamForWeapon:SetWaitCameraLerpFinish(bWaitCameraLerp)
  self._bWaitCameraLerpFinish = bWaitCameraLerp
end

function UISceneObjectParamForWeapon:GetWeaponDesc()
  return self._weaponDesc
end

function UISceneObjectParamForWeapon:GetSceneData()
  return self._sceneData
end

function UISceneObjectParamForWeapon:GetWeaponActor()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetWeaponActor()
end

function UISceneObjectParamForWeapon:GetCameraActor()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraActor()
end

function UISceneObjectParamForWeapon:GetFocusSocket()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetFocusSocket()
end

function UISceneObjectParamForWeapon:GetCameraType()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraType()
end

function UISceneObjectParamForWeapon:GetCameraDefaultPoint()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraDefaultPoint()
end

function UISceneObjectParamForWeapon:GetFocusCameraPoint()
  local focusNode = self:GetFocusNode()
  if focusNode ~= nil then
    return focusNode:GetCameraPoint()
  end
  local sceneData = self:GetFocusSocket()
  if sceneData ~= nil then
    return sceneData.SocketToSwitchPoint
  end
  return nil
end

function UISceneObjectParamForWeapon:GetFocusAttachPartIndex()
  local focusNode = self:GetFocusNode()
  if focusNode ~= nil then
    return focusNode:GetAttachPartIndex()
  end
  local sceneData = self:GetFocusSocket()
  if sceneData ~= nil then
    return sceneData.AttachPartIndex
  end
  return nil
end

function UISceneObjectParamForWeapon:GetWaitCameraLerpFinish()
  return self._bWaitCameraLerpFinish
end

function UISceneObjectParamForWeapon:GetFocusNode()
  return self._focusNode
end

function UISceneObjectParamForWeapon:GetCameraFocusCenterOffset()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraFocusCenterOffset()
end

function UISceneObjectParamForWeapon:GetCameraFocusCenterDistanceRatio()
  local sceneData = self:GetSceneData()
  if sceneData == nil then
    return nil
  end
  return sceneData:GetCameraFocusCenterDistanceRatio()
end

function UISceneObjectParamForWeapon:SetDownload4Weapon(bDownload4Weapon)
  self._bDownload4Weapon = bDownload4Weapon
end

function UISceneObjectParamForWeapon:SetDownload4AllWeapon(bDownload4AllWeapon)
  self._bDownload4AllWeapon = bDownload4AllWeapon
end

function UISceneObjectParamForWeapon:GetDownload4Weapon()
  return self._bDownload4Weapon
end

function UISceneObjectParamForWeapon:GetDownload4AllWeapon()
  return self._bDownload4AllWeapon
end

function UISceneObjectParamForWeapon:IsSameDownloadState(inParam)
  local bIsValid = isvalid(inParam)
  if not bIsValid then
    logerror("[Catcherzhu] UISceneObjectParamForWeapon:IsSameDownloadState inParam is not Valid")
    return true
  end
  local bDownload4Weapon = inParam:GetDownload4Weapon()
  local bDownload4AllWeapon = inParam:GetDownload4AllWeapon()
  return bDownload4Weapon == self._bDownload4Weapon and bDownload4AllWeapon == self._bDownload4AllWeapon
end

return UISceneObjectParamForWeapon
