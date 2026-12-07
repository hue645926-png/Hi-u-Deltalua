-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubUIOwnerPackage = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:DoPoolReduction].<upvalue:log>.<upvalue:loginfo>
SubUIOwnerPackage.DoPoolReduction = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:IsAnyInsNeedResRef].<upvalue:logwarning>
SubUIOwnerPackage.IsAnyInsNeedResRef = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Sub.SubUIOwnerPackage][string:GetSubUI].<upvalue:loge>.<upvalue:logerror>
SubUIOwnerPackage.GetSubUI = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SubUIOwnerPackage
