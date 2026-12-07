-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestConditionItem = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnInitExtraData].<upvalue:logerror>
QuestConditionItem.OnInitExtraData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return QuestConditionItem
