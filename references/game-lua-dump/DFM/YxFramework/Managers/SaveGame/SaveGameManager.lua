-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.SaveGame.SaveGameManager
-- Debug sources: @SaveGameManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SaveGameManager = {}

-- Original source @SaveGameManager.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:Ctor]
SaveGameManager.Ctor = function(self)
  loginfo("SaveGameManager:Ctor")
  self.playerId = nil
  self._saveGame = nil
  self._mapFlowType2bRate = {}
end

-- Original source @SaveGameManager.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:InitSaveGame]
SaveGameManager.InitSaveGame = function(self, playerId)
  if type(playerId) == "string" then
    playerId = UGameplayBlueprintHelper.FStringToInt64(GetWorld(), playerId)
  end
  if type(playerId) == "number" then
    self:_DoInitSaveGame(playerId)
    logframe("SaveGameManager:InitSaveGame(playerId) succeed, playerId:", playerId)
  else
    logframe("SaveGameManager:InitSaveGame(playerId) failed, playerId isnt number")
  end
end

-- Original source @SaveGameManager.lua, lines 44-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:_DoInitSaveGame]
SaveGameManager.DoInitSaveGame = function(self, playerId)
  if IsPS5Family() then
    playerId = 0
  end
  if self.playerId ~= playerId then
    self.playerId = playerId
    if UGameplayStatics.DoesSaveGameExist(SAVE_SLOT_NAME, playerId) then
      self._saveGame = UGameplayStatics.LoadGameFromSlot(SAVE_SLOT_NAME, playerId)
    else
      Facade.ResourceManager:AsyncLoadResource(nil, SAVE_GAME_PATH, self.OnSaveSlotClsLoaded, self)
    end
  end
  Facade.ResourceManager:AsyncLoadResource(nil, MODULE_INFO_STRUCT_PATH, self.OnModuleInfoStructLoaded, self)
end

-- Original source @SaveGameManager.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:OnSaveSlotClsLoaded]
SaveGameManager.OnSaveSlotClsLoaded = function(self, mapPath2ResIns)
  local saveGameCls = mapPath2ResIns[SAVE_GAME_PATH]
  if saveGameCls then
    self._saveGame = UGameplayStatics.CreateSaveGameObject(saveGameCls)
    UGameplayStatics.SaveGameToSlot(self._saveGame, SAVE_SLOT_NAME, self.playerId)
    self:OnSaveGameInited()
  end
end

-- Original source @SaveGameManager.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:OnModuleInfoStructLoaded]
SaveGameManager.OnModuleInfoStructLoaded = function(self, mapPath2ResIns)
  UModuleInfoStruct = mapPath2ResIns[MODULE_INFO_STRUCT_PATH]
end

-- Original source @SaveGameManager.lua, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:OnSaveGameInited]
SaveGameManager.OnSaveGameInited = function(self)
  if isvalid(self._saveGame) then
    self.mapFlowType2SInfoList = self:LoadModuleInfoFromGame()
  end
end

-- Original source @SaveGameManager.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:OnGameFlowChangeLeave]
SaveGameManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if isvalid(self._saveGame) then
  end
end

-- Original source @SaveGameManager.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:Destroy]
SaveGameManager.Destroy = function(self)
  loginfo("SaveGameManager:Destroy")
  self:SaveFrameGameToSlot()
end

-- Original source @SaveGameManager.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:SaveFrameGameToSlot]
SaveGameManager.SaveFrameGameToSlot = function(self)
  if isvalid(self._saveGame) then
    self:SaveModuleInfoUtilityToGame()
    UGameplayStatics.SaveGameToSlot(self._saveGame, SAVE_SLOT_NAME, self.playerId)
  end
end

-- Original source @SaveGameManager.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:DeleteFrameGameInSlot]
SaveGameManager.DeleteFrameGameInSlot = function(self)
  if isvalid(self._saveGame) then
    UGameplayStatics.DeleteGameInSlot(SAVE_SLOT_NAME, self.playerId)
  end
end

