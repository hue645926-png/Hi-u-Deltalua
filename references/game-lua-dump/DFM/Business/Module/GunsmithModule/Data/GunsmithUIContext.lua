-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext
-- Debug sources: @GunsmithUIContext.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContext = {}

-- Original source @GunsmithUIContext.lua, lines 17-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:Ctor]
GunsmithUIContext.Ctor = function(self)
  self._frontend = GunsmithUIContextFrontend:NewIns()
  self._backup = GunsmithUIContextBackup:NewIns()
  self._uiStateData = GunsmithUIStateData:NewIns()
  self._cameraData = GunsmithUICameraData:NewIns()
  self._missionData = GunsmithUIMissionData:NewIns()
  self._rangeData = GunsmithUIRangeData:NewIns()
  self._uiParam = nil
  self._propinfo = nil
  self._focusSocket = nil
  self._lastFocusSocket = nil
  self._weaponItemGUIDFromUser = nil
  self._fastEquipResult = nil
  self._uiID = nil
  self._uiLastID = nil
  self._uiOpreationSource = nil
  self._upgradeLockParts = nil
  self._finetuneMainUICheckBoxState = false
  self._bIsSubStageChangeEnter = false
  self._CSWeaponGetRecommendSharingCodeRes = nil
  self._propinfoFromRange = nil
  self._groupIDFromRange = nil
  self._bIsSameWeaponWithEnterRange = false
  self._bUnSycnRangeSolution = false
  self._weaponGUID4sycnSolution = nil
end

-- Original source @GunsmithUIContext.lua, lines 52-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:Destroy]
GunsmithUIContext.Destroy = function(self)
  releaseobject(self._frontend)
  self._frontend = nil
  releaseobject(self._backup)
  self._backup = nil
  releaseobject(self._uiStateData)
  self._uiStateData = nil
  self._cameraData = nil
  releaseobject(self._missionData)
  self._missionData = nil
  releaseobject(self._rangeData)
  self._rangeData = nil
  self._uiParam = nil
  self._propinfo = nil
  self._focusSocket = nil
  self._lastFocusSocket = nil
  self._fastEquipResult = nil
  self._upgradeLockParts = nil
  self._CSWeaponGetRecommendSharingCodeRes = nil
  self._propinfoFromRange = nil
  self._groupIDFromRange = nil
  self._bIsSameWeaponWithEnterRange = false
  self._bUnSycnRangeSolution = false
  self._weaponGUID4sycnSolution = nil
end

-- Original source @GunsmithUIContext.lua, lines 88-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:Reset]
GunsmithUIContext.Reset = function(self)
  self._uiParam = nil
  self._propinfo = nil
  self._fastEquipResult = nil
  self._upgradeLockParts = nil
  self._CSWeaponGetRecommendSharingCodeRes = nil
end

-- Original source @GunsmithUIContext.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUIID]
GunsmithUIContext.SetUIID = function(self, uiID)
  self._uiID = uiID
end

-- Original source @GunsmithUIContext.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUILastID]
GunsmithUIContext.SetUILastID = function(self, uiLastID)
  self._uiLastID = uiLastID
end

-- Original source @GunsmithUIContext.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetOpreationSource]
GunsmithUIContext.SetOpreationSource = function(self, source)
  self._uiOpreationSource = source
end

-- Original source @GunsmithUIContext.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUIParam]
GunsmithUIContext.SetUIParam = function(self, uiParam)
  self._uiParam = uiParam
end

-- Original source @GunsmithUIContext.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetPropInfo]
GunsmithUIContext.SetPropInfo = function(self, propinfo)
  self._propinfo = propinfo
end

-- Original source @GunsmithUIContext.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetCameraType]
GunsmithUIContext.SetCameraType = function(self, type)
  self._cameraData:SetCameraType(type)
end

-- Original source @GunsmithUIContext.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetCameraDefaultPoint]
GunsmithUIContext.SetCameraDefaultPoint = function(self, point)
  self._cameraData:SetCameraDefaultPoint(point)
end

