-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.SystemSettingField
-- Debug sources: @SystemSettingField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingField = {}

-- Original source @SystemSettingField.lua, lines 11-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:Ctor]
SystemSettingField.Ctor = function(self)
  self._currentPaneluiID = nil
  self._currentPaneluiIns = nil
  self._currentPaneTab = nil
  self._currentSubPanelTab = nil
  self._settingDescTable = nil
  self._rootPanel = nil
  self._LIUIRoot = nil
  self._currentTabTypeHD = nil
  self._currentSubTabTypeHD = nil
  self._bHDEntranceUiInsAsyncLoading = false
  self._HDEntranceUiIns = nil
  self._HDSettingsUiIns = nil
  self._HDSubPanels = {}
  self._savedForMiniWorldDisplayStyle = nil
  self._descRootPanelHD = nil
  self._cachedDescPanelsHD = setmetatable({}, weakmeta_value)
  self._currentSettingItemsHD = setmetatable({}, weakmeta_value)
  self._bIsInBHDSetting = false
  self._isChangingGraphicsPrest = false
  self._cachedTeamMembers = nil
  self._trySwitchMode = nil
  self._isDescriptionPanelLocked = false
  self._bShowHistoricalRecords = true
  self.bShowRankingInformation = false
  self.bPermitStrangerPrivateChat = true
  self.bPermitStrangerApplyFriends = true
  self.bInvisible = false
  self._currentSettingItemId = nil
  self._vRampaneluiIns = nil
  self._OverheatWarningCountHD = 0
  self._bOverheatWarningPending = false
  self._OldDisplayModes = nil
  self._FetchedCommonSettingHashHD = nil
  self._FetchedCommonSettingHashBHD = nil
  self._pendingOverwriteTaskHD = nil
  self._fetchedKeySettingStr = nil
  self._fetchedGamepadKeySettingStr = nil
  self.bIsGamepadSettingChanged = false
  self._currentHero = nil
  self._mobileRootPanel = nil
  self._volumeMusic = 0
  self._cloudCommonSetting = {}
  self._cloudKeySetting = {}
  self._cloudGamepadKeySetting = {}
  self._cloudSettingMeta = nil
  self._globalSummaryList = {}
  self._cloudSettingStats = {}
  self._cloudSettingCrossHairMeta = nil
  self._cloudCrossHairSetting = {}
  self._bClampedSettingID = {}
  self._PSOReportData = nil
end

-- Original source @SystemSettingField.lua, lines 103-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetTrySwitchMode]
SystemSettingField.SetTrySwitchMode = function(self, trySwitchMode)
  self._trySwitchMode = trySwitchMode
  Module.SystemSetting.Config.Event.evtSettingSwitchModeChanged:Invoke(trySwitchMode)
end

-- Original source @SystemSettingField.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetTrySwitchMode]
SystemSettingField.GetTrySwitchMode = function(self)
  return self._trySwitchMode
end

-- Original source @SystemSettingField.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetSavedForMiniWorldDisplayStyle]
SystemSettingField.SetSavedForMiniWorldDisplayStyle = function(self, style)
  self._savedForMiniWorldDisplayStyle = style
end

-- Original source @SystemSettingField.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetSavedForMiniWorldDisplayStyle]
SystemSettingField.GetSavedForMiniWorldDisplayStyle = function(self)
  return self._savedForMiniWorldDisplayStyle
end

-- Original source @SystemSettingField.lua, lines 120-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetVolumeMusic]
SystemSettingField.SetVolumeMusic = function(self, value)
  if not value then
    self._volumeMusic = 0
    return
  end
  self._volumeMusic = value
end

-- Original source @SystemSettingField.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetVolumeMusic]
SystemSettingField.GetVolumeMusic = function(self)
  return self._volumeMusic
end

-- Original source @SystemSettingField.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetDetailDesc]
SystemSettingField.GetDetailDesc = function(self, rowName)
  if not self._settingDescTable then
    self._settingDescTable = Facade.TableManager:GetTable("UserSystemSetting")
  end
  if self._settingDescTable then
    return self._settingDescTable[rowName]
  end
end

-- Original source @SystemSettingField.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetRootPanel]
SystemSettingField.SetRootPanel = function(self, rootPanel)
  self._rootPanel = makeweak(rootPanel)
end

-- Original source @SystemSettingField.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetRootPanel]
SystemSettingField.GetRootPanel = function(self)
  return getfromweak(self._rootPanel)
end

