-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PVEEntryServer
-- Debug sources: @PVEEntryServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PVEEntryServer = {}

-- Original source @PVEEntryServer.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:Ctor]
PVEEntryServer.Ctor = function(self)
  self.Events = {
    evtUpdateMissionRewardInfos = LuaEvent:NewIns("PVEEntryServer.evtUpdateMissionRewardInfos")
  }
  self:InitData()
  self:InitPVESelectionInfo()
end

-- Original source @PVEEntryServer.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:InitData]
PVEEntryServer.InitData = function(self)
  self._pveSettingDataTable = Facade.TableManager:GetTable("PVESetting")
  self._missionDescriptions = self:ParseMissionDescriptions()
end

-- Original source @PVEEntryServer.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:InitPVESelectionInfo]
PVEEntryServer.InitPVESelectionInfo = function(self)
  self._missionSelectionInfo = {
    missionID = 1,
    missionDiffMode = EPVEMissionDifficultyMode.Easy,
    chapterName = "",
    chapterText = "",
    bFirstWinned = false
  }
end

-- Original source @PVEEntryServer.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:InitMissionDescriptions]
PVEEntryServer.InitMissionDescriptions = function(self)
  self._missionDescriptions = self:ParseMissionDescriptions()
end

-- Original source @PVEEntryServer.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetMissionDescriptions]
PVEEntryServer.GetMissionDescriptions = function(self)
  return self._missionDescriptions
end

-- Original source @PVEEntryServer.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:SetMissionID]
PVEEntryServer.SetMissionID = function(self, missionID)
  self._missionSelectionInfo.missionID = missionID
end

-- Original source @PVEEntryServer.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetMissionID]
PVEEntryServer.GetMissionID = function(self)
  return self._missionSelectionInfo.missionID
end

-- Original source @PVEEntryServer.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:SetMissionDiffMode]
PVEEntryServer.SetMissionDiffMode = function(self, missionDiffMode)
  self._missionSelectionInfo.missionDiffMode = missionDiffMode
end

-- Original source @PVEEntryServer.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetMissionDiffMode]
PVEEntryServer.GetMissionDiffMode = function(self)
  return self._missionSelectionInfo.missionDiffMode
end

-- Original source @PVEEntryServer.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionMapID]
PVEEntryServer.GetCurrMissionMapID = function(self)
  local missionID = self:GetMissionID()
  if self._missionDescriptions and self._missionDescriptions[missionID] then
    return self._missionDescriptions[missionID].mapID
  end
end

-- Original source @PVEEntryServer.lua, lines 82-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionChapterName]
PVEEntryServer.GetCurrMissionChapterName = function(self)
  local missionID = self:GetMissionID()
  if self._missionDescriptions and self._missionDescriptions[missionID] then
    return self._missionDescriptions[missionID].chapterName
  end
end

-- Original source @PVEEntryServer.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionChapterText]
PVEEntryServer.GetCurrMissionChapterText = function(self)
  local missionID = self:GetMissionID()
  if self._missionDescriptions and self._missionDescriptions[missionID] then
    return self._missionDescriptions[missionID].chapterText
  end
end

-- Original source @PVEEntryServer.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionThumbnailID]
PVEEntryServer.GetCurrMissionThumbnailID = function(self)
  local missionID = self:GetMissionID()
  if self._missionDescriptions and self._missionDescriptions[missionID] then
    return self._missionDescriptions[missionID].thumbnailID
  end
end

-- Original source @PVEEntryServer.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:HasCurrMissionFirstWinned]
PVEEntryServer.HasCurrMissionFirstWinned = function(self)
  local missionDiffMode = self:GetMissionDiffMode()
  return self._currMissionRewards[missionDiffMode].bFirstWinned
end

-- Original source @PVEEntryServer.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionFirstWinRewards]
PVEEntryServer.GetCurrMissionFirstWinRewards = function(self)
  local missionDiffMode = self:GetMissionDiffMode()
  return self._currMissionRewards[missionDiffMode].firstWinRewards
end

-- Original source @PVEEntryServer.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionCompletedRewards]
PVEEntryServer.GetCurrMissionCompletedRewards = function(self)
  local missionDiffMode = self:GetMissionDiffMode()
  return self._currMissionRewards[missionDiffMode].missionCompletedRewards
end

-- Original source @PVEEntryServer.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionRewardInfos]
PVEEntryServer.GetCurrMissionRewardInfos = function(self)
  return self._currMissionRewards
end

-- Original source @PVEEntryServer.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionPlayerNumMode]
PVEEntryServer.GetCurrMissionPlayerNumMode = function(self)
  local diffcultyLevel = self:GetMissionDiffMode()
  return self._currMissionInfos[diffcultyLevel].playerNumMode
end

-- Original source @PVEEntryServer.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetCurrMissionDiffLevelNum]
PVEEntryServer.GetCurrMissionDiffLevelNum = function(self)
  return self._currMissionDiffLevelNum or 0
end

-- Original source @PVEEntryServer.lua, lines 134-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:UpdateMissionDescriptions]
PVEEntryServer.UpdateMissionDescriptions = function(self)
  local missionIDAsIdx = tostring(self:GetMissionID())
  return self._missionDescriptions[missionIDAsIdx].mapID, self._missionDescriptions[missionIDAsIdx].chapterName, self._missionDescriptions[missionIDAsIdx].chapterText
end