-- Original source @GunsmithUIContext.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetCameraFocusCenterPoint]
GunsmithUIContext.SetCameraFocusCenterPoint = function(self, point)
  self._cameraData:SetCameraFocusCenterPoint(point)
end

-- Original source @GunsmithUIContext.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetFocusSocket]
GunsmithUIContext.SetFocusSocket = function(self, socket)
  local bIsValid = isvalid(self._focusSocket)
  if bIsValid then
    self:SetLastFocusSocket(self._focusSocket)
  end
  self._focusSocket = socket
end

-- Original source @GunsmithUIContext.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetLastFocusSocket]
GunsmithUIContext.SetLastFocusSocket = function(self, socket)
  self._lastFocusSocket = socket
end

-- Original source @GunsmithUIContext.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetWeaponDescription4SyncFromServer]
GunsmithUIContext.SetWeaponDescription4SyncFromServer = function(self)
  self._backup:SetWeaponDescription4SyncFromServer()
end

-- Original source @GunsmithUIContext.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUIState]
GunsmithUIContext.SetUIState = function(self, state)
  self._uiStateData:SetUIState(state)
end

-- Original source @GunsmithUIContext.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetSimulateUIAnimState]
GunsmithUIContext.SetSimulateUIAnimState = function(self, animState)
  self._uiStateData:SetSimulateUIAnimState(animState)
end

-- Original source @GunsmithUIContext.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetFastEquipResult]
GunsmithUIContext.SetFastEquipResult = function(self, result)
  self._fastEquipResult = result
end

-- Original source @GunsmithUIContext.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUIID]
GunsmithUIContext.GetUIID = function(self)
  return self._uiID
end

-- Original source @GunsmithUIContext.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUILastID]
GunsmithUIContext.GetUILastID = function(self)
  return self._uiLastID
end

-- Original source @GunsmithUIContext.lua, lines 168-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetOpreationSource]
GunsmithUIContext.GetOpreationSource = function(self)
  return self._uiOpreationSource
end

-- Original source @GunsmithUIContext.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetFrontend]
GunsmithUIContext.GetFrontend = function(self)
  return self._frontend
end

-- Original source @GunsmithUIContext.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetBackup]
GunsmithUIContext.GetBackup = function(self)
  return self._backup
end

-- Original source @GunsmithUIContext.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUIStateData]
GunsmithUIContext.GetUIStateData = function(self)
  return self._uiStateData
end

-- Original source @GunsmithUIContext.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetPropInfo]
GunsmithUIContext.GetPropInfo = function(self)
  return self._propinfo
end

-- Original source @GunsmithUIContext.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetItemID]
GunsmithUIContext.GetItemID = function(self)
  return self._uiParam:GetItemID()
end

-- Original source @GunsmithUIContext.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetGUID]
GunsmithUIContext.GetGUID = function(self)
  return self._uiParam:GetGUID()
end

-- Original source @GunsmithUIContext.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetGroupID]
GunsmithUIContext.GetGroupID = function(self)
  return self._uiParam:GetGroupID()
end

-- Original source @GunsmithUIContext.lua, lines 200-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetIsFromUserPropInfo]
GunsmithUIContext.GetIsFromUserPropInfo = function(self)
  local propinfo = self._uiParam:GetUserPropInfo()
  local bUser = isvalid(propinfo)
  return bUser, propinfo
end

-- Original source @GunsmithUIContext.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionID]
GunsmithUIContext.GetMissionID = function(self)
  return self._uiParam:GetMissionID()
end

-- Original source @GunsmithUIContext.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponDescription4Frontend]
GunsmithUIContext.GetWeaponDescription4Frontend = function(self)
  return self._frontend:GetWeaponDescription()
end

-- Original source @GunsmithUIContext.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponDescription4Backup]
GunsmithUIContext.GetWeaponDescription4Backup = function(self)
  return self._backup:GetWeaponDescription()
end

-- Original source @GunsmithUIContext.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponDescription4BackupServer]
GunsmithUIContext.GetWeaponDescription4BackupServer = function(self)
  return self._backup:GetWeaponDescription4Server()