-- Original source @SystemSettingField.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetLIUIRoot]
SystemSettingField.SetLIUIRoot = function(self, rootPanel)
  self._LIUIRoot = makeweak(rootPanel)
end

-- Original source @SystemSettingField.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetLIUIRoot]
SystemSettingField.GetLIUIRoot = function(self)
  return getfromweak(self._LIUIRoot)
end

-- Original source @SystemSettingField.lua, lines 162-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetDescRootPanelHD]
SystemSettingField.SetDescRootPanelHD = function(self, rootPanel)
  if rootPanel then
    self._descRootPanelHD = makeweak(rootPanel)
  else
    self._descRootPanelHD = nil
  end
end

-- Original source @SystemSettingField.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetDescRootPanelHD]
SystemSettingField.GetDescRootPanelHD = function(self)
  return getfromweak(self._descRootPanelHD)
end

-- Original source @SystemSettingField.lua, lines 174-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentSettingPanelHD]
SystemSettingField.SetCurrentSettingPanelHD = function(self, inPanel)
  if inPanel then
    self._curSettingPanelHD = makeweak(inPanel)
  else
    self._curSettingPanelHD = nil
  end
end

-- Original source @SystemSettingField.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentSettingPanelHD]
SystemSettingField.GetCurrentSettingPanelHD = function(self)
  return getfromweak(self._curSettingPanelHD)
end

-- Original source @SystemSettingField.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentDescHD]
SystemSettingField.SetCurrentDescHD = function(self, instanceID, descData)
  self._descInstIDHD = instanceID
  self._descDataHD = descData
end

-- Original source @SystemSettingField.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentDescHD]
SystemSettingField.GetCurrentDescHD = function(self)
  return self._descInstIDHD, self._descDataHD
end

-- Original source @SystemSettingField.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:AddDescPanelHD]
SystemSettingField.AddDescPanelHD = function(self, type, uiIns)
  self._cachedDescPanelsHD[type] = uiIns
end

-- Original source @SystemSettingField.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetDescPanelHD]
SystemSettingField.GetDescPanelHD = function(self, type)
  return self._cachedDescPanelsHD[type]
end

-- Original source @SystemSettingField.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:ClearDescPanelsHD]
SystemSettingField.ClearDescPanelsHD = function(self)
  self._cachedDescPanelsHD = {}
end

-- Original source @SystemSettingField.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:AddSettingItemHD]
SystemSettingField.AddSettingItemHD = function(self, inItem)
  self._currentSettingItemsHD[inItem.ID] = inItem
end

-- Original source @SystemSettingField.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:RemoveSettingItemHD]
SystemSettingField.RemoveSettingItemHD = function(self, inItem)
  self._currentSettingItemsHD[inItem.ID] = nil
end

-- Original source @SystemSettingField.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetAllSettingItemHD]
SystemSettingField.GetAllSettingItemHD = function(self)
  return self._currentSettingItemsHD
end

-- Original source @SystemSettingField.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsInBHDSetting]
SystemSettingField.SetIsInBHDSetting = function(self, inBool)
  self._bIsInBHDSetting = inBool
end

-- Original source @SystemSettingField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsInBHDSetting]
SystemSettingField.GetIsInBHDSetting = function(self)
  return self._bIsInBHDSetting
end

-- Original source @SystemSettingField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsDescriptionPanelLocked]
SystemSettingField.SetIsDescriptionPanelLocked = function(self, inState)
  self._isDescriptionPanelLocked = inState
end

-- Original source @SystemSettingField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsDescriptionPanelLocked]
SystemSettingField.GetIsDescriptionPanelLocked = function(self)
  return self._isDescriptionPanelLocked
end

-- Original source @SystemSettingField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsShowHistoricalRecords]
SystemSettingField.SetIsShowHistoricalRecords = function(self, inState)
  self._bShowHistoricalRecords = inState
end

-- Original source @SystemSettingField.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsShowHistoricalRecords]
SystemSettingField.GetIsShowHistoricalRecords = function(self)
  return self._bShowHistoricalRecords
end

-- Original source @SystemSettingField.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsShowRankingInformation]
SystemSettingField.SetIsShowRankingInformation = function(self, inState)
  self.bShowRankingInformation = inState
end

-- Original source @SystemSettingField.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsShowRankingInformation]
SystemSettingField.GetIsShowRankingInformation = function(self)
  return self.bShowRankingInformation
end

-- Original source @SystemSettingField.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsPermitStrangerPrivateChat]
SystemSettingField.SetIsPermitStrangerPrivateChat = function(self, inState)
  self.bPermitStrangerPrivateChat = inState
