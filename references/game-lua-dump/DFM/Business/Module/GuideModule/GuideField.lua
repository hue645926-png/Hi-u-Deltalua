-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideField
-- Debug sources: @GuideField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideField = {}

-- Original source @GuideField.lua, lines 19-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddExternalModified].<upvalue:log>
GuideField.AddExternalModified = function(...)
  loginfo("[GuideField]", ...)
end

-- Original source @GuideField.lua, lines 20-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnEvtNewPlayerGuidePassed].<upvalue:err>
GuideField.OnEvtNewPlayerGuidePassed = function(...)
  logerror("[GuideField]", ...)
end

-- Original source @GuideField.lua, lines 21-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCacheUIIns].<upvalue:warning>
GuideField.GetCacheUIIns = function(...)
  logwarning("[GuideField]", ...)
end

-- Original source @GuideField.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_PreAuditData].<upvalue:with_profile>
GuideField.PreAuditData = function(sig, func, ...)
  local t = os.clock()
  func(...)
  local gap = os.clock() - t
  logwarning("profile with", sig, " execute time:", gap)
end

-- Original source @GuideField.lua, lines 36-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:useField]
GuideField.useField = function(self, name, default)
  local proxyOjb = {
    _debugName = name,
    _value = type(default) == "table" and simpleclone(default) or default,
    Get = function(obj)
      return obj._value
    end,
    Set = function(obj, value)
      obj._value = value
    end,
    Reset = function(obj)
      obj._value = type(default) == "table" and simpleclone(default) or default
    end
  }
  self:_AddFieldProxy(proxyOjb)
  return proxyOjb
end

-- Original source @GuideField.lua, lines 52-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:useMap]
GuideField.useMap = function(self, name, default)
  default = default or {}
  local proxyOjb = {
    _debugName = name,
    _value = simpleclone(default),
    Get = function(obj, key)
      return obj._value[key]
    end,
    Set = function(obj, key, value)
      obj._value[key] = value
    end,
    Reset = function(obj)
      obj._value = simpleclone(default)
    end
  }
  self:_AddFieldProxy(proxyOjb)
  return proxyOjb
end

-- Original source @GuideField.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_AddFieldProxy]
GuideField.AddFieldProxy = function(self, proxy)
  if table.contains(self._fieldProxies, proxy) then
    assert(false, "proxy already exist", proxy._debugName)
  end
  table.insert(self._fieldProxies, proxy)
end

-- Original source @GuideField.lua, lines 76-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:Ctor]
GuideField.Ctor = function(self)
  self._fieldProxies = {}
  setmetatable(self._fieldProxies, weakmeta_kv)
  self._curGuideId = 0
  self._curGuideCfg = nil
  self._curGuideData = nil
  self._guideMainUIHandle = nil
  self._guideMainUI = nil
  self._guideGmUIHandle = nil
  self._guideCutSceneUIHandle = nil
  self._guideWidgetProxyMap = setmetatable({}, weakmeta_value)
  self.guideIdToCfg = {}
  self.guideStageIdToStageCfg = {}
  self.waitPlayGuide = nil
  self.isGuidingInGame = false
  self.bSkipGuidePopWindowShow = false
  self.onMainUILoadFinishCallback = nil
  self.loadingUINumUpSafeHouse = 0
  self.pauseGuideUINum = 0
  self.pauseGuideUINames = {}
  self.ignorePauseUINum = 0
  self.bInMovieType = false
  self.bLoadingGuideRes = false
  self.guideAutoPlayInfoList = {}
  self.guideAutoPlayTimer = nil
  self.guideNounExplainHandleInGame = nil
  self.miniMapMarkItemListInGame = nil
  self.miniMapInGameOpenState = false
  self.mapHudTipsBoxShowState = false
  self.escInGameOpenState = false
  self.lootingInGameOpenState = false
  self.lootingAiIndexInGame = 0
  self.interactionPanelShowState = 0
  self.solCaptureInGameOpenState = false
  self.teamInfoDetailInGameOpenState = false
  self.loadingHideAllState = false
  self.solDyingViewState = false
  self._flagGuideUIShowState = {}
  self._bShowDebugInfo = DefaultShowDebugInfoState
  self._modifyVisibilityWidgets = {}
  self._cachedSettlementData = nil
  self.inGamePlayerArmor = 0
  self.inGamePlayerHelmetArmor = 0
  self.inGamePlayerMaxArmor = 0
  self.inGamePlayerHelmetMaxArmor = 0
  self.inGamePlayerHealth = 0
  self.inGamePlayerMaxHealth = 0
  self.inGameBuffList = {}
  self.inGameWaitPlayQueue = {}
  self.bChangeRouletteState = false
  self.bInCombat = false
  self.bSetBigMapInput = false
  self.timerForGuideInGameList = nil
  self.InGameIsAliveState = self:useField("InGameIsAliveState", nil)
  self.bWaitSettlementInFrontEnd = true
  self.bMpSettlementPopEnd = true
  self.bSolSettlementPopEnd = true
  self.cacheSpecItems = {}
  self.curShowUIFlags = {}
  self.bControlLoadingView = false
  self.bControlNewPlayerLoadingView = false
  self.bControlReflowLoadingView = false
  self.fakeLoadingTimer = nil
  self.fakeLoadingBeginTime = 0
  self.fakeLoadingEndTime = 0
  self.useInputGateList = {}
  self._cacheUIDict = {}
  self.curUseUIDict = {}
  self.curLoadingUIDict = {}
  self._ingameInputStateFlag = {}
  self._delayShowDataInGame = {}
  self.sendOnceSpecLogIds = {}
  self._isEvacuateTeachingPlaying = nil
  self.SafeBoxGuideData = self:useField("SafeBoxGuideData", nil)
  self.IrisEnterStageState = self:useField("IrisEnterStageState", {current = nil, last = nil})
  self.ClientSkipGuides = self:useMap("ClientSkipGuides", {})
  self.LastEvacuationPointGuideType = self:useField("LastEvacuationPointPopWindowId", nil)
  self.InvalidBatchGuideStageIdss = self:useField("InvlaidBatchGuideIds", {})
  self.ShowedInvlaidBatchGuideStageIds = self:useMap("ShowedInvlaidBatchGuideIds", {})
  self.LastDsRoomIdOnDeathDamageInfoView = self:useField("LastDsRoomIdOnDeathDamageInfoView", nil)
  self._stageNeedCDCache = {}
  self.modifiedExternalStates = {}
  self.lastPlayedSkillAgainstEntry = nil
  self.bEnteringNewPlayerMatch = false
  self:_InitCfgTable()
  self:AddLuaEvent(Server.GuideServer.Events.evtNewPlayerGuidePassed, self._OnEvtNewPlayerGuidePassed, self)
  self:AddLuaEvent(Server.GuideServer.Events.evtSkipGuideStage, self._OnEvtNewPlayerGuideSkip, self)
  self:AddLuaEvent(DFMGlobalEvents.evtWorldCleanUp, self._OnWorldCleanUp, self)