end

-- Original source @GunsmithUIContext.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponDescription4BackupLocal]
GunsmithUIContext.GetWeaponDescription4BackupLocal = function(self)
  return self._backup:GetWeaponDescription4Local()
end

-- Original source @GunsmithUIContext.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponDescription4Sync]
GunsmithUIContext.GetWeaponDescription4Sync = function(self)
  return self._backup:GetWeaponDescription4Sync()
end

-- Original source @GunsmithUIContext.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponSocketSnapshot4FrontEnd]
GunsmithUIContext.GetWeaponSocketSnapshot4FrontEnd = function(self)
  return self._frontend:GetWeaponSocketSnapshot()
end

-- Original source @GunsmithUIContext.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponSocketSnapshot4Backup]
GunsmithUIContext.GetWeaponSocketSnapshot4Backup = function(self)
  return self._backup:GetWeaponSocketSnapshot()
end

-- Original source @GunsmithUIContext.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUIState]
GunsmithUIContext.GetUIState = function(self)
  return self._uiStateData:GetUIState()
end

-- Original source @GunsmithUIContext.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetIsSimulateState]
GunsmithUIContext.GetIsSimulateState = function(self)
  return self._uiStateData:GetIsSimulateState()
end

-- Original source @GunsmithUIContext.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSimulateUIAnimState]
GunsmithUIContext.GetSimulateUIAnimState = function(self)
  return self._uiStateData:GetSimulateUIAnimState()
end

-- Original source @GunsmithUIContext.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetFastEquipResult]
GunsmithUIContext.GetFastEquipResult = function(self)
  return self._fastEquipResult
end

-- Original source @GunsmithUIContext.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetCameraType]
GunsmithUIContext.GetCameraType = function(self)
  return self._cameraData:GetCameraType()
end

-- Original source @GunsmithUIContext.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetCameraDefaultPoint]
GunsmithUIContext.GetCameraDefaultPoint = function(self)
  return self._cameraData:GetCameraDefaultPoint()
end

-- Original source @GunsmithUIContext.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetCameraFocusCenterPoint]
GunsmithUIContext.GetCameraFocusCenterPoint = function(self)
  return self._cameraData:GetCameraFocusCenterPoint()
end

-- Original source @GunsmithUIContext.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetFocusSocket]
GunsmithUIContext.GetFocusSocket = function(self)
  return self._focusSocket
end

-- Original source @GunsmithUIContext.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetLastFocusSocket]
GunsmithUIContext.GetLastFocusSocket = function(self)
  return self._lastFocusSocket
end

-- Original source @GunsmithUIContext.lua, lines 274-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUIParam]
GunsmithUIContext.GetUIParam = function(self)
  return self._uiParam
end

-- Original source @GunsmithUIContext.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetWeaponItemGUIDFormUser]
GunsmithUIContext.SetWeaponItemGUIDFormUser = function(self, weaponGUID)
  self._weaponItemGUIDFromUser = weaponGUID
end

-- Original source @GunsmithUIContext.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponItemGUIDFormUser]
GunsmithUIContext.GetWeaponItemGUIDFormUser = function(self)
  return self._weaponItemGUIDFromUser
end

-- Original source @GunsmithUIContext.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionData]
GunsmithUIContext.GetMissionData = function(self)
  return self._missionData
end

-- Original source @GunsmithUIContext.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:MissionDataReset]
GunsmithUIContext.MissionDataReset = function(self)
  return self._missionData:Reset()
end

-- Original source @GunsmithUIContext.lua, lines 295-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:UpdateMissionData]
GunsmithUIContext.UpdateMissionData = function(self)
  local MissionID = self:GetMissionID()
  self._missionData:UpdateMissionData(MissionID)
end

-- Original source @GunsmithUIContext.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:UpdateMissionEquippedAndUnequippedPartList]
GunsmithUIContext.UpdateMissionEquippedAndUnequippedPartList = function(self)
  self._missionData:UpdateMissionEquippedAndUnequippedPartList()