end

-- Original source @SystemSettingField.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsPermitStrangerPrivateChat]
SystemSettingField.GetIsPermitStrangerPrivateChat = function(self)
  return self.bPermitStrangerPrivateChat
end

-- Original source @SystemSettingField.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsPermitStrangerApplyFriends]
SystemSettingField.SetIsPermitStrangerApplyFriends = function(self, inState)
  self.bPermitStrangerApplyFriends = inState
end

-- Original source @SystemSettingField.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsPermitStrangerApplyFriends]
SystemSettingField.GetIsPermitStrangerApplyFriends = function(self)
  return self.bPermitStrangerApplyFriends
end

-- Original source @SystemSettingField.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetInvisibleState]
SystemSettingField.SetInvisibleState = function(self, inState)
  self.bInvisible = inState
end

-- Original source @SystemSettingField.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetInvisibleState]
SystemSettingField.GetInvisibleState = function(self)
  return self.bInvisible
end

-- Original source @SystemSettingField.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentSettingItemId]
SystemSettingField.SetCurrentSettingItemId = function(self, inId)
  self._currentSettingItemId = inId
end

-- Original source @SystemSettingField.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentSettingItemId]
SystemSettingField.GetCurrentSettingItemId = function(self)
  return self._currentSettingItemId
end

-- Original source @SystemSettingField.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetVramPanel]
SystemSettingField.SetVramPanel = function(self, inPanelIns)
  self._vRampaneluiIns = makeweak(inPanelIns)
end

-- Original source @SystemSettingField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetVramPanel]
SystemSettingField.GetVramPanel = function(self)
  return getfromweak(self._vRampaneluiIns)
end

-- Original source @SystemSettingField.lua, lines 293-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentPanel]
SystemSettingField.SetCurrentPanel = function(self, currentPaneluiID, currentPaneluiIns)
  self._currentPaneluiID = currentPaneluiID
  self._currentPaneluiIns = makeweak(currentPaneluiIns)
end

-- Original source @SystemSettingField.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentPanel]
SystemSettingField.GetCurrentPanel = function(self)
  return {
    uiID = self._currentPaneluiID,
    uiIns = getfromweak(self._currentPaneluiIns)
  }
end

-- Original source @SystemSettingField.lua, lines 303-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentPanelTab]
SystemSettingField.SetCurrentPanelTab = function(self, inTab, inSubTab)
  self._currentPaneTab = inTab
  self._currentSubPanelTab = makeweak(inSubTab)
end

-- Original source @SystemSettingField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentPanelTab]
SystemSettingField.GetCurrentPanelTab = function(self)
  return self._currentPaneTab, getfromweak(self._currentSubPanelTab)
end

-- Original source @SystemSettingField.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentTabTypeHD]
SystemSettingField.SetCurrentTabTypeHD = function(self, inType)
  self._currentTabTypeHD = inType
end

-- Original source @SystemSettingField.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentTabTypeHD]
SystemSettingField.GetCurrentTabTypeHD = function(self)
  return self._currentTabTypeHD
end

-- Original source @SystemSettingField.lua, lines 321-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentSubTabTypeHD]
SystemSettingField.SetCurrentSubTabTypeHD = function(self, inType)
  self._currentSubTabTypeHD = inType
end

-- Original source @SystemSettingField.lua, lines 325-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentSubTabTypeHD]
SystemSettingField.GetCurrentSubTabTypeHD = function(self)
  return self._currentSubTabTypeHD
end

-- Original source @SystemSettingField.lua, lines 330-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetSubPanel_HD]
SystemSettingField.SetSubPanel_HD = function(self, uiIns, inTab, inSubTab)
  if not self._HDSubPanels[inTab] then
    self._HDSubPanels[inTab] = {}
  end
  inSubTab = setdefault(inSubTab, 1)
  self._HDSubPanels[inTab][inSubTab] = makeweak(uiIns)
end

-- Original source @SystemSettingField.lua, lines 338-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetSubPanel_HD]
SystemSettingField.GetSubPanel_HD = function(self, inTab, inSubTab)
  if inTab == 2 and 2 <= inSubTab and self._HDSubPanels[inTab] then
    return getfromweak(self._HDSubPanels[inTab][inSubTab])
  end
  return nil
end

-- Original source @SystemSettingField.lua, lines 349-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetAllPanels]
SystemSettingField.GetAllPanels = function(self)
  return {
    getfromweak(self._currentPaneluiIns)
  }
