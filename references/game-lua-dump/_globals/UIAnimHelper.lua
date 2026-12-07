-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIAnimHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIAnimHelper = {}

-- Original source @UIAnimHelper.lua, lines 18-95.
-- First live path: PRIMARY._G[string:UIAnimHelper][string:GetAnimNameInPriority]
UIAnimHelper.UIAnimHelper_GetAnimNameInPriority = function(uiIns, eAutoAnimType, mapAnimType2CustomName)
  if is_ui_invalid(uiIns) then
    return nil
  end
  if ULAI.IsSubClassOf(uiIns, UDFUserWidgetBase) then
    return nil
  end
  local UISettings = uiIns:GetUISettings()
  if UISettings and UISettings.Anim and UISettings.Anim.bManuelAnim then
    return nil
  end
  if eAutoAnimType == EAutoAnimType.FlowIn then
    local customAniName = mapAnimType2CustomName[eAutoAnimType]
    if customAniName and uiIns[customAniName] then
      return customAniName
    else
      local flowInAniName = UIAnimHelper._MapWeakUI2InAniName[uiIns]
      if flowInAniName then
        return flowInAniName
      end
      if UISettings and UISettings.Anim and UISettings.Anim.FlowInAni and uiIns[UISettings.Anim.FlowInAni] then
        flowInAniName = UISettings.Anim.FlowInAni
      else
        local bBPAutoPlay = uiIns.bBPAutoPlay
        if bBPAutoPlay and UISettings then
          local defaultAnimInName = UISettings.AnimInName
          if defaultAnimInName and uiIns[defaultAnimInName] then
            flowInAniName = defaultAnimInName
          end
        end
      end
      if flowInAniName then
        UIAnimHelper._MapWeakUI2InAniName[uiIns] = flowInAniName
      end
      return flowInAniName
    end
  elseif eAutoAnimType == EAutoAnimType.FlowOut then
    local customAniName = mapAnimType2CustomName[eAutoAnimType]
    if customAniName and uiIns[customAniName] then
      return customAniName
    else
      local flowOutAniName = UIAnimHelper._MapWeakUI2OutAniName[uiIns]
      if flowOutAniName then
        return flowOutAniName
      end
      local UISettings = uiIns:GetUISettings()
      if UISettings and UISettings.Anim and UISettings.Anim.FlowOutAni and uiIns[UISettings.Anim.FlowOutAni] then
        flowOutAniName = UISettings.Anim.FlowOutAni
      else
        local bBPAutoPlay = uiIns.bBPAutoPlay
        if bBPAutoPlay and UISettings then
          local defaultAnimOutName = UISettings.AnimOutName
          if defaultAnimOutName and uiIns[defaultAnimOutName] then
            flowOutAniName = defaultAnimOutName
          end
        end
      end
      if flowOutAniName then
        UIAnimHelper._MapWeakUI2OutAniName[uiIns] = flowOutAniName
      end
      return flowOutAniName
    end
  end
end

return UIAnimHelper