end

-- Original source @GunsmithUIContext.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionWeaponID]
GunsmithUIContext.GetMissionWeaponID = function(self)
  return self._missionData:GetMissionWeaponID()
end

-- Original source @GunsmithUIContext.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:CanShowMission]
GunsmithUIContext.CanShowMission = function(self)
  return self._missionData:CanShowMission()
end

-- Original source @GunsmithUIContext.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionTitle]
GunsmithUIContext.GetMissionTitle = function(self)
  return self._missionData:GetMissionTitle()
end

-- Original source @GunsmithUIContext.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionDes]
GunsmithUIContext.GetMissionDes = function(self)
  return self._missionData:GetMissionDes()
end

-- Original source @GunsmithUIContext.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionRawItemIDList]
GunsmithUIContext.GetMissionRawItemIDList = function(self)
  return self._missionData:GetMissionRawItemIDList()
end

-- Original source @GunsmithUIContext.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionRawObjective]
GunsmithUIContext.GetMissionRawObjective = function(self)
  return self._missionData:GetMissionRawObjective()
end

-- Original source @GunsmithUIContext.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetMissionItemBase]
GunsmithUIContext.GetMissionItemBase = function(self)
  return self._missionData:GetMissionItemBase()
end

-- Original source @GunsmithUIContext.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetEquippedPartItemIDList]
GunsmithUIContext.SetEquippedPartItemIDList = function(self, equippedPartItemIDList)
  self._missionData:SetEquippedPartItemIDList(equippedPartItemIDList)
end

-- Original source @GunsmithUIContext.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetEquippedPartItemIDList]
GunsmithUIContext.GetEquippedPartItemIDList = function(self)
  return self._missionData:GetEquippedPartItemIDList()
end

-- Original source @GunsmithUIContext.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUnequippedPartItemIDList]
GunsmithUIContext.SetUnequippedPartItemIDList = function(self, unequippedPartItemIDList)
  self._missionData:SetUnequippedPartItemIDList(unequippedPartItemIDList)
end

-- Original source @GunsmithUIContext.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUnequippedPartItemIDList]
GunsmithUIContext.GetUnequippedPartItemIDList = function(self)
  return self._missionData:GetUnequippedPartItemIDList()
end

-- Original source @GunsmithUIContext.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetShowSceneSocketItemMissionUI]
GunsmithUIContext.SetShowSceneSocketItemMissionUI = function(self, bShowSceneSocketItemMissionUI)
  self._missionData:SetShowSceneSocketItemMissionUI(bShowSceneSocketItemMissionUI)
end

-- Original source @GunsmithUIContext.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetShowMainPreviewMissionUI]
GunsmithUIContext.SetShowMainPreviewMissionUI = function(self, bShowMainPreviewMissionUI)
  self._missionData:SetShowMainPreviewMissionUI(bShowMainPreviewMissionUI)
end

-- Original source @GunsmithUIContext.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:IsShowSceneSocketItemMissionUI]
GunsmithUIContext.IsShowSceneSocketItemMissionUI = function(self)
  return self._missionData:IsShowSceneSocketItemMissionUI()
end

-- Original source @GunsmithUIContext.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:IsShowMainPreviewMissionUI]
GunsmithUIContext.IsShowMainPreviewMissionUI = function(self)
  return self._missionData:IsShowMainPreviewMissionUI()
end

-- Original source @GunsmithUIContext.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetRangeGUID]
GunsmithUIContext.GetRangeGUID = function(self)
  return self._rangeData:GetRangeGUID()
end

-- Original source @GunsmithUIContext.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetSOLWeaponSkinID]
GunsmithUIContext.SetSOLWeaponSkinID = function(self, weaponID, skinID, skinGUID)
  self._rangeData:SetSOLWeaponSkinID(weaponID, skinID, skinGUID)
end

-- Original source @GunsmithUIContext.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSOLWeaponSkinIDFromBaseWeaponID]
GunsmithUIContext.GetSOLWeaponSkinIDFromBaseWeaponID = function(self, weaponID)
  return self._rangeData:GetSOLWeaponSkinIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContext.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSOLWeaponSkinGUIDFromBaseWeaponID]