end

-- Original source @SystemSettingField.lua, lines 355-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:OnClearField]
SystemSettingField.OnClearField = function(self)
  self._currentPaneluiID = nil
  self._currentPaneluiIns = nil
  self._settingDescTable = nil
  self._HDEntranceUiIns = nil
  self._HDSettingsUiIns = nil
  self._HDSubPanels = {}
  self._mobileRootPanel = nil
end

-- Original source @SystemSettingField.lua, lines 366-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:ClearMainViewBelongings]
SystemSettingField.ClearMainViewBelongings = function(self)
  self._currentPaneluiID = nil
  self._currentPaneluiIns = nil
  self._HDSettingsUiIns = nil
  self._HDSubPanels = {}
end

-- Original source @SystemSettingField.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetHDEntranceUiIns]
SystemSettingField.SetHDEntranceUiIns = function(self, uiIns)
  self._HDEntranceUiIns = makeweak(uiIns)
end

-- Original source @SystemSettingField.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetHDEntranceUiIns]
SystemSettingField.GetHDEntranceUiIns = function(self)
  return getfromweak(self._HDEntranceUiIns)
end

-- Original source @SystemSettingField.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetHDSettingsUiIns]
SystemSettingField.SetHDSettingsUiIns = function(self, uiIns)
  self._HDSettingsUiIns = makeweak(uiIns)
end

-- Original source @SystemSettingField.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetHDSettingsUiIns]
SystemSettingField.GetHDSettingsUiIns = function(self)
  return getfromweak(self._HDSettingsUiIns)
end

-- Original source @SystemSettingField.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetGameRule]
SystemSettingField.SetGameRule = function(self, inGameRule)
  self._gameRule = inGameRule
end

-- Original source @SystemSettingField.lua, lines 394-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetGameRule]
SystemSettingField.GetGameRule = function(self)
  return self._gameRule or MatchGameRule.SOLGameRule
end

-- Original source @SystemSettingField.lua, lines 398-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetIsChangingGraphicsPresetHD]
SystemSettingField.SetIsChangingGraphicsPresetHD = function(self, inState)
  self._isChangingGraphicsPrest = inState
end

-- Original source @SystemSettingField.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetIsChangingGraphicsPresetHD]
SystemSettingField.GetIsChangingGraphicsPresetHD = function(self)
  return self._isChangingGraphicsPrest
end

-- Original source @SystemSettingField.lua, lines 406-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCachedTeamMembers]
SystemSettingField.SetCachedTeamMembers = function(self, teamMembers)
  self._cachedTeamMembers = teamMembers
end

-- Original source @SystemSettingField.lua, lines 410-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCachedTeamMembers]
SystemSettingField.GetCachedTeamMembers = function(self)
  return self._cachedTeamMembers
end

-- Original source @SystemSettingField.lua, lines 414-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:AddOverheatWarningCountHD]
SystemSettingField.AddOverheatWarningCountHD = function(self)
  self._OverheatWarningCountHD = self._OverheatWarningCountHD + 1
end

-- Original source @SystemSettingField.lua, lines 418-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetOverheatWarningCountHD]
SystemSettingField.GetOverheatWarningCountHD = function(self)
  return self._OverheatWarningCountHD
end

-- Original source @SystemSettingField.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetPendingOverheatWarningHD]
SystemSettingField.SetPendingOverheatWarningHD = function(self, bPending)
  self._bOverheatWarningPending = bPending
end

-- Original source @SystemSettingField.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetPendingOverheatWarningHD]
SystemSettingField.GetPendingOverheatWarningHD = function(self)
  return self._bOverheatWarningPending
end

-- Original source @SystemSettingField.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetOldDisplayModes]
SystemSettingField.SetOldDisplayModes = function(self, modes)
  self._OldDisplayModes = modes
end

-- Original source @SystemSettingField.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetOldDisplayModes]
SystemSettingField.GetOldDisplayModes = function(self)
  return self._OldDisplayModes
end

-- Original source @SystemSettingField.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetFetchedCommonSettingHashHD]
SystemSettingField.GetFetchedCommonSettingHashHD = function(self)
  return self._FetchedCommonSettingHashHD
end

-- Original source @SystemSettingField.lua, lines 442-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetFetchedCommonSettingHashHD]
SystemSettingField.SetFetchedCommonSettingHashHD = function(self, inHash)
  self._FetchedCommonSettingHashHD = inHash
end

