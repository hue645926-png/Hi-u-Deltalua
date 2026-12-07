-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerGetBuffRemainTim_truncated = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:RegisterDelegate].<upvalue:loginfo>
PlayerGetBuffRemainTim_truncated.RegisterDelegate = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return PlayerGetBuffRemainTim_truncated
