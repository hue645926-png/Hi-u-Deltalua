-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ModuleSwitcherServer
-- Debug sources: @ModuleSwitcherServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleSwitcherServer = {}

-- Original source @ModuleSwitcherServer.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:FetchModuleSwitcherData].<upvalue:log>
ModuleSwitcherServer.FetchModuleSwitcherData = function(...)
  print("lzw", "[ModuleSwitcherServer]", ...)
end

-- Original source @ModuleSwitcherServer.lua, lines 12-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:Ctor]
ModuleSwitcherServer.Ctor = function(self)
  loginfo("ModuleSwitcherServer:Ctor")
  self._ModuleSwitcherInfo = {}
  self._OutsideModuleSwitcherInfo = {}
  self._bPlayGoIsLoadFinish = true
  self.Events = {
    evtModuleSwitcherUpdated = LuaEvent:NewIns("ModuleSwitcherServer.evtModuleSwitcherUpdated")
  }
  self._modulePlaygoSwitcherInfo = {}
end

-- Original source @ModuleSwitcherServer.lua, lines 29-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:OnDestroyServer]
ModuleSwitcherServer.OnDestroyServer = function(self)
end

-- Original source @ModuleSwitcherServer.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:OnInitServer]
ModuleSwitcherServer.OnInitServer = function(self)
  self:_InitData()
end

-- Original source @ModuleSwitcherServer.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:FetchServerData]
ModuleSwitcherServer.FetchServerData = function(self)
  self:FetchModuleSwitcherData()
end

-- Original source @ModuleSwitcherServer.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:OnLoadingFrontend2Game]
ModuleSwitcherServer.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @ModuleSwitcherServer.lua, lines 57-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:_InitData]
ModuleSwitcherServer.InitData = function(self)
  local moduleID2ModuleSwitcherInfoTable = Facade.TableManager:GetTable("Module/ModuleSwitcherConfig")
  for _, info in pairs(moduleID2ModuleSwitcherInfoTable) do
    if not self._ModuleSwitcherInfo[info.ModuleID] then
      self._ModuleSwitcherInfo[info.ModuleID] = {
        bIsUnlocked = info.DefaultLockState,
        unavailableState = 0,
        uiList = info.UINameToIDList or nil
      }
    end
  end
  local modulePlaygoSwitcherDatas = Facade.TableManager:GetTable("ModulePlaygoSwitcherConfig")
  for _, info in pairs(modulePlaygoSwitcherDatas) do
    if not self._modulePlaygoSwitcherInfo[info.ModuleID] then
      self._modulePlaygoSwitcherInfo[info.ModuleID] = {
        bIsUnlocked = info.LockState,
        unavailableState = 2,
        uiList = nil
      }
    end
  end
end

-- Original source @ModuleSwitcherServer.lua, lines 85-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:GetModuleSwitcherConfigById]
ModuleSwitcherServer.GetModuleSwitcherConfigById = function(self, moduleID)
  if moduleID == nil then
    return nil
  end
  local info = self._ModuleSwitcherInfo[moduleID]
  if info then
    return info
  else
    return self._OutsideModuleSwitcherInfo[moduleID] or nil
  end
end

-- Original source @ModuleSwitcherServer.lua, lines 98-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:GetModuleSwitcherUnAvailableState]
ModuleSwitcherServer.GetModuleSwitcherUnAvailableState = function(self, moduleID)
  if moduleID == nil then
    return 0
  end
  local info = self:GetModuleSwitcherConfigById(moduleID)
  if info and info.unavailableState then
    return info.unavailableState
  end
  return 0
end

-- Original source @ModuleSwitcherServer.lua, lines 112-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:GetSystemEnableTime]
ModuleSwitcherServer.GetSystemEnableTime = function(self, moduleID)
  local info = self:GetModuleSwitcherConfigById(moduleID)
  if info and info.unlock_timestamp then
    local timeDiff = os.time() - Facade.ClockManager:GetServerTimestamp()
    return info.unlock_timestamp + timeDiff
  end
  return nil
end

