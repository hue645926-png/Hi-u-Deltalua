-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic
-- Debug sources: @PostLaunchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchLogic = {}

-- Original source @PostLaunchLogic.lua, lines 19-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_TryUpdateStage].<upvalue:log>
PostLaunchLogic.TryUpdateStage = function(...)
  loginfo("[PostLaunchLogic] ", ...)
end

-- Original source @PostLaunchLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:Complete].<upvalue:logalways>
PostLaunchLogic.Complete = function(...)
  if VersionUtil.IsShipping() then
    logerror("[PostLaunchLogic] NOT error :", ...)
  else
    log(...)
  end
end

-- Original source @PostLaunchLogic.lua, lines 67-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:InitDebug]
PostLaunchLogic.InitDebug = function()
  if isexist(DebugLogicPath) then
    DebugLogic = require(DebugLogicPath)
    debugForceFistLaunch = DebugLogic.debugForceFistLaunch
    PostLaunchPSOLogic.InitDebug(DebugLogic)
    log("UsingDebugEnv: debugForceFistLaunch=", debugForceFistLaunch)
  end
end

-- Original source @PostLaunchLogic.lua, lines 79-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:FirstPanelProcess]
PostLaunchLogic.FirstPanelProcess = function()
  Facade.UIManager:SetStackBottomKeepMode(true, "PostLaunchLogic")
  local field = Module.PostLaunch.Field
  PostLaunchPSOLogic.Init()
  _isFirstLaunch = PostLaunchLogic._IsFirstLaunch()
  _alwaysWait = not _alwaysWait or _isFirstLaunch or field:GetShouldPrecompileAll()
  if _isFirstLaunch then
    Module.SystemSetting:ApplyRecommandGraphicsQulitySettingHD()
    if not IsBuildRegionCN() or IsInEditor() then
      table.insert(ConfigStageOrder, Config.EConfigStage.Culture)
    else
      GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_Culture, "", true, "")
    end
    table.insert(ConfigStageOrder, Config.EConfigStage.Brightness)
    table.insert(ConfigStageOrder, Config.EConfigStage.AudioOutputMode)
  else
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_Culture, "", true, "")
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_Brightness, "", true, "")
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_AudioOutputMode, "", true, "")
  end
  PostLaunchPSOLogic.PrecompileAll()
  local bShowCommonBar = false
  if field:GetShouldPrecompileAll() then
    if PostLaunchPSOLogic.WillRunPSOTaskScheduler() then
      Module.CommonBar:ShowTopBar()
      Module.CommonBar:ShowBottomBar()
      bShowCommonBar = true
    end
    Module.PostLaunch.Field.PSOProgressWidgetHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PostLaunchPSOProgressWidget)
  end
  if _alwaysWait then
    table.insert(ConfigStageOrder, Config.EConfigStage.WaitUntilDone)
  end
  table.insert(ConfigStageOrder, Config.EConfigStage.Complete)
  if 2 < #ConfigStageOrder and not bShowCommonBar then
    Module.CommonBar:ShowTopBar()
    if IsHD() then
      Module.CommonBar:ShowBottomBar()
    end
  end
  logalways("ConfigStageOrder:")
  for i = 1, #ConfigStageOrder do
    logalways(ConfigStageOrder[i])
  end
  PostLaunchLogic.NextPanelProcess()
end

-- Original source @PostLaunchLogic.lua, lines 143-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_IsFirstLaunch]
PostLaunchLogic.IsFirstLaunch = function()
  if PostLaunchLogic._IsForceFirstLaunch() then
    return true
  end
  if PostLaunchLogic._IsSkipFirstLaunch() then
    return false
  end
  local configurated = false
  local result = false
  result, configurated = UGPGConfigUtils.GetBool(Config.Item.section, Config.Item.key, nil, Config.Item.ini)
  logalways(Config.Item.key .. " " .. tostring(result) .. " " .. tostring(configurated))
  return not result or not configurated
end

-- Original source @PostLaunchLogic.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_IsForceFirstLaunch]
PostLaunchLogic.IsForceFirstLaunch = function()
  return debugForceFistLaunch or string.find(command, "-forcefirstlaunch") ~= nil
end

