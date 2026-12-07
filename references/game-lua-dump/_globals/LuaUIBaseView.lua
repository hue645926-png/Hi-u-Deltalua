-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaUIBaseView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaUIBaseView = {}

-- Original source @LuaUIBaseView.lua, lines 28-30.
-- First live path: PRIMARY._G[string:gUseNewLifeFunction]
LuaUIBaseView.gUseNewLifeFunction = function(bUse)
  bUseNewLifeFunction = bUse
end

-- Original source @LuaUIBaseView.lua, lines 33-35.
-- First live path: PRIMARY._G[string:gGlobalEnableLifeFunctionFraming]
LuaUIBaseView.gGlobalEnableLifeFunctionFraming = function(bEnable)
  bGlobalEnableLifeFunctionFraming = bEnable
end

-- Original source @LuaUIBaseView.lua, lines 38-40.
-- First live path: PRIMARY._G[string:gEnableLifeFunctionFraming]
LuaUIBaseView.gEnableLifeFunctionFraming = function(bEnable)
  bEnableLifeFunctionFraming = bEnable
end

-- Original source @LuaUIBaseView.lua, lines 43-45.
-- First live path: PRIMARY._G[string:gMuteShowHideWhenDeactivate]
LuaUIBaseView.gMuteShowHideWhenDeactivate = function(bMute)
  bMuteShowHideWhenDeactivate = bMute
end

-- Original source @LuaUIBaseView.lua, lines 62-97.
-- First live path: PRIMARY._G[string:__DebugOnly_UIState]
LuaUIBaseView.DebugOnly_UIState = function(eUIState)
  if eUIState == EUIState.Init then
    return "EUIState.Init"
  end
  if eUIState == EUIState.Open then
    return "EUIState.Open"
  end
  if eUIState == EUIState.ShowBegin then
    return "EUIState.ShowBegin"
  end
  if eUIState == EUIState.Show then
    return "EUIState.Show"
  end
  if eUIState == EUIState.HideBegin then
    return "EUIState.HideBegin"
  end
  if eUIState == EUIState.Hide then
    return "EUIState.Hide"
  end
  if eUIState == EUIState.Deactivate then
    return "EUIState.Deactivate"
  end
  if eUIState == EUIState.Close then
    return "EUIState.Close"
  end
  if eUIState == EUIState.Mute then
    return "EUIState.Mute"
  end
  if eUIState == EUIState.Activate then
    return "EUIState.Activate"
  end
  if eUIState == EUIState.Release then
    return "EUIState.Release"
  end
  return tostring(eUIState)
end

-- Original source @LuaUIBaseView.lua, lines 101-108.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Encode2TokenId]
LuaUIBaseView.LuaUIBaseView_Encode2TokenId = function(uiNavID, instanceID)
  uiNavID = setdefault(uiNavID, 0)
  instanceID = setdefault(instanceID, 1)
  local tokenId = uiNavID << 32
  tokenId = tokenId + instanceID
  return tokenId
end

-- Original source @LuaUIBaseView.lua, lines 110-116.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:DecodeByTokenId]
LuaUIBaseView.LuaUIBaseView_DecodeByTokenId = function(tokenId, instanceID)
  instanceID = setdefault(instanceID, 1)
  tokenId = tokenId - instanceID
  local uiNavID = tokenId >> 32
  return uiNavID
end

-- Original source @LuaUIBaseView.lua, lines 119-177.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Ctor]
LuaUIBaseView.LuaUIBaseView_Ctor = function(self)
  if self._cname ~= "LuaUIBaseView" then
    self.UINavID = UIName2ID[self._cname]
    if self.UINavID and type(self.UINavID) == "number" then
      local insGidBase = LuaUIBaseView.mapUINavID2GidBase[self.UINavID]
      if insGidBase == nil then
        LuaUIBaseView.mapUINavID2GidBase[self.UINavID] = 1
      else
        LuaUIBaseView.mapUINavID2GidBase[self.UINavID] = insGidBase + 1
      end
      local curGid = LuaUIBaseView.mapUINavID2GidBase[self.UINavID]
      self.UITokenID = LuaUIBaseView.Encode2TokenId(self.UINavID, curGid)
    end
  end
  self.bResponsible = false
  self.bIsUIWidgetBase = false
  self.lifeAnimHandle = nil
  self._isTable = false
  self._isULuaUIBaseViewClass = false
  self._bInLayer = false
  self._curUIState = EUIState.Init
  self._pendingUIState = nil
  self.oriVisibility = self.Visibility
  self._bFirstOpen = true
  self._bOpenThisFrame = false
  self._shouldRecoveryVisibility = true
  self._recoveryForShowVisibility = nil
  self._recoveryForHideVisibility = nil
  self._animOriVisibility = nil
  self._bNeedRestore = true
  self._bNeedRestoreEachIdx = false
  self._restoreCacheInfo = nil
  self.bLifeFunctionInit = false
  Facade.UIManager:CacheUIForCurrentFrame(self)
  self:CheckParent(true)
  self.bUseNewLifeFunction = self:LuaRegisterLifeFunction()
  self._mapAnimType2CustomName = {}
  self._lifeAniSpeedScale = DEFAULT_LIFEANI_SPEED
  rawset(self, "_is_enable_", true)
  self._displayActionHandles = {}
  self._debugName = tostring(self.__cppinst)
end

-- Original source @LuaUIBaseView.lua, lines 179-181.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Reset]
LuaUIBaseView.LuaUIBaseView_Reset = function(self)
  self._curUIState = EUIState.Init
end

-- Original source @LuaUIBaseView.lua, lines 189-212.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Activate]
LuaUIBaseView.LuaUIBaseView_Activate = function(self)
  rawset(self, "_is_enable_", true)
  self:_InterruptLifeAni(EUIState.ShowBegin)
  if self.IsAnyAnimationPlayingRealtime and self:IsValid() and self:IsAnyAnimationPlayingRealtime() then
    self:StopAllAnimations()
  end
  self._pendingUIState = nil
  self._lifeAniSpeedScale = DEFAULT_LIFEANI_SPEED
  self._recoveryForShowVisibility = nil
  self._recoveryForHideVisibility = nil
  if UIUtil.CheckVisibilityIsVisible(self.oriVisibility) then
    self:SetVisibility(self.oriVisibility)
  end
  trycall(self._OnRecursiveLife, self, EUIState.Activate)
  Facade.UIManager:CacheUIForCurrentFrame(self)
end

-- Original source @LuaUIBaseView.lua, lines 218-237.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Deactivate]
LuaUIBaseView.LuaUIBaseView_Deactivate = function(self, bImmediate)
  bImmediate = setdefault(bImmediate, false)
  rawset(self, "_is_enable_", false)
  self:_InterruptLifeAni(EUIState.HideBegin)
  if self.IsAnyAnimationPlayingRealtime and self:IsValid() and self:IsAnyAnimationPlayingRealtime() then
    self:StopAllAnimations()
  end
  self._pendingUIState = EUIState.Deactivate
  self._lifeAniSpeedScale = DEFAULT_LIFEANI_SPEED
  if self.ClearCustomData then
    self:ClearCustomData()
  end
  self.oriVisibility = self.Visibility
  self:Hide(true, bImmediate)
end

-- Original source @LuaUIBaseView.lua, lines 239-241.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:SetEnable]
LuaUIBaseView.LuaUIBaseView_SetEnable = function(self, bEnable)
  rawset(self, "_is_enable_", bEnable)
end

-- Original source @LuaUIBaseView.lua, lines 243-245.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:GetEnable]
LuaUIBaseView.LuaUIBaseView_GetEnable = function(self)
  return self._is_enable_
end

-- Original source @LuaUIBaseView.lua, lines 252-257.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ManuelSetLifeAniName]
LuaUIBaseView.LuaUIBaseView_ManuelSetLifeAniName = function(self, eAutoAnimType, animName)
  if animName and self[animName] then
    self._mapAnimType2CustomName[eAutoAnimType] = animName
    loginfo("LuaUIBaseView:ManuelSetLifeAniName >> 配置特殊动画为：", eAutoAnimType, animName)
  end
end

-- Original source @LuaUIBaseView.lua, lines 259-262.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ManuelSetLifeAniSpeedScale]
LuaUIBaseView.LuaUIBaseView_ManuelSetLifeAniSpeedScale = function(self, animSpeedScale)
  self._lifeAniSpeedScale = setdefault(animSpeedScale, 1)
  loginfo("LuaUIBaseView:ManuelSetLifeAniSpeedScale >> 配置生命周期动画自定义速率为：", animSpeedScale)
end

-- Original source @LuaUIBaseView.lua, lines 267-292.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:LuaRegisterLifeFunction]
LuaUIBaseView.LuaUIBaseView_LuaRegisterLifeFunction = function(self)
  if not bUseNewLifeFunction or not self.RegisterLifeFunction then
    return false
  end
  local cls = self._meta_
  if cls.OnShow and cls.OnShow ~= LuaUIBaseView.OnShow then
    self:RegisterLifeFunction(EUIState.Show)
  end
  if cls.OnHide and cls.OnHide ~= LuaUIBaseView.OnHide then
    self:RegisterLifeFunction(EUIState.Hide)
  end
  if cls.OnShowBegin and cls.OnShowBegin ~= LuaUIBaseView.OnShowBegin then
    self:RegisterLifeFunction(EUIState.ShowBegin)
  end
  if cls.OnHideBegin and cls.OnHideBegin ~= LuaUIBaseView.OnHideBegin then
    self:RegisterLifeFunction(EUIState.HideBegin)
  end
  if cls.OnActivate and cls.OnActivate ~= LuaUIBaseView.OnActivate then
    self:RegisterLifeFunction(EUIState.Activate)
  end
  if cls.OnDeactivate and cls.OnDeactivate ~= LuaUIBaseView.OnDeactivate then
    self:RegisterLifeFunction(EUIState.Deactivate)
  end
  return true
end

-- Original source @LuaUIBaseView.lua, lines 294-295.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:SetPanelOwner]
LuaUIBaseView.LuaUIBaseView_SetPanelOwner = function(self, panelOwner)
end

-- Original source @LuaUIBaseView.lua, lines 300-313.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_SupportAutoNavigation]
LuaUIBaseView.LuaUIBaseView_SupportAutoNavigation = function(self)
  if DFHD_LUA == 1 and UGPUINavigationUtils.IsNavigationEnabled() then
    local uiSettings = self.UISettings
    if uiSettings and (uiSettings.UILayer == EUILayer.Stack or uiSettings.UILayer == EUILayer.Root or uiSettings.UILayer == EUILayer.Pop and uiSettings.IsModal) then
      return true
    end
  end
  return false
end

