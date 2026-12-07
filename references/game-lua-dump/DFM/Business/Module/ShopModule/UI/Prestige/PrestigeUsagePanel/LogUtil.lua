-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrestigeUsagePanel = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_FreshUsageContainers].<upvalue:loginfo>
PrestigeUsagePanel.FreshUsageContainers = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_FreshUsageContainers].<upvalue:logwarning>
PrestigeUsagePanel.FreshUsageContainers__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_OnProcessItemWidget].<upvalue:logerror>
PrestigeUsagePanel.OnProcessItemWidget = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return PrestigeUsagePanel
