-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoomModule.RoomField
-- Debug sources: @RoomField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomField = {}

-- Original source @RoomField.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetMapNameList].<upvalue:log>
RoomField.GetMapNameList = function(...)
  print("", "[RoomField]", ...)
end

-- Original source @RoomField.lua, lines 22-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:Ctor]
RoomField.Ctor = function(self)
  log("RoomField:Ctor")
  self._curMatchGameMode = EMatchGameMode.SOLGameMode
  self._mapId = 1
  self._matchIndex = 1
  self._selectModeNameList = {}
  self._mapNameList = {}
  self.roomSettings = {
    [EParamType.Basic] = {},
    [EParamType.Advanced] = {},
    [EParamType.SpawnPoint] = {}
  }
  self._curSelectedRoomInfo = nil
  self.matchModeDataTable = Facade.TableManager:GetTable("MatchModeDataConfig")
  self.isGMOpen = false
end

-- Original source @RoomField.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:OnClearField]
RoomField.OnClearField = function(self)
  log("RoomField:OnClearField")
end

-- Original source @RoomField.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetCurSelectedRoomInfo]
RoomField.SetCurSelectedRoomInfo = function(self, roomInfo, dataIdx)
  dataIdx = setdefault(dataIdx, -1)
  if self._curSelectedRoomInfo ~= roomInfo then
    self._curSelectedRoomInfo = roomInfo
    Module.Room.Config.Events.evtCurSelectedRoomInfoChanged:Invoke(self._curSelectedRoomInfo, dataIdx)
  end
end

-- Original source @RoomField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetCurSelectedRoomInfo]
RoomField.GetCurSelectedRoomInfo = function(self, roomInfo)
  return self._curSelectedRoomInfo
end

-- Original source @RoomField.lua, lines 59-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetCurSelectedTeamMateInfo]
RoomField.SetCurSelectedTeamMateInfo = function(self, teamInfo)
  if not teamInfo and self.curSelectedTeamMateInfo or teamInfo and not self.curSelectedTeamMateInfo then
    self.curSelectedTeamMateInfo = teamInfo
  elseif teamInfo and self.curSelectedTeamMateInfo and (self.curSelectedTeamMateInfo.seatId ~= teamInfo.seatId or self.curSelectedTeamMateInfo.isObSeat ~= teamInfo.isObSeat) then
    self.curSelectedTeamMateInfo = teamInfo
  else
    return
  end
  Module.Room.Config.Events.evtCurSelectedTeamMateChanged:Invoke(self.curSelectedTeamMateInfo)
end

-- Original source @RoomField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetCurSelectedTeamMateInfo]
RoomField.GetCurSelectedTeamMateInfo = function(self)
  return self.curSelectedTeamMateInfo
end

-- Original source @RoomField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetLeaveRoomConfirmHandle]
RoomField.GetLeaveRoomConfirmHandle = function(self)
  return self._confirmHandle
end

-- Original source @RoomField.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetLeaveRoomConfirmHandle]
RoomField.SetLeaveRoomConfirmHandle = function(self, handle)
  self._confirmHandle = handle
end

-- Original source @RoomField.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetCardHandle]
RoomField.SetCardHandle = function(self, handle)
  self:CloseCardHandle()
  self.cardHandle = handle
end

-- Original source @RoomField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetCardHandle]
RoomField.GetCardHandle = function(self)
  return self.cardHandle
end

-- Original source @RoomField.lua, lines 100-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:CloseCardHandle]
RoomField.CloseCardHandle = function(self)
  if self.cardHandle then
    Facade.UIManager:CloseUIByHandle(self.cardHandle)
    self.cardHandle = nil
  end
end

-- Original source @RoomField.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomSelectPanelHandle]
RoomField.SetRoomSelectPanelHandle = function(self, handle)
  self.roomSelectPanelHandle = handle
end