end

-- Original source @GuideField.lua, lines 205-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:OnDestroyField]
GuideField.OnDestroyField = function(self)
  self:StopFakeLoadingTimer()
  self:ClearCurShowUIState()
  self:RemoveAllLuaEvent()
  self.miniMapMarkItemListInGame = nil
  self.miniMapInGameOpenState = false
  self.mapHudTipsBoxShowState = false
  self.solDyingViewState = false
  self.escInGameOpenState = false
  self.lootingInGameOpenState = false
  self.lootingAiIndexInGame = 0
  self.solCaptureInGameOpenState = false
  self.teamInfoDetailInGameOpenState = false
  self.loadingHideAllState = false
  self._flagGuideUIShowState = {}
  self.loadingUINumUpSafeHouse = 0
  self.pauseGuideUINum = 0
  self.pauseGuideUINames = {}
  self.ignorePauseUINum = 0
  self.waitPlayGuide = nil
  self._modifyVisibilityWidgets = {}
  self._guideWidgetProxyMap = setmetatable({}, weakmeta_value)
  self.guideControlCfg = {}
  self.guideIdToCfg = {}
  self.guideStageIdToStageCfg = {}
  self.cacheSpecItems = {}
  self._cachedSettlementData = nil
  self.modifiedExternalStates = {}
  for _, proxy in ipairs(self._fieldProxies) do
    loginfo("reset field proxy", proxy._debugName)
    proxy:Reset()
  end
end

-- Original source @GuideField.lua, lines 244-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ClearInGameInfo]
GuideField.ClearInGameInfo = function(self)
  log("ClearInGameInfo")
  self.inGamePlayerArmor = 0
  self.inGamePlayerHelmetArmor = 0
  self.inGamePlayerMaxArmor = 0
  self.inGamePlayerHelmetMaxArmor = 0
  self.inGamePlayerHealth = 0
  self.inGamePlayerMaxHealth = 0
  self.inGameBuffList = {}
  self.inGameWaitPlayQueue = {}
  self._delayShowDataInGame = {}
  self:ResetFlagForOtherModule()
  self:CleanAutoPlayTimer()
  self:CleanAutoPlayInfo()
  self.bInCombat = false
  self.lootingAiIndexInGame = 0
  self.mapHudTipsBoxShowState = false
  self.SafeBoxGuideData:Reset()
  self.IrisEnterStageState:Reset()
  self.InGameIsAliveState:Reset()
end

-- Original source @GuideField.lua, lines 267-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ResetFlagForOtherModule]
GuideField.ResetFlagForOtherModule = function(self)
  if self.bChangeRouletteState then
    Module.HUDToolBar:SetFlagDisableCommendInGuide(false)
    self.bChangeRouletteState = false
  end
  if self.bSetBigMapInput then
    local UDFMHudHelper = import("DFMHudHelper")
    UDFMHudHelper.EnableBigmapInput(GetWorld(), true)
    self.bSetBigMapInput = false
  end
  Module.ItemDetail:SetDisableItemdDetailPanelClickBgCloseState(false)
  Module.ItemDetail:SetDisableItemDetailPanelShowState(false)
  Module.ItemDetail:SetDisableItemDetailContextMenuState(false)
  Module.SandBoxMap:SetRestrictSelectMapFlag(false)
  Module.SandBoxMap:SetUnlockMapByGuide(nil)
  Module.SandBoxMap:SetDisableSelectModeByGuide(false)
  Module.CommonWidget:SetDisableHover(false)
  Module.CommonWidget:SetFlagDisableOpForGuide(false)
  Module.Looting:SetDisableScrollSearchedItemState(false)
  Module.SandBoxMap:SetGuideDisableJumpMandelState(false)
  Module.Guide.Config.EGuideEvent.evtGuideModification:Invoke("recover", self.modifiedExternalStates)
  self.modifiedExternalStates = {}
end

-- Original source @GuideField.lua, lines 298-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:CleanAutoPlayTimer]
GuideField.CleanAutoPlayTimer = function(self)
  if self.guideAutoPlayTimer then
    Timer.CancelDelay(self.guideAutoPlayTimer)
    self.guideAutoPlayTimer = nil
  end
end

-- Original source @GuideField.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:CleanAutoPlayInfo]
GuideField.CleanAutoPlayInfo = function(self)
  self.guideAutoPlayInfoList = {}
end

-- Original source @GuideField.lua, lines 309-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:PushAutoPlayGuideInfo]
GuideField.PushAutoPlayGuideInfo = function(self, stageId, lastTime, nextTime)
  log("PushAutoPlayGuideInfo", stageId, lastTime, nextTime)
  local info = self:GetAutoPlayGuideInfoByStageId(stageId)
  if info then
    info.lastTime = lastTime
    info.nextTime = nextTime
  else
    info = {
      stageId = stageId,
      lastTime = lastTime,
      nextTime = nextTime
    }
    table.insert(self.guideAutoPlayInfoList, info)
  end
