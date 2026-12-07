-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.ActivityModule
-- Debug source: @ActivityModule.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/ActivityModule.lua
-- Native chunk: module_bytecode/000154_ActivityModule.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityModule = class("ActivityModule", require("DFM.YxFramework.Managers.Module.ModuleBase"))
local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
local ActivityLoadLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLoadLogic")
local GeneralHelperTool = require("DFM.StandaloneLua.BusinessTool.GeneralHelperTool")
local ActivityRedDotLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityRedDotLogic")
local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")

function ActivityModule:Ctor()
end

function ActivityModule:OnInitModule()
end

function ActivityModule:OnLoadModule()
end

function ActivityModule:OnUnloadModule()
end

function ActivityModule:OnDestroyModule()
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

function ActivityModule:OnGameFlowChangeLeave(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
  if gameFlowType == EGameFlowStageType.ModeHallToLobby then
    Module.Activity.Field:SetMode(1)
  else
    Module.Activity.Field:SetMode(0)
  end
end

function ActivityModule:OnGameFlowChangeEnter(gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

function ActivityModule:DoSomeThing(...)
  return ActivityLogic.DoSomeThingProcess(...)
end

function ActivityModule:OnLoadingLogin2Frontend(gameFlowType)
  ActivityLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
  self:_SubscribeEvent(true)
end

function ActivityModule:OnLoadingGame2Frontend(gameFlowType)
  ActivityLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
  self:_SubscribeEvent(true)
end

function ActivityModule:OnLoadingFrontend2Game(gameFlowType)
  ActivityLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
  self:_SubscribeEvent()
end

function ActivityModule:ShowActivityPanel(_groupID, activityID, bSendLog, bShowCurMode, leavingWay)
  bSendLog = setdefault(bSendLog, true)
  bShowCurMode = setdefault(bShowCurMode, true)
  Module.Activity.Field:SetIsFilterByModeOn(bShowCurMode)
  return ActivityLogic.ShowActivityPanelProcess(_groupID, activityID, bSendLog, leavingWay)
end

function ActivityModule:ShowActPerspective(flag)
  if flag == nil then
    return
  end
  Module.CommonTips:ShowSimpleTip("设置成功, 重新打开活动面板生效")
  return ActivityLogic.ShowActPerspectiveProcess(flag)
end

function ActivityModule:ClearUserConfigKey()
  Module.CommonTips:ShowSimpleTip("清除成功")
  ActivityLogic.ClearUserConfigKey()
end

function ActivityModule:_SubscribeEvent(isBool)
  if isBool then
    self:AddLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive, self._OnResumeApp, self)
    self:AddLuaEvent(Server.ActivityServer.Events.evtEnableRewardNTFCall, self._OnEnableRewardNTFCall, self)
    self:AddLuaEvent(Server.ActivityServer.Events.evtActivityUpdateRedDot, self._OnActivityUpdateRedDot, self)
    self:AddLuaEvent(Server.ActivityServer.Events.evtActivityDataUpdateGeneral, self._OnActivityDataUpdateGeneral, self)
  else
    self:RemoveLuaEvent(Module.GVoice.Config.Events.evtOnGVoiceApplicationActive, self)
    self:RemoveLuaEvent(Server.ActivityServer.Events.evtEnableRewardNTFCall, self)
    self:RemoveLuaEvent(Server.ActivityServer.Events.evtActivityUpdateRedDot, self)
    self:RemoveLuaEvent(Server.ActivityServer.Events.evtActivityDataUpdateGeneral, self)
  end
end

function ActivityModule:_OnActivityUpdateRedDot(optActivityInfos)
  if not optActivityInfos or optActivityInfos == Server.ActivityServer.AllActivityInfos then
    ActivityRedDotLogic.ProcessAllActivityInfo(Server.ActivityServer.AllActivityInfos, true)
  else
    for _, activityInfo in pairs(optActivityInfos) do
      ActivityRedDotLogic.ProcessActivityInfo(activityInfo)
    end
  end
end

function ActivityModule:_OnEnableRewardNTFCall(...)
  Module.Reward:EnableNTFCall(...)
end

function ActivityModule:_OnActivityDataUpdateGeneral(key, res)
  if key == "KEY_ErrorTipIfNeeded" and res then
    self:ShowErrorTipIfNeeded(res.expand_info)
  end
end

function ActivityModule:_OnResumeApp(bActive)
  if bActive then
    self:CheckSubscribe()
  end
end

function ActivityModule:GetSubscribeEventStatus(eventId)
  if self._subscribes then
    return self._subscribes[eventId]
  end
  return false
end

function ActivityModule:CheckSubscribe(eventId, callbackFunction)
  if self._subscribes == nil then
    self._subscribes = {}
  end
  
  local function GameFunc(id, status)
    if self._subscribes then
      self._subscribes[id] = status
    end
    if callbackFunction and type(callbackFunction) == "function" then
      callbackFunction(id, status)
    end
  end
  
  if eventId then
    Module.Subscribe:CheckGameEventStatus(eventId, GameFunc)
    return
  end
  for id, _ in pairs(self._subscribes or {}) do
    Module.Subscribe:CheckGameEventStatus(id, GameFunc)
  end
end

function ActivityModule:SubscribeGameEvent(eventId, callbackFunction)
  if self._subscribes == nil then
    self._subscribes = {}
  end
  
  local function GameFunc(id, status)
    if self._subscribes then
      self._subscribes[id] = status
    end
    if callbackFunction and type(callbackFunction) == "function" then
      callbackFunction(id, status)
    end
  end
  
  Module.Subscribe:SubscribeGameEvent(eventId, GameFunc)
end

function ActivityModule:JumpActvByActvType(actv_type, bActiveGlobal)
  if actv_type == nil then
    actv_type = ActivityType.ActivityTypeRaidLotteryTemplate
  end
  local tab1, tab2 = Server.ActivityServer:GetTabByActvType(actv_type, bActiveGlobal)
  if tab1 == nil or tab2 == nil then
    Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.NoRelatedActivitiesAvailable)
    return
  end
  self:ShowActivityPanel(tab1, tab2)
