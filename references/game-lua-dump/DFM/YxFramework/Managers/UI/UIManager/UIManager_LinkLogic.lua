-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.UIManager
-- Debug sources: @UIManager_LinkLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager = {}

-- Original source @UIManager_LinkLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryBatchLoadLinkSubStageByUIIdList].<upvalue:log>
UIManager.TryBatchLoadLinkSubStageByUIIdList = function(...)
end

-- Original source @UIManager_LinkLogic.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryLoadLinkSubStageByUIId].<upvalue:logw>
UIManager.TryLoadLinkSubStageByUIId = function(...)
  logw("[ UI LinkSubStage ] ", ...)
end

-- Original source @UIManager_LinkLogic.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryPostLoadLinkedSubStage_StackUI].<upvalue:loge>
UIManager.TryPostLoadLinkedSubStage_StackUI = function(...)
  logerror("[ UI LinkSubStage ] ", ...)
end

-- Original source @UIManager_LinkLogic.lua, lines 61-167.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryBatchLoadLinkSubStageByUIIdList]
UIManager.TryBatchLoadLinkSubStageByUIIdList__L61_167 = function(self, uiNavIdLinkedList, mapSubStageNeedLoad, finalStackUINavID, finalSubStage, fPostLoadLinkSubStageCallback)
  self._mapUIID2TransitionHandle = {}
  local allBatchOpeateLevelInfoList = {}
  local allUINavIDList = {}
  local allReasonList = {}
  local allSubStageList = {}
  local allIsLoadList = {}
  if uiNavIdLinkedList and next(uiNavIdLinkedList) then
    local aniSpeedScale = 0.5
    Facade.UIManager:CommitTransition(true, aniSpeedScale, nil, ETransitionChangeReason.AssetLoading)
    if finalSubStage ~= ESubStage.None and finalStackUINavID then
      local uiSettings = UITable[finalStackUINavID]
      logw("[ UI LinkSubStage - 转场 Debug ]------------- [开始转场] TryBatchLoadLinkSubStageByUIIdList 当前UI需要批量加载SubStage，并切换到栈顶SubStage:", uiSettings.BPKey, " SubStageName:", __DebugOnly_SubStageName(finalSubStage))
    end
    local fUILinkSubStageBatchCheckCallback = CreateCallBack(function(self, allOpeateLevelInfoList, uiNavId, reason, subStage, bIsLoad)
      local uiSettings = UITable[uiNavId]
      if uiSettings.LinkSubStage and table.contains(ESubStage, uiSettings.LinkSubStage) then
        mapSubStageNeedLoad[uiSettings.LinkSubStage] = nil
        table.append(allBatchOpeateLevelInfoList, allOpeateLevelInfoList)
        table.insert(allUINavIDList, uiNavId)
        table.insert(allReasonList, reason)
        table.insert(allSubStageList, subStage)
        table.insert(allIsLoadList, bIsLoad)
      end
      local bFinishedLoad = false
      if next(mapSubStageNeedLoad) ~= nil then
        local needCount = 0
        for needSubStage, bNeedLoad in pairs(mapSubStageNeedLoad) do
          if bNeedLoad then
            needCount = needCount + 1
          end
        end
        if needCount == 0 then
          logw("[ UI LinkSubStage ]------------- BatchUIHandle 批量加载SubStage结束，开始创建UI")
          bFinishedLoad = true
        else
        end
      else
        logw("[ UI LinkSubStage ]------------- BatchUIHandle next(mapSubStageNeedLoad) == nil，开始创建UI")
        bFinishedLoad = true
      end
      if bFinishedLoad == true then
        Facade.UIManager:CommitTransition(false, aniSpeedScale, nil, ETransitionChangeReason.AssetLoading)
        if fPostLoadLinkSubStageCallback then
          fPostLoadLinkSubStageCallback(allBatchOpeateLevelInfoList, allUINavIDList, allReasonList, subStage, bIsLoad)
        end
        if finalSubStage ~= ESubStage.None and finalStackUINavID then
          local uiSettings = UITable[finalStackUINavID]
          logw("[ UI LinkSubStage - 转场 Debug ]------------- [结束转场] TryBatchLoadLinkSubStageByUIIdList 当前UI批量加载SubStage结束，最终会切换到栈顶SubStage:", uiSettings.BPKey, " SubStageName:", __DebugOnly_SubStageName(finalSubStage))
        end
      end
    end, self)
    for idx, uiNavId in ipairs(uiNavIdLinkedList) do
      local uiSettings = UITable[uiNavId]
      local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
      local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
      local toSubStage = setdefault(linkSubStage, ESubStage.None)
      if curSubStage == toSubStage then
        log("[ UI LinkSubStage ]------------- BatchUIHandle:InternalHandleResFinished 当前UI已经加载过了SubStage，直接创建无转场")
        if fUILinkSubStageBatchCheckCallback then
          fUILinkSubStageBatchCheckCallback({}, uiNavId, EOperateStreamLevelReason.Success, toSubStage, true)
        end
      else
        local fLinkSubStageLoadFinishCallback = CreateCallBack(function(self, allOpeateLevelInfoList, reason, subStage, bIsLoad)
          local uiSettings = UITable[uiNavId]
          self:OnLinkSubStageLoadFinishCallback(uiSettings.LinkSubStage, allOpeateLevelInfoList, reason, subStage, bIsLoad)
          local alreadyCostTime = UIDebugUtil.RecordUILinkSubStageEndClock(uiNavId)
          
          local function fOnTimerCallback(self)
            if fUILinkSubStageBatchCheckCallback then
              fUILinkSubStageBatchCheckCallback(allOpeateLevelInfoList, uiNavId, reason, subStage, bIsLoad)
            end
            self._mapUIID2TransitionHandle[uiNavId] = nil
          end
          
          local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(uiNavId)
          local waitTime = math.clamp(minTransitionTime - alreadyCostTime, 0, minTransitionTime)
          fOnTimerCallback(self)
        end, self)
        UIDebugUtil.RecordUILinkSubStageBeginClock(uiNavId)
        Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(uiSettings.LinkSubStage, true, nil, fLinkSubStageLoadFinishCallback, nil, nil, ELevelPriority.High)
      end
    end
  else
    logw("[ UI LinkSubStage ]------------- BatchUIHandle 批量加载时发现无需任何SubStage，开始创建UI")
    if fPostLoadLinkSubStageCallback then
      fPostLoadLinkSubStageCallback(allBatchOpeateLevelInfoList, allUINavIDList, allReasonList, allSubStageList, allIsLoadList)
    end
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 172-218.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryLoadLinkSubStageByUIId]
UIManager.TryLoadLinkSubStageByUIId__L172_218 = function(self, uiNavId, fPostLoadLinkSubStageCallback)
  local uiSettings = UITable[uiNavId]
  local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  local toSubStage = setdefault(linkSubStage, ESubStage.None)
  local targetCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(toSubStage)
  local currentCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(curSubStage)
  if curSubStage == toSubStage or targetCtrl == currentCtrl then
    logframe("[ UI LinkSubStage ]------------- SingleUIHandle:InternalHandleResFinished 当前UI已经加载过了SubStage，直接创建无转场")
    if fPostLoadLinkSubStageCallback then
      fPostLoadLinkSubStageCallback({}, uiNavId, EOperateStreamLevelReason.Success, toSubStage, true)
    end
    return
  end
  local minTransitionTime, aniSpeedScale = UIConfigUtil.GetTransitionConfigInfos(uiNavId)
  Facade.UIManager:CommitTransition(true, aniSpeedScale, nil, ETransitionChangeReason.AssetLoading)
  logw("[ UI LinkSubStage - 转场 Debug ]------------- [开始转场] TryLoadLinkSubStageByUIId 当前UI需要加载SubStage并切换:", uiSettings.BPKey, " SubStageName:", __DebugOnly_SubStageName(uiSettings.LinkSubStage))
  UIDebugUtil.RecordUILinkSubStageBeginClock(uiNavId)
  local fLinkSubStageLoadFinishCallback = CreateCallBack(function(self, allOpeateLevelInfoList, reason, subStage, bIsLoad)
    self:OnLinkSubStageLoadFinishCallback(uiSettings.LinkSubStage, allOpeateLevelInfoList, reason, subStage, bIsLoad)
    local alreadyCostTime = UIDebugUtil.RecordUILinkSubStageEndClock(uiNavId)
    
    local function fOnTimerCallback(self)
      logw("[ UI LinkSubStage - 转场 Debug ]------------- [结束转场] SingleUIHandle:InternalHandleResFinished 当前UI已经等待SubStage资源完成，可以创建")
      Facade.UIManager:CommitTransition(false, aniSpeedScale, nil, ETransitionChangeReason.AssetLoading)
      if fPostLoadLinkSubStageCallback then
        fPostLoadLinkSubStageCallback(allOpeateLevelInfoList, uiNavId, reason, subStage, bIsLoad)
      end
      self._transitionHandle = nil
    end
    
    local waitTime = math.clamp(minTransitionTime - alreadyCostTime, 0, minTransitionTime)
    if 0 < waitTime then
      logw("[ UI LinkSubStage - 转场 Debug ]------------- [栈UI间隔] fOnTimerCallback waitTime仍需要继续表现秒数:", alreadyCostTime, waitTime)
      self._transitionHandle = Timer.DelayCall(waitTime, fOnTimerCallback, self)
    else
      logw("[ UI LinkSubStage - 转场 Debug ]------------- [栈UI间隔] fOnTimerCallback 表现秒数已经超过最小时间:", alreadyCostTime, waitTime)
      fOnTimerCallback(self)
    end
  end, self)
  Facade.HallSceneManager:SetFogTemporalReprojectionState(false)
  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(uiSettings.LinkSubStage, true, nil, fLinkSubStageLoadFinishCallback, nil, nil, ELevelPriority.High)