-- Original source @LuaUIBaseView.lua, lines 315-322.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RegisterNavigationFunction]
LuaUIBaseView.LuaUIBaseView_RegisterNavigationFunction = function(self)
  self:SetCppValue("bDoHittestNavigation", true)
end

-- Original source @LuaUIBaseView.lua, lines 345-368.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:InitUISettings]
LuaUIBaseView.LuaUIBaseView_InitUISettings = function(self, UINavID)
  local cppIns = self.__cppinst
  if UINavID == nil or UITable[UINavID] == nil then
    local insCppName = LAI.GetObjectClassName(cppIns)
    UINavID = UIBPCls2ID[insCppName]
  end
  local UISettings = clone(UITable[UINavID])
  self.UINavID = UINavID
  self.UISettings = UISettings
  if isvalid(cppIns) and not self.bIsHud and issubclass(LAI.GetObjectClass(self), ULuaUIBaseView) then
    if self:GetIsIgnoreWorldForceGc() then
      self:SetCppValue("bTransformWorld", true)
    else
      self:SetCppValue("bTransformWorld", false)
    end
  elseif cppIns == nil or not isvalid(cppIns) then
    logerror("LuaUIBaseView:InitUISettings(UINavID) cppIns is nil", cppIns, debug.traceback())
  end
end

-- Original source @LuaUIBaseView.lua, lines 370-377.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:GetUISettings]
LuaUIBaseView.LuaUIBaseView_GetUISettings = function(self)
  if not self.UISettings and isvalid(self.__cppinst) then
    self:InitUISettings()
  end
  return self.UISettings
end

-- Original source @LuaUIBaseView.lua, lines 379-399.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OverrideUISettingsByKv]
LuaUIBaseView.LuaUIBaseView_OverrideUISettingsByKv = function(self, settingsKey, settingsValue)
  local bOverride = false
  if self.GetUISettings then
    local uiSettingsRunning = self:GetUISettings()
    local oldValue = uiSettingsRunning[settingsKey]
    if oldValue == nil or type(oldValue) == type(settingsValue) then
      uiSettingsRunning[settingsKey] = settingsValue
      bOverride = true
      if not VersionUtil.EnablePerformanceMode() and IsInEditor() and self.UINavID then
        local uiSettingsStatic = UITable[self.UINavID]
        local staticValue = uiSettingsStatic[settingsKey]
        if settingsValue ~= oldValue or settingsValue ~= staticValue then
          logwarning("[LayerControll Debug - OverrideUISettings] OverrideUISettingsByKv uiSettings Override RuntimeValue", self.UINavID, " key:", settingsKey, "value:", settingsValue)
        end
      end
    end
  end
  if not bOverride then
    logerror("[LayerControll Debug - OverrideUISettings] OverrideUISettingsByKv uiSettings Override 失败请定位原因 ", self.UINavID, " key:", settingsKey, "value:", settingsValue)
  end
end

-- Original source @LuaUIBaseView.lua, lines 404-452.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Destroy]
LuaUIBaseView.LuaUIBaseView_Destroy = function(self)
  self._curUIState = EUIState.Release
  rawset(self, "_is_enable_", false)
  self:RemoveAllLuaEvent()
  self:RemoveAllInputActionBindings()
  if self._closeEvent then
    self._closeEvent:Release()
    self._closeEvent = nil
  end
  if self._showEvent then
    self._showEvent:Release()
    self._showEvent = nil
  end
  if self._hideEvent then
    self._hideEvent:Release()
    self._hideEvent = nil
  end
  Timer.FastRemoveObjTimer(self)
  LuaTickController:Get():RemoveTick(self)
  local cppInst = self:GetCppInst()
  if isvalid(cppInst) then
    self:RemoveFromParent()
    local fLuaInsHasRelease = cppInst.LuaInsHasRelease
    if fLuaInsHasRelease then
      fLuaInsHasRelease(cppInst)
    end
  else
  end
  if self.__mapPath2ResIns__ then
    self.__mapPath2ResIns__ = nil
    logframe("[AsyncLoadSubUIs] Release!! __mapPath2ResIns__ detached , self.__mapPath2ResIns__ =  nil", self)
  end
  self._recoveryForShowVisibility = nil
  self._recoveryForHideVisibility = nil
  self._restoreCacheInfo = nil
  rawset(self, "_wtParent", nil)
end

-- Original source @LuaUIBaseView.lua, lines 454-510.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:CheckParent]
LuaUIBaseView.LuaUIBaseView_CheckParent = function(self, bConstruct)
  if self.GetViewParent then
    local nowParent
    if bConstruct then
      nowParent = self:GetViewParent(true)
    else
      nowParent = nil
    end
    local lastParent = rawget(self, "_wtParent")
    if lastParent ~= nowParent then
      if lastParent and lastParent.RemoveChild_CallFromChild then
        lastParent:RemoveChild_CallFromChild(self)
      end
      self._wtParent = nowParent
      if nowParent and nowParent.AddChild_CallFromChild then
        nowParent:AddChild_CallFromChild(self)
      end
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 512-556.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_CheckSubUIValid]
LuaUIBaseView.LuaUIBaseView_CheckSubUIValid = function(self, nowParent)
  if nowParent and type(nowParent) == "table" and nowParent:IsChildOf(LuaUIBaseView) then
    local uiSetting = self:GetUISettings()
    local uiID = self.UINavID
    local parentUISetting = nowParent:GetUISettings()
    if uiSetting and parentUISetting and uiSetting.SubUIs and not table.isempty(uiSetting.SubUIs) then
      local bCheckFail = false
      local subUINotLoaded
      for _, subUI in ipairs(uiSetting.SubUIs) do
        if not Facade.UIManager:CheckUIHasBeenLoaded(subUI) then
          bCheckFail = true
          subUINotLoaded = subUI
          break
        end
      end
      local parentUIID = nowParent.UINavID
      if bCheckFail then
        local parentSubUIs = parentUISetting.SubUIs
        if parentSubUIs then
          for i, subUI in ipairs(parentSubUIs) do
            if subUI == uiID then
              bCheckFail = false
              break
            end
          end
        end
      end
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 558-571.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnNativeConstruct]
LuaUIBaseView.LuaUIBaseView_OnNativeConstruct = function(self)
  self:CheckParent(true)
  if self._cname ~= "LuaUIBaseView" and ALIVE_COUNT_CLEAR_SUBUI_LOG then
    local aliveCount, bResult = Facade.UIManager:AddAliveCount(self.UINavID, self.UITokenID)
    if bResult and not VersionUtil.IsShipping() then
      loginfo("[Low Memory Log - AliveCount]-----------AddAliveCount OnNativeConstruct", self, self._cname, "当前aliveCount：", aliveCount, self.UITokenID)
    end
  end
  trycall(self.TryOpen, self)
  self._bInLayer = true
end

-- Original source @LuaUIBaseView.lua, lines 573-586.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnNativeDestruct]
LuaUIBaseView.LuaUIBaseView_OnNativeDestruct = function(self)
  self:CheckParent(true)
  if self._cname ~= "LuaUIBaseView" and ALIVE_COUNT_CLEAR_SUBUI_LOG then
    local aliveCount, bResult = Facade.UIManager:DecAliveCount(self.UINavID, self.UITokenID)
    if bResult and not VersionUtil.IsShipping() then
      loginfo("[Low Memory Log - AliveCount]-----------DecAliveCount OnNativeDestruct", self, self._cname, "当前aliveCount：", aliveCount, self.UITokenID)
      Facade.UIManager:AliveInsEndDebugInfo(self.UINavID, self, self.UITokenID)
    end
  end
  trycall(self.TryMute, self)
  self._bInLayer = false
end

-- Original source @LuaUIBaseView.lua, lines 589-595.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnAddToParent]
LuaUIBaseView.LuaUIBaseView_OnAddToParent = function(self, parent)
  if not Facade.UIManager:IsFrameContainer(parent) then
    local bIgnoreWorldForceGc = rawget(parent, "_bIgnoreWorldForceGc") or false
    self:SetIsIgnoreWorldForceGc(bIgnoreWorldForceGc)
  end
end

-- Original source @LuaUIBaseView.lua, lines 604-606.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnResInitialized]
LuaUIBaseView.LuaUIBaseView_OnResInitialized = function(self)
  trycall(self.OnInitResData, self)
end

-- Original source @LuaUIBaseView.lua, lines 612-627.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:SaveCustomData]
LuaUIBaseView.LuaUIBaseView_SaveCustomData = function(self, ...)
  self._saveCustomInfo = UIUtil.CreateCacheInfo(self.UINavID, ...)
  local fCallbackIns, callDelegate = CreateCallBack(function(self)
    local cacheInfo = self._saveCustomInfo
    if cacheInfo and type(cacheInfo) == GlobalStr.TABLE then
      cacheInfo.params = cacheInfo.params or {}
      local length = cacheInfo.params.n or table.maxn(cacheInfo.params)
      trycall(self.InitCustomData, self, unpack(cacheInfo.params, 1, length))
    end
  end, self)
  self._delayCustomCallbackData = {fCallbackIns = fCallbackIns, callDelegate = callDelegate}
end

-- Original source @LuaUIBaseView.lua, lines 629-639.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ExecCustomDataOnce]
LuaUIBaseView.LuaUIBaseView_ExecCustomDataOnce = function(self)
  if self._delayCustomCallbackData then
    local fCallbackIns = self._delayCustomCallbackData.fCallbackIns
    local callDelegate = self._delayCustomCallbackData.callDelegate
    if not callDelegate.bExec then
      fCallbackIns()
    end
    self._delayCustomCallbackData = nil
    self._saveCustomInfo = nil
  end
end

-- Original source @LuaUIBaseView.lua, lines 641-644.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ClearCustomData]
LuaUIBaseView.LuaUIBaseView_ClearCustomData = function(self)
  self._delayCustomCallbackData = nil
  self._saveCustomInfo = nil
end

-- Original source @LuaUIBaseView.lua, lines 648-650.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:InitCustomData]
LuaUIBaseView.LuaUIBaseView_InitCustomData = function(self, ...)
  trycall(self.OnInitCustomData, self, ...)
end

-- Original source @LuaUIBaseView.lua, lines 656-663.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:InitExtraData]
LuaUIBaseView.LuaUIBaseView_InitExtraData = function(self, ...)
  local uiSettings = self:GetUISettings()
  local layer = uiSettings.UILayer
  if self.UINavID and self._bNeedRestore and layer == EUILayer.Stack then
    self._restoreCacheInfo = UIUtil.CreateCacheInfo(self.UINavID, ...)
  end
  trycall(self.OnInitExtraData, self, ...)
end