-- Original source @RoomField.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomSelectPanelHandle]
RoomField.GetRoomSelectPanelHandle = function(self)
  return self.roomSelectPanelHandle
end

-- Original source @RoomField.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomMainPanelHandle]
RoomField.SetRoomMainPanelHandle = function(self, handle)
  self.roomMainPanelHandle = handle
end

-- Original source @RoomField.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomMainPanelHandle]
RoomField.GetRoomMainPanelHandle = function(self)
  return self.roomMainPanelHandle
end

-- Original source @RoomField.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomCreatePopWindowHandle]
RoomField.SetRoomCreatePopWindowHandle = function(self, handle)
  self.roomCreatePopWindowHandle = handle
end

-- Original source @RoomField.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomCreatePopWindowHandle]
RoomField.GetRoomCreatePopWindowHandle = function(self)
  return self.roomCreatePopWindowHandle
end

-- Original source @RoomField.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetIsInAssembly]
RoomField.GetIsInAssembly = function(self)
  return self._bIsInAssembly
end

-- Original source @RoomField.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetIsInAssembly]
RoomField.SetIsInAssembly = function(self, bInAssembly)
  bInAssembly = setdefault(bInAssembly, false)
  self._bIsInAssembly = bInAssembly
end

-- Original source @RoomField.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetModeIndex]
RoomField.GetModeIndex = function(self)
  log("RoomField:GetModeIndex")
  return self._curMatchGameMode
end

-- Original source @RoomField.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetModeIndex]
RoomField.SetModeIndex = function(self, index)
  log("RoomField:SetModeIndex")
  self._curMatchGameMode = index
end

-- Original source @RoomField.lua, lines 152-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetMapId]
RoomField.GetMapId = function(self)
  log("RoomField:GetMapId")
  return self._mapId
end

-- Original source @RoomField.lua, lines 157-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetMapId]
RoomField.SetMapId = function(self, mapId)
  log("RoomField:SetMapId")
  self._mapId = mapId
end

-- Original source @RoomField.lua, lines 162-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetMatchIndex]
RoomField.GetMatchIndex = function(self)
  log("RoomField:GetMatchIndex")
  return self._matchIndex
end

-- Original source @RoomField.lua, lines 167-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetMatchIndex]
RoomField.SetMatchIndex = function(self, index)
  log("RoomField:SetMatchIndex")
  self._matchIndex = index
end

-- Original source @RoomField.lua, lines 172-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetSelectModeNameList]
RoomField.GetSelectModeNameList = function(self)
  log("RoomField:GetSelectModeNameList")
  return self._selectModeNameList
end

-- Original source @RoomField.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetSelectModeNameList]
RoomField.SetSelectModeNameList = function(self, index, modeName)
  self._selectModeNameList[index] = modeName
end

-- Original source @RoomField.lua, lines 183-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetGameModeByModeName]
RoomField.GetGameModeByModeName = function(self, modeName)
  for gameMode, name in pairs(self._selectModeNameList) do
    if name == modeName then
      return gameMode
    end
  end
  return nil
end

-- Original source @RoomField.lua, lines 193-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetMapIdFromGameModeAndMapName]
RoomField.GetMapIdFromGameModeAndMapName = function(self, gameMode, combineName)
  if self._mapNameList[gameMode] then
    for mapId, name in pairs(self._mapNameList[gameMode]) do
      if name == combineName then
        return mapId
      end
    end
  end
  return nil
end

-- Original source @RoomField.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetMapNameList]
RoomField.GetMapNameList__L205_208 = function(self)
  log("RoomField:GetMapNameList")
  return self._mapNameList
end

-- Original source @RoomField.lua, lines 211-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetMapNameList]
RoomField.SetMapNameList = function(self, gameMode, mapId)
  local mapInfo = Module.GameMode:GetMapInfo(mapId)
  local mapName = mapInfo and mapInfo.MapName or ""
  if not self._mapNameList[gameMode] then
    self._mapNameList[gameMode] = {
      [mapId] = mapName
    }
  else
    self._mapNameList[gameMode][mapId] = mapName
  end