GunsmithUIContext.GetSOLWeaponSkinGUIDFromBaseWeaponID = function(self, weaponID)
  return self._rangeData:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContext.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetSOLWeaponPendantID]
GunsmithUIContext.SetSOLWeaponPendantID = function(self, weaponID, pendantID, pendantGUID)
  self._rangeData:SetSOLWeaponPendantID(weaponID, pendantID, pendantGUID)
end

-- Original source @GunsmithUIContext.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSOLWeaponPendantIDFromBaseWeaponID]
GunsmithUIContext.GetSOLWeaponPendantIDFromBaseWeaponID = function(self, weaponID)
  return self._rangeData:GetSOLWeaponPendantIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContext.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSOLWeaponPendantGUIDFromBaseWeaponID]
GunsmithUIContext.GetSOLWeaponPendantGUIDFromBaseWeaponID = function(self, weaponID)
  return self._rangeData:GetSOLWeaponPendantGUIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContext.lua, lines 394-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSlotType]
GunsmithUIContext.GetSlotType = function(self)
  return self._uiParam:GetSlotType()
end

-- Original source @GunsmithUIContext.lua, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUpgradeLockParts]
GunsmithUIContext.SetUpgradeLockParts = function(self, upgradeLockParts)
  self._upgradeLockParts = upgradeLockParts
end

-- Original source @GunsmithUIContext.lua, lines 403-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUpgradeLockParts]
GunsmithUIContext.GetUpgradeLockParts = function(self)
  return self._upgradeLockParts
end

-- Original source @GunsmithUIContext.lua, lines 407-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:IsUpgradeLockPart]
GunsmithUIContext.IsUpgradeLockPart = function(self, inPartItemID)
  local bIsEmpty = table.isempty(self._upgradeLockParts)
  if bIsEmpty then
    return false
  end
  local bIsResult = false
  for _, lockPart in pairs(self._upgradeLockParts) do
    if tonumber(lockPart) == tonumber(inPartItemID) then
      bIsResult = true
      break
    end
  end
  return bIsResult
end

-- Original source @GunsmithUIContext.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:FinetuneMainUICheckBoxStateReset]
GunsmithUIContext.FinetuneMainUICheckBoxStateReset = function(self)
  self._finetuneMainUICheckBoxState = false
end

-- Original source @GunsmithUIContext.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetFinetuneMainUICheckBoxState]
GunsmithUIContext.SetFinetuneMainUICheckBoxState = function(self, finetuneMainUICheckBoxState)
  self._finetuneMainUICheckBoxState = finetuneMainUICheckBoxState
end

-- Original source @GunsmithUIContext.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetFinetuneMainUICheckBoxState]
GunsmithUIContext.GetFinetuneMainUICheckBoxState = function(self)
  return self._finetuneMainUICheckBoxState
end

-- Original source @GunsmithUIContext.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetIsSubStageChangeEnter]
GunsmithUIContext.SetIsSubStageChangeEnter = function(self, bIsSubStageChangeEnter)
  self._bIsSubStageChangeEnter = bIsSubStageChangeEnter
end

-- Original source @GunsmithUIContext.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetIsSubStageChangeEnter]
GunsmithUIContext.GetIsSubStageChangeEnter = function(self)
  return self._bIsSubStageChangeEnter
end

-- Original source @GunsmithUIContext.lua, lines 442-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetCSWeaponGetRecommendSharingCodeRes]
GunsmithUIContext.SetCSWeaponGetRecommendSharingCodeRes = function(self, res)
  self._CSWeaponGetRecommendSharingCodeRes = res
end