-- Original source @LuaUIBaseView.lua, lines 665-671.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryGetRestoreCacheInfo]
LuaUIBaseView.LuaUIBaseView_TryGetRestoreCacheInfo = function(self)
  local uiSettings = self:GetUISettings()
  local layer = uiSettings.UILayer
  if self._restoreCacheInfo and self._bNeedRestore and layer == EUILayer.Stack then
    return self._restoreCacheInfo
  end
end

-- Original source @LuaUIBaseView.lua, lines 678-685.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:CacheExtraDataByIdx]
LuaUIBaseView.LuaUIBaseView_CacheExtraDataByIdx = function(self, idx, ...)
  local uiSettings = self:GetUISettings()
  local layer = uiSettings.UILayer
  if self.UINavID and self._bNeedRestoreEachIdx and layer == EUILayer.Stack then
    declare_if_nil(self, "_mapIdx2CacheInfo", {})
    self._mapIdx2CacheInfo[idx] = UIUtil.CreateCacheInfo(self.UINavID, ...)
  end
end

-- Original source @LuaUIBaseView.lua, lines 688-694.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryGetRestoreCacheInfoByIdx]
LuaUIBaseView.LuaUIBaseView_TryGetRestoreCacheInfoByIdx = function(self, idx)
  local uiSettings = self:GetUISettings()
  local layer = uiSettings.UILayer
  if self._mapIdx2CacheInfo and self._bNeedRestoreEachIdx and layer == EUILayer.Stack then
    return self._mapIdx2CacheInfo[idx]
  end
end

-- Original source @LuaUIBaseView.lua, lines 697-705.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryClearExtraDataByIdx]
LuaUIBaseView.LuaUIBaseView_TryClearExtraDataByIdx = function(self, idx, ...)
  local uiSettings = self:GetUISettings()
  local layer = uiSettings.UILayer
  if self.UINavID and self._bNeedRestoreEachIdx and layer == EUILayer.Stack and self._mapIdx2CacheInfo[idx] then
    self._mapIdx2CacheInfo[idx] = nil
  end
end

-- Original source @LuaUIBaseView.lua, lines 710-727.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryOpen]
LuaUIBaseView.LuaUIBaseView_TryOpen = function(self)
  self:Open()
  if self.bViewInitialHide then
    Facade.UIManager:ForceCheckPendingUIParents()
    self._curUIState = EUIState.Show
    self:Hide(true, true)
  else
    self:Show()
  end
  if self._openEvent then
    self._openEvent:Invoke(self)
  end
end

-- Original source @LuaUIBaseView.lua, lines 733-778.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Open]
LuaUIBaseView.LuaUIBaseView_Open = function(self)
  if self._curUIState == EUIState.Open then
    return
  end
  self._curUIState = EUIState.Open
  self._bOpenThisFrame = true
  local childWidgets = rawget(self, "_childWidgets")
  if childWidgets then
    for i = 1, #childWidgets do
      local childIns = childWidgets[i]
      if not hasdestroy(childIns) then
        if rawget(childIns, "bIsUIWidgetBase") and childIns:IsVisible() then
          trycall(childIns.Open, childIns)
        end
      else
        logframe("##UIClose -- LuaUIBaseView the widget isnt valid, cant call Close", childIns)
      end
    end
  end
  self:_CallLifeFunction(self._curUIState)
  if self:_SupportAutoNavigation() then
    self:RegisterNavigationFunction()
  end
  if self.bFinalClose == true then
    if not VersionUtil.IsShipping() then
      logerror("[ LuaPendingKill ] 标识了bFinalClose的UI错误进入了Open状态", self._cname, __DebugOnly_UIState(self._curUIState))
    end
    self.bFinalClose = false
  end
end

-- Original source @LuaUIBaseView.lua, lines 785-828.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Close]
LuaUIBaseView.LuaUIBaseView_Close = function(self)
  self:ClearCustomData()
  if self._curUIState == EUIState.Mute or self._curUIState == EUIState.Close then
    logwarning("#[UI改造父子关系优化Life]----------- LuaUIBaseView:Close() 当前UI已经Close过了", self._cname, __DebugOnly_UIState(self._curUIState))
    return
  end
  self._curUIState = EUIState.Close
  self._lifeAniSpeedScale = DEFAULT_LIFEANI_SPEED
  self._pendingUIState = nil
  self:_InterruptLifeAni(EUIState.Close)
  if self.IsAnyAnimationPlayingRealtime and self:IsValid() and self:IsAnyAnimationPlayingRealtime() then
    self:StopAllAnimations()
  end
  ResImageUtil.ClearLoadImgObjPath(self)
  if isinvalid(self) or not self:IsValid() then
    logwarning("LuaUIBaseView:Close() self is invalid self:", self, self._cname, self.__cppinst, "isinvalid:", isinvalid(self), " self:IsValid()", self:IsValid())
    return
  end
  self:RemoveFromParent()
  trycall(Facade.UIManager.UnbindWhenLuaPendingKill, Facade.UIManager, self)
end

-- Original source @LuaUIBaseView.lua, lines 830-897.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryMute]
LuaUIBaseView.LuaUIBaseView_TryMute = function(self)
  if self._curUIState == EUIState.Mute then
    if not VersionUtil.IsShipping() then
      local bExist = Facade.UIManager:IsAliveCountExist(self.UINavID, self.UITokenID)
      if bExist ~= nil then
        local aliveCount = Facade.UIManager:GetAliveCount(self.UINavID)
        logwarning("[Low Memory Log - AliveCount]----------- LuaUIBaseView:TryMute() 当前UI已经Mute过了", "当前aliveCount：", aliveCount, self.UITokenID, self._cname, __DebugOnly_UIState(self._curUIState))
      else
        local aliveCount = Facade.UIManager:GetAliveCount(self.UINavID)
        logwarning("[Low Memory Log - AliveCount]----------- LuaUIBaseView:TryMute() 当前UI已经Mute过了", self.UITokenID, self._cname, __DebugOnly_UIState(self._curUIState))
      end
    end
    return
  elseif self._curUIState == EUIState.Release then
    if not VersionUtil.IsShipping() then
    end
    return
  elseif self._curUIState == EUIState.Show then
    self:Hide(true, true)
  elseif self._curUIState == EUIState.Deactivate then
  end
  self:_InterruptLifeAni(EUIState.Close)
  self:_CallLifeFunction(EUIState.Close)
  if self._closeEvent then
    self._closeEvent:Invoke(self)
  end
  self:RemoveAllLuaEvent()
  self:RemoveAllInputActionBindings()
  self._curUIState = EUIState.Mute
  UIReleaseUtil.MuteRelease(self)
end

-- Original source @LuaUIBaseView.lua, lines 899-914.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PreCppInstRelease]
LuaUIBaseView.LuaUIBaseView_PreCppInstRelease = function(self)
  loginfo("LuaUIBaseView:PreCppInstRelease()", self._debugName)
  local parent = rawget(self, "_wtParent")
  if parent and type(parent) == "table" then
    local fRemoveChild = parent.RemoveChild_CallFromChild
    if fRemoveChild then
      fRemoveChild(parent, self)
    end
  end
  self._wtParent = nil
  CppObject.PreCppInstRelease(self)
  self:Release()
end

-- Original source @LuaUIBaseView.lua, lines 916-919.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Release]
LuaUIBaseView.LuaUIBaseView_Release = function(self)
  UIWidgetBase.Release(self)
end

-- Original source @LuaUIBaseView.lua, lines 921-929.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:UnRefUserData]
LuaUIBaseView.LuaUIBaseView_UnRefUserData = function(self)
  for key, value in pairs(self) do
    local vt = type(value)
    if vt == GlobalStr.USERDATA then
      self[key] = nil
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 932-974.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryClose]
LuaUIBaseView.LuaUIBaseView_TryClose = function(self, bImmediate)
  bImmediate = setdefault(bImmediate, false)
  if self._curUIState == EUIState.Mute or self._curUIState == EUIState.Close or self._pendingUIState == EUIState.Close then
    logwarning("#[UI改造父子关系优化Life]----------- LuaUIBaseView:TryClose() 当前UI已经Close或者Mute过了", self._cname, __DebugOnly_UIState(self._curUIState))
    local uiSettings = self.UINavID and UITable[self.UINavID] or nil
    if uiSettings then
      local layerType = uiSettings.UILayer
      if layerType == EUILayer.Sub then
        if self.bFinalClose and not self.bHasMuteRelease then
          UIReleaseUtil.MuteRelease(self)
        end
        local aliveCount = Facade.UIManager:GetAliveCount(self.UINavID)
        if aliveCount <= 0 and not VersionUtil.IsShipping() and ALIVE_COUNT_CLEAR_SUBUI_LOG then
          loginfo("[Low Memory Log - AliveCount]  TryClose SubUI TryAliveCountClearResRef CheckSubUINavIDIsAnyResRef --------------Mute Call ", uiSettings.BPKey, self.UINavID, self.UITokenID)
          Facade.UIManager:TryAliveCountClearResRef(self.UINavID, self.UITokenID)
        end
      end
    end
    return
  end
  self._pendingUIState = EUIState.Close
  if bMuteShowHideWhenDeactivate then
    local uiSettings = self.UINavID and UITable[self.UINavID] or nil
    if uiSettings then
      local layerType = uiSettings.UILayer
      if self._curUIState == EUIState.Deactivate and not PlatformLogic.IsOutOfAreaType(layerType) then
        self:_TrueClose()
        return
      end
    end
  end
  local bExecResult = self:Hide(true, bImmediate)
  if not bExecResult then
    self:_TrueClose()
  end
end

-- Original source @LuaUIBaseView.lua, lines 976-978.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_TrueClose]
LuaUIBaseView.LuaUIBaseView_TrueClose = function(self)
  self:Close()
end

-- Original source @LuaUIBaseView.lua, lines 982-988.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddOpenCallBack]
LuaUIBaseView.LuaUIBaseView_AddOpenCallBack = function(self, fOpenCallback, caller)
  if not self._openEvent then
    self._openEvent = LuaEvent:NewIns("OnPanel" .. self._cname .. "Open")
  end
  return self._openEvent:AddListener(fOpenCallback, caller)
end

-- Original source @LuaUIBaseView.lua, lines 990-994.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveOpenCallBack]
LuaUIBaseView.LuaUIBaseView_RemoveOpenCallBack = function(self, fOpenCallback, caller)
  if self._openEvent then
    self._openEvent:RemoveListener(fOpenCallback, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 998-1004.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddCloseCallBack]
LuaUIBaseView.LuaUIBaseView_AddCloseCallBack = function(self, fCloseCallback, caller)
  if not self._closeEvent then
    self._closeEvent = LuaEvent:NewIns("OnPanel" .. self._cname .. "Close")
  end
  return self._closeEvent:AddListener(fCloseCallback, caller)