end

-- Original source @RoomField.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetDefaultCombineMapId]
RoomField.GetDefaultCombineMapId = function(self, gameMode)
  if self._mapNameList[gameMode] then
    for mapId, name in pairs(self._mapNameList[gameMode]) do
      return mapId
    end
  end
end

-- Original source @RoomField.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetGMFlag]
RoomField.SetGMFlag = function(self, isOpen)
  self.isGMOpen = isOpen
end

-- Original source @RoomField.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetGMFlag]
RoomField.GetGMFlag = function(self, isOpen)
  return self.isGMOpen
end

-- Original source @RoomField.lua, lines 241-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicSettings]
RoomField.SetRoomBasicSettings = function(self, settings)
  local oldMode = self:GetRoomBasicMode()
  local newMode = settings.mode
  if oldMode and newMode and oldMode.match_mode_id and newMode.match_mode_id then
    local templateId, paramList = RoomLogic.GenDefaultAdvancedParamsByMode(newMode)
    if templateId and paramList then
      self:SetRoomAdvancedSelectedTemplateId(templateId)
      self:SetRoomAdvancedParamsSettings(paramList, true)
    end
  end
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic] = settings
end

-- Original source @RoomField.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicSettings]
RoomField.GetRoomBasicSettings = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic]
end

-- Original source @RoomField.lua, lines 285-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicName]
RoomField.SetRoomBasicName = function(self, roomName)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].roomName = roomName
end

-- Original source @RoomField.lua, lines 290-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicName]
RoomField.GetRoomBasicName = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].roomName
end

-- Original source @RoomField.lua, lines 296-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicIsPublic]
RoomField.SetRoomBasicIsPublic = function(self, isPublic)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].isPublic = isPublic
end

-- Original source @RoomField.lua, lines 301-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicIsPublic]
RoomField.GetRoomBasicIsPublic = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].isPublic
end

-- Original source @RoomField.lua, lines 307-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicPwd]
RoomField.SetRoomBasicPwd = function(self, pwd)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].roomPwd = pwd
end

-- Original source @RoomField.lua, lines 312-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicPwd]
RoomField.GetRoomBasicPwd = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].roomPwd
end

-- Original source @RoomField.lua, lines 318-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicGameRule]
RoomField.SetRoomBasicGameRule = function(self, rule)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].gameRule = rule
end

-- Original source @RoomField.lua, lines 323-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicGameRule]
RoomField.GetRoomBasicGameRule = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].gameRule
end

-- Original source @RoomField.lua, lines 329-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicMode]
RoomField.SetRoomBasicMode = function(self, mode)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].mode = mode
end

-- Original source @RoomField.lua, lines 334-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicMode]
RoomField.GetRoomBasicMode = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].mode
end

-- Original source @RoomField.lua, lines 340-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicAllowEdit]
RoomField.SetRoomBasicAllowEdit = function(self, bAllowEdit)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].isAllowEdit = bAllowEdit
end

-- Original source @RoomField.lua, lines 345-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicAllowEdit]
RoomField.GetRoomBasicAllowEdit = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].isAllowEdit
end

-- Original source @RoomField.lua, lines 350-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomBasicAllowEditMatchInfo]
RoomField.SetRoomBasicAllowEditMatchInfo = function(self, bAllowEditMatchInfo)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  self.roomSettings[EParamType.Basic].isAllowEditMatchInfo = bAllowEditMatchInfo
end

-- Original source @RoomField.lua, lines 355-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomBasicAllowEditMatchInfo]
RoomField.GetRoomBasicAllowEditMatchInfo = function(self)
  declare_if_nil(self.roomSettings, EParamType.Basic, {})
  return self.roomSettings[EParamType.Basic].isAllowEditMatchInfo
end