-- Original source @ModuleSwitcherServer.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:CheckModulePlaygoSwitcherTable]
ModuleSwitcherServer.CheckModulePlaygoSwitcherTable = function(self, moduleID)
  if self._modulePlaygoSwitcherInfo[moduleID] then
    return self._modulePlaygoSwitcherInfo[moduleID].bIsUnlocked
  end
  return false
end

-- Original source @ModuleSwitcherServer.lua, lines 133-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:CheckModuleSwitcher]
ModuleSwitcherServer.CheckModuleSwitcher = function(self, moduleID, uiNavID)
  if moduleID then
    local cfg = self._ModuleSwitcherInfo[moduleID]
    local info = self:GetModuleSwitcherConfigById(moduleID)
    if info then
      if info.bIsUnlocked and uiNavID and info.uiList then
        local switcher = EFirstLockResult.Open
        for index, uiInfo in ipairs(info.uiList) do
          if UIName2ID[uiInfo.UINameToID] == uiNavID and uiInfo.SwitcherState and uiInfo.SwitcherState > 0 then
            switcher = uiInfo.SwitcherState
          end
        end
        return switcher
      end
      if info.bIsUnlocked then
        if IsPS5Family() and self:CheckModulePlaygoSwitcherTable(moduleID) and not self._bPlayGoIsLoadFinish then
          return EFirstLockResult.Close_Lock
        end
        return EFirstLockResult.Open
      else
        if info.unavailableState == 1 then
          return EFirstLockResult.Disappear
        elseif info.unavailableState == 2 then
          return EFirstLockResult.Close_Lock
        end
        return EFirstLockResult.Close_Lock
      end
    end
    return EFirstLockResult.Open
  end
  return EFirstLockResult.Open
end

-- Original source @ModuleSwitcherServer.lua, lines 168-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:FetchModuleSwitcherData]
ModuleSwitcherServer.FetchModuleSwitcherData__L168_212 = function(self)
  local function fOnSwitchLoadSystemUnlockInfoRes(res)
    if res.result == 0 then
      local Infos = res.infos
      
      for index, info in ipairs(Infos) do
        local moduleSwitcherInfo = self._ModuleSwitcherInfo[info.id]
        local bUnlock = true
        if info.is_unlocked ~= nil then
          bUnlock = info.is_unlocked
        end
        if moduleSwitcherInfo then
          moduleSwitcherInfo.bIsUnlocked = bUnlock
          moduleSwitcherInfo.unavailableState = info.unavailable_state or 0
          moduleSwitcherInfo.unlock_timestamp = info.unlock_timestamp or 0
          moduleSwitcherInfo.lock_timestamp = info.lock_timestamp or 0
        else
          self._OutsideModuleSwitcherInfo[info.id] = {
            bIsUnlocked = bUnlock,
            unavailableState = info.unavailable_state or 0,
            unlock_timestamp = info.unlock_timestamp or 0,
            lock_timestamp = info.lock_timestamp or 0,
            uiList = nil
          }
        end
        log("[weixinhuang] CSSwitchLoadSystemUnlockInfoReq moduleid=" .. tostring(info.id) .. " is_unlocked=" .. tostring(bUnlock))
      end
    end
    if not (not VersionUtil.EnablePerformanceMode() and res) or res.result == 0 then
    end
    logerror("[ GameMode Lock Check ] self.Events.evtModuleSwitcherUpdated:Invoke() Start!")
    self.Events.evtModuleSwitcherUpdated:Invoke()
  end

  local req = pb.CSSwitchLoadSystemUnlockInfoReq:New()
  req.ChannelId = Server.SDKInfoServer:GetConfigChannelId()
  req:Request(fOnSwitchLoadSystemUnlockInfoRes, {bEnableHighFrequency = true})
end

-- Original source @ModuleSwitcherServer.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleSwitcherServer][string:SetIsPlayGoLoadFinish]
ModuleSwitcherServer.SetIsPlayGoLoadFinish = function(self, bPlayGoIsLoadFinish)
  self._bPlayGoIsLoadFinish = bPlayGoIsLoadFinish
  self.Events.evtModuleSwitcherUpdated:Invoke()
end

return ModuleSwitcherServer
