-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_InsLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:_OnLuaUIBaseViewClosed].<upvalue:loginfo>
UIManager_InsLogic.OnLuaUIBaseViewClosed = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:ClearReuseUIList].<upvalue:logwarning>
UIManager_InsLogic.ClearReuseUIList = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_InsLogic][string:CreateUIObjectByAsset].<upvalue:logerror>
UIManager_InsLogic.CreateUIObjectByAsset = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return UIManager_InsLogic
