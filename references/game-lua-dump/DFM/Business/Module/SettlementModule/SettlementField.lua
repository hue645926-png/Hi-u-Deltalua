-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementField
-- Debug sources: @SettlementField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementField = {}

-- Original source @SettlementField.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:Ctor].<upvalue:log>
SettlementField.Ctor = function(...)
  loginfo("xxww", "[SettlementField]", ...)
end

-- Original source @SettlementField.lua, lines 20-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:Ctor]
SettlementField.Ctor__L20_54 = function(self)
  log("SettlementField:Ctor")
  self.bNotAutoContinue = false
  self._isSpecialPopOpen = nil
  self._curMapIsUnload = nil
  self.bgVideoViewHandle = nil
  self._solEliminationReplay = nil
  self.cutSceneSector = nil
  self.contributionTypeToName = {}
  self.bGMEnableShowPlayTime = nil
  self.sector2LevelSequence = {}
  self.sector2FocusLocation = {}
  self.mapIdTagSector = nil
  self.pingStatistics = {
    AvgPing = 0,
    SDPing = 0,
    Over200msCounts = 0
  }
  self.playerUin2TitleInfo = {}
  self._mapName = nil
  self._uiIdList = {}
  self.matchReviewInfo = {}
  self.fixedPointInfos = {}
  self.stubLevelSequenceRes = ResStub:NewIns("stubLevelSequenceRes")
  self.playSeqActor = nil
end

-- Original source @SettlementField.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetGameSettlementUIIDList]
SettlementField.SetGameSettlementUIIDList = function(self, uiIdList)
  logwarning("SettlementField:SetGameSettlementUIIDList ", table.concat(Table.Transform(uiIdList, function(_, uiId)
    return {
      {
        UIName2ID.GetNameByID(uiId) or "UNKNOWN"
      }
    }
  end), ", "))
  self._uiIdList = uiIdList
end

-- Original source @SettlementField.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetGameSettlementUIIDList]
SettlementField.GetGameSettlementUIIDList = function(self)
  return self._uiIdList
end

-- Original source @SettlementField.lua, lines 66-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetGameSettlementPreUIID]
SettlementField.GetGameSettlementPreUIID = function(self, uiID)
  for key, value in ipairs(self._uiIdList) do
    if uiID == value and 2 < key then
      loginfo("SettlementField:GetGameSettlementPreUIID ", UIName2ID.GetNameByID(self._uiIdList[key - 1]) or "UNKNOWN", UIName2ID.GetNameByID(uiID) or "UNKNOWN")
      return self._uiIdList[key - 1]
    end
  end
  loginfo("SettlementField:GetGameSettlementPreUIID - None", UIName2ID.GetNameByID(uiID) or "UNKNOWN")
  return nil
end

-- Original source @SettlementField.lua, lines 77-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetGameSettlementNextUIID]
SettlementField.GetGameSettlementNextUIID = function(self, uiID)
  for key, value in ipairs(self._uiIdList) do
    if uiID == value and key < #self._uiIdList then
      loginfo("SettlementField:GetGameSettlementNextUIID ", UIName2ID.GetNameByID(uiID) or "UNKNOWN", UIName2ID.GetNameByID(self._uiIdList[key + 1]) or "UNKNOWN")
      return self._uiIdList[key + 1]
    end
  end
  loginfo("SettlementField:GetGameSettlementNextUIID - None", UIName2ID.GetNameByID(uiID) or "UNKNOWN")
  return nil
end

-- Original source @SettlementField.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetIsSpecialPopOpen]
SettlementField.GetIsSpecialPopOpen = function(self)
  return self._isSpecialPopOpen
end

-- Original source @SettlementField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetIsSpecialPopOpen]
SettlementField.SetIsSpecialPopOpen = function(self, isOpen)
  self._isSpecialPopOpen = isOpen
end

-- Original source @SettlementField.lua, lines 96-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetCurMapIsUnload]
SettlementField.SetCurMapIsUnload = function(self, isUnload, bForce)
  bForce = setdefault(bForce, false)
  if not bForce and isUnload and not self._curMapIsUnload and not SettlementLogic.NeedToUnLoadMap() then
    return
  end
  self._curMapIsUnload = isUnload
end

-- Original source @SettlementField.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetCurMapIsUnload]
SettlementField.GetCurMapIsUnload = function(self)
  return self._curMapIsUnload
end

-- Original source @SettlementField.lua, lines 111-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetDeathDamageInfo]
SettlementField.GetDeathDamageInfo = function(self)
  local msgStr = "[DeathDamageInfo] SettlementField:GetDeathDamageInfo, get struct: " .. tostring(self._cacheDamageRecordViewStruct) .. " isvalid: " .. tostring(isvalid(self._cacheDamageRecordViewStruct))
  loginfo(msgStr)
  return self._cacheDamageRecordViewStruct
end