-- Original source @PostLaunchLogic.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_IsSkipFirstLaunch]
PostLaunchLogic.IsSkipFirstLaunch = function()
  return string.find(command, "-skipfirstlaunch") ~= nil
end

-- Original source @PostLaunchLogic.lua, lines 168-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:NextPanelProcess]
PostLaunchLogic.NextPanelProcess = function()
  local field = Module.PostLaunch.Field
  if not PostLaunchLogic._TryUpdateStage(true) then
    return
  end

  local function OnNextUI(uiIns, _)
    if uiIns then
      _panelCount = _panelCount + 1
    end
    field.currentStageIndex = field.nextStageIndex
    if bShouldRemoveDefaultBackground and not bRemovedDefaultBackground then
      local sdkManager = UGameSDKManager and UGameSDKManager.Get(GetGameInstance())
      if sdkManager then
        sdkManager:RemoveDefaultBackground()
      end
      bRemovedDefaultBackground = true
    end
  end

  local currentStage = ConfigStageOrder[field.currentStageIndex]
  PostLaunchLogic._MarkStageStateAndReport(currentStage)
  if field.nextStageIndex > field.currentStageIndex then
    local nextStage = ConfigStageOrder[field.nextStageIndex]
    if nextStage == Config.EConfigStage.Culture or nextStage == Config.EConfigStage.Brightness or nextStage == Config.EConfigStage.AudioOutputMode then
      PostLaunchLogic._ShowUIForNextStage(nextStage, OnNextUI)
    elseif nextStage == Config.EConfigStage.WaitUntilDone then
      if not _alwaysWait and field:IsPSOCachePrecompileDone() then
        OnNextUI(nil, nil)
        PostLaunchLogic.NextPanelProcess()
      else
        Facade.SoundManager:PlayLoginStartBGM()
        PostLaunchLogic._ShowUIForNextStage(nextStage, OnNextUI)
        _waitingWidgetHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PostLaunchWaitWidget)
      end
    elseif nextStage == Config.EConfigStage.Complete then
      PostLaunchLogic.Complete()
    else
      log("ignore unsupport next stage: ", nextStage)
    end
  end
end

-- Original source @PostLaunchLogic.lua, lines 216-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_MarkStageStateAndReport]
PostLaunchLogic.MarkStageStateAndReport = function(curStage)
  local field = Module.PostLaunch.Field
  local reportAndStageMap = {
    [Config.EConfigStage.Culture] = LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_Culture,
    [Config.EConfigStage.Brightness] = LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_Brightness,
    [Config.EConfigStage.AudioOutputMode] = LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_AudioOutputMode
  }
  if table.containskey(reportAndStageMap, curStage) then
    if not field:IsStageFinished(curStage) then
      GameLaunchReportTool.ReportGameLaunchStep(reportAndStageMap[curStage], "", true, "")
    end
    field:MarkStageFinish(curStage)
  end
end

-- Original source @PostLaunchLogic.lua, lines 235-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_ShowUIForNextStage]
PostLaunchLogic.ShowUIForNextStage = function(stage, callback)
  local nextUI = Module.PostLaunch.Config.PostLaunchStageConfig[stage].UI_ID
  if nextUI ~= nil then
    Facade.UIManager:AsyncShowUI(nextUI, callback, nil)
    if DebugLogic then
      DebugLogic.OnLoadingUI()
    end
  end
end

-- Original source @PostLaunchLogic.lua, lines 246-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:Complete]
PostLaunchLogic.Complete__L246_272 = function()
  local field = Module.PostLaunch.Field
  if _PSOProgressWidgetHandle then
    Facade.UIManager:CloseUIByHandle(_PSOProgressWidgetHandle)
    _PSOProgressWidgetHandle = nil
  end
  if _waitingWidgetHandle then
    Facade.UIManager:CloseUIByHandle(_waitingWidgetHandle)
    _waitingWidgetHandle = nil
  end
  if 0 < _panelCount then
    local stackUIController = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
    stackUIController:PopUIByNum(_panelCount, true)
    _panelCount = 0
  end
  UGPGConfigUtils.SetBool(Config.Item.section, Config.Item.key, true, Config.Item.ini)
  logalways(Config.Item.key .. " set true")
  PostLaunchPSOLogic.Complete()
  Config.flowEvtPostLaunchDone:Invoke("Done")
end

