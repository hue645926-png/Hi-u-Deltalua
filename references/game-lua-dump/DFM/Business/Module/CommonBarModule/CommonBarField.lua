-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.CommonBarField
-- Debug sources: @CommonBarField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarField = {}

-- Original source @CommonBarField.lua, lines 11-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:Ctor]
CommonBarField.Ctor = function(self)
  self._topBar = nil
  self._bottomBar = nil
  self._barSwitchMode = nil
  self._primaryTabGroupInfos = nil
  self._primaryUIToIndexMap = nil
  self._primaryTabNavActions = nil
  self._persistentNavActions = nil
  self._bUse = false
  self._bottomBarTempInputSummarySnapshotsHD = setmetatable({}, weakmeta_key)
  self._tabGroupRegInfoCacheList = {
    nil,
    nil,
    nil
  }
end

-- Original source @CommonBarField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetTabGroupRegInfoCache]
CommonBarField.SetTabGroupRegInfoCache = function(self, tabLevel, topTabGroupRegInfo)
  self._tabGroupRegInfoCacheList[tabLevel] = topTabGroupRegInfo
end

-- Original source @CommonBarField.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetTabGroupRegInfoCache]
CommonBarField.GetTabGroupRegInfoCache = function(self, tabLevel)
  return self._tabGroupRegInfoCacheList[tabLevel]
end

-- Original source @CommonBarField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetTopBar]
CommonBarField.SetTopBar = function(self, topBar)
  self._topBar = topBar
end

-- Original source @CommonBarField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetTopBar]
CommonBarField.GetTopBar = function(self)
  return self._topBar
end

-- Original source @CommonBarField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetCommonBarBasisView]
CommonBarField.SetCommonBarBasisView = function(self, commonBarBasisView)
  self._commonBarBasisView = commonBarBasisView
end

-- Original source @CommonBarField.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetCommonBarBasisView]
CommonBarField.GetCommonBarBasisView = function(self)
  return self._commonBarBasisView
end

-- Original source @CommonBarField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetBottomBar]
CommonBarField.SetBottomBar = function(self, bottomBar)
  self._bottomBar = bottomBar
end

-- Original source @CommonBarField.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetBottomBar]
CommonBarField.GetBottomBar = function(self)
  return self._bottomBar
end

-- Original source @CommonBarField.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetIsUseStarAppState]
CommonBarField.SetIsUseStarAppState = function(self, bUse, bNeedCloseAnim)
  self._bUse = bUse
  Module.CommonBar.Config.evtStarAppChanged:Invoke(bUse, bNeedCloseAnim)
end

-- Original source @CommonBarField.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetIsUseStarAppState]
CommonBarField.GetIsUseStarAppState = function(self)
  return self._bUse
end

-- Original source @CommonBarField.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetBarSwitchMode]
CommonBarField.SetBarSwitchMode = function(self, barSwitchMode)
  self._barSwitchMode = barSwitchMode
end

-- Original source @CommonBarField.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetBarSwitchMode]
CommonBarField.GetBarSwitchMode = function(self)
  return self._barSwitchMode
end

-- Original source @CommonBarField.lua, lines 81-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetPrimaryTabInfoHD]
CommonBarField.SetPrimaryTabInfoHD = function(self, info)
  self._primaryTabGroupInfos = info
  self._primaryUIToIndexMap = {}
  if info then
    for index, tabData in ipairs(info) do
      for id, uiData in pairs(tabData.contents) do
        self._primaryUIToIndexMap[id] = index
      end
    end
  end
  if DFHD_LUA == 1 then
    CommonBarRegLogic.OnHDTwoRowTabChanged_Primary(self._primaryUIToIndexMap, info == nil)
  end
end

-- Original source @CommonBarField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetPrimaryTabInfoHD]
CommonBarField.GetPrimaryTabInfoHD = function(self)
  return self._primaryTabGroupInfos
end

-- Original source @CommonBarField.lua, lines 100-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetUIIndexInPrimaryTabGroupHD]
CommonBarField.GetUIIndexInPrimaryTabGroupHD = function(self, uiIns)
  if self._primaryUIToIndexMap and uiIns then
    return self._primaryUIToIndexMap[uiIns.UINavID]
  end
  return nil