-- Original source @GunsmithUIContext.lua, lines 446-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetKOLRecommend]
GunsmithUIContext.GetKOLRecommend = function(self)
  local bIsValid = self._CSWeaponGetRecommendSharingCodeRes ~= nil
  bIsValid = bIsValid and self._CSWeaponGetRecommendSharingCodeRes.result and self._CSWeaponGetRecommendSharingCodeRes.result == 0
  bIsValid = bIsValid and self._CSWeaponGetRecommendSharingCodeRes.kol_recommend ~= nil
  if not bIsValid then
    return nil
  end
  return self._CSWeaponGetRecommendSharingCodeRes.kol_recommend
end

-- Original source @GunsmithUIContext.lua, lines 456-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetSystemRecommend]
GunsmithUIContext.GetSystemRecommend = function(self)
  local bIsValid = self._CSWeaponGetRecommendSharingCodeRes ~= nil
  bIsValid = bIsValid and self._CSWeaponGetRecommendSharingCodeRes.result and self._CSWeaponGetRecommendSharingCodeRes.result == 0
  bIsValid = bIsValid and self._CSWeaponGetRecommendSharingCodeRes.system_recommend ~= nil
  if not bIsValid then
    return nil
  end
  return self._CSWeaponGetRecommendSharingCodeRes.system_recommend
end

-- Original source @GunsmithUIContext.lua, lines 467-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetPropinfoFromRange]
GunsmithUIContext.SetPropinfoFromRange = function(self, propinfo)
  self._propinfoFromRange = propinfo
end

-- Original source @GunsmithUIContext.lua, lines 471-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetPropinfoFromRange]
GunsmithUIContext.GetPropinfoFromRange = function(self)
  return self._propinfoFromRange
end

-- Original source @GunsmithUIContext.lua, lines 475-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetGroupIDFromRange]
GunsmithUIContext.SetGroupIDFromRange = function(self, groupID)
  self._groupIDFromRange = groupID
end

-- Original source @GunsmithUIContext.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetGroupIDFromRange]
GunsmithUIContext.GetGroupIDFromRange = function(self)
  return self._groupIDFromRange
end

-- Original source @GunsmithUIContext.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetIsSameWeaponWithEnterRange]
GunsmithUIContext.SetIsSameWeaponWithEnterRange = function(self, bIsSameWeaponWithEnterRange)
  self._bIsSameWeaponWithEnterRange = bIsSameWeaponWithEnterRange
end

-- Original source @GunsmithUIContext.lua, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetIsSameWeaponWithEnterRange]
GunsmithUIContext.GetIsSameWeaponWithEnterRange = function(self)
  return self._bIsSameWeaponWithEnterRange
end

-- Original source @GunsmithUIContext.lua, lines 491-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetUnSycnRangeSolution]
GunsmithUIContext.SetUnSycnRangeSolution = function(self, bUnSycnRangeSolution)
  self._bUnSycnRangeSolution = bUnSycnRangeSolution
end

-- Original source @GunsmithUIContext.lua, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetUnSycnRangeSolution]
GunsmithUIContext.GetUnSycnRangeSolution = function(self)
  return self._bUnSycnRangeSolution
end

-- Original source @GunsmithUIContext.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetNeedImport]
GunsmithUIContext.SetNeedImport = function(self, bNeedImport)
  return self._uiParam:SetNeedImport(bNeedImport)
end

-- Original source @GunsmithUIContext.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetNeedImport]
GunsmithUIContext.GetNeedImport = function(self)
  return self._uiParam:GetNeedImport()
end

-- Original source @GunsmithUIContext.lua, lines 507-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetPropinfoFromImport]
GunsmithUIContext.GetPropinfoFromImport = function(self)
  return self._uiParam:GetPropinfoFromImport()
end

-- Original source @GunsmithUIContext.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:SetWeaponGUID4sycnSolution]
GunsmithUIContext.SetWeaponGUID4sycnSolution = function(self, weaponGUID4sycnSolution)
  self._weaponGUID4sycnSolution = weaponGUID4sycnSolution
end

-- Original source @GunsmithUIContext.lua, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIContext][string:GetWeaponGUID4sycnSolution]
GunsmithUIContext.GetWeaponGUID4sycnSolution = function(self)
  return self._weaponGUID4sycnSolution
end

return GunsmithUIContext