-- Original source @PostLaunchLogic.lua, lines 275-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:PreviousPanelProcess]
PostLaunchLogic.PreviousPanelProcess = function()
  local field = Module.PostLaunch.Field
  if not PostLaunchLogic._TryUpdateStage(false) then
    return
  end
  if field.nextStageIndex < 1 then
    return
  end
  if field.nextStageIndex < field.currentStageIndex then
    local nextStage = ConfigStageOrder[field.nextStageIndex]
    if nextStage == Config.EConfigStage.Culture or nextStage == Config.EConfigStage.Brightness or nextStage == Config.EConfigStage.AudioOutputMode then
      PostLaunchLogic._OnPreviousUI()
    else
      log("ignore unsupport previous stage: ", nextStage)
    end
  end
end

-- Original source @PostLaunchLogic.lua, lines 296-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_OnPreviousUI]
PostLaunchLogic.OnPreviousUI = function()
  local field = Module.PostLaunch.Field
  if 0 < _panelCount then
    _panelCount = _panelCount - 1
  end
  if field.currentStageIndex == Config.EConfigStage.WaitUntilDone and _waitingWidgetHandle then
    Facade.UIManager:CloseUIByHandle(_waitingWidgetHandle)
    _waitingWidgetHandle = nil
  end
  field.currentStageIndex = field.nextStageIndex
end

-- Original source @PostLaunchLogic.lua, lines 311-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:_TryUpdateStage]
PostLaunchLogic.TryUpdateStage__L311_331 = function(isNext)
  local field = Module.PostLaunch.Field
  if field.nextStageIndex == field.currentStageIndex then
    if isNext then
      if field.currentStageIndex > #ConfigStageOrder + 1 then
        return false
      end
      field.nextStageIndex = field.currentStageIndex + 1
    else
      if field.currentStageIndex < 2 then
        return false
      end
      field.nextStageIndex = field.currentStageIndex - 1
    end
    return true
  end
  log("当前stage切换尚未完成", field.currentStageIndex, "->", field.nextStageIndex)
  return false
end

-- Original source @PostLaunchLogic.lua, lines 334-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:OnStagePanelShow]
PostLaunchLogic.OnStagePanelShow = function(uiIns)
  local field = Module.PostLaunch.Field
  while field.currentStageIndex > uiIns._stageIndex do
    local original = field.currentStageIndex
    PostLaunchLogic.PreviousPanelProcess()
    if original == field.currentStageIndex then
      logerror("救命啊，死循环了", field.currentStageIndex, "->", field.currentStageIndex - 1)
      break
    end
  end
end

-- Original source @PostLaunchLogic.lua, lines 348-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:OnStagePanelOpen]
PostLaunchLogic.OnStagePanelOpen = function(uiIns)
  local stageConfig = Module.PostLaunch.Config.PostLaunchStageConfig[ConfigStageOrder[2]]
  if stageConfig.CanBack and stageConfig.UI_ID == uiIns.UINavID then
    return
  end
  Module.CommonBar:RegStackUIDefaultEsc(uiIns, Module.PostLaunch.Config.PostLaunchStageConfig[ConfigStageOrder[uiIns._stageIndex]].CanBack)
end

-- Original source @PostLaunchLogic.lua, lines 359-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchLogic][string:OnStagePanelConstruct]
PostLaunchLogic.OnStagePanelConstruct = function(uiIns)
  local stageConfig = Module.PostLaunch.Config.PostLaunchStageConfig[ConfigStageOrder[2]]
  if IsConsole() then
    return
  end
  if stageConfig.CanBack and stageConfig.UI_ID == uiIns.UINavID then
    local function OnShow(uiIns, _)
      Module.PostLaunch.Field:SetConfirmWindowIns(uiIns)
      
      lockInteract = false
    end
    
    function Show()
      if not lockInteract and Module.PostLaunch.Field:GetConfirmWindowIns() == nil then
        lockInteract = true
        Facade.UIManager:AsyncShowUI(UIName2ID.PostLaunchConfirmWindow, OnShow, nil)
      end
    end
    
    Module.CommonBar:RegStackUIInputSummary(uiIns, {
      {
        actionName = "BackToDesktop",
        func = Show,
        caller = nil,
        bUIOnly = false,
        bHideIcon = false
      }
    })
  end
end

return PostLaunchLogic