-- Original source @SystemSettingField.lua, lines 447-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetFetchedCommonSettingHashBHD]
SystemSettingField.GetFetchedCommonSettingHashBHD = function(self)
  return self._FetchedCommonSettingHashBHD
end

-- Original source @SystemSettingField.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetFetchedCommonSettingHashBHD]
SystemSettingField.SetFetchedCommonSettingHashBHD = function(self, inHash)
  self._FetchedCommonSettingHashBHD = inHash
end

-- Original source @SystemSettingField.lua, lines 456-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetPendingOverwriteTaskHD]
SystemSettingField.GetPendingOverwriteTaskHD = function(self)
  return self._pendingOverwriteTaskHD
end

-- Original source @SystemSettingField.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetPendingOverwriteTaskHD]
SystemSettingField.SetPendingOverwriteTaskHD = function(self, inTask)
  self._pendingOverwriteTaskHD = inTask
end

-- Original source @SystemSettingField.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetFetchedKeySettingStr]
SystemSettingField.GetFetchedKeySettingStr = function(self)
  return self._fetchedKeySettingStr
end

-- Original source @SystemSettingField.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetFetchedKeySettingStr]
SystemSettingField.SetFetchedKeySettingStr = function(self, inTask)
  self._fetchedKeySettingStr = inTask
end

-- Original source @SystemSettingField.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetFetchedGamepadKeySettingStr]
SystemSettingField.GetFetchedGamepadKeySettingStr = function(self)
  return self._fetchedGamepadKeySettingStr
end

-- Original source @SystemSettingField.lua, lines 478-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetFetchedGamepadKeySettingStr]
SystemSettingField.SetFetchedGamepadKeySettingStr = function(self, inTask)
  self._fetchedGamepadKeySettingStr = inTask
end

-- Original source @SystemSettingField.lua, lines 482-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCurrentHero]
SystemSettingField.GetCurrentHero = function(self)
  return self._currentHero
end

-- Original source @SystemSettingField.lua, lines 486-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCurrentHero]
SystemSettingField.SetCurrentHero = function(self, hero)
  self._currentHero = hero
end

-- Original source @SystemSettingField.lua, lines 490-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetHeroDesc]
SystemSettingField.SetHeroDesc = function(self, uiins)
  self._curHeroDescIns = uiins
end

-- Original source @SystemSettingField.lua, lines 494-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetHeroDesc]
SystemSettingField.GetHeroDesc = function(self)
  return self._curHeroDescIns
end

-- Original source @SystemSettingField.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetPrivacyData]
SystemSettingField.SetPrivacyData = function(self, privacyDataList)
  self._privacyDataList = privacyDataList
end

-- Original source @SystemSettingField.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetPrivacyData]
SystemSettingField.GetPrivacyData = function(self, privacyDataList)
  return self._privacyDataList
end

-- Original source @SystemSettingField.lua, lines 507-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetMobileRootPanel]
SystemSettingField.SetMobileRootPanel = function(self, rootPanel)
  self._mobileRootPanel = makeweak(rootPanel)
end

-- Original source @SystemSettingField.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetMobileRootPanel]
SystemSettingField.GetMobileRootPanel = function(self)
  return getfromweak(self._mobileRootPanel)
end

-- Original source @SystemSettingField.lua, lines 516-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:OnDestroyField]
SystemSettingField.OnDestroyField = function(self)
end

-- Original source @SystemSettingField.lua, lines 519-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:JumpBuyRecharge]
SystemSettingField.JumpBuyRecharge = function(self, isBool)
  if isBool == nil then
    local isBool = self._isBool
    self._isBool = nil
    return isBool
  end
  self._isBool = isBool
end

-- Original source @SystemSettingField.lua, lines 528-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetHDDefaultTab]
SystemSettingField.SetHDDefaultTab = function(self, openTabType)
  self._openTabType = openTabType
end

-- Original source @SystemSettingField.lua, lines 532-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetHDDefaultTab]
SystemSettingField.GetHDDefaultTab = function(self)
  return self._openTabType
end

-- Original source @SystemSettingField.lua, lines 536-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudCommonSetting]
SystemSettingField.SetCloudCommonSetting = function(self, data)
  self._cloudCommonSetting = data
end

-- Original source @SystemSettingField.lua, lines 540-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudCommonSetting]
SystemSettingField.GetCloudCommonSetting = function(self)
  return self._cloudCommonSetting
end