end

-- Original source @UIManager_LinkLogic.lua, lines 223-259.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryUpdateLinkSubStage_StackUI]
UIManager.TryUpdateLinkSubStage_StackUI = function(self, eStackAction)
  local curStackUINavId = self:GetCurrentStackUIId()
  if curStackUINavId then
    local uiSettings = UITable[curStackUINavId]
    local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    local toSubStage = setdefault(linkSubStage, ESubStage.None)
    if toSubStage and toSubStage ~= curSubStage then
      local bIgnoreCondition = false
      if toSubStage == ESubStage.None then
        bIgnoreCondition = true
      else
        local bAllLoaded = Facade.LevelLoadManager:CheckIsStreamLevelLoadedBySubStage(toSubStage)
        bIgnoreCondition = bAllLoaded
      end
      if bIgnoreCondition then
        logw("[ UI LinkSubStage ]------------- Link 【开始】切换SubStage EnterSubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
        self._mapLinkSubStage2Entered[toSubStage] = true
        Facade.GameFlowManager:EnterSubStage(toSubStage)
        if toSubStage == ESubStage.None then
          Facade.HallSceneManager:SetEmptyCamera()
        end
        logw("[ GameFlow Debug - UI LinkSubStage ] ******* Link 【完成】切换SubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
      else
        self._mapLinkSubStage2Entered[toSubStage] = false
        local weakStackUI = Facade.UIManager:GetCurrentStackUI()
        local currentStackUI = getfromweak(weakStackUI)
        self:TryPostLoadLinkedSubStage_StackUI(currentStackUI)
      end
    else
      logframe("[ GameFlow Debug - UI LinkSubStage ] ******* Link 【未切换】toSubStage == curStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
      Facade.UIManager.Events.evtStackLinkSubStageNotChanged:Invoke(toSubStage, curStackUINavId)
    end
  else
    loge("[ UI LinkSubStage ]------------- Link curStackUINavId is nil")
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 267-306.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryPostLoadLinkedSubStage_StackUI]
UIManager.TryPostLoadLinkedSubStage_StackUI__L267_306 = function(self, uiIns, fPostLoadLinkSubStageCallback)
  if uiIns and uiIns.UINavID and uiIns.UINavID ~= 0 then
    local curStackUINavId = uiIns.UINavID
    local uiSettings = UITable[curStackUINavId]
    local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    local toSubStage = setdefault(linkSubStage, ESubStage.None)
    if toSubStage and toSubStage ~= curSubStage and toSubStage ~= ESubStage.None then
      logw("[ UI LinkSubStage ]-------------[Stack Post Check] Link 【开始】切换SubStage EnterSubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
      if uiSettings.IsTransitionEnable then
        Facade.UIManager:CommitTransition(true, nil, nil, ETransitionChangeReason.AssetLoading)
      end
      local fLinkSubStageLoadFinishCallback = CreateCallBack(function(self, allOperateLevelInfoList, reason, subStage, bIsLoad)
        self._mapLinkSubStage2Entered[toSubStage] = true
        local curStackUINavId = self:GetCurrentStackUIId()
        if curStackUINavId then
          local uiSettings = UITable[curStackUINavId]
          local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
          if linkSubStage == subStage then
            Facade.GameFlowManager:EnterSubStage(linkSubStage)
          end
        end
        if uiSettings.IsTransitionEnable then
          Facade.UIManager:CommitTransition(false, nil, nil, ETransitionChangeReason.AssetLoading)
        end
        if fPostLoadLinkSubStageCallback then
          fPostLoadLinkSubStageCallback(allOperateLevelInfoList, curStackUINavId, reason, subStage, bIsLoad)
        end
        logw("[ GameFlow Debug - UI LinkSubStage ] *******[Stack Post Check] Link 【完成】切换SubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
      end, self)
      local bNeedUnloadCheck = false
      Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(uiSettings.LinkSubStage, true, nil, fLinkSubStageLoadFinishCallback, nil, nil, ELevelPriority.High, bNeedUnloadCheck)
    else
      logw("[ GameFlow Debug - UI LinkSubStage ] *******[Stack Post Check] Link 【未切换】toSubStage == curStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
    end
  else
    loge("[ UI LinkSubStage ]-------------[Stack Post Check] Link curPopUINavId is nil")
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 311-363.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryPostLoadLinkedSubStage_PopUI]
UIManager.TryPostLoadLinkedSubStage_PopUI = function(self, uiIns, fPostLoadLinkSubStageCallback)
  if uiIns and uiIns.UINavID and uiIns.UINavID ~= 0 then
    local curPopUINavId = uiIns.UINavID
    local uiSettings = UITable[curPopUINavId]
    local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    local toSubStage = setdefault(linkSubStage, ESubStage.None)
    if toSubStage and toSubStage ~= ESubStage.None then
      self:SetBelowPopUILayerVisible(false, ELayerRuleChangeReason.PopFullScreen)
      if toSubStage ~= curSubStage then
        logw("[ UI LinkSubStage ]-------------[Pop] Link 【开始】切换SubStage EnterSubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
        self.lastSubStage = curSubStage
        if uiSettings.IsTransitionEnable then
          Facade.UIManager:CommitTransition(true, nil, nil, ETransitionChangeReason.AssetLoading)
        end
        Facade.UIManager:SetEnableWorldRendering(true)
        local fLinkSubStageLoadFinishCallback = CreateCallBack(function(self, allOperateLevelInfoList, reason, subStage, bIsLoad)
          self._mapLinkSubStage2Entered[toSubStage] = true
          local curPopUI = self:GetCurrentPopUI()
          if curPopUI then
            local uiSettings = curPopUI:GetUISettings()
            local linkSubStage = uiSettings and uiSettings.LinkSubStage or nil
            if linkSubStage == subStage then
              Facade.GameFlowManager:EnterSubStage(linkSubStage)
            end
          end
          if uiSettings.IsTransitionEnable then
            Facade.UIManager:CommitTransition(false, nil, nil, ETransitionChangeReason.AssetLoading)
          end
          if fPostLoadLinkSubStageCallback then
            fPostLoadLinkSubStageCallback(allOperateLevelInfoList, curPopUINavId, reason, subStage, bIsLoad)
          end
          logw("[ GameFlow Debug - UI LinkSubStage ] *******[Pop] Link 【完成】切换SubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
        end, self)
        Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(uiSettings.LinkSubStage, true, nil, fLinkSubStageLoadFinishCallback, nil, nil, ELevelPriority.Low)
      else
        Facade.UIManager:SetEnableWorldRendering(true)
      end
    elseif toSubStage == ESubStage.None then
      logframe("[ GameFlow Debug - UI LinkSubStage ] *******[Pop] Link 【未切换】toSubStage == curStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(toSubStage))
      Facade.UIManager.Events.evtPopLinkSubStageNotChanged:Invoke(toSubStage, curPopUINavId)
      Facade.UIManager:RecoverStackWorldRendering()
      if not VersionUtil.IsShipping() then
        logw("[bEnableWorldRendering Debug] UIManager:TryPostLoadLinkedSubStage_PopUI curPopUINavId", curPopUINavId, ", bEnableWorldRendering", Facade.UIManager:GetEnableWorldRendering())
      end
    end
  else
    loge("[ UI LinkSubStage ]-------------[Pop] Link curPopUINavId is nil")
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 368-390.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:BackToLastSubStage]
UIManager.BackToLastSubStage = function(self)
  self:SetBelowPopUILayerVisible(true, ELayerRuleChangeReason.PopFullScreen)
  if self.lastSubStage then
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    local curViewId = Facade.UIManager:GetCurrentStackUIId()
    if curViewId then
      local UIConfig = UITable[curViewId]
      if UIConfig and UIConfig.UILayer == EUILayer.Stack and UIConfig.LinkSubStage then
        self.lastSubStage = UIConfig.LinkSubStage
      end
    end
    Facade.UIManager:RecoverStackWorldRendering()
    if not VersionUtil.IsShipping() then
      logw("[bEnableWorldRendering Debug] UIManager:TryPostLoadLinkedSubStage_PopUI curStackUINavId", curViewId, ", bEnableWorldRendering", Facade.UIManager:GetEnableWorldRendering())
    end
    Facade.GameFlowManager:EnterSubStage(self.lastSubStage)
    logw("[ GameFlow Debug - UI LinkSubStage ] *******[Pop] Link 【完成】回到SubStage ** from:", __DebugOnly_SubStageName(curSubStage), " to:", __DebugOnly_SubStageName(self.lastSubStage))
    self.lastSubStage = nil
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 393-409.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:SetBelowPopUILayerVisible]
UIManager.SetBelowPopUILayerVisible = function(self, bVisible, eLayerRuleChangeReason)
  if bVisible ~= nil then
    if not bVisible then
      local allLayers = {}
      for k, layer in pairs(EUILayer) do
        if layer == EUILayer.Pop or layer == EUILayer.Tip or layer == EUILayer.Mask or layer == EUILayer.Watermark or PlatformLogic.IsForceAreaType(layer) then
          table.insert(allLayers, layer)
        end
      end
      Facade.UIManager:LayersOnly(allLayers, eLayerRuleChangeReason)
      self._bHidingLayersBelowPop = true
    else
      Facade.UIManager:ResetLayersToVisible(eLayerRuleChangeReason)
      self._bHidingLayersBelowPop = false
    end
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 411-413.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:IsHidingLayersBelowPop]
UIManager.IsHidingLayersBelowPop = function(self)
  return self._bHidingLayersBelowPop
end

-- Original source @UIManager_LinkLogic.lua, lines 418-422.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryUnloadLinkSubStage]
UIManager.TryUnloadLinkSubStage = function(self, subStageType)
  logw("[ UI LinkSubStage ]------------- Link 【清理】新流程 SubStage TryUnloadLinkSubStage", __DebugOnly_SubStageName(subStageType))
  local fLinkSubStageUnloadCallback = CreateCallBack(self.OnLinkSubStageUnloadCallback, self, subStageType)
  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(subStageType, false, nil, fLinkSubStageUnloadCallback)
end

-- Original source @UIManager_LinkLogic.lua, lines 424-434.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:TryUnloadAllLinkSubStage]
UIManager.TryUnloadAllLinkSubStage = function(self, gameFlowType)
  logw("[ UI LinkSubStage ]------------- Link 【清理】新流程 GF全清理 TryUnloadAllLinkSubStage", __DebugOnly_GameFlowName(gameFlowType))
  for linkSubStage, bEntered in pairs(self._mapLinkSubStage2Entered) do
    if bEntered then
      local fLinkSubStageUnloadCallback = CreateCallBack(self.OnLinkSubStageUnloadCallback, self, linkSubStage)
      Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(linkSubStage, false, nil, fLinkSubStageUnloadCallback)
    end
  end
  self._mapLinkSubStage2Entered = {}
end

-- Original source @UIManager_LinkLogic.lua, lines 438-442.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnLinkSubStageLoadFinishCallback]
UIManager.OnLinkSubStageLoadFinishCallback = function(self, linkSubStage, allOpeateLevelInfoList)
  for idx, opeateLevelInfo in ipairs(allOpeateLevelInfoList) do
    log("[ UI LinkSubStage ]------------- OnLinkSubStageLoadFinishCallback 当前UI加载结束，SubStage资源为:", opeateLevelInfo.levelName, opeateLevelInfo.streamingLevel, " SubStageName:", __DebugOnly_SubStageName(linkSubStage))
  end
end

-- Original source @UIManager_LinkLogic.lua, lines 445-450.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.UIManager][string:OnLinkSubStageUnloadCallback]
UIManager.OnLinkSubStageUnloadCallback = function(self, subStageType, allOpeateLevelInfoList)
  for idx, opeateLevelInfo in ipairs(allOpeateLevelInfoList) do
    log("[ UI LinkSubStage ]------------- OnLinkSubStageUnloadCallback 【清理】 当前清理SubStage资源为:", opeateLevelInfo.levelName, opeateLevelInfo.streamingLevel, " SubStageName:", __DebugOnly_SubStageName(linkSubStage))
  end
  self._mapLinkSubStage2Entered[subStageType] = false
end

return UIManager
