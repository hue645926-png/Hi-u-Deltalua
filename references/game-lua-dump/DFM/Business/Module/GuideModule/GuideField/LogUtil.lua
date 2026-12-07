-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideField
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideField = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:OnDestroyField].<upvalue:loginfo>
GuideField.OnDestroyField = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ReducePauseGuideUINum].<upvalue:logwarning>
GuideField.ReducePauseGuideUINum = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:StartFakeLoadingTimer].<upvalue:logerror>
GuideField.StartFakeLoadingTimer = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return GuideField