-- Original source @SystemSettingField.lua, lines 544-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudKeySetting]
SystemSettingField.SetCloudKeySetting = function(self, data)
  self._cloudKeySetting = data
end

-- Original source @SystemSettingField.lua, lines 548-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudKeySetting]
SystemSettingField.GetCloudKeySetting = function(self)
  return self._cloudKeySetting
end

-- Original source @SystemSettingField.lua, lines 553-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudGamepadKeySetting]
SystemSettingField.GetCloudGamepadKeySetting = function(self)
  return self._cloudGamepadKeySetting
end

-- Original source @SystemSettingField.lua, lines 558-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudGamepadKeySetting]
SystemSettingField.SetCloudGamepadKeySetting = function(self, data)
  self._cloudGamepadKeySetting = data
end

-- Original source @SystemSettingField.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudSettingMeta]
SystemSettingField.SetCloudSettingMeta = function(self, meta)
  self._cloudSettingMeta = meta
end

-- Original source @SystemSettingField.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudSettingMeta]
SystemSettingField.GetCloudSettingMeta = function(self)
  return self._cloudSettingMeta
end

-- Original source @SystemSettingField.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudSettingCrossHairMeta]
SystemSettingField.SetCloudSettingCrossHairMeta = function(self, meta)
  self._cloudSettingCrossHairMeta = meta
end

-- Original source @SystemSettingField.lua, lines 574-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudSettingCrossHairMeta]
SystemSettingField.GetCloudSettingCrossHairMeta = function(self)
  return self._cloudSettingCrossHairMeta
end

-- Original source @SystemSettingField.lua, lines 578-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudCrossHairSetting]
SystemSettingField.SetCloudCrossHairSetting = function(self, data)
  self._cloudCrossHairSetting = data
end

-- Original source @SystemSettingField.lua, lines 582-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudCrossHairSetting]
SystemSettingField.GetCloudCrossHairSetting = function(self)
  return self._cloudCrossHairSetting
end

-- Original source @SystemSettingField.lua, lines 586-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetGlobalSummaryList]
SystemSettingField.SetGlobalSummaryList = function(self, list)
  self._globalSummaryList = list
end

-- Original source @SystemSettingField.lua, lines 590-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetGlobalSummaryList]
SystemSettingField.GetGlobalSummaryList = function(self)
  return self._globalSummaryList
end

-- Original source @SystemSettingField.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudSettingStats]
SystemSettingField.SetCloudSettingStats = function(self, stats)
  self._cloudSettingStats = stats
end

-- Original source @SystemSettingField.lua, lines 598-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudSettingStats]
SystemSettingField.GetCloudSettingStats = function(self)
  return self._cloudSettingStats or {}
end

-- Original source @SystemSettingField.lua, lines 602-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudSettingAutoUploadJustClosed]
SystemSettingField.SetCloudSettingAutoUploadJustClosed = function(self, bClose)
  self._cloudSettingAutoUploadJustClosed = bClose
end

-- Original source @SystemSettingField.lua, lines 606-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudSettingAutoUploadJustClosed]
SystemSettingField.GetCloudSettingAutoUploadJustClosed = function(self)
  return self._cloudSettingAutoUploadJustClosed
end

-- Original source @SystemSettingField.lua, lines 610-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetCloudSettingCrossHairAutoUploadJustClosed]
SystemSettingField.SetCloudSettingCrossHairAutoUploadJustClosed = function(self, bClose)
  self._cloudSettingCrossHairAutoUploadJustClosed = bClose
end

-- Original source @SystemSettingField.lua, lines 614-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetCloudSettingCrossHairAutoUploadJustClosed]
SystemSettingField.GetCloudSettingCrossHairAutoUploadJustClosed = function(self)
  return self._cloudSettingCrossHairAutoUploadJustClosed
end

-- Original source @SystemSettingField.lua, lines 618-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetClampedSettingID]
SystemSettingField.SetClampedSettingID = function(self, ids)
  self._bClampedSettingID = ids
end

-- Original source @SystemSettingField.lua, lines 622-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetClampedSettingID]
SystemSettingField.GetClampedSettingID = function(self)
  return self._bClampedSettingID
end

-- Original source @SystemSettingField.lua, lines 626-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:SetPSOReportData]
SystemSettingField.SetPSOReportData = function(self, data)
  self._PSOReportData = data
end

-- Original source @SystemSettingField.lua, lines 630-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingField][string:GetPSOReportData]
SystemSettingField.GetPSOReportData = function(self)
  return self._PSOReportData
end

return SystemSettingField
