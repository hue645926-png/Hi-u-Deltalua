-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_ThemeLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:ShouldThemeReasonCover].<upvalue:loginfo>
UIManager_ThemeLogic.ShouldThemeReasonCover = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:SetAutoApplyThemeID].<upvalue:logwarning>
UIManager_ThemeLogic.SetAutoApplyThemeID = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ThemeLogic][string:ShouldThemeReasonCover].<upvalue:logerror>
UIManager_ThemeLogic.ShouldThemeReasonCover__L398_402 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return UIManager_ThemeLogic
