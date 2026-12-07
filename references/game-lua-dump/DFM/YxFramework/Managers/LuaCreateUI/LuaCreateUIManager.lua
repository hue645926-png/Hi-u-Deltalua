-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager
-- Debug sources: @LuaCreateUIManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaCreateUIManager = {}

-- Original source @LuaCreateUIManager.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryBindLua].<upvalue:log>
LuaCreateUIManager.TryBindLua = function(...)
  loginfo("***LuaWidgetCreateManager", ...)
end

-- Original source @LuaCreateUIManager.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryAutoPreCreateEnterGameFlow].<upvalue:warning>
LuaCreateUIManager.TryAutoPreCreateEnterGameFlow = function(...)
  logwarning("***LuaWidgetCreateManager", ...)
end

-- Original source @LuaCreateUIManager.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:DumpDebugInfo].<upvalue:err>
LuaCreateUIManager.DumpDebugInfo = function(...)
  logerror("***LuaWidgetCreateManager", ...)
end

-- Original source @LuaCreateUIManager.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryBindLua].<upvalue:getCreateMgr>
LuaCreateUIManager.TryBindLua__L38_43 = function()
  if not LuaWidgetCreateMgrIns then
    LuaWidgetCreateMgrIns = ULuaWidgetCreateManager.Get()
  end
  return LuaWidgetCreateMgrIns
end

-- Original source @LuaCreateUIManager.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:Ctor]
LuaCreateUIManager.Ctor = function(self)
  self._bindLuaUIDict = {}
  self._taskIdList = {}
  self._uiLoadResDict = setmetatable({}, weakmeta_value)
  self._delayBindInFrontEnd = {}
end

-- Original source @LuaCreateUIManager.lua, lines 53-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:Destroy]
LuaCreateUIManager.Destroy = function(self)
end

-- Original source @LuaCreateUIManager.lua, lines 56-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:OnGameFlowChangeEnter]
LuaCreateUIManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    self:_TryRegisterFrontEndBindLuaTask()
    self:_TryAutoPreCreateEnterGameFlow(gameFlowType)
  elseif gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse then
    self:_TryAutoPreCreateEnterGameFlow(gameFlowType)
  elseif gameFlowType == EGameFlowStageType.Game then
    self:_ResetFrontEndData()
    self:_CleanAllCacheInGame()
    if bNeedSetSlateProfileFlag then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.StartProfile 1", nil)
    end
  end
end

-- Original source @LuaCreateUIManager.lua, lines 72-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:OnGameFlowChangeLeave]
LuaCreateUIManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:_RemoveAllTask()
  if gameFlowType == EGameFlowStageType.Game and bNeedSetSlateProfileFlag then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.StartProfile 0", nil)
  end
end

-- Original source @LuaCreateUIManager.lua, lines 83-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:CreateUIById]
LuaCreateUIManager.CreateUIById = function(self, uiId, uiResIns)
  local uiIns
  local uiSetting = UITable[uiId]
  local bindLuaUIList = self._bindLuaUIDict[uiId]
  if bindLuaUIList and 0 < #bindLuaUIList then
    uiIns = bindLuaUIList[1]
    table.remove(bindLuaUIList, 1)
    getCreateMgr():RealUseLuaUI(uiId, uiIns)
    RefUtil.RemoveRef(uiIns)
    if isvalid(uiIns) then
      log("CreateUIById, use bind lua ui pool, id:", uiId, "name:", uiSetting.BPKey, uiIns)
      return uiIns
    else
      err("CreateUIById, use bind lua ui pool fail, uiIns invalid, id:", uiId, "name:", uiSetting.BPKey)
    end
  end
  if not isvalid(uiResIns) then
    logerror("CreateUIById fail uiResIns is invalid, id:", uiId, "name:", uiSetting.BPKey)
    return nil
  end
  uiIns = getCreateMgr():CreateByUIIdAndName(GetGameInstance(), uiResIns, nil, uiId, uiSetting.BPKey)
  return uiIns
