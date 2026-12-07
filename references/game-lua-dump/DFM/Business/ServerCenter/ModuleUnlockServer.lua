-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ModuleUnlockServer
-- Debug sources: @ModuleUnlockServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleUnlockServer = {}

-- Original source @ModuleUnlockServer.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:_OnCSSwitchMoudleUnlockNtf].<upvalue:log>
ModuleUnlockServer.OnCSSwitchMoudleUnlockNtf = function(...)
  print("lzw", "[ModuleUnlockServer]", ...)
end

-- Original source @ModuleUnlockServer.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:Ctor]
ModuleUnlockServer.Ctor = function(self)
  loginfo("ModuleUnlockServer:Ctor")
  self._moduleID2ModuleUnlockInfo = {}
  self.Events = {
    evtSwitchMoudleUnlock = LuaEvent:NewIns("ModuleUnlockServer.evtSwitchMoudleUnlock"),
    evtMoudleUnlockDataLoaded = LuaEvent:NewIns("ModuleUnlockServer.evtMoudleUnlockDataLoaded"),
    evtOnLobbyBannerDataLoaded = LuaEvent:NewIns("ModuleUnlockServer.evtOnLobbyBannerDataLoaded"),
    evtOnLobbyEntranceDataLoaded = LuaEvent:NewIns("ModuleUnlockServer.evtOnLobbyEntranceDataLoaded")
  }
end

-- Original source @ModuleUnlockServer.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:OnDestroyServer]
ModuleUnlockServer.OnDestroyServer = function(self)
end

-- Original source @ModuleUnlockServer.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:OnInitServer]
ModuleUnlockServer.OnInitServer = function(self)
  self:_InitData()
  self:_BindPbListener()
end

-- Original source @ModuleUnlockServer.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:FetchServerData]
ModuleUnlockServer.FetchServerData = function(self)
  self:FetchModuleUnlockData()
end

-- Original source @ModuleUnlockServer.lua, lines 51-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:OnLoadingFrontend2Game]
ModuleUnlockServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @ModuleUnlockServer.lua, lines 60-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:_InitData]
ModuleUnlockServer.InitData = function(self)
  local moduleID2ModuleUnlockInfoTable = Facade.TableManager:GetTable("Module/ModuleUnlockConfig")
  for _, info in pairs(moduleID2ModuleUnlockInfoTable) do
    if not self._moduleID2ModuleUnlockInfo[info.ID] then
      local unlockParam1Type = info.UnlockParam1Type or 1
      local unlockParam1Condition = info.UnlockParam1Condition
      local unlockParam2Type = info.UnlockParam2Type or 1
      local unlockParam2Condition = info.UnlockParam2Condition
      local tip = info.Unlocktips ~= "" and info.Unlocktips or ServerTipCode.NotOpen
      local btnText = info.UnlockBtnTxt ~= "" and info.UnlockBtnTxt or ServerTipCode.NotUnlocked
      self._moduleID2ModuleUnlockInfo[info.ID] = {
        bIsUnlocked = false,
        rawUnlocktips = tip,
        rawUnlockBtnTxt = btnText,
        unlocktips = StringUtil.SequentialFormat(tip, unlockParam1Condition, unlockParam2Condition),
        unlockBtnTxt = StringUtil.SequentialFormat(btnText, unlockParam1Condition, unlockParam2Condition),
        unlock1Type = unlockParam1Type,
        unlock1Condition = unlockParam1Condition,
        unlock2Type = unlockParam2Type,
        unlock2Condition = unlockParam2Condition
      }
    end
  end
end

-- Original source @ModuleUnlockServer.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:_BindPbListener]
ModuleUnlockServer.BindPbListener = function(self)
  Facade.ProtoManager:AddNtfListener("CSSwitchMoudleUnlockNtf", self._OnCSSwitchMoudleUnlockNtf, self)
end

-- Original source @ModuleUnlockServer.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:GetModuleUnlockInfoById]
ModuleUnlockServer.GetModuleUnlockInfoById = function(self, moduleID)
  return moduleID and self._moduleID2ModuleUnlockInfo[moduleID] or nil
end

-- Original source @ModuleUnlockServer.lua, lines 101-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:IsModuleUnlock]
ModuleUnlockServer.IsModuleUnlock = function(self, moduleID)
  if moduleID then
    if moduleID == 0 then
      return true
    elseif self._moduleID2ModuleUnlockInfo[moduleID] == nil then
      return false
    else
      return self._moduleID2ModuleUnlockInfo[moduleID].bIsUnlocked
    end
  end
  return false
end