end

-- Original source @LuaUIBaseView.lua, lines 1006-1010.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveCloseCallBack]
LuaUIBaseView.LuaUIBaseView_RemoveCloseCallBack = function(self, fCloseCallback, caller)
  if self._closeEvent then
    self._closeEvent:RemoveListener(fCloseCallback, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1012-1017.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddShowCallBack]
LuaUIBaseView.LuaUIBaseView_AddShowCallBack = function(self, fShowCallBack, caller)
  if not self._showEvent then
    self._showEvent = LuaEvent:NewIns("OnPanel" .. self._cname .. "Show")
  end
  return self._showEvent:AddListener(fShowCallBack, caller)
end

-- Original source @LuaUIBaseView.lua, lines 1019-1023.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveShowCallBack]
LuaUIBaseView.LuaUIBaseView_RemoveShowCallBack = function(self, fShowCallBack, caller)
  if self._showEvent then
    self._showEvent:RemoveListener(fShowCallBack, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1025-1030.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddHideCallBack]
LuaUIBaseView.LuaUIBaseView_AddHideCallBack = function(self, fHideCallBack, caller)
  if not self._hideEvent then
    self._hideEvent = LuaEvent:NewIns("OnPanel" .. self._cname .. "Hide")
  end
  return self._hideEvent:AddListener(fHideCallBack, caller)
end

-- Original source @LuaUIBaseView.lua, lines 1032-1036.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveHideCallBack]
LuaUIBaseView.LuaUIBaseView_RemoveHideCallBack = function(self, fHideCallBack, caller)
  if self._hideEvent then
    self._hideEvent:RemoveListener(fHideCallBack, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1038-1068.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnLifeAniChanged]
LuaUIBaseView.LuaUIBaseView_OnLifeAniChanged = function(self, bFinished)
  local uiSettings = self:GetUISettings()
  if uiSettings and (uiSettings.UILayer == EUILayer.Stack or uiSettings.UILayer == EUILayer.Pop or uiSettings.UILayer == EUILayer.Top) and uiSettings.IsAnimBlock then
    if bFinished then
      Facade.UIManager:EnableInput(EInputChangeReason.AnimPlaying)
      if uiSettings.IsAnimPreview == true and not self.bIsHud and self._shouldRecoveryVisibility and self._animOriVisibility ~= nil then
        if self._curUIState == EUIState.ShowBegin then
          self:SetVisibility(self._animOriVisibility)
        end
        self._animOriVisibility = nil
      end
    else
      Facade.UIManager:DisableInput(EInputChangeReason.AnimPlaying)
      if uiSettings.IsAnimPreview == true and not self.bIsHud and self._shouldRecoveryVisibility and self._curUIState == EUIState.ShowBegin and self._animOriVisibility == nil and not UIUtil.CheckVisibilityIsVisible(self.Visibility) then
        self._animOriVisibility = self.Visibility
        self:SetVisibility(ESlateVisibility.HitTestInvisible)
      end
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 1075-1086.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_PlayLifeAnim]
LuaUIBaseView.LuaUIBaseView_PlayLifeAnim = function(self, anim, ...)
  local loopNumber = 1
  local playMode = EUMGSequencePlayMode.Forward
  local speedScale = self._lifeAniSpeedScale
  local bRestoreState = false
  if anim then
    self:PlayWidgetAnim(anim, loopNumber, playMode, speedScale, bRestoreState)
    self:OnLifeAniChanged(false)
    local endTime = anim:GetEndTime()
    self.lifeAnimHandle = Timer.DelayCall(endTime, self._OnLifeAniFinished, self, self._curUIState, ...)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1089-1124.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_OnLifeAniFinished]
LuaUIBaseView.LuaUIBaseView_OnLifeAniFinished = function(self, uiState, ...)
  if DFHD_LUA == 1 then
    if uiState == EUIState.ShowBegin and self._curUIState == EUIState.ShowBegin then
      self:OnLifeAniChanged(true)
      self:_TrueShow(...)
    elseif uiState == EUIState.ShowBegin then
      self._bOpenThisFrame = false
    else
      if uiState == EUIState.HideBegin and self._curUIState == EUIState.HideBegin then
        self:OnLifeAniChanged(true)
        self:_TrueHide(...)
      else
      end
    end
  elseif uiState == EUIState.ShowBegin then
    self:OnLifeAniChanged(true)
    self:_TrueShow(...)
  else
    if uiState == EUIState.HideBegin then
      self:OnLifeAniChanged(true)
      self:_TrueHide(...)
    else
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 1126-1137.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_ClearCustomAni]
LuaUIBaseView.LuaUIBaseView_ClearCustomAni = function(self, eAutoAnimType)
  local customAniName = self._mapAnimType2CustomName[eAutoAnimType]
  local str = eAutoAnimType == EAutoAnimType.FlowIn and "FlowIn" or "FlowOut"
  if customAniName then
    loginfo("LuaUIBaseView:ManuelSetLifeAniName >> 清空特殊", str, "动画：", eAutoAnimType, customAniName)
    self._mapAnimType2CustomName[eAutoAnimType] = nil
    if self[customAniName] and self:IsAnimationPlayingExactly(self[customAniName]) then
      self:StopWidgetAnim(self[customAniName])
      self:PlayWidgetAnimAt(self[customAniName], self[customAniName]:GetEndTime())
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 1139-1164.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_InterruptLifeAni]
LuaUIBaseView.LuaUIBaseView_InterruptLifeAni = function(self, nextUIState)
  if nextUIState == EUIState.Close then
    if self.lifeAnimHandle then
      Timer.CancelDelay(self.lifeAnimHandle)
      self.lifeAnimHandle = nil
    end
    self:OnLifeAniChanged(true)
    return
  end
  local UISettings = self:GetUISettings()
  if UISettings then
    local flowInAniName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowIn, self._mapAnimType2CustomName)
    local flowInAni = flowInAniName and self[flowInAniName] or nil
    local flowOutAniName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowOut, self._mapAnimType2CustomName)
    local flowOutAni = flowOutAniName and self[flowOutAniName] or nil
    if flowInAni or flowOutAni then
      self:_ClearLifeAni(nextUIState, flowInAni, flowOutAni)
      if self.lifeAnimHandle then
        Timer.CancelDelay(self.lifeAnimHandle)
        self.lifeAnimHandle = nil
      end
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 1169-1240.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_ClearLifeAni]
LuaUIBaseView.LuaUIBaseView_ClearLifeAni = function(self, nextUIState, flowInAni, flowOutAni)
  local bDoubleProcess = false
  local bInAniProcess = false
  local bOutAniProcess = false
  if flowInAni and self:IsAnimationPlayingExactly(flowInAni) then
    self:StopWidgetAnim(flowInAni)
    if self._curUIState == EUIState.HideBegin or self._curUIState == EUIState.Hide or nextUIState == EUIState.HideBegin or nextUIState == EUIState.Hide then
      if (self._curUIState == EUIState.HideBegin or self._curUIState == EUIState.Hide) and (nextUIState == EUIState.ShowBegin or nextUIState == EUIState.Show) then
        self:PlayWidgetAnimAt(flowInAni, flowInAni:GetEndTime())
        bInAniProcess = true
      end
    else
      self:PlayWidgetAnimAt(flowInAni, flowInAni:GetEndTime())
      if not VersionUtil.IsShipping() then
        loginfo("[ LifeAni 打断 ] _ClearLifeAni InAni被【异常】打断, 打断结果", self._cname, "当前状态 ", __DebugOnly_UIState(self._curUIState), "目标状态 ", __DebugOnly_UIState(nextUIState), "是否在播放InAni：", flowInAni and self:IsAnimationPlayingExactly(flowInAni), "是否在播放OutAni：", flowOutAni and self:IsAnimationPlayingExactly(flowOutAni))
      end
    end
    self:OnLifeAniChanged(true)
  end
  if flowOutAni and self:IsAnimationPlayingExactly(flowOutAni) then
    self:StopWidgetAnim(flowOutAni)
    if self._curUIState == EUIState.ShowBegin or self._curUIState == EUIState.Show or nextUIState == EUIState.ShowBegin or nextUIState == EUIState.Show then
      if (self._curUIState == EUIState.ShowBegin or self._curUIState == EUIState.Show) and (nextUIState == EUIState.HideBegin or nextUIState == EUIState.Hide) then
        self:PlayWidgetAnimAt(flowOutAni, flowOutAni:GetEndTime())
        bOutAniProcess = true
      end
    else
      self:PlayWidgetAnimAt(flowOutAni, flowOutAni:GetEndTime())
      if not VersionUtil.IsShipping() then
        loginfo("[ LifeAni 打断 ] _ClearLifeAni OutAni 被【异常】打断", self._cname, "当前状态 ", __DebugOnly_UIState(self._curUIState), "目标状态 ", __DebugOnly_UIState(nextUIState), "是否在播放InAni：", flowInAni and self:IsAnimationPlayingExactly(flowInAni), "是否在播放OutAni：", flowOutAni and self:IsAnimationPlayingExactly(flowOutAni))
      end
    end
    self:OnLifeAniChanged(true)
  end
  bDoubleProcess = bInAniProcess and bOutAniProcess
  if bDoubleProcess then
    logerror("[ LifeAni 打断 ] bDoubleProcess 双重打断，意外情况 ", self:IsAnimationPlayingExactly(flowInAni), self:IsAnimationPlayingExactly(flowOutAni))
  end
end

