-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResConvertUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResConvertUtil = {}

-- Original source @ResConvertUtil.lua, lines 13-15.
-- First live path: PRIMARY._G[string:ResConvertUtil][string:ConvertImageFromBin]
ResConvertUtil.ResConvertUtil_ConvertImageFromBin = function(binData)
  return ULuaResourceConverter.ConvertImageFromBin(binData)
end

-- Original source @ResConvertUtil.lua, lines 17-19.
-- First live path: PRIMARY._G[string:ResConvertUtil][string:ConvertTextureFromBin]
ResConvertUtil.ResConvertUtil_ConvertTextureFromBin = function(binData)
  return ULuaResourceConverter.ConvertTextureFromBin(binData)
end

-- Original source @ResConvertUtil.lua, lines 21-23.
-- First live path: PRIMARY._G[string:ResConvertUtil][string:IsEmptyImage]
ResConvertUtil.ResConvertUtil_IsEmptyImage = function(img)
  return ULuaResourceConverter.IsEmptyImage(img)
end

-- Original source @ResConvertUtil.lua, lines 25-27.
-- First live path: PRIMARY._G[string:ResConvertUtil][string:IsEmptyTexture]
ResConvertUtil.ResConvertUtil_IsEmptyTexture = function(tex)
  return ULuaResourceConverter.IsEmptyTexture(tex)
end

return ResConvertUtil
