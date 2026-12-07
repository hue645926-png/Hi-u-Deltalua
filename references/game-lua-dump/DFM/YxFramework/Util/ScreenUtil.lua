-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Util.ScreenUtil
-- Debug sources: @ScreenUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ScreenUtil = {}

-- Original source @ScreenUtil.lua, lines 6-8.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.ScreenUtil][string:GetVector2Str]
ScreenUtil.GetVector2Str = function(vec2)
  return string.format("(%f,%f)", vec2.X, vec2.Y)
end

-- Original source @ScreenUtil.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.ScreenUtil][string:SimplePrint]
ScreenUtil.SimplePrint = function(text, color, duration)
  color = color or FLinearColor(1, 1, 1, 1)
  duration = duration or 100000
end

-- Original source @ScreenUtil.lua, lines 22-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.ScreenUtil][string:PrintVector2]
ScreenUtil.PrintVector2 = function(desc, vec2, enable)
  if enable == nil then
    enable = true
  end
  if enable == false then
    return
  end
end

return ScreenUtil