-- Original source @PVEEntryServer.lua, lines 142-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:IsValidMissionDiffcultyMode]
PVEEntryServer.IsValidMissionDiffcultyMode = function(self, missionDiffMode)
  if missionDiffMode >= EPVEMissionDifficultyMode.Easy and missionDiffMode < #EPVEMissionDifficultyMode then
    return true
  end
  return false
end

-- Original source @PVEEntryServer.lua, lines 151-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:ParseMissionDescriptions]
PVEEntryServer.ParseMissionDescriptions = function(self)
  loginfo("PVEEntryServer:ParseMissionDescriptions")
  local missionDescriptions = {}
  for _, v in pairs(self._pveSettingDataTable) do
    missionDescriptions[v.ChapterID] = {
      mapID = v.MapID,
      chapterID = v.ChapterID,
      chapterName = v.ChapterDesc,
      chapterText = v.ChapterText,
      thumbnailID = v.ThumbnailID
    }
  end
  logtable(missionDescriptions)
  return missionDescriptions
end

-- Original source @PVEEntryServer.lua, lines 169-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:UpdateMissionRewardInfos]
PVEEntryServer.UpdateMissionRewardInfos = function(self, missionID, updateHandle)
  self._currMissionRewards = {}
  self._currMissionInfos = {}
  self._currMissionDiffLevelNum = 0
  local res = pb.CSPVEChapterInfoReq:New()
  res.chapter_id = missionID
  res:Request(function(res)
    if res.result ~= 0 then
      return
    end
    for _, v in ipairs(res.reward_list) do
      self._currMissionRewards[v.level] = {
        bFirstWinned = v.is_passed,
        firstWinRewards = v.first_reward_list,
        missionCompletedRewards = v.reward_list
      }
    end
    for _, v in ipairs(res.info_list) do
      self._currMissionInfos[v.level] = {
        diffcultyLevel = v.level,
        playerNumMode = v.sub_mode
      }
    end
    self._currMissionDiffLevelNum = table.nums(res.info_list)
    loginfo("PVEEntryServer:UpdateMissionInfos", missionID, self._currMissionDiffLevelNum)
    logtable(res.info_list, true)
    self._PVEDefaultWeapons = {}
    for k, v in ipairs(res.Props) do
      self._PVEDefaultWeapons[k] = v
    end
    self.Events.evtUpdateMissionRewardInfos:Invoke(self._currMissionRewards)
    if updateHandle then
      updateHandle()
    end
  end)
end

-- Original source @PVEEntryServer.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetDiffModeStart]
PVEEntryServer.GetDiffModeStart = function(self)
  return EPVEMissionDifficultyMode.Easy
end

-- Original source @PVEEntryServer.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetDiffModeEnd]
PVEEntryServer.GetDiffModeEnd = function(self)
  return EPVEMissionDifficultyMode.RealWar
end

-- Original source @PVEEntryServer.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetPVEDefaultWeapons]
PVEEntryServer.GetPVEDefaultWeapons = function(self)
  return self._PVEDefaultWeapons or {}
end

-- Original source @PVEEntryServer.lua, lines 230-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:SetWeapon]
PVEEntryServer.SetWeapon = function(self, weaponSlotID, weaponInfo)
  for _, slotType in pairs(EActualSlotType) do
    if slotType > ESlotType.EquipmentStart and slotType < ESlotType.EquipmentEnd then
      local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      if slot then
        slot:ClearItems()
      end
    end
  end
  if weaponInfo == nil then
    local weaponIdx = self:GetWeaponIdxBySlot(weaponSlotID)
    local defaultWeaponInfo = self._PVEDefaultWeapons[weaponIdx]
    weaponInfo = defaultWeaponInfo
  end
  if table.nums(weaponInfo.load_props) > 0 then
    local propInfo = weaponInfo.load_props[1]
    local itemID = propInfo.id
    local slotType = propInfo.position
    local tempItem = ItemBase:NewIns(itemID, 1, 0, false, ESlotGroup.Player)
    local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    propInfo.loc.pos = targetSlot.slotType
    propInfo.loc.rotate = false
    propInfo.loc.space_id = 1
    propInfo.loc.start_x = 0
    propInfo.loc.start_y = 0
    propInfo.loc.x = 1
    propInfo.loc.y = 1
    Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
  end
end

-- Original source @PVEEntryServer.lua, lines 268-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:GetWeaponIdxBySlot]
PVEEntryServer.GetWeaponIdxBySlot = function(self, weaponSlotID)
  if weaponSlotID == ESlotType.PVEMainWeaponLeft then
    return 1
  elseif weaponSlotID == ESlotType.PVEMainWeaponRight then
    return 2
  end
end

-- Original source @PVEEntryServer.lua, lines 277-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:RecoverWeaponsOnOpenView]
PVEEntryServer.RecoverWeaponsOnOpenView = function(self)
  self:RecoverWeapons(ESlotType.PVEMainWeaponLeft)
  self:RecoverWeapons(ESlotType.PVEMainWeaponRight)
end

-- Original source @PVEEntryServer.lua, lines 282-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:RecoverWeapons]
PVEEntryServer.RecoverWeapons = function(self, slotType)
  local slot = Server.InventoryServer:GetSlot(slotType)
  local weapon = slot:GetEquipItem()
  if not weapon then
    local idx = self:GetWeaponIdxBySlot(slotType)
    if self._PVEDefaultWeapons then
      local weaponInfo = self._PVEDefaultWeapons[idx]
      if weaponInfo then
        self:SetWeapon(slotType, weaponInfo)
      end
    end
  end
end

return PVEEntryServer
