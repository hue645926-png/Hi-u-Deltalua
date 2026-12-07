-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIReleaseUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIReleaseUtil = {}

-- Original source @UIReleaseUtil.lua, lines 23-25.
-- First live path: PRIMARY._G[string:gUseRecursiveRelease]
UIReleaseUtil.gUseRecursiveRelease = function(value)
  bUseRecursiveRelease = value
end

-- Original source @UIReleaseUtil.lua, lines 27-29.
-- First live path: PRIMARY._G[string:gUseGlobalFramingRelease]
UIReleaseUtil.gUseGlobalFramingRelease = function(value)
  bUseFramingRelease_Global = value
end

-- Original source @UIReleaseUtil.lua, lines 31-33.
-- First live path: PRIMARY._G[string:gUseGameFramingRelease]
UIReleaseUtil.gUseGameFramingRelease = function(value)
  bUseFramingRelease_GameOnly = value
end

-- Original source @UIReleaseUtil.lua, lines 86-95.
-- First live path: PRIMARY._G[string:__DebugOnly_UILayerName]
UIReleaseUtil.DebugOnly_UILayerName = function(eUILayer)
  if EUILayer then
    for k, v in pairs(EUILayer) do
      if v == eUILayer then
        return k
      end
    end
  end
  return tostring(eUILayer)
end

return UIReleaseUtil
