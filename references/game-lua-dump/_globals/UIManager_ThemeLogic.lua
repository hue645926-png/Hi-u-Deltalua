-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager_ThemeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_ThemeLogic = {}

-- Original source @UIManager_ThemeLogic.lua, lines 47-53.
-- First live path: PRIMARY._G[string:__DebugOnly_ApplyThemeIDChangeReason]
UIManager_ThemeLogic.DebugOnly_ApplyThemeIDChangeReason = function(eApplyThemeIDChangeReason)
  if eApplyThemeIDChangeReason == EApplyThemeIDChangeReason.Superuser then
    return "EApplyThemeIDChangeReason.Superuser"
  end
  if eApplyThemeIDChangeReason == EApplyThemeIDChangeReason.ItemSelection then
    return "EApplyThemeIDChangeReason.ItemSelection"
  end
  if eApplyThemeIDChangeReason == EApplyThemeIDChangeReason.TabSelection then
    return "EApplyThemeIDChangeReason.TabSelection"
  end
  if eApplyThemeIDChangeReason == EApplyThemeIDChangeReason.None then
    return "EApplyThemeIDChangeReason.None"
  end
  return tostring(eApplyThemeIDChangeReason)
end

return UIManager_ThemeLogic
