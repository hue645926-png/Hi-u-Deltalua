-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LuaPreload.LuaPreloadManager
-- Debug sources: @LuaPreloadManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaPreloadManager = {}

-- Original source @LuaPreloadManager.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadManager][string:Ctor]
LuaPreloadManager.Ctor = function(self)
  self._context = LuaPreloadContext:NewIns()
  self._resRegister = LuaResourcesRegister:NewIns()
  LuaGlobalEvents.evtGameFlowProcessorProcessEnterCallback:AddListener(self._GameFlowProcessorProcessEnterCallback, self)
end

-- Original source @LuaPreloadManager.lua, lines 22-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadManager][string:Destroy]
LuaPreloadManager.Destroy = function(self)
  releaseobject(self._context)
  self._context = nil
  releaseobject(self._resRegister)
  self._resRegister = nil
  LuaGlobalEvents.evtGameFlowProcessorProcessEnterCallback:RemoveListener(self._GameFlowProcessorProcessEnterCallback, self)
end

-- Original source @LuaPreloadManager.lua, lines 32-63.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadManager][string:_GameFlowProcessorProcessEnterCallback]
LuaPreloadManager.GameFlowProcessorProcessEnterCallback = function(self, gameflow)
  local isEnableLuaPreload = Facade.UIManager:GetIsEnableLuaPreloadUIs()
  if isEnableLuaPreload == false then
    return
  end
  local bDirty = self._context:Update(gameflow)
  if bDirty == false then
    return
  end
  local mode = self._context:GetGameflowMode() or EGameFlowMode.Unknown
  local location = self._context:GetGameflowLocation() or EGameFlowLocation.Unknown
  logerror("LuaPreloadManager, preaload,", EGameFlowModeStringMapping[mode], EGameFlowLocationStringMapping[location], __DebugOnly_GameFlowName(gameflow), gameflow)
  local list = Facade.LocalTObjectAllocerManager:Relloc()
  LuaPreloadConfigReader.Read(self._context, list)
  local unused = Facade.LocalTObjectAllocerManager:Relloc()
  local waitload = Facade.LocalTObjectAllocerManager:Relloc()
  self._resRegister:Update(list, unused, waitload)
  self:_OnDebugProcessPreloadList(list, unused, waitload)
  Facade.UIManager:ClearResRefByUINavIDList(unused)
  Facade.UIManager:PreloadLoadingUIAssetList(waitload)
  Facade.LocalTObjectAllocerManager:Free(waitload)
  Facade.LocalTObjectAllocerManager:Free(unused)
  Facade.LocalTObjectAllocerManager:Free(list)
end

-- Original source @LuaPreloadManager.lua, lines 65-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LuaPreload.LuaPreloadManager][string:_OnDebugProcessPreloadList]
LuaPreloadManager.OnDebugProcessPreloadList = function(self, list, unused, waitload)
  local listCount = table.getrawsize(list)
  local waitloadCount = table.getrawsize(waitload)
  local unusedCount = table.getrawsize(unused)
  logerror("LuaPreloadManager: debug load list:", listCount, waitloadCount, unusedCount)

  local function _outputid(header, inid, inindex)
    local config = UITable[inid]
    if config == nil then
      logerror(header, inindex, inid)
    else
      logerror(header, inindex, inid, config.BPKey)
    end
  end

  for k, v in pairs(waitload) do
    _outputid("waitload", v, k)
  end
  for k, v in pairs(unused) do
    _outputid("unused", v, k)
  end
end

return LuaPreloadManager