end

-- Original source @GuideField.lua, lines 325-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetFirstAutoPlayGuideInfo]
GuideField.GetFirstAutoPlayGuideInfo = function(self, bPop)
  if #self.guideAutoPlayInfoList == 0 then
    log("GetFirstAutoPlayGuideInfo is nil", bPop)
    return nil
  end
  local ret = self.guideAutoPlayInfoList[1]
  local retIdx = 1
  for idx, info in ipairs(self.guideAutoPlayInfoList) do
    if info.nextTime < ret.nextTime then
      ret = info
      retIdx = idx
    end
  end
  if bPop then
    table.remove(self.guideAutoPlayInfoList, retIdx)
  end
  log("GetFirstAutoPlayGuideInfo", bPop, ret.stageId, ret.lastTime, ret.nextTime)
  return ret
end

-- Original source @GuideField.lua, lines 345-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetAutoPlayGuideInfoByStageId]
GuideField.GetAutoPlayGuideInfoByStageId = function(self, stageId, bPop)
  local ret, retIdx
  for idx, info in ipairs(self.guideAutoPlayInfoList) do
    if info.stageId == stageId then
      ret = info
      retIdx = idx
    end
  end
  if bPop and retIdx then
    table.remove(self.guideAutoPlayInfoList, retIdx)
  end
  return ret
end

-- Original source @GuideField.lua, lines 363-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_DevHotReloadAny]
GuideField.DevHotReloadAny = function(self)
  GuideDefines.ReloadGuideDefines()
  self:_InitCfgTable()
  GuideEvtLogic.UnBindLuaEventsGlobal()
  GuideEvtLogic.BindLuaEventsGlobal()
  GuideEvtLogic.InitMsgDispatcher()
end

-- Original source @GuideField.lua, lines 372-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_InitCfgTable]
GuideField.InitCfgTable = function(self)
  GuideConfig:fReloadTable()
  local guideControlTable = GuideConfig.TableGuideControlConfig
  self.guideControlCfg = {}
  for _, cfg in pairs(guideControlTable) do
    local luaCfg = {
      bDisabled = cfg.State == 1
    }
    self.guideControlCfg[cfg.GuideStageID] = luaCfg
  end
  self.guideIdToCfg = {}
  local guideConfigTable = GuideConfig.TableGuideConfig
  for _, cfg in pairs(guideConfigTable) do
    self.guideIdToCfg[cfg.GuideId] = cfg
  end
  self.guideStageIdToStageCfg = {}
  local guideConfigTable = GuideConfig.TableGuideStageConfig
  for _, cfg in pairs(guideConfigTable) do
    self.guideStageIdToStageCfg[cfg.GuideStageId] = cfg
  end
  self:_PreAuditData()
end

-- Original source @GuideField.lua, lines 415-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_PreAuditData]
GuideField.PreAuditData__L415_494 = function(self)
  if not VersionUtil.IsShipping() then
    with_profile("GuideField:_InitCfgTable Validate Required Events and functions", function()
      local function fShowMsg(msg)
        Module.CommonTips:ShowSimpleTip(msg, 10)
        
        logerror(msg)
      end
      
      local function fTryGetFirstParam(str, startPos)
        assert(string.sub(str, #str) == ")", "str should end with )", str)
        startPos = startPos or 1
        if not str then
          return nil
        end
        local firstComma = string.find(str, ",", startPos)
        if firstComma then
          return string.sub(str, startPos, firstComma - 1)
        else
          return string.sub(str, startPos, #str - 1)
        end
      end
      
      local dummyGuideData = require("DFM.Business.Module.GuideModule.Data.GuideDataCustom")
      local msgEvt = "gdEvtOnGuideMsg"
      local msgPrefixL = #"gdEvtOnGuideMsg(EGuideMsgSig." + 1
      local msgShortPrefix = "@Msg"
      local msgShortPrefixL = #"@Msg(" + 1
      for _, cfg in pairs(self.guideIdToCfg) do
        for _, evtStr in pairs(cfg.EndEvent) do
          local evtName = evtStr
          if string.sub(evtStr, #evtStr) == ")" then
            evtName = string.match(evtStr, "^(.-)%((.*)%)$")
          end
          if string.sub(evtStr, 1, 1) ~= "@" and GuideConfig.EGuideEvent[evtName] == nil then
            fShowMsg(string.format("Failed to find event '%s' on GuideConfig %d", evtName, cfg.GuideId))
          end
          if evtName == msgEvt then
            if string.find(evtStr, "EGuideMsgSig", #msgEvt) then
              local msgSig = fTryGetFirstParam(evtStr, msgPrefixL)
              if not msgSig then
                fShowMsg(string.format("Failed to parse msg sig on GuideConfig %d", cfg.GuideId))
              elseif EGuideMsgSig[msgSig] == nil then
                fShowMsg(string.format("Failed to find msg sig '%s' on GuideConfig %d", msgSig, cfg.GuideId))
              end
            end
          elseif evtName == msgShortPrefix then
            local msgSig = fTryGetFirstParam(evtStr, msgShortPrefixL)
            if not msgSig then
              fShowMsg(string.format("Failed to parse msg sig on GuideConfig %d", cfg.GuideId))
            elseif EGuideMsgSig[msgSig] == nil then
              fShowMsg(string.format("Failed to find msg sig '%s' on GuideConfig %d", msgSig, cfg.GuideId))
            end
          end
        end
        if cfg.GuideType == GuideConfig.EGuideData.Custom then
          local funcName = cfg.Args
          if tonumber(funcName) == nil then
            local delimiter = GuideConfig.CustomDataFuncSeparator
            local pos = string.find(cfg.Args, delimiter)
            if pos ~= nil then
              funcName = string.sub(funcName, 1, pos - 1)
            end
            if dummyGuideData[funcName] == nil then
              fShowMsg(string.format("Failed to find function '%s' in GuideDataCustom, GuideId %d", funcName, cfg.GuideId))
            end
          end
        end
      end
    end)
  end
end

-- Original source @GuideField.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGuideCfg]
GuideField.GetGuideCfg = function(self, guideId)
  return self.guideIdToCfg[guideId]
end

-- Original source @GuideField.lua, lines 501-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGuideStageCfg]
GuideField.GetGuideStageCfg = function(self, stageId)
  return self.guideStageIdToStageCfg[stageId]
end

-- Original source @GuideField.lua, lines 505-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetCurGuideInfo]
GuideField.SetCurGuideInfo = function(self, guideId, guideCfg, guideData)
  self._curGuideId = guideId
  self._curGuideCfg = guideCfg
  self._curGuideData = guideData
  if guideCfg then
    Server.GuideServer.playingStageId = guideCfg.GuideStageId
  else
    Server.GuideServer.playingStageId = nil
  end
end

-- Original source @GuideField.lua, lines 521-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetMainUI]
GuideField.GetMainUI = function(self)
  local mainUI = not (not self._guideMainUIHandle or hasdestroy(self._guideMainUIHandle)) and self._guideMainUIHandle:GetUIIns() or self._guideMainUI
  if isvalid(mainUI) then
    if type(mainUI) == "table" and mainUI.__cppinst and not slua.isValid(mainUI.__cppinst) then
      err("GetMainUI main ui cpp ins is nil")
      self._guideMainUI = nil
      return nil
    end
    if hasdestroy(mainUI) then
      err("GetMainUI main ui hasdestroy")
      self._guideMainUI = nil
      return nil
    end
    return mainUI
  else
    self._guideMainUI = nil
    return nil
  end
end

-- Original source @GuideField.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetMainUI]
GuideField.SetMainUI = function(self, uiIns)
  self._guideMainUI = uiIns
