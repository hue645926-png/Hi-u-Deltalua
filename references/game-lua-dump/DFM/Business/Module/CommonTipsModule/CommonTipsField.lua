-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.CommonTipsField
-- Debug sources: @CommonTipsField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsField = {}

-- Original source @CommonTipsField.lua, lines 22-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:Ctor]
CommonTipsField.Ctor = function(self)
  self.netLoadingHandle = nil
  self.delayWindHandle = nil
  self._cacheErrInfo = {}
  self._bDontShowAnyMore = false
  self._mapErrCode2String = {}
  self.descTipIns = nil
  self.purchaseReplayView = nil
  self._commonTipsUIInsPool = {}
  self._activateTipsUIInsList = {}
  self._inactivatePopTipsUIInsList = {}
  self._inactivateHudTipsUIInsList = {}
  self._strongTipHandle = nil
  self._strongTipText = nil
  self:_ParseErrorCode()
  if IsHD() then
    self.bAssignNextTipType = false
    self.bAssignNextTipPopTips = false
    self.bAssignNextTipPopCenter = false
    self.states = ExtendHUDState:NewIns()
    self.usePopTipsStates = {
      EGameHUDState.GHS_EscPanel,
      EGameHUDState.GHS_OpenMap,
      EGameHUDState.GHS_RealOpenBag,
      EGameHUDState.GHS_RealOpenLoot,
      EGameHUDState.GHS_HackPCInfoView,
      EGameHUDState.GHS_FingerprintView,
      EGameHUDState.GHS_SOLCaptureView,
      EGameHUDState.GHS_ContractAccess,
      EGameHUDState.GHS_Settlement,
      EGameHUDState.GHS_LiveSpectate,
      EGameHUDState.GHS_RedeploySelectVehicle,
      EGameHUDState.GHS_Redeploy,
      EGameHUDState.GHS_AirDropMainHUD,
      EGameHUDState.GHS_TeamInfoDetail,
      EGameHUDState.GHS_RedeployCommanderView,
      EGameHUDState.GHS_BreakthroughSupportReleaseView,
      EGameHUDState.GHS_SOLInterceptView,
      EGameHUDState.GHS_HackPCOperationMain,
      EGameHUDState.GHS_RealTimeVehicleStore,
      EGameHUDState.GHS_SeamlessEntry
    }
    self.NOTShowHudTipsStates = {
      EGameHUDState.GHS_CutScene,
      EGameHUDState.GHS_OpenMap
    }
    self.usePopTipsStates_hudframework = {
      "GHS_EscPanel",
      "MobileHUD_BigMap",
      "GHS_RealOpenBag",
      "GHS_RealOpenLoot",
      "HackPCInfoView",
      "FingerprintMainView",
      "SafeBoxInfoView",
      "GHS_ContractAccess",
      "GHS_Settlement",
      "GHS_LiveSpectate",
      "WBP_Battle_Vehicle",
      "RedeployView",
      "RedeployWeaponStoreHudView",
      "RedeployWeaponPresetHudView",
      "GHS_AirDropMainHUD",
      "TeamInfoHUDView",
      "GHS_RedeployCommanderView",
      "AbilityDetectorMapEx",
      "InterceptRocketView",
      "HackPCOperationView",
      "WBP_Battle_VehicleRealtime",
      "GHS_SeamlessEntry",
      "TreasureCover",
      "RaiseWatch"
    }
    self.NOTShowHudTipsStates_hudframework = {
      "GHS_CutScene"
    }
  end
end

-- Original source @CommonTipsField.lua, lines 131-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:OnDeclareField]
CommonTipsField.OnDeclareField = function(self)
  LuaErrModuleLoaded = true
  self._errTimerIns = Timer:NewIns(1, 0)
  self._errTimerIns:AddListener(self._TickShowErrInfo, self)
  self._errTimerIns:Start()
end

-- Original source @CommonTipsField.lua, lines 139-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:OnClearField]
CommonTipsField.OnClearField = function(self)
  if self._errTimerIns then
    self._errTimerIns:Release()
    self._errTimerIns = nil
  end
end

-- Original source @CommonTipsField.lua, lines 146-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:OnDestroyField]
CommonTipsField.OnDestroyField = function(self)
end

