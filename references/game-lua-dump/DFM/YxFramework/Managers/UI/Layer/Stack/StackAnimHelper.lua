-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.Stack.StackAnimHelper
-- Debug sources: @StackAnimHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StackAnimHelper = {}

-- Original source @StackAnimHelper.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackAnimHelper][string:_GetAnimName]
StackAnimHelper.GetAnimName = function(inUIIns, outUIIns)
  local inSettings = inUIIns:GetUISettings()
  local outUISettings = outUIIns:GetUISettings()
  if inSettings and outUISettings then
    local inBPName = string.match(inSettings.BPPath, ".*%.(.*)")
    local outBPName = string.match(outUISettings.BPPath, ".*%.(.*)")
    return outBPName .. "_to_" .. inBPName
  end
end

-- Original source @StackAnimHelper.lua, lines 21-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackAnimHelper][string:OnPushStackUI]
StackAnimHelper.OnPushStackUI = function(curUIIns, preUIIns)
  local animName = StackAnimHelper._GetAnimName(curUIIns, preUIIns)
  if curUIIns then
    curUIIns:ManuelSetLifeAniName(EAutoAnimType.FlowIn, animName)
  end
  if preUIIns then
    preUIIns:ManuelSetLifeAniName(EAutoAnimType.FlowOut, animName)
  end
end

-- Original source @StackAnimHelper.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.Stack.StackAnimHelper][string:OnPopStackUI]
StackAnimHelper.OnPopStackUI = function(preUIIns, curUIIns)
  local animName = StackAnimHelper._GetAnimName(curUIIns, preUIIns)
  if curUIIns then
    curUIIns:ManuelSetLifeAniName(EAutoAnimType.FlowIn, animName)
  end
  if preUIIns then
    preUIIns:ManuelSetLifeAniName(EAutoAnimType.FlowOut, animName)
  end
end

return StackAnimHelper
