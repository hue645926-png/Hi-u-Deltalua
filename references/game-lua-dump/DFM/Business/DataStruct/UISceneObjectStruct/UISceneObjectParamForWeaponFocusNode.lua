-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UISceneObjectStruct.UISceneObjectParamForWeaponFocusNode
-- Debug source: @UISceneObjectParamForWeaponFocusNode.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UISceneObjectStruct/UISceneObjectParamForWeaponFocusNode.lua
-- Native chunk: module_bytecode/000127_UISceneObjectParamForWeaponFocusNode.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local UISceneObjectParamForWeaponFocusNode = class("UISceneObjectParamForWeaponFocusNode", LuaObject)

function UISceneObjectParamForWeaponFocusNode:Ctor()
  self._cameraPoint = nil
  self._attachPartIndex = -1
end

function UISceneObjectParamForWeaponFocusNode:Destroy()
  self._cameraPoint = nil
  self._attachPartIndex = -1
end

function UISceneObjectParamForWeaponFocusNode:SetCameraPoint(point)
  self._cameraPoint = point
end

function UISceneObjectParamForWeaponFocusNode:SetAttachPartIndex(index)
  self._attachPartIndex = index
end

function UISceneObjectParamForWeaponFocusNode:GetCameraPoint()
  return self._cameraPoint
end

function UISceneObjectParamForWeaponFocusNode:GetAttachPartIndex()
  return self._attachPartIndex
end

return UISceneObjectParamForWeaponFocusNode
