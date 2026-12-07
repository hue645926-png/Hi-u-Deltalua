-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData
-- Debug sources: @GunsmithUIMissionData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIMissionData = {}

-- Original source @GunsmithUIMissionData.lua, lines 12-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:Ctor]
GunsmithUIMissionData.Ctor = function(self)
  self._missionID = nil
  self._weaponID = 0
  self._bCanShowMission = false
  self._missionTitle = nil
  self._missionDes = nil
  self._missionRawItemIDList = nil
  self._missionRawObjective = nil
  self._missionItemBase = ItemBase:NewIns()
  self._equippedPartItemIDList = nil
  self._unequippedPartItemIDList = nil
  self._bShowSceneSocketItemMissionUI = false
  self._bShowMainPreviewMissionUI = false
end

-- Original source @GunsmithUIMissionData.lua, lines 29-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:Destroy]
GunsmithUIMissionData.Destroy = function(self)
  self._missionID = nil
  self._missionTitle = nil
  self._missionDes = nil
  self._missionRawItemIDList = nil
  self._missionRawObjective = nil
  self._missionItemBase = nil
end

-- Original source @GunsmithUIMissionData.lua, lines 38-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:Reset]
GunsmithUIMissionData.Reset = function(self)
  self._missionID = nil
  self._weaponID = 0
  self._bCanShowMission = false
  self._missionTitle = nil
  self._missionDes = nil
  self._missionRawItemIDList = nil
  self._missionRawObjective = nil
  self._bShowSceneSocketItemMissionUI = false
  self._bShowMainPreviewMissionUI = false
end

-- Original source @GunsmithUIMissionData.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionID]
GunsmithUIMissionData.SetMissionID = function(self, missionID)
  self._missionID = missionID
end

-- Original source @GunsmithUIMissionData.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionID]
GunsmithUIMissionData.GetMissionID = function(self)
  return self._missionID
end

-- Original source @GunsmithUIMissionData.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionWeaponID]
GunsmithUIMissionData.SetMissionWeaponID = function(self, weaponID)
  self._weaponID = weaponID
end

-- Original source @GunsmithUIMissionData.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionWeaponID]
GunsmithUIMissionData.GetMissionWeaponID = function(self)
  return self._weaponID
end

-- Original source @GunsmithUIMissionData.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetCanShowMission]
GunsmithUIMissionData.SetCanShowMission = function(self, bShowMission)
  self._bCanShowMission = bShowMission
end

-- Original source @GunsmithUIMissionData.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:CanShowMission]
GunsmithUIMissionData.CanShowMission = function(self)
  return self._bCanShowMission
end

-- Original source @GunsmithUIMissionData.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionTitle]
GunsmithUIMissionData.SetMissionTitle = function(self, missionTitle)
  self._missionTitle = missionTitle
end

-- Original source @GunsmithUIMissionData.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionTitle]
GunsmithUIMissionData.GetMissionTitle = function(self)
  return self._missionTitle
end

-- Original source @GunsmithUIMissionData.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionDes]
GunsmithUIMissionData.SetMissionDes = function(self, missionDes)
  self._missionDes = missionDes
end

-- Original source @GunsmithUIMissionData.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionDes]
GunsmithUIMissionData.GetMissionDes = function(self)
  return self._missionDes
end

-- Original source @GunsmithUIMissionData.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionRawItemIDList]
GunsmithUIMissionData.SetMissionRawItemIDList = function(self, missionRawItemIDList)
  self._missionRawItemIDList = missionRawItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionRawItemIDList]
GunsmithUIMissionData.GetMissionRawItemIDList = function(self)
  return self._missionRawItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetMissionRawObjective]
GunsmithUIMissionData.SetMissionRawObjective = function(self, missionRawObjective)
  self._missionRawObjective = missionRawObjective
end

-- Original source @GunsmithUIMissionData.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionRawObjective]
GunsmithUIMissionData.GetMissionRawObjective = function(self)
  return self._missionRawObjective
end

-- Original source @GunsmithUIMissionData.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetMissionItemBase]
GunsmithUIMissionData.GetMissionItemBase = function(self)
  return self._missionItemBase
end

-- Original source @GunsmithUIMissionData.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetEquippedPartItemIDList]
GunsmithUIMissionData.SetEquippedPartItemIDList = function(self, equippedPartItemIDList)
  self._equippedPartItemIDList = equippedPartItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetEquippedPartItemIDList]
GunsmithUIMissionData.GetEquippedPartItemIDList = function(self)
  return self._equippedPartItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetUnequippedPartItemIDList]
GunsmithUIMissionData.SetUnequippedPartItemIDList = function(self, unequippedPartItemIDList)
  self._unequippedPartItemIDList = unequippedPartItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:GetUnequippedPartItemIDList]
GunsmithUIMissionData.GetUnequippedPartItemIDList = function(self)
  return self._unequippedPartItemIDList
end

-- Original source @GunsmithUIMissionData.lua, lines 127-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:UpdateMissionData]
GunsmithUIMissionData.UpdateMissionData = function(self, missionID)
  self:SetMissionID(missionID)
  local bMissionOpen = missionID ~= nil and missionID ~= 0
  self:UpdateMissionUIState(bMissionOpen)
  GunsmithMissionLogic.UpdateMissionData()
end

-- Original source @GunsmithUIMissionData.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:UpdateMissionEquippedAndUnequippedPartList]
GunsmithUIMissionData.UpdateMissionEquippedAndUnequippedPartList = function(self)
  GunsmithMissionLogic.UpdateMissionEquippedAndUnequippedPartList()
end

-- Original source @GunsmithUIMissionData.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:UpdateMissionUIState]
GunsmithUIMissionData.UpdateMissionUIState = function(self, bMissionOpen)
  self._bShowSceneSocketItemMissionUI = bMissionOpen
  self._bShowMainPreviewMissionUI = bMissionOpen
end

-- Original source @GunsmithUIMissionData.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetShowSceneSocketItemMissionUI]
GunsmithUIMissionData.SetShowSceneSocketItemMissionUI = function(self, bShowSceneSocketItemMissionUI)
  self._bShowSceneSocketItemMissionUI = bShowSceneSocketItemMissionUI
end

-- Original source @GunsmithUIMissionData.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:SetShowMainPreviewMissionUI]
GunsmithUIMissionData.SetShowMainPreviewMissionUI = function(self, bShowMainPreviewMissionUI)
  self._bShowMainPreviewMissionUI = bShowMainPreviewMissionUI
end

-- Original source @GunsmithUIMissionData.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:IsShowSceneSocketItemMissionUI]
GunsmithUIMissionData.IsShowSceneSocketItemMissionUI = function(self)
  return self._bCanShowMission and self._bShowSceneSocketItemMissionUI
end

-- Original source @GunsmithUIMissionData.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.GunsmithUIMissionData][string:IsShowMainPreviewMissionUI]
GunsmithUIMissionData.IsShowMainPreviewMissionUI = function(self)
  return self._bCanShowMission and self._bShowMainPreviewMissionUI
end

return GunsmithUIMissionData
