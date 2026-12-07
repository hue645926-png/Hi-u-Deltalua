-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig
-- Debug sources: @GunsmithWeaponSocketConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithWeaponSocketConfig = {}

-- Original source @GunsmithWeaponSocketConfig.lua, lines 315-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig][string:GetPositionFromSocketID]
GunsmithWeaponSocketConfig.GetPositionFromSocketID = function(socketID, groupID, pointer)
  local position

  local function fcallback()
    return position, pointer
  end

  position = SocketPositionList[3]
  if IsHD() then
    position = SocketPositionListHD[3]
  end
  if position ~= nil then
    return fcallback()
  end
  return FVector2D(1024, 1024)
end

-- Original source @GunsmithWeaponSocketConfig.lua, lines 357-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig][string:GetSocketIDEnable]
GunsmithWeaponSocketConfig.GetSocketIDEnable = function(socketID, soltGroupID)
  local group = GunsmithWeaponSocketConfig.GetSocketIDGroup(socketID, soltGroupID)
  local bEnable = group ~= nil
  return bEnable
end

-- Original source @GunsmithWeaponSocketConfig.lua, lines 363-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig][string:GetSocketIDEnableFromGroupSocketID]
GunsmithWeaponSocketConfig.GetSocketIDEnableFromGroupSocketID = function(socketID, groupSocketID, bCompareSocketID, soltGroupID)
  local group, groupID = GunsmithWeaponSocketConfig.GetSocketIDGroup(groupSocketID, soltGroupID)
  if group == nil then
    return false
  end

  local function fmatch()
    for _, id in ipairs(group) do
      if id == socketID then
        return true
      end
    end
    return false
  end

  local bMatched = fmatch()
  if not bMatched then
    return false
  end
  if not bCompareSocketID then
    return true
  end
  if groupID ~= GunsmithWeaponSocketConfig.CommonGroupID then
    return true
  end
  bMatched = socketID == groupSocketID
  return bMatched
end

-- Original source @GunsmithWeaponSocketConfig.lua, lines 396-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig][string:GetSocketIDGroup]
GunsmithWeaponSocketConfig.GetSocketIDGroup = function(inSocketID, soltGroupID)
  for groupID, group in ipairs(GunsmithWeaponSocketGroup) do
    for _, socketID in ipairs(group) do
      if socketID == inSocketID then
        return group, groupID, false
      end
    end
  end
  local group = GunsmithWeaponSocketGroupBySoltGroupID[soltGroupID]
  local bIsEmpty = table.isempty(group)
  if bIsEmpty then
    return nil
  end
  for _, socketID in ipairs(group) do
    if socketID == inSocketID then
      return group, soltGroupID, true
    end
  end
  return nil
end

-- Original source @GunsmithWeaponSocketConfig.lua, lines 422-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketConfig][string:GetSocketNameFromCameraPoint]
GunsmithWeaponSocketConfig.GetSocketNameFromCameraPoint = function(point)
  local lut = LUT_SocketName2CameraPoint
  for key, value in pairs(lut) do
    if value == point then
      return key
    end
  end
  return nil
end

return GunsmithWeaponSocketConfig