end

function ActivityModule:CloseMainPanel()
  Facade.UIManager:CloseAllPopUI()
  return ActivityLogic.CloseMainPanelProcess()
end

function ActivityModule:SetUserBoolean(key, value)
  return ActivityLogic.SetUserBoolean(key, value)
end

function ActivityModule:GetUserBoolean(key, default)
  return ActivityLogic.GetUserBoolean(key, default)
end

function ActivityModule:GetActivityRedDot()
  local rewardreddot, normalreddot = Module.Activity.Field:ReddotRefresh()
  return rewardreddot, normalreddot
end

function ActivityModule:OpenLogisticsVoucherPanel(currencyId)
  Facade.UIManager:AsyncShowUI(UIName2ID.ActivityLogisticsVoucherPanel, nil, nil, currencyId)
end

function ActivityModule:OpenMagicTowerLevelLoading(activityID, sceneID, notShowDesc, notEnterPanel)
  Facade.UIManager:AsyncShowUI(UIName2ID.ActivityMagicTowerLevelLoading, nil, nil, activityID, sceneID, notShowDesc, notEnterPanel)
end

function ActivityModule:OpenMagicTowerPanel(activityID, testState)
  Facade.UIManager:AsyncShowUI(UIName2ID.ActivityMagicTowerMainPanel, nil, nil, activityID, testState)
end

function ActivityModule:SwitchMagicTowerLevel(inlevel, levelX, levelY)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtMagicTowerSwitchLevel:Invoke(inlevel, levelX, levelY)
end

function ActivityModule:SetMagicTowerPlayerAttribute(attributeType, value, isDelta)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtMagicTowerSetPlayer:Invoke(attributeType, value, isDelta)
end

function ActivityModule:SetMagicTowerTestOpen(id)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtMagicTowerTestOpen:Invoke(id)
end

function ActivityModule:OnProcessMagicTowerAstarPath(x, y)
  Module.Activity.Config.evtProcessMagicTowerAstarPath:Invoke(x, y)
end

function ActivityModule:OnMagicTowerOpenSafePanel(treasureID, safeId)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtMagicTowerOpenSafePanel:Invoke(treasureID, safeId or 1)
end

function ActivityModule:SwitchMagicTowerCreateItemMode(bIsCreateAll)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtSwitchMagicTowerCreateItemMode:Invoke(bIsCreateAll)
end

function ActivityModule:SwitchMagicTowerDebugInfo(bShow)
  if VersionUtil.IsShipping() then
    return
  end
  Module.Activity.Config.evtSwitchMagicTowerDebugInfo:Invoke(bShow)
end

function ActivityModule:OnProcessTowerInput(moveDirection)
end

function ActivityModule:OnMagicTowerMoveFinished()
  Module.Activity.Config.evtMagicTowerMoveFinish:Invoke()
end

function ActivityModule:OnActivityGeneralCommand(...)
  Module.Activity.Config.evtActivityGeneralCommand:Invoke(...)
end

function ActivityModule:SetActivityBrowsed(activityID)
  return Server.ActivityServer:SetActivityBrowsed(activityID)
end

function ActivityModule:IsActivityBrowsed(activityID)
  return Server.ActivityServer:IsActivityBrowsed(activityID)
end