end

-- Original source @GuideField.lua, lines 549-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetMainUIHandle]
GuideField.SetMainUIHandle = function(self, handle)
  self._guideMainUIHandle = handle
  self._guideMainUI = nil
end

-- Original source @GuideField.lua, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetMainUIHandle]
GuideField.GetMainUIHandle = function(self, handle)
  return self._guideMainUIHandle
end

-- Original source @GuideField.lua, lines 558-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGmUIHandle]
GuideField.GetGmUIHandle = function(self)
  return self._guideGmUIHandle
end

-- Original source @GuideField.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetGmUIHandle]
GuideField.SetGmUIHandle = function(self, handle)
  self._guideGmUIHandle = handle
end

-- Original source @GuideField.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCutSceneUIHandle]
GuideField.GetCutSceneUIHandle = function(self)
  return self._guideCutSceneUIHandle
end

-- Original source @GuideField.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetCutSceneUIHandle]
GuideField.SetCutSceneUIHandle = function(self, handle)
  self._guideCutSceneUIHandle = handle
end

-- Original source @GuideField.lua, lines 574-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:IsGuiding]
GuideField.IsGuiding = function(self)
  return self._curGuideData ~= nil or self.isGuidingInGame or self.bSkipGuidePopWindowShow
end

-- Original source @GuideField.lua, lines 578-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:IsStatePause]
GuideField.IsStatePause = function(self)
  return self.ignorePauseUINum <= 0 and 0 < self.pauseGuideUINum
end

-- Original source @GuideField.lua, lines 582-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCurGuideId]
GuideField.GetCurGuideId = function(self)
  return self._curGuideData and self._curGuideData:GetGuideId() or nil
end

-- Original source @GuideField.lua, lines 586-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCurGuideData]
GuideField.GetCurGuideData = function(self)
  return self._curGuideData
end

-- Original source @GuideField.lua, lines 590-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCurGuideType]
GuideField.GetCurGuideType = function(self)
  return self._curGuideData and self._curGuideData._guideType or nil
end

-- Original source @GuideField.lua, lines 595-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCurGuideStage]
GuideField.GetCurGuideStage = function(self)
  local curGuideId = tonumber(self:GetCurGuideId())
  if not curGuideId then
    return -1
  end
  return math.floor(curGuideId / 1000)
end

-- Original source @GuideField.lua, lines 603-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddProxyWidget]
GuideField.AddProxyWidget = function(self, name, uiIns)
  self._guideWidgetProxyMap[name] = uiIns
end

-- Original source @GuideField.lua, lines 609-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:RemoveProxyWidget]
GuideField.RemoveProxyWidget = function(self, name)
  self._guideWidgetProxyMap[name] = nil
end

-- Original source @GuideField.lua, lines 614-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetProxyWidget]
GuideField.GetProxyWidget = function(self, name)
  return self._guideWidgetProxyMap[name]
end

-- Original source @GuideField.lua, lines 619-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnEvtNewPlayerGuidePassed]
GuideField.OnEvtNewPlayerGuidePassed__L619_648 = function(self)
  self.waitPlayGuide = GuideLogic.GetCurNewPlayerGuideStage()
  GuideConfig.EGuideEvent.evtGuideNewPlayerStageUpdate:Invoke()

  local function update3CState()
    Module.Guide:Set3CFinished()
  end

  Server.GuideServer:RequestSolMatchCountInfo(update3CState)
  if self:HasAnyGuideLoadingViewControl() then
    if self.waitPlayGuide ~= GuideConfig.EGuideStage.newPlayerGuideStage1 then
      log("_OnEvtNewPlayerGuidePassed, release loading view control", "newPlayer", self.bControlNewPlayerLoadingView, "reflow", self.bControlReflowLoadingView)
      local UDFMGameLoadingManager = import("DFMGameLoadingManager")
      local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
      if DFMGameLoadingManager then
        DFMGameLoadingManager:SetCloseLoadingViewAfterLoading(true)
        Module.Guide.Field:StopFakeLoadingTimer()
        self:ClearGuideLoadingViewControl("_OnEvtNewPlayerGuidePassed")
        if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
          log("_OnEvtNewPlayerGuidePassed ShutDownLoadingView", "newPlayer", self.bControlNewPlayerLoadingView, "reflow", self.bControlReflowLoadingView)
        end
      else
        err("_OnEvtNewPlayerGuidePassed, Reset fail, DFMGameLoadingManager is nil !!!", self.bControlNewPlayerLoadingView, self.bControlReflowLoadingView)
      end
    else
      log("_OnEvtNewPlayerGuidePassed cur stage is newMatch, cant shutdown", "newPlayer", self.bControlNewPlayerLoadingView, "reflow", self.bControlReflowLoadingView)
    end
  end
