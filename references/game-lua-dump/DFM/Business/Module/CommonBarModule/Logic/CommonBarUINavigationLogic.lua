-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarUINavigationLogic
-- Debug sources: @CommonBarUINavigationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarUINavigationLogic = {}

-- Original source @CommonBarUINavigationLogic.lua, lines 11-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarUINavigationLogic][string:GetNavigationRecipient]
CommonBarUINavigationLogic.GetNavigationRecipient = function(myGeometry, inNavigationEvent)
  local navigationType = UGPUINavigationUtils.GetNatigationTypeFromNavigationEvent(inNavigationEvent)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar then
    if navigationType == EUINavigation.Up then
      return topBar:GetTopNavigationEntrance()
    elseif navigationType == EUINavigation.Down then
      return topBar:GetBottomNavigationEntrance()
    end
  end
  return nil
end

return CommonBarUINavigationLogic