-- Original source @SettlementField.lua, lines 118-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetDeathDamageInfo]
SettlementField.SetDeathDamageInfo = function(self, InDamageRecordViewStruct, currentPlayerUin)
  if isvalid(InDamageRecordViewStruct) then
    self._cacheDamageRecordViewStruct = ULuautils.CopyStruct(InDamageRecordViewStruct)
    self._playerUin = currentPlayerUin
    local msgStr = "[DeathDamageInfo] SettlementField:SetDeathDamageInfo, copy struct: " .. tostring(self._cacheDamageRecordViewStruct) .. " isvalid: " .. tostring(isvalid(self._cacheDamageRecordViewStruct))
    loginfo(msgStr)
  end
end

-- Original source @SettlementField.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:ClearDeathDamageInfo]
SettlementField.ClearDeathDamageInfo = function(self)
  self._playerUin = nil
  if self._cacheDamageRecordViewStruct then
    self._cacheDamageRecordViewStruct = nil
    local msgStr = "[DeathDamageInfo] SettlementField:ClearDeathDamageInfo"
    loginfo(msgStr)
  end
end

-- Original source @SettlementField.lua, lines 137-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetPlayerUin]
SettlementField.GetPlayerUin = function(self)
  if self._playerUin then
    return self._playerUin
  end
  return Facade.GameFlowManager:GetPlayerUin()
end

-- Original source @SettlementField.lua, lines 145-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetAllWeaponPart]
SettlementField.GetAllWeaponPart = function(self)
  if self._mpWeaponParts then
    return self._mpWeaponParts
  end
  self._mpWeaponParts = {}
  local MPWeaponPartsTable = Facade.TableManager:GetTable("WeaponSystem/MPWeaponLevelParts")
  if MPWeaponPartsTable then
    for key, value in MPWeaponPartsTable:LessGCPairs() do
      if value then
        if not self._mpWeaponParts[value.RecFunctionId] then
          self._mpWeaponParts[value.RecFunctionId] = {}
        end
        table.insert(self._mpWeaponParts[value.RecFunctionId], {
          Level = value.Level,
          Exp = value.Exp,
          ExpSum = value.ExpSum
        })
      end
    end
    for _, value in pairs(self._mpWeaponParts) do
      table.sort(value, function(a, b)
        return a.Level < b.Level
      end)
    end
  end
  return self._mpWeaponParts
end

-- Original source @SettlementField.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetSOLEliminationReplay]
SettlementField.SetSOLEliminationReplay = function(self, ret)
  self._solEliminationReplay = ret
end

-- Original source @SettlementField.lua, lines 178-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetSOLEliminationReplay]
SettlementField.GetSOLEliminationReplay = function(self)
  loginfo("SettlementField:GetSOLEliminationReplay = ", self._solEliminationReplay)
  return self._solEliminationReplay
end

-- Original source @SettlementField.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:SetSOLMatchReviewMapName]
SettlementField.SetSOLMatchReviewMapName = function(self, mapName)
  self._mapName = mapName
end

-- Original source @SettlementField.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:GetSOLMatchReviewMapName]
SettlementField.GetSOLMatchReviewMapName = function(self)
  loginfo("SettlementField:GetSOLMatchReviewMapName = ", self._mapName)
  return self._mapName
end

-- Original source @SettlementField.lua, lines 196-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:ResetGameSettlementAll]
SettlementField.ResetGameSettlementAll = function(self)
  loginfo("SettlementField:ResetGameSettlementAll")
  self._mapName = nil
  self._solEliminationReplay = false
  self._uiIdList = {}
  self.bNotAutoContinue = false
  self.cutSceneSector = nil
  self.contributionTypeToName = {}
  self.playerUin2TitleInfo = {}
  self:ClearDeathDamageInfo()
  self.playSeqActor = nil
  self.gameSettlementInProgress = false
end

-- Original source @SettlementField.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:ResetAll]
SettlementField.ResetAll = function(self)
  self:ResetGameSettlementAll()
  self._isSpecialPopOpen = nil
end

-- Original source @SettlementField.lua, lines 219-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementField][string:CacheCVars]
SettlementField.CacheCVars = function(self)
  self.bSkipLoadingLevelsDuringSettlement = UHardwareParamHelper.GetConsoleVariableRefIntValue("settlement.SkipLoadingLevelsDuringSettlement") > 0
  self.bUseLevelMemoryOpt = 0 < UHardwareParamHelper.GetConsoleVariableRefIntValue("settlement.UseLevelMemoryOpt")
  self.bTurnOffBackgroundVideo = 0 < UHardwareParamHelper.GetConsoleVariableRefIntValue("Settlement.TurnOffBackgroundVideo")
  loginfo("SettlementField:CacheCVars", self.bSkipLoadingLevelsDuringSettlement, self.bUseLevelMemoryOpt, self.bTurnOffBackgroundVideo)
end

return SettlementField