end

-- Original source @GuideField.lua, lines 650-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnEvtNewPlayerGuideSkip]
GuideField.OnEvtNewPlayerGuideSkip = function(self, skipStageList, bSkipAll)
  if bSkipAll then
    Module.Guide:StopAllGuide(true)
  elseif self._curGuideCfg then
    local curStageId = self._curGuideCfg.GuideStageId
    if table.contains(skipStageList, curStageId) then
      Module.Guide:StopAllGuide(true)
    end
  end
end

-- Original source @GuideField.lua, lines 663-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ResetNewPlayerGuidePassed]
GuideField.ResetNewPlayerGuidePassed = function(self)
  self.waitPlayGuide = GuideLogic.GetCurNewPlayerGuideStage()
end

-- Original source @GuideField.lua, lines 667-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:OnClearField]
GuideField.OnClearField = function(self)
  self._modifyVisibilityWidgets = {}
  self:ResetUIList()
end

-- Original source @GuideField.lua, lines 673-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ResetUIList]
GuideField.ResetUIList = function(self)
  if GuideConfig.bShe4ManageLoadingUI then
    for _, uiList in pairs(self.curLoadingUIDict) do
      for _, uiLoadingHandle in pairs(uiList) do
        Facade.UIManager:CloseUIByHandle(uiLoadingHandle)
      end
      self.curLoadingUIDict = {}
    end
  end
  for _, uiList in pairs(self._cacheUIDict) do
    for _, uiIns in pairs(uiList) do
      Facade.UIManager:CloseUI(uiIns)
    end
  end
  for _, uiList in pairs(self.curUseUIDict) do
    for _, uiIns in pairs(uiList) do
      Facade.UIManager:CloseUI(uiIns)
    end
  end
  self._cacheUIDict = {}
  self.curUseUIDict = {}
end

-- Original source @GuideField.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGmShowDebugInfoState]
GuideField.GetGmShowDebugInfoState = function(self)
  return self._bShowDebugInfo
end

-- Original source @GuideField.lua, lines 702-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetGmShowDebugInfoState]
GuideField.SetGmShowDebugInfoState = function(self, state)
  self._bShowDebugInfo = state
end

-- Original source @GuideField.lua, lines 706-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGmPosType]
GuideField.GetGmPosType = function(self)
  return self._gmPosType
end

-- Original source @GuideField.lua, lines 710-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetGmPosType]
GuideField.SetGmPosType = function(self, type)
  self._gmPosType = type
end

-- Original source @GuideField.lua, lines 717-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddPauseGuideUINum]
GuideField.AddPauseGuideUINum = function(self, key)
  if key and table.contains(self.pauseGuideUINames, key) then
    log("AddPauseGuideUINum repeat", self.pauseGuideUINum, key)
    return
  end
  if key then
    table.insert(self.pauseGuideUINames, key)
  end
  self.pauseGuideUINum = self.pauseGuideUINum + 1
  log("AddPauseGuideUINum success", self.pauseGuideUINum, key)
  if self._curGuideData and self:IsStatePause() then
    self._curGuideData:Pause()
  end
  if self.bInMovieType then
    GuideLogic.CloseGuideCutSceneUI()
  end
  if self:IsStatePause() then
    self:_OnPause()
  end
end

-- Original source @GuideField.lua, lines 750-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ReducePauseGuideUINum]
GuideField.ReducePauseGuideUINum = function(self, key)
  if key and not table.contains(self.pauseGuideUINames, key) then
    log("ReducePauseGuideUINum failed", self.pauseGuideUINum, key)
    return
  end
  if key then
    table.removebyvalue(self.pauseGuideUINames, key)
  end
  self.pauseGuideUINum = self.pauseGuideUINum - 1
  log("ReducePauseGuideUINum success", self.pauseGuideUINum, key)
  if self.pauseGuideUINum < 0 then
    logwarning("ReducePauseGuideUINum num fail", self.pauseGuideUINum)
    self.pauseGuideUINum = 0
  end
  if self.pauseGuideUINum < 1 then
    if self._curGuideData then
      self._curGuideData:Restart()
    end
    if self.bInMovieType then
      GuideLogic.ShowGuideCutSceneUI()
    end
    self:_OnRestart()
  end
end

-- Original source @GuideField.lua, lines 785-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddIgnorePauseUINum]
GuideField.AddIgnorePauseUINum = function(self, key)
  self.ignorePauseUINum = self.ignorePauseUINum + 1
  log("AddIgnorePauseUINum", key, self.ignorePauseUINum)
  if self._curGuideData then
    self._curGuideData:Restart()
  end
  if self.bInMovieType then
    GuideLogic.ShowGuideCutSceneUI()
  end
  self:_OnRestart()
end

-- Original source @GuideField.lua, lines 803-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ReduceIgnorePauseUINum]
GuideField.ReduceIgnorePauseUINum = function(self, key)
  self.ignorePauseUINum = self.ignorePauseUINum - 1
  log("ReduceIgnorePauseUINum", key, self.ignorePauseUINum)
  if self:IsStatePause() then
    if self._curGuideData then
      self._curGuideData:Pause()
    end
    if self.bInMovieType then
      GuideLogic.CloseGuideCutSceneUI()
    end
    self:_OnPause()
  end
