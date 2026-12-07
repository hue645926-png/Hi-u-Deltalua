-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ColorUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ColorUtil = {}

-- Original source @ColorUtil.lua, lines 6-12.
-- First live path: PRIMARY._G[string:ColorUtil][string:GetSlateColorByHex]
ColorUtil.ColorUtil_GetSlateColorByHex = function(HexColor)
  if not ColorUtil.CacheSlateColor[HexColor] then
    ColorUtil.CacheSlateColor[HexColor] = FSlateColor(ColorUtil.GetLinearColorByHex(HexColor))
  end
  return ColorUtil.CacheSlateColor[HexColor]
end

-- Original source @ColorUtil.lua, lines 15-21.
-- First live path: PRIMARY._G[string:ColorUtil][string:GetLinearColorByHex]
ColorUtil.ColorUtil_GetLinearColorByHex = function(HexColor)
  if not ColorUtil.CacheLinearColor[HexColor] then
    ColorUtil.CacheLinearColor[HexColor] = FLinearColor(HexColor)
  end
  return ColorUtil.CacheLinearColor[HexColor]
end

return ColorUtil
