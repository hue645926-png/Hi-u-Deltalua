-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithFineCavasPointConfig
-- Debug sources: @GunsmithFineCavasPointConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithFineCavasPointConfig = {}

-- Original source @GunsmithFineCavasPointConfig.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithFineCavasPointConfig][string:GetSocketEnable]
GunsmithFineCavasPointConfig.GetSocketEnable = function(socketID)
  local position = GunsmithFineCavasPointConfig.GetSocketPosition(socketID)
  if position == nil then
    return false
  end
  return true
end

-- Original source @GunsmithFineCavasPointConfig.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithFineCavasPointConfig][string:GetSocketPosition]
GunsmithFineCavasPointConfig.GetSocketPosition = function(socketID)
  local config = GunsmithFineCavasPointConfig.GetPoints()
  for key, value in pairs(config) do
    if key == socketID then
      return value
    end
  end
  return nil
end

-- Original source @GunsmithFineCavasPointConfig.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithFineCavasPointConfig][string:GetPoints]
GunsmithFineCavasPointConfig.GetPoints = function()
  if DFHD_LUA == 1 then
    return GunsmithFineCavasPoints_HD
  end
  return GunsmithFineCavasPoints_Mobile
end

return GunsmithFineCavasPointConfig