-- Original source @CommonTipsField.lua, lines 150-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:_ParseErrorCode]
CommonTipsField.ParseErrorCode = function(self)
  for str, code in pairs(Err) do
    if type(code) == "number" then
      self._mapErrCode2String[code] = str
    end
  end
end

-- Original source @CommonTipsField.lua, lines 162-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:_TickShowErrInfo]
CommonTipsField.TickShowErrInfo = function(self)
  if #self._cacheErrInfo > 0 then
    local errStr = self._cacheErrInfo[1]
    self._cacheErrInfo = {}
    self:_ShowLuaScriptErrWindow(errStr)
  end
end

-- Original source @CommonTipsField.lua, lines 171-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:_ShowLuaScriptErrWindow]
CommonTipsField.ShowLuaScriptErrWindow = function(self, traceback)
  if self._bDontShowAnyMore then
    return
  end
  CommonTipsLogic.ShowLuaScriptErrWindow(traceback)
end

-- Original source @CommonTipsField.lua, lines 179-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:CacheErrInfo]
CommonTipsField.CacheErrInfo = function(self, errStr)
  if self._bDontShowAnyMore then
    return
  end
  table.insert(self._cacheErrInfo, errStr)
end

-- Original source @CommonTipsField.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetCacheErrInfo]
CommonTipsField.GetCacheErrInfo = function(self)
  return self._cacheErrInfo
end

-- Original source @CommonTipsField.lua, lines 190-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetErrCode2String]
CommonTipsField.GetErrCode2String = function(self, errorCode)
  local commonErrorConfig = Module.CommonTips.Config.GetErrorTable()
  if commonErrorConfig and commonErrorConfig[tostring(errorCode)] then
    local errorConfig = commonErrorConfig[tostring(errorCode)]
    local tipStr = errorConfig.ExtDesc
    if IsConsole() then
      if errorConfig.DescForConsole and string.len(errorConfig.DescForConsole) > 0 then
        tipStr = errorConfig.DescForConsole
      end
      if IsPS5Family() and errorConfig.DescForPS5 and 0 < string.len(errorConfig.DescForPS5) then
        tipStr = errorConfig.DescForPS5
      end
      if IsXboxSeries() and errorConfig.DescForXbox and 0 < string.len(errorConfig.DescForXbox) then
        tipStr = errorConfig.DescForXbox
      end
    end
    if tipStr and string.len(tipStr) > 0 then
      return tipStr
    else
      tipStr = errorConfig.BaseDesc
      if tipStr and string.len(tipStr) > 0 then
        return string.format("%s: %s", tostring(errorCode), tipStr)
      end
    end
  end
  if VersionUtil.IsShipping() then
    logwarning("receive no config protocol errorcode: ", errorCode)
    return string.format(Module.CommonTips.Config.Loc.NotFoundErrorCodeConfigShipping, tostring(errorCode))
  elseif self._mapErrCode2String and self._mapErrCode2String[errorCode] then
    return string.format(Module.CommonTips.Config.Loc.NotFoundErrorCodeConfig, tostring(errorCode), self._mapErrCode2String[errorCode])
  else
    return string.format(Module.CommonTips.Config.Loc.NotFoundErrorCodeConfig, tostring(errorCode), "")
  end
end

-- Original source @CommonTipsField.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:SetDontShowAnyMore]
CommonTipsField.SetDontShowAnyMore = function(self, bShow)
  self._bDontShowAnyMore = bShow
end