-- Original source @LuaUIBaseView.lua, lines 1242-1310.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInSuccessionUIProcess]
LuaUIBaseView.LuaUIBaseView_IsInSuccessionUIProcess = function(self, beginUIState)
  if self._curUIState == EUIState.Mute or self._curUIState == EUIState.Release then
    if not VersionUtil.IsShipping() then
      logwarning("[ LifeAni 打断 ] 表现型生命周期在销毁后拒绝进入", self._cname, __DebugOnly_UIState(self._curUIState))
    end
    return true
  end
  if beginUIState == EUIState.ShowBegin or beginUIState == EUIState.HideBegin then
    if beginUIState == EUIState.ShowBegin then
      if self.bFinalClose == true then
        if not VersionUtil.IsShipping() then
          logerror("[ LuaPendingKill ] 标识了bFinalClose的UI拒绝进入Show状态", self._cname, __DebugOnly_UIState(self._curUIState))
        end
        return true
      end
      if bMuteShowHideWhenDeactivate then
        local uiSettings = self.UINavID and UITable[self.UINavID] or nil
        if uiSettings then
          local layerType = uiSettings.UILayer
          if not PlatformLogic.IsOutOfAreaType(layerType) and self._curUIState == EUIState.Deactivate then
            if not VersionUtil.IsShipping() then
              logwarning("[ LifeAni 打断 ] 表现型生命周期在Deactivate期间拒绝进入", self._cname, __DebugOnly_UIState(self._curUIState))
            end
            return true
          end
        end
      end
      if (self._curUIState == EUIState.ShowBegin or self._curUIState == EUIState.Show) and UIUtil.CheckVisibilityIsVisible(self.Visibility) then
        if not VersionUtil.IsShipping() then
          logwarning("[ LifeAni 打断 ] 表现型生命周期拒绝重复进入", self._cname, __DebugOnly_UIState(self._curUIState))
        end
        return true
      end
    elseif beginUIState == EUIState.HideBegin then
      if bMuteShowHideWhenDeactivate then
        local uiSettings = self.UINavID and UITable[self.UINavID] or nil
        if uiSettings then
          local layerType = uiSettings.UILayer
          if not PlatformLogic.IsOutOfAreaType(layerType) and self._curUIState == EUIState.Deactivate then
            if not VersionUtil.IsShipping() then
              logwarning("[ LifeAni 打断 ] 表现型生命周期在Deactivate期间拒绝进入", self._cname, __DebugOnly_UIState(self._curUIState))
            end
            return true
          end
        end
      end
      if (self._curUIState == EUIState.HideBegin or self._curUIState == EUIState.Hide) and not UIUtil.CheckVisibilityIsVisible(self.Visibility) then
        if not VersionUtil.IsShipping() then
          logwarning("[ LifeAni 打断 ] 表现型生命周期拒绝重复进入", self._cname, __DebugOnly_UIState(self._curUIState))
        end
        return true
      end
    else
      return false
    end
  else
    return false
  end
end

-- Original source @LuaUIBaseView.lua, lines 1317-1346.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Show]
LuaUIBaseView.LuaUIBaseView_Show = function(self, bInteractive, bImmediately)
  local bExecResult = false
  bImmediately = setdefault(bImmediately, false)
  if self:IsInSuccessionUIProcess(EUIState.ShowBegin) then
    return bExecResult
  end
  self:ExecCustomDataOnce()
  self:_InterruptLifeAni(EUIState.ShowBegin)
  if bImmediately then
    trycall(self._OnRecursiveLife, self, EUIState.ShowBegin)
    self:_TrueShow(bInteractive)
  else
    local animName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowIn, self._mapAnimType2CustomName)
    if animName and self[animName] and self._cname ~= "ReddotPointNew" then
      trycall(self._OnRecursiveLife, self, EUIState.ShowBegin)
      self:_PlayLifeAnim(self[animName], bInteractive)
    else
      trycall(self._OnRecursiveLife, self, EUIState.ShowBegin)
      self:_TrueShow(bInteractive)
    end
  end
  bExecResult = true
  return bExecResult
end

-- Original source @LuaUIBaseView.lua, lines 1348-1404.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_TrueShow]
LuaUIBaseView.LuaUIBaseView_TrueShow = function(self, bInteractive)
  bInteractive = setdefault(bInteractive, false)
  if not self._bFirstOpen and self._shouldRecoveryVisibility and not UIUtil.CheckVisibilityIsVisible(self.Visibility) then
    self._recoveryForHideVisibility = self.Visibility
    local showVisibility
    if self._recoveryForShowVisibility and UIUtil.CheckVisibilityIsVisible(self._recoveryForShowVisibility) then
      showVisibility = self._recoveryForShowVisibility
      self._recoveryForShowVisibility = nil
      if not hasdestroy(self) then
      end
    elseif not self._bOpenThisFrame then
      if bInteractive then
        showVisibility = ESlateVisibility.Visible
      else
        showVisibility = ESlateVisibility.SelfHitTestInvisible
      end
    end
    if showVisibility then
      self:SetVisibility(showVisibility)
    end
  end
  if self.UISettings and self.UISettings.UILayer == EUILayer.Pop then
    local popLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
    if popLayerController then
      popLayerController:OnUIInsVisibilityChangedSilently()
    end
  end
  trycall(self._OnRecursiveLife, self, EUIState.Show)
  if self._showEvent then
    self._showEvent:Invoke(self)
  end
  self._bFirstOpen = false
  self._bOpenThisFrame = false
  self:_ClearCustomAni(EAutoAnimType.FlowIn)
  UITraceTool.MarkUIShow(self.UINavID)
end

-- Original source @LuaUIBaseView.lua, lines 1417-1462.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Hide]
LuaUIBaseView.LuaUIBaseView_Hide = function(self, bCollapsed, bImmediately)
  local bExecResult = false
  bImmediately = setdefault(bImmediately, false)
  if self:IsInSuccessionUIProcess(EUIState.HideBegin) then
    return bExecResult
  end
  self:_InterruptLifeAni(EUIState.HideBegin)
  if bImmediately then
    trycall(self._OnRecursiveLife, self, EUIState.HideBegin)
    self:_TrueHide(bCollapsed)
  else
    local animName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowOut, self._mapAnimType2CustomName)
    local bHasAnimAutoOutRes = false
    local bHasAnimOut, bHasAutoAnimOut = false, false
    if animName and self[animName] then
      trycall(self._OnRecursiveLife, self, EUIState.HideBegin)
      self:_PlayLifeAnim(self[animName], bCollapsed)
      bHasAnimOut = true
    end
    if bHasAnimAutoOutRes then
      if not bHasAnimOut then
        trycall(self._OnRecursiveLife, self, EUIState.HideBegin)
      end
      bHasAutoAnimOut = true
    end
    if not bHasAnimOut and not bHasAutoAnimOut then
      trycall(self._OnRecursiveLife, self, EUIState.HideBegin)
      self:_TrueHide(bCollapsed)
    end
  end
  bExecResult = true
  return bExecResult
end

-- Original source @LuaUIBaseView.lua, lines 1464-1519.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_TrueHide]
LuaUIBaseView.LuaUIBaseView_TrueHide = function(self, bCollapsed)
  bCollapsed = setdefault(bCollapsed, true)
  if self._shouldRecoveryVisibility and UIUtil.CheckVisibilityIsVisible(self.Visibility) then
    self._recoveryForShowVisibility = self.Visibility
    local hideVisibility
    if self._recoveryForHideVisibility and not UIUtil.CheckVisibilityIsVisible(self._recoveryForHideVisibility) then
      hideVisibility = self._recoveryForHideVisibility
      self._recoveryForHideVisibility = nil
      if not hasdestroy(self) then
      end
    elseif bCollapsed then
      hideVisibility = ESlateVisibility.Collapsed
    else
      hideVisibility = ESlateVisibility.Hidden
    end
    if hideVisibility then
      self:SetVisibility(hideVisibility)
    end
  end
  if self.UISettings and self.UISettings.UILayer == EUILayer.Pop then
    local popLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
    if popLayerController then
      popLayerController:OnUIInsVisibilityChangedSilently()
    end
  end
  trycall(self._OnRecursiveLife, self, EUIState.Hide)
  if self._hideEvent then
    self._hideEvent:Invoke(self)
  end
  self._bFirstOpen = false
  self._bOpenThisFrame = false
  if self._pendingUIState then
    if self._pendingUIState == EUIState.Close then
      self:_TrueClose()
    elseif self._pendingUIState == EUIState.Deactivate then
      trycall(self._OnRecursiveLife, self, EUIState.Deactivate)
    end
  end
  self:_ClearCustomAni(EAutoAnimType.FlowOut)
  UITraceTool.MarkUIHide(self.UINavID)
end

-- Original source @LuaUIBaseView.lua, lines 1579-1588.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:TryGetPendingDoOnceHandle]
LuaUIBaseView.LuaUIBaseView_TryGetPendingDoOnceHandle = function(self, uiState)
  logwarning("LuaUIBaseView:TryGetPendingDoOnceHandle(uiState, fCallBackFunc, caller) ------ Delay", self, __DebugOnly_UIState(uiState))
  if self._mapUIState2CallbackData then
    local callbackData = self._mapUIState2CallbackData[uiState]
    if callbackData and callbackData.callDelegate then
      return callbackData.callDelegate
    end
  end
  return nil
end

-- Original source @LuaUIBaseView.lua, lines 1590-1599.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:DelayPendingDoOnce]
LuaUIBaseView.LuaUIBaseView_DelayPendingDoOnce = function(self, uiState, fCallBackFunc, caller)
  logwarning("LuaUIBaseView:DelayPendingDoOnce(uiState, fCallBackFunc, caller) ------ Delay", self, __DebugOnly_UIState(uiState), fCallBackFunc, caller)
  declare_if_nil(self, "_mapUIState2CallbackData", {})
  local fCallbackIns, callDelegate = CreateCallBack(fCallBackFunc, caller)
  self._mapUIState2CallbackData[uiState] = {fCallbackIns = fCallbackIns, callDelegate = callDelegate}
  return fCallbackIns, callDelegate
end

-- Original source @LuaUIBaseView.lua, lines 1601-1613.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ExecPendingDoOnce]
LuaUIBaseView.LuaUIBaseView_ExecPendingDoOnce = function(self, uiState)
  if self._mapUIState2CallbackData then
    local callbackData = self._mapUIState2CallbackData[uiState]
    if callbackData and callbackData.fCallbackIns and not callbackData.callDelegate.bExec then
      logwarning("LuaUIBaseView:ExecPendingDoOnce ------ Exec", self, __DebugOnly_UIState(uiState))
      callbackData.fCallbackIns()
    else
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 1615-1624.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:ClearPendingDoOnce]
LuaUIBaseView.LuaUIBaseView_ClearPendingDoOnce = function(self, uiState, bClearAll)
  logwarning("LuaUIBaseView:ClearPendingDoOnce ------ Clear", self, __DebugOnly_UIState(uiState))
  if bClearAll then
    self._mapUIState2CallbackData = {}
  elseif self._mapUIState2CallbackData then
    self._mapUIState2CallbackData[uiState] = nil
  end
end