end

-- Original source @GuideField.lua, lines 823-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:DumpPauseGuideUIState]
GuideField.DumpPauseGuideUIState = function(self)
  log("DumpPauseGuideUISate", self.pauseGuideUINum, self.ignorePauseUINum)
  log("pauseGuideUINames", table.concat(self.pauseGuideUINames, ", "))
end

-- Original source @GuideField.lua, lines 830-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnPause]
GuideField.OnPause = function(self)
  GuideConfig.EGuideEvent.evtGuidePause:Invoke()
  GuideLogic.SetInputStateAllPlatform()
  self:AddFlagShowUI(GuideConfig.EGuideShowUIFlag.Pause)
  if not VersionUtil.IsShipping() then
    self:DumpPauseGuideUIState()
  end
end

-- Original source @GuideField.lua, lines 839-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnRestart]
GuideField.OnRestart = function(self)
  GuideConfig.EGuideEvent.evtGuideRestart:Invoke()
  GuideLogic.SetInputStateAllPlatform()
  self:RemoveFlagShowUI(GuideConfig.EGuideShowUIFlag.Pause)
  if not VersionUtil.IsShipping() then
    self:DumpPauseGuideUIState()
  end
end

-- Original source @GuideField.lua, lines 857-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddFlagShowUI]
GuideField.AddFlagShowUI = function(self, showUIFlag)
  if table.contains(self.curShowUIFlags, showUIFlag) then
    warning("AddFlagShowUI exited:", showUIFlag, #self.curShowUIFlags)
    return
  end
  local msg = string.format("AddFlagShowUI %s before: %s", showUIFlag, #self.curShowUIFlags)
  table.insert(self.curShowUIFlags, showUIFlag)
  msg = string.format("%s, after: %s", msg, #self.curShowUIFlags)
  log(msg)
  self:UpdateCurShowUIState()
end

-- Original source @GuideField.lua, lines 873-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:RemoveFlagShowUI]
GuideField.RemoveFlagShowUI = function(self, showUIFlag)
  if not table.contains(self.curShowUIFlags, showUIFlag) then
    warning("RemoveFlagShowUI not exist:", showUIFlag)
    return
  end
  local msg = string.format("RemoveFlagShowUI %s before: %s", showUIFlag, #self.curShowUIFlags)
  table.removebyvalue(self.curShowUIFlags, showUIFlag)
  msg = string.format("%s, after: %s", msg, #self.curShowUIFlags)
  log(msg)
  self:UpdateCurShowUIState()
end

-- Original source @GuideField.lua, lines 886-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:UpdateCurShowUIState]
GuideField.UpdateCurShowUIState = function(self)
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  GuideLogic.SetGuideInputGate("GuidePause", false)
  if not self.curShowUIFlags or #self.curShowUIFlags == 0 then
    if Facade.UIManager:IsHidingLayersBelowPop() then
      Facade.UIManager:SetBelowPopUILayerVisible(false, ELayerRuleChangeReason.GuideProcessing)
    else
      Facade.UIManager:ResetLayersToVisible(ELayerRuleChangeReason.GuideProcessing)
    end
    local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
    if baseHud and baseHud:IsUseNewHudFramework() then
      baseHud:RemoveHudOrState("GHS_TutorialHideAllHUD", false, false)
    elseif hudStateManager then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_TutorialHideAllHUD, true)
    end
    return
  end
  if table.contains(self.curShowUIFlags, GuideConfig.EGuideShowUIFlag.Pause) then
    local allLayers = {}
    if Facade.UIManager:IsHidingLayersBelowPop() then
      for _, layer in pairs(EUILayer) do
        if layer == EUILayer.Pop or layer == EUILayer.Tip or layer == EUILayer.Mask or layer == EUILayer.Watermark or PlatformLogic.IsForceAreaType(layer) then
          table.insert(allLayers, layer)
        end
      end
    else
      for _, layer in pairs(EUILayer) do
        table.insert(allLayers, layer)
      end
    end
    table.removebyvalue(allLayers, EUILayer.Mask)
    Facade.UIManager:LayersOnly(allLayers, ELayerRuleChangeReason.GuideProcessing)
    GuideLogic.SetGuideInputGate("GuidePause", true)
    return
  end
  local realShowUILayerList = {}
  for _, flag in pairs(self.curShowUIFlags) do
    local flagLayers = GuideConfig.EGuideShowUIFlagInfo[flag]
    for _, layer in pairs(flagLayers) do
      if not table.contains(realShowUILayerList, layer) then
        table.insert(realShowUILayerList, layer)
      end
    end
  end
  if not realShowUILayerList or #realShowUILayerList == 0 then
    warning("UpdateCurShowUIState, curShowUIFlags not empty, but realShowUILayerList is empty!!!")
    return
  end
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    if table.contains(realShowUILayerList, EUILayer.HUD) then
      baseHud:RemoveHudOrState("GHS_TutorialHideAllHUD", false, false)
    else
      baseHud:AddHudOrState("GHS_TutorialHideAllHUD", nil, false)
    end
  elseif hudStateManager then
    if table.contains(realShowUILayerList, EUILayer.HUD) then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_TutorialHideAllHUD, true)
    else
      hudStateManager:AddState(UE.GameHUDSate.GHS_TutorialHideAllHUD, true)
    end
  end
  Facade.UIManager:LayersOnly(realShowUILayerList, ELayerRuleChangeReason.GuideProcessing)
end

-- Original source @GuideField.lua, lines 967-973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ClearCurShowUIState]
GuideField.ClearCurShowUIState = function(self)
  log("ClearCurShowUIState", table.concat(self.curShowUIFlags, ", "))
  if #self.curShowUIFlags > 0 then
    self.curShowUIFlags = {}
    self:UpdateCurShowUIState()
  end