end

-- Original source @CommonBarField.lua, lines 107-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:IsPrimaryTabUIID]
CommonBarField.IsPrimaryTabUIID = function(self, navID)
  if self._primaryUIToIndexMap then
    return self._primaryUIToIndexMap[navID] ~= nil
  end
end

-- Original source @CommonBarField.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetPrimaryTabNavActionsHD]
CommonBarField.SetPrimaryTabNavActionsHD = function(self, actions)
  self._primaryTabNavActions = actions
end

-- Original source @CommonBarField.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetPrimaryTabNavActionsHD]
CommonBarField.GetPrimaryTabNavActionsHD = function(self)
  return self._primaryTabNavActions
end

-- Original source @CommonBarField.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetPersistentNavActionsHD]
CommonBarField.SetPersistentNavActionsHD = function(self, actions)
  self._persistentNavActions = actions
end

-- Original source @CommonBarField.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetPersistentNavActionsHD]
CommonBarField.GetPersistentNavActionsHD = function(self)
  return self._persistentNavActions
end

-- Original source @CommonBarField.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetTopbarGameMode]
CommonBarField.SetTopbarGameMode = function(self, type)
  self._topbarGameMode = type
end

-- Original source @CommonBarField.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetTopbarGameMode]
CommonBarField.GetTopbarGameMode = function(self)
  self._topbarGameMode = setdefault(self._topbarGameMode, 0)
  return self._topbarGameMode
end

-- Original source @CommonBarField.lua, lines 139-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetIsLobbyTopBarShow]
CommonBarField.GetIsLobbyTopBarShow = function(self)
  loginfo("CommonBarField:GetIsLobbyTopBarShow")
  return self._isLobbyTopBarShowing
end

-- Original source @CommonBarField.lua, lines 144-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:SetIsLobbyTopBarShow]
CommonBarField.SetIsLobbyTopBarShow = function(self, isLobbyTopBarShowing)
  loginfo("CommonBarField:SetIsLobbyTopBarShow", isLobbyTopBarShowing)
  self._isLobbyTopBarShowing = isLobbyTopBarShowing
end

-- Original source @CommonBarField.lua, lines 149-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:OnClearField]
CommonBarField.OnClearField = function(self)
  self._topBar = nil
  self._bottomBar = nil
  self._barSwitchMode = nil
  self._bUse = false
  self._bottomBarTempInputSummarySnapshotsHD = setmetatable({}, weakmeta_key)
end

-- Original source @CommonBarField.lua, lines 157-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:CheckTabBtnShow]
CommonBarField.CheckTabBtnShow = function(self, tabInfo, ...)
  if tabInfo.enName then
    if tabInfo.checkShowFunc and type(tabInfo.checkShowFunc) == GlobalStr.FUNCTION then
      return tabInfo.checkShowFunc(...)
    else
      return true
    end
  else
    return false
  end
end

-- Original source @CommonBarField.lua, lines 169-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:AddBottomBarTempInputSummarySnapshotHD]
CommonBarField.AddBottomBarTempInputSummarySnapshotHD = function(self, newSnapshot)
  local newHandle = {}
  self._bottomBarTempInputSummarySnapshotsHD[newHandle] = newSnapshot
  return newHandle
end

-- Original source @CommonBarField.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:GetBottomBarTempInputSummarySnapshotHD]
CommonBarField.GetBottomBarTempInputSummarySnapshotHD = function(self, inHandle)
  return self._bottomBarTempInputSummarySnapshotsHD[inHandle]
end

-- Original source @CommonBarField.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:RemoveBottomBarTempInputSummarySnapshotHD]
CommonBarField.RemoveBottomBarTempInputSummarySnapshotHD = function(self, inHandle)
  self._bottomBarTempInputSummarySnapshotsHD[inHandle] = nil
end

-- Original source @CommonBarField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarField][string:ClearBottomBarTempInputSummarySnapshotsHD]
CommonBarField.ClearBottomBarTempInputSummarySnapshotsHD = function(self)
  self._bottomBarTempInputSummarySnapshotsHD = setmetatable({}, weakmeta_key)
end

return CommonBarField
