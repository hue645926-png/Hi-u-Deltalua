-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UIConfigUtil
-- Debug sources: @UIConfigUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIConfigUtil = {}

-- Original source @UIConfigUtil.lua, lines 10-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIConfigUtil][string:GetTransitionConfigInfos]
UIConfigUtil.GetTransitionConfigInfos = function(uiNavId)
  local uiSettings = UITable[uiNavId]
  if uiSettings and uiSettings.UILayer == EUILayer.Stack then
    local bpKey = uiSettings.BPKey
    local minTransitionTime = 0.1
    local aniSpeedScale = 1.0
    if bpKey then
      if StackTransitionCfgTable then
        local transitionSettings = StackTransitionCfgTable[bpKey]
        if transitionSettings then
          minTransitionTime = transitionSettings.MinTime or minTransitionTime
          aniSpeedScale = transitionSettings.AniSpeedScale or aniSpeedScale
        else
          logwarning("[ UI LinkSubStage - 转场支持定制化配置 ]------------- 当前bpKey配置不存在 transitionSettings", bpKey)
        end
      else
        logwarning("[ UI LinkSubStage - 转场支持定制化配置 ]------------- 当前表格不存在 StackTransitionCfgTable", bpKey)
      end
    end
    return minTransitionTime, aniSpeedScale
  else
    return 0, 0
  end
end

-- Original source @UIConfigUtil.lua, lines 37-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIConfigUtil][string:CheckConfigInfoEnable]
UIConfigUtil.CheckConfigInfoEnable = function(uiNavId)
  local uiSettings = UITable[uiNavId]
  if uiSettings and uiSettings.UILayer == EUILayer.Stack then
    local bpKey = uiSettings.BPKey
    if bpKey then
      if StackTransitionCfgTable then
        local transitionSettings = StackTransitionCfgTable[bpKey]
        if transitionSettings then
          return true
        else
          logwarning("[ UI LinkSubStage - 转场支持定制化配置 ]------------- 当前bpKey配置不存在 transitionSettings", bpKey)
        end
      else
        logwarning("[ UI LinkSubStage - 转场支持定制化配置 ]------------- 当前表格不存在 StackTransitionCfgTable", bpKey)
      end
    end
    return false
  else
    return false
  end
end

return UIConfigUtil