end

-- Original source @LuaCreateUIManager.lua, lines 112-146.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:TryPreCreateUI]
LuaCreateUIManager.TryPreCreateUI = function(self, mapNavId2UIIns)
  if not mapNavId2UIIns then
    err("TryPreCreateUI, mapNavId2UIIns is nil")
    return
  end
  if Facade.UIManager:GetIsLowMemoryState() then
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bInFrontend = not table.contains(NotPreCreateGameFlowTypes, curGameFlow)
  if not bInFrontend then
    log("TryPreCreateUI, not in front end", curGameFlow)
  end
  for uiId, uiRes in pairs(mapNavId2UIIns) do
    local preprocessConfig = LuaPreprocessUIConfig.GetConfigByUIId(uiId)
    if preprocessConfig then
      if preprocessConfig.bNeedPreCreate then
        self._uiLoadResDict[uiId] = uiRes
        if bInFrontend then
          local idx = 0
          while idx < preprocessConfig.defaultPreCreateNum do
            self:PreCreateUIById(uiId, uiRes)
            idx = idx + 1
          end
        end
      else
        warning("bNeedPreCreate is false", uiId, UIName2ID.GetNameByID(uiId))
      end
    end
  end
end

-- Original source @LuaCreateUIManager.lua, lines 148-156.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:PreCreateUIById]
LuaCreateUIManager.PreCreateUIById = function(self, uiId, uiResIns)
  log("PreCreateUIById begin", uiId, EnableFramingCreate)
  self._uiLoadResDict[uiId] = uiResIns
  if EnableFramingCreate then
    Facade.LuaFramingManager:RegisterFrameTask(self._DoPreCreateUIById, self, {uiId, uiResIns})
  else
    self:_DoPreCreateUIById(uiId, uiResIns)
  end
end

-- Original source @LuaCreateUIManager.lua, lines 158-183.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_DoPreCreateUIById]
LuaCreateUIManager.DoPreCreateUIById = function(self, uiId, uiResIns)
  if not getCreateMgr():IsEnablePreCreated() then
    log("IsEnablePreCreated is false", uiId)
    return
  end
  local uiSetting = UITable[uiId]
  log("PreCreateUIById, id:", uiId, "name:", uiSetting.BPKey)
  if not isvalid(uiResIns) then
    logerror("PreCreateUIById fail uiResIns is invalid, id:", uiId, "name:", uiSetting.BPKey)
    return
  end
  local ret = getCreateMgr():PreCreateByUIIdAndName(GetGameInstance(), uiResIns, nil, uiId, uiSetting.BPKey)
  if not ret then
    return
  end
  if getCreateMgr():IsEnableFramingBindLua() then
    local preprocessConfig = LuaPreprocessUIConfig.GetConfigByUIId(uiId)
    if preprocessConfig and preprocessConfig.bNeedFramingBindLua then
      table.insert(self._delayBindInFrontEnd, {uiId})
      self:_TryRegisterBindLuaTask()
    end
  end
end

-- Original source @LuaCreateUIManager.lua, lines 185-188.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_RemoveAllTask]
LuaCreateUIManager.RemoveAllTask = function(self)
  log("_RemoveAllTask")
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
end

-- Original source @LuaCreateUIManager.lua, lines 190-206.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryBindLua]
LuaCreateUIManager.TryBindLua__L190_206 = function(self, uiId)
  log("_TryBindLua", uiId)
  local uiIns = getCreateMgr():BindLuaByUIId(uiId)
  if not uiIns then
    log("_TryBindLua uiIns is nil")
    return
  end
  RefUtil.AddRef(uiIns)
  local uiList = self._bindLuaUIDict[uiId]
  if not uiList then
    uiList = {}
    self._bindLuaUIDict[uiId] = uiList
  end
  table.insert(uiList, uiIns)
end

-- Original source @LuaCreateUIManager.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryRegisterBindLuaTask]
LuaCreateUIManager.TryRegisterBindLuaTask = function(self)
  self:_TryRegisterFrontEndBindLuaTask()