end

-- Original source @GuideField.lua, lines 983-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddModifyVisibilityWidget]
GuideField.AddModifyVisibilityWidget = function(self, widgetName, widget, oriVisibility)
  log("AddModifyVisibilityWidget", widgetName)
  if self._modifyVisibilityWidgets[widgetName] then
    return
  end
  local widgetInfo = {widget = widget, oriVisibility = oriVisibility}
  self._modifyVisibilityWidgets[widgetName] = widgetInfo
end

-- Original source @GuideField.lua, lines 997-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ResetModifyVisibilityWidgets]
GuideField.ResetModifyVisibilityWidgets = function(self, bResetAll)
  log("ResetModifyVisibilityWidgets")
  if bResetAll then
    for _, widgetInfo in pairs(self._modifyVisibilityWidgets) do
      widgetInfo.widget:SetVisibility(widgetInfo.oriVisibility)
    end
    self._modifyVisibilityWidgets = {}
  end
end

-- Original source @GuideField.lua, lines 1007-1026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetCacheUIIns]
GuideField.GetCacheUIIns__L1007_1026 = function(self, uiId)
  local uiIns
  if self._cacheUIDict[uiId] and #self._cacheUIDict[uiId] > 0 then
    log("GetCacheUIIns", uiId, #self._cacheUIDict[uiId])
    uiIns = self._cacheUIDict[uiId][#self._cacheUIDict[uiId]]
    table.remove(self._cacheUIDict[uiId])
    if not uiIns or isinvalid(uiIns) or uiIns.__cppinst == nil then
      warning("复用的UI失效", uiId, uiIns)
      return self:GetCacheUIIns(uiId)
    end
    if uiIns.Reset then
      uiIns:Reset()
    end
  end
  return uiIns
end

-- Original source @GuideField.lua, lines 1028-1036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ReturnCacheSubUI]
GuideField.ReturnCacheSubUI = function(self, uiId, uiIns)
  local uiList = self._cacheUIDict[uiId]
  if not uiList then
    uiList = {}
    self._cacheUIDict[uiId] = uiList
  end
  table.insert(uiList, uiIns)
end

-- Original source @GuideField.lua, lines 1038-1085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetGuideUIState]
GuideField.SetGuideUIState = function(self, uiId, bVisible, key)
  local keyList = self._flagGuideUIShowState[uiId]
  if not keyList then
    self._flagGuideUIShowState[uiId] = {}
  end
  self._flagGuideUIShowState[uiId][key] = bVisible
  keyList = self._flagGuideUIShowState[uiId]
  bVisible = true
  for k, value in pairs(keyList) do
    if value == false then
      log("SetGuideUIState, check not show", k)
      bVisible = false
    end
  end
  local uiInsList = self._cacheUIDict[uiId]
  for _, uiIns in pairs(uiInsList or {}) do
    if uiIns and not hasdestroy(uiIns) and uiIns.UINavID == uiId then
      if uiIns.SetRenderOpacity then
        uiIns:SetRenderOpacity(bVisible and 1 or 0)
        log("SetGuideUIState _cacheUIDict", uiId, bVisible)
      else
        logerror("ui ins has no SetRenderOpacity", uiId, UIName2ID.GetNameByID(uiId))
      end
    end
  end
  uiInsList = self.curUseUIDict[uiId]
  for _, uiIns in pairs(uiInsList or {}) do
    if uiIns and not hasdestroy(uiIns) and uiIns.UINavID == uiId then
      if uiIns.SetRenderOpacity then
        uiIns:SetRenderOpacity(bVisible and 1 or 0)
        log("SetGuideUIState curUseUIDict", uiId, bVisible)
      else
        logerror("ui ins has no SetRenderOpacity", uiId, UIName2ID.GetNameByID(uiId))
      end
    end
  end
end

-- Original source @GuideField.lua, lines 1087-1101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetGuideUIState]
GuideField.GetGuideUIState = function(self, uiId)
  local keyList = self._flagGuideUIShowState[uiId]
  if not keyList then
    return true
  end
  for k, value in pairs(keyList) do
    if value == false then
      log("GetGuideUIState, check not show", k)
      return false
    end
  end
  return true
end

-- Original source @GuideField.lua, lines 1103-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:RefreshControlLoadingViewState]
GuideField.RefreshControlLoadingViewState = function(self, reason)
  self.bControlLoadingView = self.bControlNewPlayerLoadingView or self.bControlReflowLoadingView
  log("GuideField:RefreshControlLoadingViewState", reason, self.bControlLoadingView, self.bControlNewPlayerLoadingView, self.bControlReflowLoadingView)
  return self.bControlLoadingView
end

-- Original source @GuideField.lua, lines 1109-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetNewPlayerLoadingViewControl]
GuideField.SetNewPlayerLoadingViewControl = function(self, bEnable, reason)
  self.bControlNewPlayerLoadingView = bEnable == true
  return self:RefreshControlLoadingViewState(reason or "SetNewPlayerLoadingViewControl")
end

-- Original source @GuideField.lua, lines 1114-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetReflowNewPlayerLoadingViewControl]
GuideField.SetReflowNewPlayerLoadingViewControl = function(self, bEnable, reason)
  self.bControlReflowLoadingView = bEnable == true
  return self:RefreshControlLoadingViewState(reason or "SetReflowNewPlayerLoadingViewControl")
end

-- Original source @GuideField.lua, lines 1119-1122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:HasAnyGuideLoadingViewControl]
GuideField.HasAnyGuideLoadingViewControl = function(self)
  return self.bControlNewPlayerLoadingView == true or self.bControlReflowLoadingView == true
end

-- Original source @GuideField.lua, lines 1124-1128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ClearGuideLoadingViewControl]
GuideField.ClearGuideLoadingViewControl = function(self, reason)
  self.bControlNewPlayerLoadingView = false
  self.bControlReflowLoadingView = false
  return self:RefreshControlLoadingViewState(reason or "ClearGuideLoadingViewControl")