-- Original source @LuaUIBaseView.lua, lines 1626-1686.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_OnRecursiveLife]
LuaUIBaseView.LuaUIBaseView_OnRecursiveLife = function(self, uiState)
  if bUseNewLifeFunction and self.bUseNewLifeFunction and self._curUIState ~= uiState then
    self._curUIState = uiState
    self:RecursiveCallLuaLifeFunction(uiState)
    self:ExecPendingDoOnce(uiState)
    return
  end
  local bRecursive = false
  if uiState == EUIState.ShowBegin then
    if not self._bOpenThisFrame and (self._curUIState == EUIState.Hide or self._curUIState == EUIState.Deactivate or self._curUIState == EUIState.Init or self._curUIState == EUIState.Activate) then
      bRecursive = true
    end
    self:_SetAllInputActionsIsEnabled(true)
  elseif uiState == EUIState.HideBegin then
    if self._curUIState == EUIState.Show or self._curUIState == EUIState.ShowBegin then
      bRecursive = true
    end
  elseif uiState == EUIState.Show then
    if not self._bOpenThisFrame and self._curUIState == EUIState.ShowBegin then
      bRecursive = true
    end
    if DFHD_LUA == 1 then
      self:CheckWantedInputMode(true)
    end
  elseif uiState == EUIState.Hide then
    if self._curUIState == EUIState.HideBegin then
      bRecursive = true
    end
    if DFHD_LUA == 1 then
      self:CheckWantedInputMode(false)
    end
    self:_SetAllInputActionsIsEnabled(false)
  elseif uiState == EUIState.Activate then
    if self._curUIState ~= EUIState.Activate then
      bRecursive = true
    end
  elseif uiState == EUIState.Deactivate and self._curUIState ~= EUIState.Deactivate then
    bRecursive = true
  end
  self._curUIState = uiState
  if bRecursive then
    local childWidgets = rawget(self, "_childWidgets")
    if childWidgets then
      for _, childIns in pairs(childWidgets) do
        childIns:_OnProcessChildRecursiveLife(uiState)
      end
    end
  end
  self:_CallLifeFunction(uiState)
  self:ExecPendingDoOnce(uiState)
end

-- Original source @LuaUIBaseView.lua, lines 1688-1704.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_OnProcessChildRecursiveLife]
LuaUIBaseView.LuaUIBaseView_OnProcessChildRecursiveLife = function(self, uiState)
  if hasdestroy(self) then
    return
  end
  local bBreak = self:_GetBreakChildRecursiveLife(uiState)
  if bBreak then
    return
  end
  self:_OnRecursiveLife(uiState)
end

-- Original source @LuaUIBaseView.lua, lines 1706-1728.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_GetBreakChildRecursiveLife]
LuaUIBaseView.LuaUIBaseView_GetBreakChildRecursiveLife = function(self, uiState)
  local bToggle = self:_OnGetBreakChildRecursiveLifeToggle(uiState)
  if not bToggle then
    return false
  end
  local bVisibleState = false
  if uiState == EUIState.ShowBegin or uiState == EUIState.Show or uiState == EUIState.HideBegin or uiState == EUIState.Hide then
    bVisibleState = true
  end
  if not bVisibleState then
    return false
  end
  local bVisibleState = self:IsVisible()
  local bBreak = not bVisibleState
  return bBreak
end

-- Original source @LuaUIBaseView.lua, lines 1730-1732.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_OnGetBreakChildRecursiveLifeToggle]
LuaUIBaseView.LuaUIBaseView_OnGetBreakChildRecursiveLifeToggle = function(self, uiState)
  return false
end

-- Original source @LuaUIBaseView.lua, lines 1745-1760.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_InternalCallLifeFunction].<upvalue:fGetLifeFunction>
LuaUIBaseView.LuaUIBaseView_InternalCallLifeFunction = function(self, state)
  local cls = self:Class()
  if not cls.lifeFunctionMapping then
    cls.lifeFunctionMapping = {
      [EUIState.Show] = cls.OnShow,
      [EUIState.Hide] = cls.OnHide,
      [EUIState.Open] = cls.OnOpen,
      [EUIState.Close] = cls.OnClose,
      [EUIState.ShowBegin] = cls.OnShowBegin,
      [EUIState.HideBegin] = cls.OnHideBegin,
      [EUIState.Activate] = cls.OnActivate,
      [EUIState.Deactivate] = cls.OnDeactivate
    }
  end
  return cls.lifeFunctionMapping[state]
end

-- Original source @LuaUIBaseView.lua, lines 1762-1773.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_CallLifeFunction]
LuaUIBaseView.LuaUIBaseView_CallLifeFunction = function(self, state)
  local foo = fGetLifeFunction(self, state)
  if not foo then
    return
  end
  if bGlobalEnableLifeFunctionFraming and bEnableLifeFunctionFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self._InternalCallLifeFunction, self, {state}, nil, EFrameTaskPriority.High)
  else
    self:_InternalCallLifeFunction(state)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1775-1794.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_InternalCallLifeFunction]
LuaUIBaseView.LuaUIBaseView_InternalCallLifeFunction__L1775_1794 = function(self, state)
  local foo = fGetLifeFunction(self, state)
  if AnalysisUtil.ShouldTraceUILife() then
    local debugName = debugNameMapping[state] or "Default"
    AnalysisUtil.StartUILife(self, debugName)
    trycall(foo, self)
    AnalysisUtil.StopUILife(self, debugName)
  else
    trycall(foo, self)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1796-1798.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInHideState]
LuaUIBaseView.LuaUIBaseView_IsInHideState = function(self)
  return self._curUIState == EUIState.Hide
end

-- Original source @LuaUIBaseView.lua, lines 1800-1802.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInHideBeginState]
LuaUIBaseView.LuaUIBaseView_IsInHideBeginState = function(self)
  return self._curUIState == EUIState.HideBegin
end

-- Original source @LuaUIBaseView.lua, lines 1804-1806.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInShowState]
LuaUIBaseView.LuaUIBaseView_IsInShowState = function(self)
  return self._curUIState == EUIState.Show
end

-- Original source @LuaUIBaseView.lua, lines 1808-1810.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInShowBeginState]
LuaUIBaseView.LuaUIBaseView_IsInShowBeginState = function(self)
  return self._curUIState == EUIState.ShowBegin
end

-- Original source @LuaUIBaseView.lua, lines 1812-1814.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInDeactivateState]
LuaUIBaseView.LuaUIBaseView_IsInDeactivateState = function(self)
  return self._curUIState == EUIState.Deactivate
end

-- Original source @LuaUIBaseView.lua, lines 1821-1824.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsValid]
LuaUIBaseView.LuaUIBaseView_IsValid = function(self)
  return self.__cppinst ~= nil and self._bInLayer
end

-- Original source @LuaUIBaseView.lua, lines 1826-1828.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInLayer]
LuaUIBaseView.LuaUIBaseView_IsInLayer = function(self)
  return self._bInLayer
end

-- Original source @LuaUIBaseView.lua, lines 1830-1832.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:IsInViewport]
LuaUIBaseView.LuaUIBaseView_IsInViewport = function(self)
  return self._bInLayer or self.__cppinst ~= nil and self.__cppinst:IsInViewport()
end

-- Original source @LuaUIBaseView.lua, lines 1842-1849.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PlayWidgetAnim]
LuaUIBaseView.LuaUIBaseView_PlayWidgetAnim = function(self, animation, loopNumber, playMode, speedScale, bRestoreState)
  loopNumber = setdefault(loopNumber, 1)
  playMode = setdefault(playMode, EUMGSequencePlayMode.Forward)
  speedScale = setdefault(speedScale, 1)
  bRestoreState = setdefault(bRestoreState, false)
  self:PlayAnimation(animation, 0, loopNumber, playMode, speedScale, bRestoreState)
end

-- Original source @LuaUIBaseView.lua, lines 1851-1870.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PlayAnimation]
LuaUIBaseView.LuaUIBaseView_PlayAnimation = function(self, animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
  if self:IsAnimationPlayingExactly(animation) then
    local flowInAniName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowIn, self._mapAnimType2CustomName)
    local flowInAni = flowInAniName and self[flowInAniName] or nil
    local flowOutAniName = UIAnimHelper.GetAnimNameInPriority(self, EAutoAnimType.FlowOut, self._mapAnimType2CustomName)
    local flowOutAni = flowOutAniName and self[flowOutAniName] or nil
    if flowInAni and flowInAni == animation or flowOutAni and flowOutAni == animation then
      if not VersionUtil.IsShipping() then
        loginfo("[ LifeAni 打断 ] LuaUIBaseView:PlayAnimation The animation u playing now is duplicated of [Life Auto Anim] !!! please check", animation)
      end
      return
    end
  end
  self:GetCppInst():PlayAnimation(animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
end

-- Original source @LuaUIBaseView.lua, lines 1872-1874.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:SkipAnimation]
LuaUIBaseView.LuaUIBaseView_SkipAnimation = function(self, animation)
  self:PlayWidgetAnimAt(animation, animation:GetEndTime(), 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @LuaUIBaseView.lua, lines 1882-1890.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PlayWidgetAnimAt]
LuaUIBaseView.LuaUIBaseView_PlayWidgetAnimAt = function(self, animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
  startTime = setdefault(startTime, 0)
  loopNumber = setdefault(loopNumber, 1)
  playMode = setdefault(playMode, EUMGSequencePlayMode.Forward)
  speedScale = setdefault(speedScale, 1)
  bRestoreState = setdefault(bRestoreState, false)
  self:PlayAnimation(animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
end

-- Original source @LuaUIBaseView.lua, lines 1899-1908.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PlayAnimTimeRange]
LuaUIBaseView.LuaUIBaseView_PlayAnimTimeRange = function(self, animation, startTime, endTime, loopNumber, playMode, speedScale, bRestoreState)
  startTime = setdefault(startTime, 0)
  endTime = setdefault(endTime, 0)
  loopNumber = setdefault(loopNumber, 1)
  playMode = setdefault(playMode, EUMGSequencePlayMode.Forward)
  speedScale = setdefault(speedScale, 1)
  bRestoreState = setdefault(bRestoreState, false)
  self:PlayAnimationTimeRange(animation, startTime, endTime, loopNumber, playMode, speedScale, bRestoreState)
end

-- Original source @LuaUIBaseView.lua, lines 1911-1913.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:StopWidgetAnim]
LuaUIBaseView.LuaUIBaseView_StopWidgetAnim = function(self, animation)
  self:StopAnimation(animation)
end

-- Original source @LuaUIBaseView.lua, lines 1919-1930.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:PlayDelayAnimWhenShow]
LuaUIBaseView.LuaUIBaseView_PlayDelayAnimWhenShow = function(self, animation)
  if self:IsAnimationPlayingExactly(animation) then
    self:StopWidgetAnim(animation)
  end
  if self:IsInShowState() then
    self:PlayWidgetAnim(animation)
  else
    self:DelayPendingDoOnce(LuaUIBaseView.EUIState.Show, function(self)
      self:PlayWidgetAnim(animation)
    end, self)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1932-1940.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:SkipDelayAniWhenShow]
LuaUIBaseView.LuaUIBaseView_SkipDelayAniWhenShow = function(self, animation)
  if self:IsAnimationPlayingExactly(animation) then
    self:StopWidgetAnim(animation)
  end
  local pendingDelegate = self:TryGetPendingDoOnceHandle(LuaUIBaseView.EUIState.Show)
  if self:IsInShowState() and pendingDelegate == nil then
    self:PlayWidgetAnimAt(animation, animation:GetEndTime())
  end