end

-- Original source @LuaCreateUIManager.lua, lines 212-220.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryRegisterFrontEndBindLuaTask]
LuaCreateUIManager.TryRegisterFrontEndBindLuaTask = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    for _, params in pairs(self._delayBindInFrontEnd) do
      Facade.LuaFramingManager:RegisterFrameTask(self._TryBindLua, self, params)
    end
    self._delayBindInFrontEnd = {}
  end
end

-- Original source @LuaCreateUIManager.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_ResetFrontEndData]
LuaCreateUIManager.ResetFrontEndData = function(self)
  self._delayBindInFrontEnd = {}
end

-- Original source @LuaCreateUIManager.lua, lines 227-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:OnBeforeManagerCleanUp]
LuaCreateUIManager.OnBeforeManagerCleanUp = function(self)
  for uiId, uiList in pairs(self._bindLuaUIDict) do
    getCreateMgr():CleanLuaUIById(uiId)
  end
  self._bindLuaUIDict = {}
end

-- Original source @LuaCreateUIManager.lua, lines 235-239.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_CleanAllCacheInGame]
LuaCreateUIManager.CleanAllCacheInGame = function(self)
  log("_CleanAllCacheInGame")
  getCreateMgr():CleanAll()
  self._bindLuaUIDict = {}
end

-- Original source @LuaCreateUIManager.lua, lines 241-280.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:_TryAutoPreCreateEnterGameFlow]
LuaCreateUIManager.TryAutoPreCreateEnterGameFlow__L241_280 = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    for uiName, uiConfig in pairs(LuaPreprocessUIConfig.allSettings) do
      if uiConfig.bNeedPreCreate and uiConfig.bPreCreateInSafeHouse then
        local uiId = UIName2ID[uiName]
        if self._uiLoadResDict[uiId] then
          log("auto create ui when enter safehouse", uiName)
          self:TryPreCreateUI({
            [uiId] = self._uiLoadResDict[uiId]
          })
        else
          warning("_TryAutoPreCreateEnterGameFlow safehouse fail, not ui load res", uiName)
        end
      end
    end
  elseif gameFlowType == EGameFlowStageType.Lobby then
    for uiName, uiConfig in pairs(LuaPreprocessUIConfig.allSettings) do
      if uiConfig.bNeedPreCreate and uiConfig.bPreCreateInLobby then
        local uiId = UIName2ID[uiName]
        if self._uiLoadResDict[uiId] then
          log("auto create ui when enter lobby", uiName)
          self:TryPreCreateUI({
            [uiId] = self._uiLoadResDict[uiId]
          })
        else
          warning("_TryAutoPreCreateEnterGameFlow lobby fail, not ui load res", uiName)
        end
      end
    end
  elseif gameFlowType == EGameFlowStageType.GameToSafeHouse then
    local preloadUIList = {
      UIName2ID.IrisWorldEntryMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(preloadUIList)
  elseif gameFlowType == EGameFlowStageType.GameToLobby then
    local preloadUIList = {
      UIName2ID.BattlefieldEntryMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(preloadUIList)
  end
end

-- Original source @LuaCreateUIManager.lua, lines 284-290.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:DumpDebugInfo]
LuaCreateUIManager.DumpDebugInfo__L284_290 = function(self)
  err("Dump Lua: ")
  for id, uiList in pairs(self._bindLuaUIDict) do
    err("ui id:", id, "num:", #uiList)
  end
  getCreateMgr():DumpDebugInfo()
end

-- Original source @LuaCreateUIManager.lua, lines 292-295.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaCreateUI.LuaCreateUIManager][string:SetNeedSetSlateProfileFlag]
LuaCreateUIManager.SetNeedSetSlateProfileFlag = function(self, bNeedSet)
  err("SetNeedSetSlateProfileFlag", bNeedSet, bNeedSetSlateProfileFlag)
  bNeedSetSlateProfileFlag = bNeedSet
end

return LuaCreateUIManager