-- Original source @RoomField.lua, lines 366-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomAdvancedParamsSettingsByParamId]
RoomField.GetRoomAdvancedParamsSettingsByParamId = function(self, paramId)
  if not paramId then
    return
  end
  declare_if_nil(self.roomSettings, EParamType.Advanced, {})
  declare_if_nil(self.roomSettings[EParamType.Advanced], "Params", {})
  return self.roomSettings[EParamType.Advanced].Params[paramId]
end

-- Original source @RoomField.lua, lines 373-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomAdvancedSelectedTemplateId]
RoomField.SetRoomAdvancedSelectedTemplateId = function(self, templateId)
  declare_if_nil(self.roomSettings, EParamType.Advanced, {})
  self.roomSettings[EParamType.Advanced].templateID = templateId
end

-- Original source @RoomField.lua, lines 378-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomAdvancedSelectedTemplateId]
RoomField.GetRoomAdvancedSelectedTemplateId = function(self)
  declare_if_nil(self.roomSettings, EParamType.Advanced, {})
  return self.roomSettings[EParamType.Advanced].templateID
end

-- Original source @RoomField.lua, lines 383-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomAdvancedParamsSettings]
RoomField.GetRoomAdvancedParamsSettings = function(self)
  declare_if_nil(self.roomSettings, EParamType.Advanced, {})
  declare_if_nil(self.roomSettings[EParamType.Advanced], "Params", {})
  return self.roomSettings[EParamType.Advanced].Params
end

-- Original source @RoomField.lua, lines 390-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetRoomAdvancedParamByID]
RoomField.SetRoomAdvancedParamByID = function(self, paramId, val)
  if paramId and val then
    declare_if_nil(self.roomSettings, EParamType.Advanced, {})
    declare_if_nil(self.roomSettings[EParamType.Advanced], "Params", {})
    self.roomSettings[EParamType.Advanced].Params[paramId] = val
  end
end

-- Original source @RoomField.lua, lines 398-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetRoomAdvanceParamsSettingsByParamType]
RoomField.GetRoomAdvanceParamsSettingsByParamType = function(self, paramType)
  if not paramType then
    return
  end
  declare_if_nil(self.roomSettings, EParamType.Advanced, {})
  declare_if_nil(self.roomSettings[EParamType.Advanced], "Params", {})
  for paramId, val in pairs(self.roomSettings[EParamType.Advanced].Params) do
    local paramConfig = RoomLogic.GetParamConfigByParamID(paramId)
    if paramConfig and paramConfig.ParamType and paramConfig.ParamType == paramType then
      return val
    end
  end
  return nil
end

-- Original source @RoomField.lua, lines 416-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:SetSpawnPointSetting]
RoomField.SetSpawnPointSetting = function(self, teamId, spawnPointType)
  self.roomSettings[EParamType.SpawnPoint] = setdefault(self.roomSettings[EParamType.SpawnPoint], {})
  self.roomSettings[EParamType.SpawnPoint][teamId] = spawnPointType
end

-- Original source @RoomField.lua, lines 421-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetSpawnPointSetting]
RoomField.GetSpawnPointSetting = function(self, teamId)
  self.roomSettings[EParamType.SpawnPoint] = setdefault(self.roomSettings[EParamType.SpawnPoint], {})
  return self.roomSettings[EParamType.SpawnPoint][teamId] or 0
end

-- Original source @RoomField.lua, lines 426-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:GetAllSpawnPointSetting]
RoomField.GetAllSpawnPointSetting = function(self)
  self.roomSettings[EParamType.SpawnPoint] = setdefault(self.roomSettings[EParamType.SpawnPoint], {})
  return self.roomSettings[EParamType.SpawnPoint]
end

-- Original source @RoomField.lua, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.RoomField][string:ClearSpawnPointSetting]
RoomField.ClearSpawnPointSetting = function(self)
  self.roomSettings[EParamType.SpawnPoint] = {}
end

return RoomField
