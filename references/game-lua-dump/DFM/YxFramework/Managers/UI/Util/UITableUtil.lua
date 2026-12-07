-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UITableUtil
-- Debug sources: @UITableUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UITableUtil = {}

-- Original source @UITableUtil.lua, lines 14-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UITableUtil][string:RecursiveGetAsyncSubUIList]
UITableUtil.RecursiveGetAsyncSubUIList = function(UINavID, allSubUINavIDList, visitedSet)
  allSubUINavIDList = allSubUINavIDList or {}
  visitedSet = visitedSet or {}
  local uiSettings = UITable[UINavID]
  if uiSettings ~= DummyUISettings and UIName2ID.GetIsOnShelveByID(UINavID) and UIName2ID.GetIsMountedByID(UINavID) then
    if uiSettings then
      if uiSettings.UILayer == EUILayer.Sub and not visitedSet[UINavID] then
        visitedSet[UINavID] = true
        table.insert(allSubUINavIDList, UINavID)
      end
      if uiSettings.SubUIs then
        for _, subUIId in ipairs(uiSettings.SubUIs) do
          UITableUtil.RecursiveGetAsyncSubUIList(subUIId, allSubUINavIDList, visitedSet)
        end
      end
    else
      assertlog(uiSettings, "RecursiveGetAsyncSubUIList load ui asset failed, UISettings is nil, Please check UITable, UINavID:" .. UINavID)
      logerror("反向依赖了尚未初始化的模块的UI，UISettings is nil 请检查", UIName2ID.GetNameByID(UINavID), debug.traceback())
    end
  end
  return allSubUINavIDList
end

return UITableUtil