function ActivityModule:ShowErrorTipIfNeeded(expandInfo)
  if not expandInfo or not expandInfo.tips_id then
    return
  end
  local tipStr = ActivityLogic.GetErrorTipText(expandInfo.tips_id)
  if not tipStr or tipStr == "" then
    return
  end
  Module.CommonTips:ShowSimpleTip(tipStr)
end

function ActivityModule:ShowDataChangeAwards(dataChange, optAssociatedActivityID)
  if not dataChange then
    return
  end
  Module.ItemDetail:CloseAllPopUI()
  if dataChange ~= nil and dataChange.prop_changes ~= nil and #dataChange.prop_changes > 0 or dataChange.currency_changes ~= nil and 0 < #dataChange.currency_changes then
    local itemList = {}
    for _, propChange in ipairs(dataChange.prop_changes) do
      local changeType = propChange.change_type
      local shouldShow = changeType ~= PropChangeType.Del and 0 < propChange.prop.num
      if shouldShow and not self.Field:CheckSkipChangeAwardIds(propChange.prop.id) then
        local propInfo = propChange.prop
        if 0 < propInfo.num then
          local giftItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
          giftItem:SetRawPropInfo(propInfo)
          table.insert(itemList, giftItem)
        end
      end
    end
    local currency_changes = dataChange.currency_changes
    for _, currencyChange in ipairs(currency_changes) do
      if 0 < currencyChange.delta and not self.Field:CheckSkipChangeAwardIds(currencyChange.currency_id) then
        local item = ItemBase:New(currencyChange.currency_id, currencyChange.delta)
        table.insert(itemList, item)
      end
    end
    local rewardPopPanelTypeList = ActivityLogic._OnGetRewardPopPanelTypeList(itemList)
    local popTitle
    if optAssociatedActivityID then
      popTitle = (Server.ActivityServer:GetActivityInfoByActivityID(optAssociatedActivityID) or {}).name
    end
    popTitle = popTitle or Module.Activity.Config.Loc.GetReward
    Module.Reward:OpenRewardPanel(popTitle, nil, itemList, nil, nil, nil, true, rewardPopPanelTypeList)
  end
end

function ActivityModule:EnableBetaActivity(activityType)
  local rst = ActivityLogic.EnableBetaActivity(activityType)
  local tips = rst and Module.Activity.Config.Loc.GMSuccessfulTips or Module.Activity.Config.Loc.GMFailedTips
  Module.CommonTips:ShowSimpleTip(tips)
end

local function max(a, b)
  return b < a and a or b
end

local function _MakeDenoisedToggle(denoiseInterval, coolDownInterval, fEnable, fDisable, _dbg)
  local lastDisableTime = 0
  local state = "off"
  local timer
  
  local function ManagedToggle(bEnable)
    if _dbg then
      print("ManagedToggle", _dbg, ": ", state, "->", bEnable, lastDisableTime)
    end
    if state == "off" then
      if not bEnable then
        return
      end
      local delay = max(coolDownInterval - (os.clock() - lastDisableTime), 0)
      if delay == 0 then
        state = "on"
        fEnable()
      else
        state = "to_on"
        timer = Timer.DelayCall(delay, function()
          timer = nil
          state = "on"
          fEnable()
        end)
      end
    elseif state == "on" then
      if bEnable == false then
        state = "to_off"
        timer = Timer.DelayCall(denoiseInterval, function()
          timer = nil
          lastDisableTime = os.clock()
          fDisable()
          state = "off"
        end)
      end
    elseif state == "to_on" then
      if bEnable == false then
        state = "off"
        Timer.CancelDelay(timer)
        timer = nil
      end
    elseif state == "to_off" and bEnable == true then
      state = "on"
      Timer.CancelDelay(timer)
      timer = nil
    end
  end
  
  return ManagedToggle
end

ActivityModule._ToggleArknightsMusic = _MakeDenoisedToggle(0.2, 2.5, function()
  Facade.SoundManager:PlayMusicByName("Music_Lobby_MingRiFangZhou_Start")
end, function()
  Facade.SoundManager:PlayMusicByName("Music_Lobby_MingRiFangZhou_Stop")
end, "ArknightsMusic")
ActivityModule._ToggleNewYearMusic = _MakeDenoisedToggle(0.2, 2.5, function()
  Facade.SoundManager:PlayUIAudioEvent("UI_Project_NewYear_Independent_Tab_Start")
end, function()
  Facade.SoundManager:StopUIAudioEvent("UI_Project_NewYear_Independent_Tab_Start")
end, "NewYearMusic")
ActivityModule._ToggleRainbowSixMusic = _MakeDenoisedToggle(0.2, 2.5, function()
  Facade.SoundManager:PlayMusicByName("Music_Activity_7DL9D_58_Start")
end, function()
  Facade.SoundManager:PlayMusicByName("Music_Activity_7DL9D_58_Stop")
end, "RainbowSixMusic")