end

-- Original source @GuideField.lua, lines 1130-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ClearNewPlayerLoadingViewControl]
GuideField.ClearNewPlayerLoadingViewControl = function(self, reason)
  self.bControlNewPlayerLoadingView = false
  return self:RefreshControlLoadingViewState(reason or "ClearNewPlayerLoadingViewControl")
end

-- Original source @GuideField.lua, lines 1135-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:ClearReflowNewPlayerLoadingViewControl]
GuideField.ClearReflowNewPlayerLoadingViewControl = function(self, reason)
  self.bControlReflowLoadingView = false
  return self:RefreshControlLoadingViewState(reason or "ClearReflowNewPlayerLoadingViewControl")
end

-- Original source @GuideField.lua, lines 1144-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetInMovieTypeState]
GuideField.SetInMovieTypeState = function(self, bInMovieType)
  self.bInMovieType = bInMovieType
end

-- Original source @GuideField.lua, lines 1148-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetInputStateInGame]
GuideField.SetInputStateInGame = function(self, key, bEnable)
  log("SetInputStateInGame", key, bEnable)
  if bEnable then
    if table.contains(self._ingameInputStateFlag, key) then
      log("SetInputStateInGame repeat", key)
    else
      log("SetInputStateInGame add success", key)
      table.insert(self._ingameInputStateFlag, key)
    end
  elseif table.contains(self._ingameInputStateFlag, key) then
    log("SetInputStateInGame remove success", key)
    table.removebyvalue(self._ingameInputStateFlag, key)
  else
    log("SetInputStateInGame no key", key)
  end
  GuideLogic.UpdateHDInputState()
end

-- Original source @GuideField.lua, lines 1169-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetInputStateInGame]
GuideField.GetInputStateInGame = function(self)
  local ret
  if #self._ingameInputStateFlag > 0 then
    for _, key in pairs(self._ingameInputStateFlag) do
      log("GetInputStateInGame cur key", key)
    end
    ret = false
  else
    ret = true
  end
  log("GetInputStateInGame", ret)
  return ret
end

-- Original source @GuideField.lua, lines 1183-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:StartFakeLoadingTimer]
GuideField.StartFakeLoadingTimer = function(self, duration)
  duration = setdefault(duration, 5)
  if duration <= 0 then
    logerror("StartFakeLoadingTimer duration is less then 0")
    return
  end
  if not self.fakeLoadingTimer then
    self.fakeLoadingBeginTime = TimeUtil.GetCurrentTimeMillis()
    self.fakeLoadingEndTime = self.fakeLoadingBeginTime + duration
    self.fakeLoadingTimer = Timer:NewIns(duration / 100, 0)
    self.fakeLoadingTimer:AddListener(self._RefreshFakeLoadingTimer, self)
    self.fakeLoadingTimer:Start()
  end
end

-- Original source @GuideField.lua, lines 1198-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:StopFakeLoadingTimer]
GuideField.StopFakeLoadingTimer = function(self)
  log("GuideField:StopFakeLoadingTimer")
  if self.fakeLoadingTimer then
    self.fakeLoadingTimer:Stop()
    self.fakeLoadingTimer:Release()
    self.fakeLoadingTimer = nil
  end
end

-- Original source @GuideField.lua, lines 1208-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_RefreshFakeLoadingTimer]
GuideField.RefreshFakeLoadingTimer = function(self)
  local curTime = TimeUtil.GetCurrentTimeMillis()
  if curTime >= self.fakeLoadingEndTime then
    self:StopFakeLoadingTimer()
  end
  local UDFMGameLoadingManager = import("DFMGameLoadingManager")
  local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
  if DFMGameLoadingManager then
    local percent = (curTime - self.fakeLoadingBeginTime) / (self.fakeLoadingEndTime - self.fakeLoadingBeginTime)
    DFMGameLoadingManager:UpdateLoadingProgressManually(1 < percent and 1 or percent)
  end
end

-- Original source @GuideField.lua, lines 1222-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:_OnWorldCleanUp]
GuideField.OnWorldCleanUp = function(self)
  log("GuideField:_OnWorldCleanUp")
  self._modifyVisibilityWidgets = {}
  self:ResetUIList()
end

-- Original source @GuideField.lua, lines 1229-1231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:SetIsEvacuateTeachingPlaying]
GuideField.SetIsEvacuateTeachingPlaying = function(self, isPlaying)
  self._isEvacuateTeachingPlaying = isPlaying
end

-- Original source @GuideField.lua, lines 1233-1235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:GetIsEvacuateTeachingPlaying]
GuideField.GetIsEvacuateTeachingPlaying = function(self)
  return self._isEvacuateTeachingPlaying
end

-- Original source @GuideField.lua, lines 1240-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:IsGuideStageNeedCD]
GuideField.IsGuideStageNeedCD = function(self, guideStageCfg)
  return self._stageNeedCDCache[guideStageCfg.GuideStageId] ~= nil and self._stageNeedCDCache[guideStageCfg.GuideStageId] or (function()
    local bNeed = table.find(GuideLogic.GetRealStartCondition(guideStageCfg), function(condtion)
      return condtion.ConditionID == GuideConfig.ECondition.PlayCD
    end) or false
    self._stageNeedCDCache[guideStageCfg.GuideStageId] = bNeed
    log("cached IsGuideStageNeedCD", guideStageCfg.GuideStageId, bNeed)
    return bNeed
  end)()
end

-- Original source @GuideField.lua, lines 1257-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideField][string:AddExternalModified]
GuideField.AddExternalModified__L1257_1264 = function(self, key)
  if not self.modifiedExternalStates[key] then
    self.modifiedExternalStates[key] = true
    log("GuideField:AddExternalModified", key)
  else
    log("GuideField:AddExternalModified, already modified", key)
  end
end

return GuideField