-- Original source @ModuleUnlockServer.lua, lines 115-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:FetchModuleUnlockData]
ModuleUnlockServer.FetchModuleUnlockData = function(self)
  local req = pb.CSSwitchLoadModuleStatusReq:New()

  local function fOnSwitchLoadModuleStatusRes(res)
    if res.result == 0 then
      local moduleStatusList = res.status
      for index, modulestatus in ipairs(moduleStatusList) do
        local moduleUnlockInfo = self._moduleID2ModuleUnlockInfo[modulestatus.module_id]
        if moduleUnlockInfo then
          log("[v_dzhanshen] OnSwitchLoadModuleStatus moduleid found in datatable =" .. tostring(modulestatus.module_id))
          moduleUnlockInfo.bIsUnlocked = modulestatus.is_unlocked or false
          if modulestatus.params then
            if modulestatus.params[1] then
              moduleUnlockInfo.unlock1Type = modulestatus.params[1].type or moduleUnlockInfo.unlock1Type
              moduleUnlockInfo.unlock1Condition = modulestatus.params[1].param or moduleUnlockInfo.unlock1Condition
            end
            if modulestatus.params[2] then
              moduleUnlockInfo.unlock2Type = modulestatus.params[2].type or moduleUnlockInfo.unlock2Type
              moduleUnlockInfo.unlock2Condition = modulestatus.params[2].param or moduleUnlockInfo.unlock2Condition
            end
          end
          moduleUnlockInfo.unlocktips = StringUtil.SequentialFormat(moduleUnlockInfo.rawUnlocktips, moduleUnlockInfo.unlock1Condition, moduleUnlockInfo.unlock2Condition)
          moduleUnlockInfo.unlockBtnTxt = StringUtil.SequentialFormat(moduleUnlockInfo.rawUnlockBtnTxt, moduleUnlockInfo.unlock1Condition, moduleUnlockInfo.unlock2Condition)
        end
        if modulestatus.is_init_unlock == true then
          self.Events.evtSwitchMoudleUnlock:Invoke(modulestatus.module_id, true, true)
        end
        log("[v_dzhanshen] OnSwitchLoadModuleStatus moduleid=" .. tostring(modulestatus.module_id) .. " is_unlocked=" .. tostring(modulestatus.is_unlocked) .. " is_init_unlock=" .. tostring(modulestatus.is_init_unlock) .. " is_need_popup=" .. tostring(modulestatus.is_need_popup))
      end
      if fCallback then
        fCallback()
      end
    end
    self.Events.evtMoudleUnlockDataLoaded:Invoke()
  end

  req.ChannelId = Server.SDKInfoServer:GetConfigChannelId()
  req:Request(fOnSwitchLoadModuleStatusRes, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @ModuleUnlockServer.lua, lines 160-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:_OnCSSwitchMoudleUnlockNtf]
ModuleUnlockServer.OnCSSwitchMoudleUnlockNtf__L160_167 = function(self, ntf)
  log("[v_dzhanshen] OnCSSwitchMoudleUnlockNtf")
  if self._moduleID2ModuleUnlockInfo[ntf.module_id] then
    self._moduleID2ModuleUnlockInfo[ntf.module_id].bIsUnlocked = ntf.is_unlock
  end
  self.Events.evtSwitchMoudleUnlock:Invoke(ntf.module_id, ntf.is_unlock, ntf.is_need_popup)
  log("[v_dzhanshen] OnCSSwitchMoudleUnlockNtf moduleid=" .. tostring(ntf.module_id) .. " is_unlock=" .. tostring(ntf.is_unlock) .. " is_need_popup=" .. tostring(ntf.is_need_popup))
end

-- Original source @ModuleUnlockServer.lua, lines 171-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:ReqGetLobbyBannerData]
ModuleUnlockServer.ReqGetLobbyBannerData = function(self, fCallback)
  local function fOnPlayerGetLobbyBannerDataRes(res)
    self._lobbyBannerlist = {}
    
    if res.result == 0 then
      for index, data in ipairs(res.banner_data) do
        if Server.ModuleSwitcherServer:CheckModuleSwitcher(data.first_lock_id) ~= EFirstLockResult.Disappear and self:IsModuleUnlock(data.second_lock_id) and (data.mode_config and (Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Lobby and data.mode_config == 1 or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and data.mode_config == 2 or data.mode_config == 3) or not data.mode_config) then
          table.insert(self._lobbyBannerlist, data)
        end
      end
      table.sort(self._lobbyBannerlist, function(a, b)
        return a.weight > b.weight
      end)
    end
    self.Events.evtOnLobbyBannerDataLoaded:Invoke(self._lobbyBannerlist)
    if fCallback then
      fCallback(self._lobbyBannerlist)
    end
  end

  local req = pb.CSPlayerGetLobbyBannerDataReq:New()
  req:Request(fOnPlayerGetLobbyBannerDataRes, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @ModuleUnlockServer.lua, lines 203-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:ReqGetLobbyEntranceData]
ModuleUnlockServer.ReqGetLobbyEntranceData = function(self, fCallback)
  local function fOnCSPlayerGetEntranceImageRes(res)
    self._lobbyEntranceList = {}
    
    if res.result == 0 then
      self._lobbyEntranceList = res.config
    end
    self.Events.evtOnLobbyEntranceDataLoaded:Invoke(self._lobbyEntranceList)
    if fCallback then
      fCallback(self._lobbyEntranceList)
    end
  end

  local req = pb.CSPlayerGetEntranceImageReq:New()
  req:Request(fOnCSPlayerGetEntranceImageRes, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @ModuleUnlockServer.lua, lines 221-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModuleUnlockServer][string:SetModuleUnLockInfo]
ModuleUnlockServer.SetModuleUnLockInfo = function(self, id, info)
  if self._moduleID2ModuleUnlockInfo == nil then
    return
  end
  if id and info then
    for key, value in pairs(self._moduleID2ModuleUnlockInfo or {}) do
      if id == key then
        logerror("ssy: id repeat add unlock data fail !")
        return
      end
    end
    self._moduleID2ModuleUnlockInfo[id] = info
  end
end

return ModuleUnlockServer
