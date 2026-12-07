-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSceneSocketMainUIParam
-- Debug source: @GunsmithSceneSocketMainUIParam.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSceneSocketMainUIParam.lua
-- Native chunk: module_bytecode/000054_GunsmithSceneSocketMainUIParam.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithSceneSocketMainUIParam = class("GunsmithSceneSocketMainUIParam", LuaObject)

function GunsmithSceneSocketMainUIParam:Ctor()
  self._windowsUI = nil
  self._socketSlot = nil
  self._weaponActor = nil
  self._weaponDesc = nil
  self._partIndexs = {}
  self._groupID = ESlotGroup.None
  self._subUINavID = nil
  self._itemSizeX = nil
  self._itemSizeY = nil
  self._targetDistance = nil
end

function GunsmithSceneSocketMainUIParam.SetParam(windowsUI, socketSlot, weaponActor, weaponDesc, partIndexs, groupID)
  local uiParam = GunsmithSceneSocketMainUIParam:NewIns()
  uiParam:SetWindowsUI(windowsUI)
  uiParam:SetSocketSlot(socketSlot)
  uiParam:SetWeaponActor(weaponActor)
  uiParam:SetWeaponDesc(weaponDesc)
  uiParam:SetPartIndexs(partIndexs)
  uiParam:SetGroupID(groupID)
  return uiParam
end

function GunsmithSceneSocketMainUIParam:SetWindowsUI(windowsUI)
  self._windowsUI = windowsUI
end

function GunsmithSceneSocketMainUIParam:SetSocketSlot(socketSlot)
  self._socketSlot = socketSlot
end

function GunsmithSceneSocketMainUIParam:SetWeaponActor(weaponActor)
  self._weaponActor = weaponActor
end

function GunsmithSceneSocketMainUIParam:SetWeaponDesc(weaponDesc)
  self._weaponDesc = weaponDesc
end

function GunsmithSceneSocketMainUIParam:SetPartIndexs(partIndexs)
  self._partIndexs = partIndexs
end

function GunsmithSceneSocketMainUIParam:SetGroupID(groupID)
  self._groupID = groupID
end

function GunsmithSceneSocketMainUIParam:SetSubUINavID(subUINavID)
  self._subUINavID = subUINavID
end

function GunsmithSceneSocketMainUIParam:SetItemSizeX(itemSizeX)
  self._itemSizeX = itemSizeX
end

function GunsmithSceneSocketMainUIParam:SetItemSizeY(itemSizeY)
  self._itemSizeY = itemSizeY
end

function GunsmithSceneSocketMainUIParam:SetTargetDistance(targetDistance)
  self._targetDistance = targetDistance
end

function GunsmithSceneSocketMainUIParam:GetWindowsUI()
  return self._windowsUI
end

function GunsmithSceneSocketMainUIParam:GetSocketSlot()
  return self._socketSlot
end

function GunsmithSceneSocketMainUIParam:GetWeaponActor()
  return self._weaponActor
end

function GunsmithSceneSocketMainUIParam:GetWeaponDesc()
  return self._weaponDesc
end

function GunsmithSceneSocketMainUIParam:GetPartIndexs()
  return self._partIndexs
end

function GunsmithSceneSocketMainUIParam:GetGroupID()
  return self._groupID
end

function GunsmithSceneSocketMainUIParam:GetSubUINavID()
  return self._subUINavID
end

function GunsmithSceneSocketMainUIParam:GetItemSizeX()
  return self._itemSizeX
end

function GunsmithSceneSocketMainUIParam:GetItemSizeY()
  return self._itemSizeY
end

function GunsmithSceneSocketMainUIParam:GetTargetDistance()
  return self._targetDistance
end

return GunsmithSceneSocketMainUIParam