-- Original source @CommonTipsField.lua, lines 241-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetCommonTips]
CommonTipsField.GetCommonTips = function(self, fGetCommonTipsCallback)
  local bUsePopTips = Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game or IsHD() and (CommonTipsLogic.GetShouldShowPopTipsInGame_HD() or self.bAssignNextTipType and self.bAssignNextTipPopTips)
  if bUsePopTips and self._inactivatePopTipsUIInsList and next(self._inactivatePopTipsUIInsList) then
    local uiIns = table.remove(self._inactivatePopTipsUIInsList, 1)
    if not hasdestroy(uiIns) then
      self:SetCommonTipsActivate(uiIns, true)
      if fGetCommonTipsCallback then
        fGetCommonTipsCallback(uiIns)
      end
    else
      self:GetCommonTips(fGetCommonTipsCallback)
    end
  elseif self._inactivateHudTipsUIInsList and next(self._inactivateHudTipsUIInsList) then
    local uiIns = table.remove(self._inactivateHudTipsUIInsList, 1)
    if not hasdestroy(uiIns) then
      self:SetCommonTipsActivate(uiIns, true)
      if fGetCommonTipsCallback then
        fGetCommonTipsCallback(uiIns)
      end
    else
      self:GetCommonTips(fGetCommonTipsCallback)
    end
  else
    local function loadFinCall(uiIns)
      self._activateTipsUIInsList[uiIns] = uiIns
      
      table.insert(self._commonTipsUIInsPool, uiIns)
      if fGetCommonTipsCallback then
        fGetCommonTipsCallback(uiIns)
      end
    end
    
    if bUsePopTips then
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonPopTips, loadFinCall)
    elseif IsHD() then
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonHudTips_PC, loadFinCall)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.CommonHudTips, loadFinCall)
    end
  end
end

-- Original source @CommonTipsField.lua, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetActivateTips]
CommonTipsField.GetActivateTips = function(self)
  return self._activateTipsUIInsList
end

-- Original source @CommonTipsField.lua, lines 297-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:SetCommonTipsActivate]
CommonTipsField.SetCommonTipsActivate = function(self, commonTipsUInIns, bActivate)
  if not commonTipsUInIns then
    return
  end
  if bActivate then
    commonTipsUInIns:SelfHitTestInvisible()
    self._activateTipsUIInsList[commonTipsUInIns] = commonTipsUInIns
  else
    if hasdestroy(commonTipsUInIns) then
      table.removebyvalue(self._commonTipsUIInsPool, commonTipsUInIns)
    else
      commonTipsUInIns:SetPlaybackSpeed(commonTipsUInIns.Anima_AutoOut, 1)
      commonTipsUInIns:StopAllAnimations()
      commonTipsUInIns:Collapsed()
      commonTipsUInIns:_ReleaseTimer()
      if commonTipsUInIns.UINavID == UIName2ID.CommonPopTips then
        table.insert(self._inactivatePopTipsUIInsList, commonTipsUInIns)
      elseif commonTipsUInIns.UINavID == UIName2ID.CommonHudTips then
        table.insert(self._inactivateHudTipsUIInsList, commonTipsUInIns)
      end
    end
    self._activateTipsUIInsList[commonTipsUInIns] = nil
  end
end

-- Original source @CommonTipsField.lua, lines 323-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:ClearCommonTipsUIIns]
CommonTipsField.ClearCommonTipsUIIns = function(self)
  for key, uiIns in pairs(self._commonTipsUIInsPool) do
    if uiIns then
      if not hasdestroy(uiIns) then
        uiIns:_ReleaseTimer()
        Facade.UIManager:CloseUI(uiIns)
      else
        uiIns = nil
      end
    end
  end
  self._commonTipsUIInsPool = {}
  self._activateTipsUIInsList = {}
  self._inactivatePopTipsUIInsList = {}
  self._inactivateHudTipsUIInsList = {}
end

-- Original source @CommonTipsField.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetStrongTipHandle]
CommonTipsField.GetStrongTipHandle = function(self)
  return self._strongTipHandle
end

-- Original source @CommonTipsField.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:SetStrongTipHandle]
CommonTipsField.SetStrongTipHandle = function(self, strongTipHandle)
  self._strongTipHandle = strongTipHandle
end

-- Original source @CommonTipsField.lua, lines 352-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:CheckAndClearStrongTipHandle]
CommonTipsField.CheckAndClearStrongTipHandle = function(self)
  if self._strongTipHandle then
    local uiIns = self._strongTipHandle:GetUIIns()
    Facade.UIManager:CloseUI(uiIns)
    self._strongTipHandle = nil
  end
end

-- Original source @CommonTipsField.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:GetStrongTipText]
CommonTipsField.GetStrongTipText = function(self)
  return self._strongTipText
end

-- Original source @CommonTipsField.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsField][string:SetStrongTipText]
CommonTipsField.SetStrongTipText = function(self, strongTipText)
  self._strongTipText = strongTipText
end

return CommonTipsField
