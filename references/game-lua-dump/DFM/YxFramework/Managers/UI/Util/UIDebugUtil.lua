-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UIDebugUtil
-- Debug sources: @UIDebugUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIDebugUtil = {}

-- Original source @UIDebugUtil.lua, lines 16-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordAsyncShowUIBeginClock]
UIDebugUtil.RecordAsyncShowUIBeginClock = function(uiNavId)
  if uiNavId then
    debugMapID2AsyncShowClock[uiNavId] = os.clock()
    debugMapID2CostClock[uiNavId] = 0
  end
  local uiSettings = UITable[uiNavId]
  if uiSettings then
    local luaMemory = collectgarbage("count") / 1024
    local uobjectCount = ULuaSubsystem.GetUObjectCount()
    if not VersionUtil.IsShipping() then
      logerror("[TRACCE-UI] show ui begin, lua memory:", luaMemory, "MB, uobject count:", uobjectCount, " path:", uiSettings.BPPath)
    elseif uiSettings.UILayer and (uiSettings.UILayer == EUILayer.Stack or uiSettings.UILayer == EUILayer.Pop or uiSettings.UILayer == EUILayer.Mask) then
      logerror("[TRACCE-UI] show ui begin, lua memory:", luaMemory, "MB, uobject count:", uobjectCount, " path:", uiSettings.BPPath)
    end
  end
end

-- Original source @UIDebugUtil.lua, lines 36-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordAsyncShowUIEndClock]
UIDebugUtil.RecordAsyncShowUIEndClock = function(uiNavId)
  if uiNavId then
    local uiSettings = UITable[uiNavId]
    debugMapID2CostClock[uiNavId] = os.clock() - debugMapID2AsyncShowClock[uiNavId]
    if not VersionUtil.IsShipping() then
      if uiSettings.LinkSubStage then
        logwarning("[UIDebugUtil - AsyncShowUI - UI LinkSubStage 总耗时 ]：", debugMapID2CostClock[uiNavId], ", 蓝图路径：", uiSettings.BPPath)
      else
        logwarning("[UIDebugUtil - AsyncShowUI 总耗时 ]：", debugMapID2CostClock[uiNavId], ", 蓝图路径：", uiSettings.BPPath)
      end
    elseif uiSettings.UILayer and (uiSettings.UILayer == EUILayer.Stack or uiSettings.UILayer == EUILayer.Pop or uiSettings.UILayer == EUILayer.Mask) then
      if uiSettings.LinkSubStage then
        logwarning("[UIDebugUtil - AsyncShowUI - UI LinkSubStage 总耗时 ]：", debugMapID2CostClock[uiNavId], ", 蓝图路径：", uiSettings.BPPath)
      else
        logwarning("[UIDebugUtil - AsyncShowUI 总耗时 ]：", debugMapID2CostClock[uiNavId], ", 蓝图路径：", uiSettings.BPPath)
      end
    end
  end
end

-- Original source @UIDebugUtil.lua, lines 77-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordCreateUIBeginClock]
UIDebugUtil.RecordCreateUIBeginClock = function(uiNavId)
  if uiNavId then
    debugMapID2CreateClock[uiNavId] = os.clock()
  end
end

-- Original source @UIDebugUtil.lua, lines 83-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordCreateUIEndClock]
UIDebugUtil.RecordCreateUIEndClock = function(uiNavId)
  local costClock = 0
  if uiNavId then
    local uiSettings = UITable[uiNavId]
    costClock = os.clock() - debugMapID2CreateClock[uiNavId]
    if costClock > LIMIT_COST_TIME then
      logframe("[UIDebugUtil - UWidgetBlueprintLibrary.Create 耗时较长]耗时：", costClock, ", 蓝图路径：", uiSettings.BPPath)
    end
  end
  return costClock
end

-- Original source @UIDebugUtil.lua, lines 99-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordUILinkSubStageBeginClock]
UIDebugUtil.RecordUILinkSubStageBeginClock = function(uiNavId)
  if uiNavId then
    debugMapID2LinkSubStageClock[uiNavId] = os.clock()
  end
end

-- Original source @UIDebugUtil.lua, lines 105-113.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UIDebugUtil][string:RecordUILinkSubStageEndClock]
UIDebugUtil.RecordUILinkSubStageEndClock = function(uiNavId)
  local costClock = 0
  if uiNavId then
    local uiSettings = UITable[uiNavId]
    costClock = os.clock() - debugMapID2LinkSubStageClock[uiNavId]
    logwarning("[UIDebugUtil - UI LinkSubStage Only 总耗时]耗时：", costClock, ", 蓝图路径：", uiSettings.BPPath)
  end
  return costClock
end

return UIDebugUtil