end

-- Original source @LuaUIBaseView.lua, lines 1946-1953.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnWidgetAnimationStarted]
LuaUIBaseView.LuaUIBaseView_OnWidgetAnimationStarted = function(self, animation)
  if not VersionUtil.IsShipping() then
    logerror("[ LifeAni 打断 ] 动画开始 ", animation)
  end
  if self:IsValid() then
    trycall(self.OnAnimStarted, self, animation)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1956-1963.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnWidgetAnimationFinished]
LuaUIBaseView.LuaUIBaseView_OnWidgetAnimationFinished = function(self, animation)
  if not VersionUtil.IsShipping() then
    logerror("[ LifeAni 打断 ] 动画结束 ", animation)
  end
  if self:IsValid() then
    trycall(self.OnAnimFinished, self, animation)
  end
end

-- Original source @LuaUIBaseView.lua, lines 1968-1969.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnDragDetected]
LuaUIBaseView.LuaUIBaseView_OnDragDetected = function(self, InGeometry, InDragDropEvent, Operation)
end

-- Original source @LuaUIBaseView.lua, lines 1977-1978.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnDragLeave]
LuaUIBaseView.LuaUIBaseView_OnDragLeave = function(self, InDragDropEvent, Operation)
end

-- Original source @LuaUIBaseView.lua, lines 1980-1981.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnDragOver]
LuaUIBaseView.LuaUIBaseView_OnDragOver = function(self, InGeometry, InDragDropEvent, InOperation)
end

-- Original source @LuaUIBaseView.lua, lines 1989-1991.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnImmediateClicked]
LuaUIBaseView.LuaUIBaseView_OnImmediateClicked = function(self)
  return true
end

-- Original source @LuaUIBaseView.lua, lines 2002-2003.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnNativeOnTouchEnded]
LuaUIBaseView.LuaUIBaseView_OnNativeOnTouchEnded = function(self, inGeometry, inGestureEvent)
end

-- Original source @LuaUIBaseView.lua, lines 2005-2006.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnNativePaint]
LuaUIBaseView.LuaUIBaseView_OnNativePaint = function(self, context)
end

-- Original source @LuaUIBaseView.lua, lines 2064-2065.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Tick]
LuaUIBaseView.LuaUIBaseView_Tick = function(self, MyGeometry, dt)
end

-- Original source @LuaUIBaseView.lua, lines 2071-2072.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnAnimStarted]
LuaUIBaseView.LuaUIBaseView_OnAnimStarted = function(self, anim)
end

-- Original source @LuaUIBaseView.lua, lines 2077-2078.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnStateUIExit]
LuaUIBaseView.LuaUIBaseView_OnStateUIExit = function(self, stateAction)
end

-- Original source @LuaUIBaseView.lua, lines 2080-2081.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnStateUIUpdate]
LuaUIBaseView.LuaUIBaseView_OnStateUIUpdate = function(self, dt)
end

-- Original source @LuaUIBaseView.lua, lines 2089-2094.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddUIButtonClickedEvent]
LuaUIBaseView.LuaUIBaseView_AddUIButtonClickedEvent = function(self, button, callback)
  if button == nil then
    return
  end
  button:Event("OnClicked", callback, self)
end

-- Original source @LuaUIBaseView.lua, lines 2147-2187.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:Wnd]
LuaUIBaseView.LuaUIBaseView_Wnd = function(self, widgetName, widgetLuaClass, ...)
  declare_if_nil(self, "_mapName2bNothingFound", {})
  if not widgetName or widgetName == "" then
    if not VersionUtil.EnablePerformanceMode() then
      logerror(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, widgetName is valid", widgetName, debug.traceback())
    end
    return nil
  end
  local targetWidgetLuaIns = self:WndOperation(widgetName, widgetLuaClass, ...)
  if not targetWidgetLuaIns then
    if DFHD_LUA == 1 then
      local widgetNamePC = widgetName .. "_PCOnly"
      if self._mapName2bNothingFound[widgetNamePC] then
        if IsInEditor() then
          logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
        end
        return nil
      else
        targetWidgetLuaIns = self:WndOperation(widgetNamePC, widgetLuaClass, ...)
        if not targetWidgetLuaIns then
          self._mapName2bNothingFound[widgetNamePC] = true
          if IsInEditor() then
            logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
          end
        end
      end
    else
      if IsInEditor() then
        logwarning(widgetName .. "[控件不存在，请处理废弃Wnd代码或修复名称] WndOperation failed, doesn't exist")
      end
      return nil
    end
  end
  return targetWidgetLuaIns
end

-- Original source @LuaUIBaseView.lua, lines 2189-2228.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:WndOperation]
LuaUIBaseView.LuaUIBaseView_WndOperation = function(self, widgetName, widgetLuaClass, ...)
  if self._wndWidgets == nil then
    return
  end
  local targetWidgetLuaIns = self._wndWidgets[widgetName]
  if targetWidgetLuaIns then
    return targetWidgetLuaIns
  end
  local bRelyLuaBinding = false
  targetWidgetLuaIns, bRelyLuaBinding = self:GetWidgetByName_CheckLuaBinding(widgetName)
  if ULAI.IsSubClassOf(targetWidgetLuaIns, UDFThemeImage) or ULAI.IsSubClassOf(targetWidgetLuaIns, UDFThemeShadowImage) then
    bRelyLuaBinding = true
  end
  if not bRelyLuaBinding then
    return targetWidgetLuaIns
  end
  if targetWidgetLuaIns then
    if type(targetWidgetLuaIns) == "table" then
      targetWidgetLuaIns:SetIsIgnoreWorldForceGc(self._bIgnoreWorldForceGc)
    else
      if widgetLuaClass then
        local name = widgetLuaClass._cname
        if white_list[name] then
          targetWidgetLuaIns = UILightWidget:NewOn(targetWidgetLuaIns)
        else
          targetWidgetLuaIns = widgetLuaClass:NewOn(targetWidgetLuaIns, ...)
        end
        targetWidgetLuaIns:SetIsIgnoreWorldForceGc(self._bIgnoreWorldForceGc)
      else
      end
    end
    self._wndWidgets[widgetName] = targetWidgetLuaIns
  else
    return nil
  end
  return targetWidgetLuaIns
end

-- Original source @LuaUIBaseView.lua, lines 2230-2239.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:CheckWantedInputMode]
LuaUIBaseView.LuaUIBaseView_CheckWantedInputMode = function(self, bShow)
  if self.WantedInputMode then
    if self.WantedInputMode ~= EGPInputModeType.None then
      local InputID = self._cname
      UGPInputHelper.WantInputMode_Enum(self, self.WantedInputMode, InputID, bShow, false)
    end
  else
    logwarning("LuaUIBaseView:CheckWantedInputMode self.WantedInputMode is nil", self._cname, self.__cppinst)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2250-2251.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnActivate]
LuaUIBaseView.LuaUIBaseView_OnActivate = function(self, ...)
end

-- Original source @LuaUIBaseView.lua, lines 2253-2254.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnDeactivate]
LuaUIBaseView.LuaUIBaseView_OnDeactivate = function(self)
end

-- Original source @LuaUIBaseView.lua, lines 2260-2266.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddAxisInputActionBinding].<upvalue:ProcessInputValidateParams>
LuaUIBaseView.LuaUIBaseView_AddAxisInputActionBinding = function(self, inputMonitor, validate)
  if validate == nil then
    validate = inputMonitor:DefaultUIValidate(self)
  end
  validate = inputMonitor:BuildValidateConditions(validate)
  return validate
end

-- Original source @LuaUIBaseView.lua, lines 2277-2287.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddInputActionBinding]
LuaUIBaseView.LuaUIBaseView_AddInputActionBinding = function(self, actionName, keyEvent, func, caller, priority, validate)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  validate = ProcessInputValidateParams(self, inputMonitor, validate)
  local newHandle = inputMonitor:AddDisplayActionBinding(actionName, keyEvent, func, caller, priority, false, validate)
  table.insert(self._displayActionHandles, newHandle)
  if self._curUIState ~= EUIState.Show and self._curUIState ~= EUIState.ShowBegin then
    inputMonitor:SetDisplayActionIsEnabledForHandle(newHandle, false)
  end
  return newHandle
end

-- Original source @LuaUIBaseView.lua, lines 2289-2295.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveInputActionBinding]
LuaUIBaseView.LuaUIBaseView_RemoveInputActionBinding = function(self, handle)
  if table.contains(self._displayActionHandles, handle) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
    table.removebyvalue(self._displayActionHandles, handle)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2299-2309.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddHoldInputActionBinding]
LuaUIBaseView.LuaUIBaseView_AddHoldInputActionBinding = function(self, actionName, func, caller, priority, validate)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  validate = ProcessInputValidateParams(self, inputMonitor, validate)
  local newHandle = inputMonitor:AddHoldDisplayActionBinding(actionName, func, caller, priority, false, validate)
  table.insert(self._displayActionHandles, newHandle)
  if self._curUIState ~= EUIState.Show and self._curUIState ~= EUIState.ShowBegin then
    inputMonitor:SetDisplayActionIsEnabledForHandle(newHandle, false)
  end
  return newHandle
end

-- Original source @LuaUIBaseView.lua, lines 2312-2317.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddHoldInputActionPressedBinding]
LuaUIBaseView.LuaUIBaseView_AddHoldInputActionPressedBinding = function(self, actionHandle, func, caller)
  if table.contains(self._displayActionHandles, actionHandle) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:AddHoldDisplayActionPressedBinding(actionHandle, func, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2320-2325.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddHoldInputActionReleaseBinding]
LuaUIBaseView.LuaUIBaseView_AddHoldInputActionReleaseBinding = function(self, actionHandle, func, caller)
  if table.contains(self._displayActionHandles, actionHandle) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:AddHoldDisplayActionReleaseBinding(actionHandle, func, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2328-2333.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddHoldInputActionProgressedBinding]
LuaUIBaseView.LuaUIBaseView_AddHoldInputActionProgressedBinding = function(self, actionHandle, func, caller)
  if table.contains(self._displayActionHandles, actionHandle) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:AddHoldDisplayActionProgressedBinding(actionHandle, func, caller)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2336-2342.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveHoldInputActionBinding]
LuaUIBaseView.LuaUIBaseView_RemoveHoldInputActionBinding = function(self, handle)
  if table.contains(self._displayActionHandles, handle) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveHoldDisplayActoinBingingForHandle(handle)
    table.removebyvalue(self._displayActionHandles, handle)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2345-2355.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddAxisInputActionBinding]