function ActivityModule:ActivitySubUI_SetInputSummaryList(subUI, summaryList, bDisableShowRule, bDisableExtraButton)
  local mainPanel = Module.Activity.Field:GetMainPanel()
  if mainPanel then
    return mainPanel:ActivitySubUI_SetInputSummaryList(subUI, summaryList, bDisableShowRule, bDisableExtraButton)
  end
end

function ActivityModule:ActivitySubUI_SetInputSummaryListRaw(subUI, summaryList)
  local mainPanel = Module.Activity.Field:GetMainPanel()
  if mainPanel then
    return mainPanel:ActivitySubUI_SetInputSummaryList(subUI, summaryList, true, true)
  end
end

function ActivityModule:ActivitySubUI_SetBackgroundVisible(subUI, bVisible)
  local mainPanel = Module.Activity.Field:GetMainPanel()
  if mainPanel then
    return mainPanel:ActivitySubUI_SetBackgroundVisible(subUI, bVisible)
  end
end

function ActivityModule:HavvkDesignLogic_GetOperationNameDescByid(mapId, weaponId, equipId)
  local HavvkDesignLogic = require("DFM.Business.Module.ActivityModule.UI.HavvkDesign.HavvkDesignLogic")
  if HavvkDesignLogic then
    return HavvkDesignLogic.getOperationNameDescByid(mapId, weaponId, equipId)
  end
end

local Json = require("DFM.YxFramework.Plugin.Json.Json").createJson()

function ActivityModule:ShowCommonActivityRulePop(popType, popData)
  local function processImageAndTextCard(data)
    return {
      title = LocalizeTool.GetTransStr(tostring(data.title)),
      
      content = LocalizeTool.GetTransStr(tostring(data.text)),
      image = data.image
    }
  end
  
  local function processEvery(data, processFunc)
    local result = {}
    for i, item in ipairs(data) do
      result[#result + 1] = processFunc(item)
    end
    return result
  end
  
  local function processTab(data)
    if data.type == 1 then
      return {
        title = LocalizeTool.GetTransStr(tostring(data.tabtitle)),
        content = nil,
        contentTitle = nil,
        cardInfos = processEvery(data.data, processImageAndTextCard)
      }
    elseif data.type == 0 then
      return {
        title = LocalizeTool.GetTransStr(tostring(data.tabtitle)),
        contentTitle = nil,
        content = LocalizeTool.GetTransStr(tostring(data.data))
      }
    end
  end
  
  if popType == 0 then
    return
  end
  if popType == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.ActivityCommonDesction, nil, nil, nil, ActivityLogic.ReplaceSpecialStr(ActivityLogic.ReplaceSpecialStr(popData)), Module.Activity.Config.Loc.PlayDescription)
  end
  if popType == 2 then
    local success, commonPopData = pcall(function()
      decoded = Json.decode(popData)
      return {
        [1] = {
          title = Module.Activity.Config.Loc.PlayDescription,
          content = nil,
          contentTitle = nil,
          cardInfos = processEvery(decoded, processImageAndTextCard)
        }
      }
    end)
    if not success then
      logerror("ActivityModule.ShowCommonActivityRulePop can't parse given data. Error:", commonPopData)
    end
    Module.CommonTips:ShowCommonRulePop(commonPopData)
  end
  if popType == 3 then
    local success, commonPopData = pcall(function()
      decoded = Json.decode(popData)
      local result = processEvery(decoded, processTab)
      return result
    end)
    if not success then
      logerror("ActivityModule.ShowCommonActivityRulePop can't parse given data. Error:", commonPopData)
    end
    Module.CommonTips:ShowCommonRulePop(commonPopData)
  end
end

function ActivityModule:JumpByID(jumpID)
  ActivityLogic.JumpByID(jumpID)
end

function ActivityModule:GetActivityCDNUrl(shortUrl)
  return ActivityLogic.GetActivityCDNUrl(shortUrl)
end

function ActivityModule:TestEvent(eventName)
  self.Config.evtActivityTestEvent:Invoke(eventName)
end

function ActivityModule:ForceUpdateActivityRedDot(activityId)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  if not activityInfo then
    ActivityRedDotLogic.RemoveActivity(activityId)
  else
    ActivityRedDotLogic.ProcessActivityInfo(activityInfo)
  end
end

if REGION_OVERSEAS then
  local ok, activityModuleOSOrErr = pcall(require, "DFM.Business.Module.ActivityModule.ActivityModule_OS")
  if not ok then
    logerror("[ActivityModule] ActivityModule_OS require FAILED, err=", tostring(activityModuleOSOrErr))
  elseif activityModuleOSOrErr and activityModuleOSOrErr.Install then
    activityModuleOSOrErr.Install(ActivityModule)
  end
end
return ActivityModule