-- Original source @SaveGameManager.lua, lines 122-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:SaveModuleInfoToGame]
SaveGameManager.SaveModuleInfoToGame = function(self, curFlowModName2Count, curGameFlowType)
  local curGameFlowName = __DebugOnly_GameFlowName(curGameFlowType)
  if self._saveGame and next(curFlowModName2Count) then
    local moduleInfoList = self._saveGame.moduleInfoList
    local mapKey2Ignore = {}
    for idx = 0, moduleInfoList:Num() - 1 do
      local moduleInfoStruct = self._saveGame.moduleInfoList:Get(idx)
      local gameFlowType = moduleInfoStruct.GameFlowType
      local moduleName = moduleInfoStruct.ModuleName
      if curGameFlowType == gameFlowType and curFlowModName2Count[moduleName] then
        local findCount = curFlowModName2Count[moduleName]
        moduleInfoStruct.Count = moduleInfoStruct.Count + findCount
        mapKey2Ignore[moduleName .. gameFlowType] = true
      end
    end
    for moduleName, count in pairs(curFlowModName2Count) do
      if not mapKey2Ignore[moduleName .. curGameFlowType] and UModuleInfoStruct then
        local moduleInfoStruct = UModuleInfoStruct()
        moduleInfoStruct.ModuleName = moduleName
        moduleInfoStruct.GameFlowType = curGameFlowType
        moduleInfoStruct.GameFlowName = curGameFlowName
        moduleInfoStruct.Count = count
        self._saveGame.moduleInfoList:Add(moduleInfoStruct)
      end
    end
    declare_if_nil(self._mapFlowType2bRate, curGameFlowType, true)
  end
end

-- Original source @SaveGameManager.lua, lines 164-187.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:LoadModuleInfoFromGame]
SaveGameManager.LoadModuleInfoFromGame = function(self)
  local mapFlowType2SInfoList = {}
  if isvalid(self._saveGame) then
    local moduleInfoList = self._saveGame.moduleInfoList
    for idx = 0, moduleInfoList:Num() - 1 do
      local moduleInfoStruct = self._saveGame.moduleInfoList:Get(idx)
      declare_if_nil(mapFlowType2SInfoList, moduleInfoStruct.GameFlowType, {})
      declare_if_nil(self._mapFlowType2bRate, moduleInfoStruct.GameFlowType, true)
      table.insert(mapFlowType2SInfoList[moduleInfoStruct.GameFlowType], {
        moduleName = moduleInfoStruct.ModuleName,
        count = moduleInfoStruct.Count,
        utility = moduleInfoStruct.Utility or 0
      })
    end
    for flowType, moduleInfoList in pairs(mapFlowType2SInfoList) do
      table.sort(moduleInfoList, function(a, b)
        return a.count > b.count
      end)
    end
  end
  return mapFlowType2SInfoList
end

-- Original source @SaveGameManager.lua, lines 189-197.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:GetModuleInfoList]
SaveGameManager.GetModuleInfoList = function(self, curGameFlowType)
  local moduleInfoList = {}
  if isvalid(self._saveGame) and self.mapFlowType2SInfoList then
    moduleInfoList = self.mapFlowType2SInfoList[curGameFlowType] or {}
  end
  return moduleInfoList
end

-- Original source @SaveGameManager.lua, lines 199-228.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:SaveModuleInfoUtilityToGame]
SaveGameManager.SaveModuleInfoUtilityToGame = function(self)
  if isvalid(self._saveGame) then
    local moduleInfoList = self._saveGame.moduleInfoList
    for gameFlowTypeForRate, _ in pairs(self._mapFlowType2bRate) do
      local curFlowTotalCount = 0
      for idx = 0, moduleInfoList:Num() - 1 do
        local moduleInfoStruct = self._saveGame.moduleInfoList:Get(idx)
        local gameFlowType = moduleInfoStruct.GameFlowType
        if gameFlowTypeForRate == gameFlowType then
          curFlowTotalCount = curFlowTotalCount + moduleInfoStruct.Count
        end
      end
      for idx = 0, moduleInfoList:Num() - 1 do
        local moduleInfoStruct = self._saveGame.moduleInfoList:Get(idx)
        local gameFlowType = moduleInfoStruct.GameFlowType
        if gameFlowTypeForRate == gameFlowType then
          moduleInfoStruct.Utility = moduleInfoStruct.Count / curFlowTotalCount
        end
      end
    end
  end
end

return SaveGameManager