LuaUIBaseView.LuaUIBaseView_AddAxisInputActionBinding__L2345_2355 = function(self, actionName, func, caller, priority, validate)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  validate = ProcessInputValidateParams(self, inputMonitor, validate)
  local newHandle = inputMonitor:AddDisplayAxisActionBinding(actionName, func, caller, priority, false, validate)
  table.insert(self._displayActionHandles, newHandle)
  if self._curUIState ~= EUIState.Show and self._curUIState ~= EUIState.ShowBegin then
    inputMonitor:SetDisplayActionIsEnabledForHandle(newHandle, false)
  end
  return newHandle
end

-- Original source @LuaUIBaseView.lua, lines 2359-2363.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AddInputActionValidateWhitelistWidget]
LuaUIBaseView.LuaUIBaseView_AddInputActionValidateWhitelistWidget = function(self, inWidget)
  inWidget = inWidget or self
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:AddValidateWhitelistWidget(inWidget)
end

-- Original source @LuaUIBaseView.lua, lines 2365-2369.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveInputActionValidateWhitelistWidget]
LuaUIBaseView.LuaUIBaseView_RemoveInputActionValidateWhitelistWidget = function(self, inWidget)
  inWidget = inWidget or self
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:RemoveValidateWhitelistWidget(inWidget)
end

-- Original source @LuaUIBaseView.lua, lines 2371-2377.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:RemoveAllInputActionBindings]
LuaUIBaseView.LuaUIBaseView_RemoveAllInputActionBindings = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  for _, handle in ipairs(self._displayActionHandles) do
    inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
  end
  self._displayActionHandles = {}
end

-- Original source @LuaUIBaseView.lua, lines 2379-2384.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_SetAllInputActionsIsEnabled]
LuaUIBaseView.LuaUIBaseView_SetAllInputActionsIsEnabled = function(self, bIsEnabled)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  for _, handle in ipairs(self._displayActionHandles) do
    inputMonitor:SetDisplayActionIsEnabledForHandle(handle, bIsEnabled)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2388-2406.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:BindBackAction]
LuaUIBaseView.LuaUIBaseView_BindBackAction = function(self, fCallback, caller)
  local uiLayer = EUILayer.Stack
  local uiSetting = self:GetUISettings()
  if uiSetting and uiSetting.UILayer then
    uiLayer = uiSetting.UILayer
  end
  local priorityEnum = MapLayer2InputActionPriority[uiLayer]
  if priorityEnum == nil then
    logwarning("注意，未找到对应层级的输入优先级，请手动使用inputMonitor注册DisplayAction")
  end
  priorityEnum = setdefault(priorityEnum, EDisplayInputActionPriority.UI_Stack)
  self._fBackCallbackIns = CreateCallBack(fCallback, caller)
  if UISimulatorUtil.IsAndroidPlatfrom() or UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    self:_BindBackAction_Android(priorityEnum)
  elseif DFHD_LUA == 1 then
    self:_BindBackAction_HD(priorityEnum)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2408-2419.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_OnViewHandleAndroidBackBtnClick]
LuaUIBaseView.LuaUIBaseView_OnViewHandleAndroidBackBtnClick = function(self)
  if not UISimulatorUtil.IsAndroidPlatfrom() and not UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    return
  end
  local bEnable = Facade.UIManager.bEnableAndroidBack
  if bEnable then
    logwarning("[ Platform Input - 多平台 esc|androidback ] LuaUIBaseView:_OnViewHandleAndroidBackBtnClick()")
    if self._fBackCallbackIns then
      self._fBackCallbackIns()
    end
  end
end

-- Original source @LuaUIBaseView.lua, lines 2421-2438.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:UnBindBackAction]
LuaUIBaseView.LuaUIBaseView_UnBindBackAction = function(self)
  local uiLayer = EUILayer.Stack
  local uiSetting = self:GetUISettings()
  if uiSetting and uiSetting.UILayer then
    uiLayer = uiSetting.UILayer
  end
  local priorityEnum = MapLayer2InputActionPriority[uiLayer]
  if priorityEnum == nil then
    logwarning("注意，未找到对应层级的输入优先级，请手动使用inputMonitor取消DisplayAction")
  end
  priorityEnum = setdefault(priorityEnum, EDisplayInputActionPriority.UI_Stack)
  if UISimulatorUtil.IsAndroidPlatfrom() or UISimulatorUtil.IsOpenHarmonyPlatfrom() then
    self:_UnBindBackAction_Android(priorityEnum)
  elseif DFHD_LUA == 1 then
    self:_UnBindBackAction_HD(priorityEnum)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2440-2460.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_BindBackAction_Android]
LuaUIBaseView.LuaUIBaseView_BindBackAction_Android = function(self, priorityEnum)
  local bNeedSet = false
  if self._aBackActionHandle == nil then
    self._aBackActionHandle = self:AddInputActionBinding("Android_Back", EInputEvent.IE_Pressed, self._OnViewHandleAndroidBackBtnClick, self, priorityEnum)
    bNeedSet = priorityEnum ~= EDisplayInputActionPriority.UI_Stack and priorityEnum ~= EDisplayInputActionPriority.UI_Pop
  end
  if UISimulatorUtil.IsSimulatorEnable() and self._aTestBackActionHandle == nil then
    self._aTestBackActionHandle = self:AddInputActionBinding("A_Back", EInputEvent.IE_Pressed, self._OnViewHandleAndroidBackBtnClick, self, priorityEnum)
    bNeedSet = priorityEnum ~= EDisplayInputActionPriority.UI_Stack and priorityEnum ~= EDisplayInputActionPriority.UI_Pop
  end
  if bNeedSet then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:SetActionsPriorityGate(priorityEnum, true)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2465-2485.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_UnBindBackAction_Android]
LuaUIBaseView.LuaUIBaseView_UnBindBackAction_Android = function(self, priorityEnum)
  local bNeedSet = false
  if self._aBackActionHandle then
    self:RemoveInputActionBinding(self._aBackActionHandle)
    self._aBackActionHandle = nil
    bNeedSet = priorityEnum ~= EDisplayInputActionPriority.UI_Stack and priorityEnum ~= EDisplayInputActionPriority.UI_Pop
  end
  if UISimulatorUtil.IsSimulatorEnable() and self._aTestBackActionHandle then
    self:RemoveInputActionBinding(self._aTestBackActionHandle)
    self._aTestBackActionHandle = nil
    bNeedSet = priorityEnum ~= EDisplayInputActionPriority.UI_Stack and priorityEnum ~= EDisplayInputActionPriority.UI_Pop
  end
  if bNeedSet then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:SetActionsPriorityGate(priorityEnum, false)
  end
end

-- Original source @LuaUIBaseView.lua, lines 2487-2488.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:_UnBindBackAction_HD]
LuaUIBaseView.LuaUIBaseView_UnBindBackAction_HD = function(self, priorityEnum)
end

-- Original source @LuaUIBaseView.lua, lines 2494-2546.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:AsyncLoadSubUIs]
LuaUIBaseView.LuaUIBaseView_AsyncLoadSubUIs = function(self, subUIIDList, fLoadCallback, caller, bBlocking)
  bBlocking = setdefault(bBlocking, true)
  local allSubUINavIDList = {}
  for _, uiNavID in ipairs(subUIIDList) do
    local uiSettings = UITable[uiNavID]
    if uiSettings then
      UITableUtil.RecursiveGetAsyncSubUIList(uiNavID, allSubUINavIDList)
    else
      logerror("[AsyncLoadSubUIs] subUIList uiNavID not exist in UITable", uiNavID, self._cname)
    end
  end
  if next(allSubUINavIDList) == nil then
    if fLoadCallback then
      safecall(fLoadCallback, caller, {}, -1)
    end
    return
  end
  local bResponsibleResIns = self.bResponsible
  local fOnLoadBatchResFinished = CreateCallBack(function(self, mapPath2ResIns, loadingGid)
    if bBlocking then
      Facade.UIManager:EnableInput(EInputChangeReason.AssetLoading)
    end
    if bResponsibleResIns then
      declare_if_nil(self, "__mapPath2ResIns__", {})
      if Facade.UIManager.stubResponsibleSubUIRes then
        Facade.UIManager.stubResponsibleSubUIRes:MergeResRefs(mapPath2ResIns)
      end
      table.merge(self.__mapPath2ResIns__, mapPath2ResIns)
      logframe("[AsyncLoadSubUIs] AsyncLoadUIAssetList Finish!! __mapPath2ResIns__ attached ,bResponsibleResIns", bResponsibleResIns, self)
    else
      logframe("[AsyncLoadSubUIs] AsyncLoadUIAssetList Finish!! bResponsibleResIns", bResponsibleResIns)
    end
    if fLoadCallback then
      safecall(fLoadCallback, caller, mapPath2ResIns, loadingGid)
    end
  end, self)
  if bBlocking then
    Facade.UIManager:DisableInput(EInputChangeReason.AssetLoading)
  end
  local stub, loadBatchId = Facade.UIManager:AsyncLoadUIAssetList(allSubUINavIDList, fOnLoadBatchResFinished)
  local dumpSubUIStr = ""
  for _, subUINavID in ipairs(allSubUINavIDList) do
    local uiBpKey = UIName2ID.GetBPKeyByID(subUINavID) or subUINavID
    dumpSubUIStr = dumpSubUIStr .. uiBpKey .. ","
  end
  logframe("[AsyncLoadSubUIs] AsyncLoadUIAssetList Start!!", stub, self, dumpSubUIStr)
  return stub
end

-- Original source @LuaUIBaseView.lua, lines 2549-2556.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:InitLoadSubUIs]
LuaUIBaseView.LuaUIBaseView_InitLoadSubUIs = function(self)
  local subUIList = self:GetSubUIList() or {}
  self:AsyncLoadSubUIs(subUIList, self.OnLoadSubResData, self, true)
end

-- Original source @LuaUIBaseView.lua, lines 2561-2567.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:GetSubUIList]
LuaUIBaseView.LuaUIBaseView_GetSubUIList = function(self)
  local luaSubUIList = {}
  return luaSubUIList
end

-- Original source @LuaUIBaseView.lua, lines 2568-2578.
-- First live path: PRIMARY._G[string:LuaUIBaseView][string:OnLoadSubResData]
LuaUIBaseView.LuaUIBaseView_OnLoadSubResData = function(self, mapPath2ResIns, loadingResult)
  if loadingResult ~= -1 then
    logerror("[ Virtual Function ]Must Override; loadingResult:", loadingResult, "[AsyncLoadSubUIs] 子UI在异步回调中调用CreateSubUIBindOwner创建, 在OnClose/Destroy中调用FinalCloseUI关闭，以免实例和资源泄露")
    return loadingResult
  end
end

return LuaUIBaseView
