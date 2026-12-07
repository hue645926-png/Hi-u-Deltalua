-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ActivityServer
-- Debug sources: @ActivityServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityServer = {}

-- Original source @ActivityServer.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityPropExchangeReq].<upvalue:logPb>
ActivityServer.SendActivityPropExchangeReq = function(...)
  logwarning("[CSActivityServer]", ...)
end

-- Original source @ActivityServer.lua, lines 82-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:Ctor]
ActivityServer.Ctor = function(self)
  self.Events = {
    evtActivityTaskCurrencyChange = LuaEvent:NewIns("ActivityServer.evtActivityTaskCurrencyChange"),
    evtSignInfoNeedUpdate = LuaEvent:NewIns("ActivityServer.evtSignInfoNeedUpdate"),
    evtActivityTrackTaskChange = LuaEvent:NewIns("ActivityServer.evtActivityTrackTaskChange"),
    evtActivityExchangeChange = LuaEvent:NewIns("ActivityServer.evtActivityExchangeChange"),
    evtActivityTaskChange = LuaEvent:NewIns("ActivityServer.evtActivityTaskChange"),
    evtActivityUnlockExchangeChange = LuaEvent:NewIns("ActivityServer.evtActivityExchangeChange"),
    evtActivityExchangeReward = LuaEvent:NewIns("ActivityServer.evtActivityExchangeReward"),
    evtActivityTaskReward = LuaEvent:NewIns("ActivityServer.evtActivityTaskReward"),
    evtActivityMilestoneAward = LuaEvent:NewIns("ActivityServer.evtActivityMilestoneAward"),
    evtSignResArrive = LuaEvent:NewIns("ActivityServer.evtSignResArrive"),
    evtActivitySOLExchangeReward = LuaEvent:NewIns("ActivityServer.evtActivitySOLExchangeReward"),
    evtActivityMPExchangeReward = LuaEvent:NewIns("ActivityServer.evtActivityMPExchangeReward"),
    evtActivityUpdateSign = LuaEvent:NewIns("ActivityServer.evtActivityUpdateSign"),
    evtActivityUpdateRedDot = LuaEvent:NewIns("ActivityServer.evtActivityUpdateRedDot"),
    evtActivityInfoUpdate = LuaEvent:NewIns("ActivityServer.evtActivityInfoUpdate"),
    evtBannerInfoUpdate = LuaEvent:NewIns("ActivityServer.evtBannerInfoUpdate"),
    evtBannerBtnChanged = LuaEvent:NewIns("ActivityServer.evtBannerBtnChanged"),
    evtHardwareInfoUpdate = LuaEvent:NewIns("ActivityServer.evtHardwareInfoUpdate"),
    evtFilingOnSequenceItemReceived = LuaEvent:NewIns("ActivityServer.evtFilingOnSequenceItemReceived"),
    evtFilingAudioFinish = LuaEvent:NewIns("ActivityServer.evtFilingAudioFinish"),
    evtActivityFilingSubmitProps = LuaEvent:NewIns("ActivityServer.evtActivityFilingSubmitProps"),
    evtActivityStarDecrypt = LuaEvent:NewIns("ActivityServer.evtActivityStarDecrypt"),
    evtActivityAnswerRes = LuaEvent:NewIns("ActivityServer.evtActivityAnswerRes"),
    evtActivityTriggerRes = LuaEvent:NewIns("ActivityServer.evtActivityTriggerRes"),
    evtActivityRoleSurveyExchangeClick = LuaEvent:NewIns("ActivityServer.evtActivityRoleSurveyExchangeClick"),
    evtActivityRoleSurveyExchangeClickEnd = LuaEvent:NewIns("ActivityServer.evtActivityRoleSurveyExchangeClickEnd"),
    evtActivityDataUpdateGeneral = LuaEvent:NewIns("ActivityServer.evtActivityDataUpdateGeneral"),
    evtActivityRadioAdjustChange = LuaEvent:NewIns("ActivityServer.evtActivityRadioAdjustChange"),
    evtActivityPreselectionUpdate = LuaEvent:NewIns("ActivityServer.evtActivityPreselectionUpdate"),
    evtActivityDogTagPosChange = LuaEvent:NewIns("ActivityServer.evtActivityDogTagPosChange"),
    evtActivityDogTagSubmit = LuaEvent:NewIns("ActivityServer.evtActivityDogTagSubmit"),
    evtActivityDogTagPreSelect = LuaEvent:NewIns("ActivityServer.evtActivityDogTagPreSelect"),
    evtMandelInfoUpdate = LuaEvent:NewIns("ActivityServer.evtMandelInfoUpdate"),
    evtEnableRewardNTFCall = LuaEvent:NewIns("ActivityServer.evtEnableRewardNTFCall"),
    evtActTaraTrainingTravel = LuaEvent:NewIns("ActivityServer.evtActTaraTrainingTravel"),
    evtActivityMagicTowerLmbChange = LuaEvent:NewIns("ActivityServer.evtActivityMagicTowerLmbChange"),
    evtMa1RedEnvelopeMakeTaskReward = LuaEvent:NewIns("ActivityServer.evtMa1RedEnvelopeMakeTaskReward"),
    evtHavvkDesignStartDesign = LuaEvent:NewIns("ActivityServer.evtHavvkDesignStartDesign"),
    evtActivityEvaluateGetQuestionList = LuaEvent:NewIns("ActivityServer.evtActivityEvaluateGetQuestionList")
  }
  self.AllActivityConfig = {}
  self._hotfixTokenActivity = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityRow", self.OnReloadLocalActivityTable, self)
  self.AllTaskConfig = {}
  self._hotfixTokenTask = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityTask", self.OnReloadLocalTaskTable, self)
  self.AllConstConfig = {}
  self._hotfixTokenConst = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityConst", self.OnReloadLocalConstTable, self)
  self.AllNewbieChallengeConfig = {}
  self._hotfixTokenNewbieChallenge = Facade.DataTableHotfixManager:AddHotfixCallback("NewbieChallenge", self.OnReloadLocalNewbieChallengeTable, self)
  self.AllActivityTaskGoalsConfig = {}
  self._hotfixTokenTaskGoals = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityTaskGoals", self.OnReloadLocalTaskGoalsTable, self)
  self.AllActivityThemeEventTechConfig = {}
  self._hotfixTokenThemeEventTech = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityThemeEventTech", self.OnReloadLocalThemeEventTechTable, self)
  self.ActivityQuestionConfig = {}
  self._hotfixTokenQuestion = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityThemeEventTech", self.OnReloadLocalQuestionTable, self)
  self.ActivityTeachingManualConfig = {}
  self._hotfixTokenTeachingManual = Facade.DataTableHotfixManager:AddHotfixCallback("ActivityTeachingManual", self.OnReloadActivityTeachingManualTable, self)
  self._sortShieldList = {}
  self._modeLearningList = {}
  self.CommanderRankInfos = {}
  self.PandoraToActivityIDMap = {}
  self.AllActivityInfos = {}
  self.ActivityInfosByGroup = {}
  self.AllBannerInfos = {}
  self.BannerInfosByID = {}
  self.AllBannerFilterInfos = {}
  self.BannerFilterInfosByID = {}
  self.PropJumpInfos = {}
  self.AllActivityInfosWithMode = {}
  self.ActivityInfosByGroupWithMode = {}
  self.BannerFilterInfosByIDWithMode = {}
  self.ActivityExtraInfos = {}
  self._bMainInView = false
  self._bShowCurrentModeAct = true
  self.max_tracking_num = false
  self._tdmMandelBrickInfo = {}
  self._forecastTimers = {}
  self._tLastActivityInfoUpdate = nil
  self._lastTriggerTime = nil
end

-- Original source @ActivityServer.lua, lines 200-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:Destroy]
ActivityServer.Destroy = function(self)
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenActivity)
  self._hotfixTokenActivity = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenTask)
  self._hotfixTokenTask = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenConst)
  self._hotfixTokenConst = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenNewbieChallenge)
  self._hotfixTokenNewbieChallenge = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenTaskGoals)
  self._hotfixTokenTaskGoals = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenThemeEventTech)
  self._hotfixTokenTaskGoals = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixTokenQuestion)
  self._hotfixTokenTaskGoals = nil
end

-- Original source @ActivityServer.lua, lines 223-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalActivityTable]
ActivityServer.OnReloadLocalActivityTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalActivityTable--", name)
  self.AllActivityConfig = {}
  self:InitActivityTable()
end

-- Original source @ActivityServer.lua, lines 229-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalTaskTable]
ActivityServer.OnReloadLocalTaskTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalTaskTable--", name)
  self.AllTaskConfig = {}
  self:InitActivityTaskTable()
end

-- Original source @ActivityServer.lua, lines 235-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalConstTable]
ActivityServer.OnReloadLocalConstTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalConstTable--", name)
  self.AllConstConfig = {}
  self:InitActivityConstTable()
end

-- Original source @ActivityServer.lua, lines 241-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalNewbieChallengeTable]
ActivityServer.OnReloadLocalNewbieChallengeTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalNewbieChallengeTable--", name)
  self.AllNewbieChallengeConfig = {}
  self:InitNewbieChallengeTable()
end

-- Original source @ActivityServer.lua, lines 247-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalTaskGoalsTable]
ActivityServer.OnReloadLocalTaskGoalsTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalTaskGoalsTable--", name)
  self.AllActivityTaskGoalsConfig = {}
  self:InitActivityTaskGoalsTable()
end

-- Original source @ActivityServer.lua, lines 253-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalThemeEventTechTable]
ActivityServer.OnReloadLocalThemeEventTechTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalThemeEventTechTable--", name)
  self.AllActivityThemeEventTechConfig = {}
  self:InitActivityThemeEventTechTable()
end

-- Original source @ActivityServer.lua, lines 259-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadLocalQuestionTable]
ActivityServer.OnReloadLocalQuestionTable = function(self, name)
  loginfo("--ActivityServer:OnReloadLocalThemeEventTechTable--", name)
  self.ActivityQuestionConfig = {}
  self:InitActivityQuestionTable()
end

-- Original source @ActivityServer.lua, lines 265-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnReloadActivityTeachingManualTable]
ActivityServer.OnReloadActivityTeachingManualTable = function(self, name)
  loginfo("--ActivityServer:OnReloadActivityTeachingManualTable--", name)
  self._hotfixTokenTeachingManual = {}
  self:InitTeachingManualTable()
end

-- Original source @ActivityServer.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnSetActPersonalized]
ActivityServer.OnSetActPersonalized = function(self, activityVar)
  self._special = activityVar
end

-- Original source @ActivityServer.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnGetActPersonalized]
ActivityServer.OnGetActPersonalized = function(self)
  return self._special
end

-- Original source @ActivityServer.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnSetCurrentModeAct]
ActivityServer.OnSetCurrentModeAct = function(self, activityVar)
  self._bShowCurrentModeAct = activityVar
end

-- Original source @ActivityServer.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnGetCurrentModeAct]
ActivityServer.OnGetCurrentModeAct = function(self)
  return self._bShowCurrentModeAct
end

-- Original source @ActivityServer.lua, lines 292-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnInitServer]
ActivityServer.OnInitServer = function(self)
  self.Tables = {
    ActivityTable = Facade.TableManager:GetTable("ActivityRow"),
    ActivityTaskTable = Facade.TableManager:GetTable("ActivityTask"),
    ActivityConstTable = Facade.TableManager:GetTable("ActivityConst"),
    NewbieChallengeTable = Facade.TableManager:GetTable("NewbieChallenge"),
    ActivityTaskGoalsTable = Facade.TableManager:GetTable("ActivityTaskGoals"),
    ActivityThemeEventTech = Facade.TableManager:GetTable("ActivityThemeEventTech"),
    ActivityQuestion = Facade.TableManager:GetTable("ActivityQuestion"),
    ActivityTeachingManual = Facade.TableManager:GetTable("ActivityTeachingManual")
  }
  self:InitActivityTable()
  self:InitActivityTaskTable()
  self:InitActivityConstTable()
  self:InitNewbieChallengeTable()
  self:InitActivityTaskGoalsTable()
  self:InitActivityThemeEventTechTable()
  self:InitActivityQuestionTable()
  self:InitTeachingManualTable()
  self:InitLocalCustomTable()
  Facade.ProtoManager:AddNtfListener("CSActivityUpdateProgressNtf", self.OnCSActivityUpdateProgressNtf, self)
  Facade.ProtoManager:AddNtfListener("CSActivitySOCNewCardNtf", self.OnActivitySOCNewCardNtf, self)
  Facade.ProtoManager:AddNtfListener("CSActivitySOCNewMPPackNtf", self.OnActivitySOCNewMPPackNtf, self)
  Facade.ProtoManager:AddNtfListener("CSActivityAhsarahEveDinnerNewCardNtf", self.OnCSMaEveDinnerNewCardNtf, self)
  Facade.ProtoManager:AddNtfListener("CSActivityCurrencyChangeNtf", self.OnCSActivityCurrencyChangeNtf, self)
end

-- Original source @ActivityServer.lua, lines 322-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnActivitySOCNewCardNtf]
ActivityServer.OnActivitySOCNewCardNtf = function(self, ntf)
  local bActivityValid = self.AllActivityInfos[ntf.activity_id] and not self.AllActivityInfos[ntf.activity_id].isPreview
  if ntf and ntf.activity_id and bActivityValid then
    self:UpdateNewYearCard(ntf.activity_id, EActSubInteractive.Next3, nil)
    self.Events.evtActivityDataUpdateGeneral:Invoke(ntf.activity_id, EActSubInteractive.NTF)
  end
end

-- Original source @ActivityServer.lua, lines 331-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnActivitySOCNewMPPackNtf]
ActivityServer.OnActivitySOCNewMPPackNtf = function(self, ntf)
  local bActivityValid = self.AllActivityInfos[ntf.activity_id] and not self.AllActivityInfos[ntf.activity_id].isPreview
  if ntf and ntf.activity_id and bActivityValid then
    self:UpdateNewYearCard(ntf.activity_id, EActSubInteractive.Next2, nil)
    self.Events.evtActivityDataUpdateGeneral:Invoke(ntf.activity_id, EActSubInteractive.NTF)
  end
end

-- Original source @ActivityServer.lua, lines 340-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnCSActivityUpdateProgressNtf]
ActivityServer.OnCSActivityUpdateProgressNtf = function(self, ntf)
  local datas = ntf.data[1]
  if datas and datas.actv_id ~= nil then
    local bActivityValid = self.AllActivityInfos[datas.actv_id] and not self.AllActivityInfos[datas.actv_id].isPreview
    if not bActivityValid then
      return
    end
    loginfo("[heimu] OnCSActivityUpdateProgressNtf Success!")
    for idx, taskInfo in pairs(self.AllActivityInfos[datas.actv_id].task_info) do
      if taskInfo.task_id == datas.task_id then
        taskInfo.state = datas.state
        if next(datas.objectives) then
          taskInfo.objectives = datas.objectives
        end
        if self.AllActivityInfos[datas.actv_id].recruit_ms_tasks and self.AllActivityInfos[datas.actv_id].recruit_ms_tasks[idx] then
          self.AllActivityInfos[datas.actv_id].recruit_ms_tasks[idx].state = datas.state
          self.AllActivityInfos[datas.actv_id].recruit_ms_tasks[idx].objectives = datas.objectives
        end
        self.Events.evtActivityTaskChange:Invoke(datas.actv_id)
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 365-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:FetchServerData]
ActivityServer.FetchServerData = function(self)
  if _WITH_EDITOR == 1 then
    self:OnSetActPersonalized(1)
  end
  self:InitActivityInfo()
  self:SendTDMMandelBrickReq()
end

-- Original source @ActivityServer.lua, lines 373-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnDestroyServer]
ActivityServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @ActivityServer.lua, lines 378-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnLoadingLogin2Frontend]
ActivityServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:OnInitServer()
  self:SendTDMMandelBrickReq()
end

-- Original source @ActivityServer.lua, lines 384-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnLoadingGame2Frontend]
ActivityServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:OnInitServer()
  self:FetchServerData()
end

-- Original source @ActivityServer.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnLoadingFrontend2Game]
ActivityServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self:ClearDataStore()
end

-- Original source @ActivityServer.lua, lines 393-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ClearDataStore]
ActivityServer.ClearDataStore = function(self)
  self.AllActivityInfos = {}
  self.AllTaskConfig = {}
  self.Tables = {}
  self.AllActivityTaskGoalsConfig = {}
  self.AllActivityConfig = {}
  self.AllBannerFilterInfos = {}
  self.AllConstConfig = {}
  self.AllNewbieChallengeConfig = {}
  self.BannerFilterInfosByID = {}
  self.BannerInfosByID = {}
  self.ActivityInfosByGroup = {}
  self.AllBannerInfos = {}
  self.AllActivityThemeEventTechConfig = {}
  self.ActivityTeachingManualConfig = {}
  self.AllActivityInfosWithMode = {}
  self.ActivityExtraInfos = {}
  self.ActivityInfosByGroupWithMode = {}
  self.BannerFilterInfosByIDWithMode = {}
  self.CommanderRankInfos = {}
  self._actSheOneCard = {}
  self:ClearForecastTimers()
  self._tLastActivityInfoUpdate = nil
  self._lastTriggerTime = nil
end

-- Original source @ActivityServer.lua, lines 420-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsActivityDataAvailable]
ActivityServer.IsActivityDataAvailable = function(self)
  return self._tLastActivityInfoUpdate ~= nil
end

-- Original source @ActivityServer.lua, lines 424-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqPlayerState]
ActivityServer.ReqPlayerState = function(self, playerList, fCallback)
  local function OnCSStateBatchGetInfoRes(res)
    if res.result == 0 and fCallback then
      fCallback(res.player_info or {})
    end
  end

  local req = pb.CSStateBatchGetInfoReq:New()
  req.player_id = playerList
  req:Request(OnCSStateBatchGetInfoRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 437-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReplaceSpecialStr]
ActivityServer.ReplaceSpecialStr = function(self, input, pattern, replacement)
  local output = string.gsub(input, pattern, replacement)
  return output
end

-- Original source @ActivityServer.lua, lines 442-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:LocalizeSingleText]
ActivityServer.LocalizeSingleText = function(self, text, bEscapeNewLine)
  local t = LocalizeTool.GetTransStr(tostring(text))
  if bEscapeNewLine then
    t = self:ReplaceSpecialStr(t, "\\n", "\n")
  end
  return t
end

-- Original source @ActivityServer.lua, lines 451-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleActivityLocalizeText]
ActivityServer.HandleActivityLocalizeText = function(self, activityInfo)
  if activityInfo then
    if activityInfo.name then
      activityInfo.name = LocalizeTool.GetTransStr(activityInfo.name)
    end
    if activityInfo.entrance_title then
      activityInfo.entrance_title = LocalizeTool.GetTransStr(activityInfo.entrance_title)
    end
    if activityInfo.desc then
      activityInfo.desc = LocalizeTool.GetTransStr(activityInfo.desc)
      activityInfo.desc = self:ReplaceSpecialStr(activityInfo.desc, "\\n", "\n")
    end
    if activityInfo.details then
      activityInfo.details = LocalizeTool.GetTransStr(activityInfo.details)
      activityInfo.details = self:ReplaceSpecialStr(activityInfo.details, "\\n", "\n")
    end
    local taskInfos = activityInfo.task_info
    if taskInfos and next(taskInfos) then
      for _, taskInfo in ipairs(taskInfos) do
        if taskInfo.name then
          taskInfo.name = LocalizeTool.GetTransStr(taskInfo.name)
        end
        if taskInfo.desc then
          taskInfo.desc = LocalizeTool.GetTransStr(taskInfo.desc)
        end
      end
    end
    self:HandleActivitySpecialText(activityInfo)
    self:HandleActivityLocalizeByType(activityInfo)
  end
  return activityInfo
end

-- Original source @ActivityServer.lua, lines 477-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleActivityLocalizeByType]
ActivityServer.HandleActivityLocalizeByType = function(self, activityInfo)
  local localizeFuncTable = {
    [ActivityType.ActivityTypeMultiActAggregation] = function(activityInfo)
      for _, aggregationInfo in ipairs(activityInfo.multi_act_aggregation_info.aggregation_infos) do
        aggregationInfo.summary = self:LocalizeSingleText(aggregationInfo.summary)
        aggregationInfo.extra_info.title = self:LocalizeSingleText(aggregationInfo.extra_info.title)
        aggregationInfo.extra_info.desc = self:LocalizeSingleText(aggregationInfo.extra_info.desc, true)
        for _, picInfo in ipairs(aggregationInfo.pic_infos) do
          picInfo.name = self:LocalizeSingleText(picInfo.name)
        end
      end
    end
  }
  local func = localizeFuncTable[activityInfo.actv_type]
  if func then
    func(activityInfo)
  end
end

-- Original source @ActivityServer.lua, lines 500-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleBannerLocalizeText]
ActivityServer.HandleBannerLocalizeText = function(self, bannerInfo)
  if bannerInfo and next(bannerInfo) then
    for _, banner in ipairs(bannerInfo) do
      banner.diy_string1 = LocalizeTool.GetTransStr(banner.diy_string1)
      banner.diy_string2 = LocalizeTool.GetTransStr(banner.diy_string2)
    end
    self:HandleBannerSpecialText(bannerInfo)
  end
  return bannerInfo
end

-- Original source @ActivityServer.lua, lines 511-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleActivitySpecialText]
ActivityServer.HandleActivitySpecialText = function(self, activityInfo)
  if VersionUtil.IsShipping() then
    return
  end
  activityInfo.name = self:HandleSpecialTextWithRelatedID(activityInfo.actv_id, activityInfo.name, nil, true)
  local taskInfos = activityInfo.task_info
  if taskInfos and next(taskInfos) then
    for idx, taskInfo in ipairs(taskInfos) do
      local objectives = taskInfo.objectives or {}
      for index, objective in ipairs(objectives) do
        local objectiveID = tostring(objective.id)
        taskInfos[idx].desc = self:HandleSpecialTextWithRelatedID(objectiveID, taskInfo.desc)
      end
      taskInfos[idx].desc = self:HandleSpecialTextWithRelatedID(taskInfo.task_id, taskInfo.desc, "taskID:")
    end
  end
end

-- Original source @ActivityServer.lua, lines 527-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleBannerSpecialText]
ActivityServer.HandleBannerSpecialText = function(self, bannerInfo)
  if VersionUtil.IsShipping() then
    return
  end
  for _, banner in ipairs(bannerInfo) do
    banner.diy_string1 = self:HandleSpecialTextWithRelatedID(banner.id, banner.diy_string1)
  end
end

-- Original source @ActivityServer.lua, lines 534-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HandleSpecialTextWithRelatedID]
ActivityServer.HandleSpecialTextWithRelatedID = function(self, str1, str2, prefixStr, isWrap)
  local flag = self:OnGetActPersonalized()
  if flag == nil or flag == 0 then
    return str2
  end
  if flag == 1 then
    local txtStyle, first, second
    prefixStr = prefixStr or ""
    if isWrap then
      txtStyle = [[
  %s
  []] .. prefixStr .. "%s]"
      first, second = tostring(str2), tostring(str1)
    else
      txtStyle = "[" .. prefixStr .. "%s] %s"
      first, second = tostring(str1), tostring(str2)
    end
    return string.format(txtStyle, first, second)
  end
  return str2
end

-- Original source @ActivityServer.lua, lines 557-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitBannerInfoRelatedByActivity]
ActivityServer.InitBannerInfoRelatedByActivity = function(self)
  if self.AllBannerFilterInfos then
    for idx, bannerInfo in ipairs(self.AllBannerFilterInfos) do
      if bannerInfo.banner_type == 2 and bannerInfo.connected_event then
        local activityInfo = self.AllActivityInfos[bannerInfo.connected_event]
        if activityInfo then
          local currentBannerInfo = self.AllBannerFilterInfos[idx]
          currentBannerInfo.appear_time = activityInfo.start_date
          currentBannerInfo.disappear_time = activityInfo.end_date
          currentBannerInfo.is_unlocked = 0
          for index, value in ipairs(self.BannerFilterInfosByID[bannerInfo.position]) do
            if value.id == bannerInfo.id then
              local currentBannerInfoByID = self.BannerFilterInfosByID[bannerInfo.position][index]
              currentBannerInfoByID.appear_time = activityInfo.start_date
              currentBannerInfoByID.disappear_time = activityInfo.end_date
              currentBannerInfoByID.is_unlocked = 0
            end
          end
          loginfo("[ActivityServer] InitBannerInfoRelatedByActivity Update! activityID:", activityInfo.actv_id, "|  bannerID:", bannerInfo.id)
        end
      end
    end
  end
  self:InitAllRelatedTable()
  self.Events.evtBannerInfoUpdate:Invoke()
end

-- Original source @ActivityServer.lua, lines 585-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitBannerInfo]
ActivityServer.InitBannerInfo = function(self)
  local function OnCSActivityGetBannersRes(res)
    self.AllBannerInfos = {}
    
    self.AllBannerFilterInfos = {}
    self.BannerInfosByID = {}
    self.BannerFilterInfosByID = {}
    self:FilterBannerInfosByModeConfig(res)
    if res.result == 0 then
      res.banners = self:HandleBannerLocalizeText(res.banners)
      table.sort(res.banners, function(a, b)
        return a.id < b.id
      end)
      self.AllBannerInfos = res.banners
      local systemTime = Facade.ClockManager:GetServerTimestamp()
      for _, bannerInfo in ipairs(self.AllBannerInfos) do
        if self.BannerInfosByID[bannerInfo.position] == nil then
          self.BannerInfosByID[bannerInfo.position] = {}
        end
        table.insert(self.BannerInfosByID[bannerInfo.position], bannerInfo)
        local startTime = bannerInfo.appear_time
        local endTime = bannerInfo.disappear_time
        if bannerInfo.unlock_time and bannerInfo.unlock_time ~= 0 and systemTime < bannerInfo.unlock_time and systemTime > startTime then
          bannerInfo.is_unlocked = 1
        end
        if systemTime > startTime and systemTime < endTime or bannerInfo.banner_type == 2 and bannerInfo.connected_event then
          if self.BannerFilterInfosByID[bannerInfo.position] == nil then
            self.BannerFilterInfosByID[bannerInfo.position] = {}
          end
          table.insert(self.BannerFilterInfosByID[bannerInfo.position], bannerInfo)
          table.insert(self.AllBannerFilterInfos, bannerInfo)
        end
      end
    else
      logPb(string.format("InitBannerInfo failed. res.result: %s", res.result))
      return
    end
    self:InitBannerInfoRelatedByActivity()
  end

  local Req = pb.CSActivityGetBannersReq:New()
  Req:Request(OnCSActivityGetBannersRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 631-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitSingleActivityInfo]
ActivityServer.InitSingleActivityInfo = function(self, activityID, optCallback, bForced)
  if not activityID or activityID == 0 then
    self:InitActivityInfo(nil, false, optCallback, bForced)
    return
  end
  self:InitActivityInfo({activityID}, true, optCallback, bForced)
end

-- Original source @ActivityServer.lua, lines 642-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CreateCooldownChecker]
ActivityServer.CreateCooldownChecker = function(self, cooldownSeconds)
  self._lastTriggerTime = setdefault(self._lastTriggerTime, 0)
  return function()
    local currentTime = Facade.ClockManager:GetLocalTimestamp()
    if currentTime - self._lastTriggerTime >= cooldownSeconds then
      self._lastTriggerTime = currentTime
      return true
    else
      return false
    end
  end
end

-- Original source @ActivityServer.lua, lines 657-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ResetActLastTriggerTime]
ActivityServer.ResetActLastTriggerTime = function(self)
  self._lastTriggerTime = 0
end

-- Original source @ActivityServer.lua, lines 666-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityInfo]
ActivityServer.InitActivityInfo = function(self, activityIDs, isPart, optCallback, bForced)
  self._tabInfoInclDisabled = ActivityLogic.GetEventTabConfig(true)

  local function OnCSActivityGetRes(res)
    if res.result ~= 0 then
      logPb(string.format("InitActivityInfo failed. res.result: %s", res.result))
      if optCallback then
        optCallback(false)
      end
      return
    else
      logwarning("[ActivityServer] _CSActivityGetReq successful.")
    end
    local now = Facade.ClockManager:GetLocalTimestamp()
    if not isPart then
      self._currencyHashMap = {}
      self.ActivityInfosByGroup = {}
      self.AllActivityInfos = {}
      self.PandoraToActivityIDMap = {}
    else
    end
    self:FilterActivityInfosByModeLearning(res)
    self.max_tracking_num = res.max_tracking_num
    self.PropJumpInfos = res.prop_jump_infos
    for _, previewInfo in ipairs(res.preview_infos or {}) do
      previewInfo.isPreview = true
      previewInfo.actv_id = previewInfo.activity_id
      previewInfo.module_type = 1
      table.insert(res.actv_infos, previewInfo)
    end
    for _, activityInfo in pairs(res.actv_infos) do
      local timeState = Time.TestRange(now, activityInfo.start_date, activityInfo.end_date)
      local bShouldInsert = timeState == "current" or timeState == "unbegun" and activityInfo.isPreview
      if isPart then
        local oldInfo = self.AllActivityInfos[activityInfo.actv_id]
        if oldInfo then
          if self.ActivityInfosByGroup[oldInfo.tab_belonging] then
            ActHelperTool.ArrayRemoveFirstMatch(self.ActivityInfosByGroup[oldInfo.tab_belonging], function(item)
              return item.actv_id == oldInfo.actv_id
            end)
          end
          if oldInfo.currency_id and oldInfo.currency_id ~= 0 then
            ActHelperTool.RemoveFromHashList(self._currencyHashMap, oldInfo.currency_id, oldInfo.actv_id)
          end
          if oldInfo.pandora_info and oldInfo.pandora_info.app_id ~= 0 then
            self.PandoraToActivityIDMap[oldInfo.pandora_info.app_id] = nil
          end
        end
        if bShouldInsert then
          self.AllActivityInfos[activityInfo.actv_id] = nil
        end
      end
      if bShouldInsert then
        activityInfo = self:HandleActivityLocalizeText(activityInfo)
        self.AllActivityInfos[activityInfo.actv_id] = activityInfo
        if not self.ActivityInfosByGroup[activityInfo.tab_belonging] then
          self.ActivityInfosByGroup[activityInfo.tab_belonging] = {}
        end
        table.insert(self.ActivityInfosByGroup[activityInfo.tab_belonging], activityInfo)
        if activityInfo.currency_id ~= nil and activityInfo.currency_id ~= 0 then
          ActHelperTool.AddToHashList(self._currencyHashMap, activityInfo.currency_id, activityInfo.actv_id)
        end
        if activityInfo.actv_type == ActivityType.ActivityTypeLotteryTemplate then
          self._LotteryId = activityInfo.actv_id
        end
        self:SortTaskByState(activityInfo.task_info, activityInfo.actv_type)
        if activityInfo.pandora_info and activityInfo.pandora_info.app_id and activityInfo.pandora_info.app_id ~= 0 then
          self.PandoraToActivityIDMap[activityInfo.pandora_info.app_id] = activityInfo.actv_id
        end
        if self:IsPandoraDataReady(activityInfo) and (activityInfo.actv_type == ActivityType.ActivityTypePandora or activityInfo.actv_type == ActivityType.ActivityTypePandoraWithTask) then
          self:UpdatePandoraCompletionStatus(activityInfo)
        end
      elseif isPart then
        self.AllActivityInfos[activityInfo.actv_id] = nil
      end
    end
    self.ActivityExtraInfos = {}
    for _, extraInfo in ipairs(res.extra_infos or {}) do
      local activityID = extraInfo.activity_id or 0
      if self.AllActivityInfos[activityID] then
        loginfo("[ActivityBrowsed] Record activityID: ", activityID)
        self.ActivityExtraInfos[activityID] = extraInfo
      else
        logerror("[ActivityBrowsed] Record activityID error! activityID: ", activityID)
      end
    end
    self._currency_infos = res.currency_infos
    self:UpdateServerActivityCurrency(res.currency_infos)
    self:InitActivityItemUnlockPaths()
    self:PullSpecialActivityInfos()
    self:ProcessForecastTimers(res.preview_infos)
    self._tLastActivityInfoUpdate = os.clock()
    self.Events.evtActivityInfoUpdate:Invoke()
    self.Events.evtActivityUpdateRedDot:Invoke()
    if optCallback then
      optCallback(true)
    end
  end

  activityIDs = setdefault(activityIDs, {})
  isPart = setdefault(isPart, false)
  loginfo(string.format("[ActivityServer] _CSActivityGetReq, activityIDs: %s, isPart: %s", tostring(#activityIDs), tostring(isPart)))
  if not bForced then
    local CheckInitActivityCooldown = self:CreateCooldownChecker(5)
    if not CheckInitActivityCooldown() then
      return
    end
  end
  local Req = pb.CSActivityGetReq:New()
  Req.activity_ids = activityIDs
  Req.is_part = isPart
  Req:Request(OnCSActivityGetRes, {bNeedResendAfterReconnected = true})
end

-- Original source @ActivityServer.lua, lines 857-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetSubscribeEventIds]
ActivityServer.GetSubscribeEventIds = function(self)
  local list = {}
  for key, act in pairs(self.AllActivityInfos or {}) do
    if act and act.actv_type == ActivityType.ActivityTypeSubscription and act.info3 then
      table.insert(list, act.info3)
    end
  end
  return list
end

-- Original source @ActivityServer.lua, lines 869-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityItemUnlockPaths]
ActivityServer.InitActivityItemUnlockPaths = function(self)
  Server.ItemUnlockPathServer:RemoveItemUnlockPathsByGroup(self.serverName)
  for _, propJumpInfo in ipairs(self.PropJumpInfos or {}) do
    local propID = propJumpInfo.prop_id
    local jumpPair = propJumpInfo.jump_pair
    local activityID, activityType, activityName, jumpID, armedForceMode
    if jumpPair and jumpPair[1] then
      local jumpInfo = jumpPair[1]
      activityID = jumpInfo.activity_id
      jumpID = jumpInfo.jump_id
      if activityID then
        local activityInfo = self.AllActivityInfos[activityID]
        if activityInfo then
          activityType = activityInfo.actv_type
          activityName = activityInfo.name
          armedForceMode = EActGameMode.MP
          Server.ItemUnlockPathServer:AddItemUnlockPathInfo(self.serverName, armedForceMode, EItemUnlockSources.Activity, propID, jumpID, {
            activityID = activityID,
            activityType = activityType,
            activityName = activityName
          })
        end
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 909-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitAllRelatedTable]
ActivityServer.InitAllRelatedTable = function(self)
  self:InitRelatedActTable()
  self:InitRelatedAct2Table()
  self:InitRelatedBannerTable()
end

-- Original source @ActivityServer.lua, lines 916-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitRelatedActTable]
ActivityServer.InitRelatedActTable = function(self)
  self.AllActivityInfosWithMode = {
    {},
    {}
  }
  for actv_id, activityInfo in pairs(self.AllActivityInfos) do
    if self.AllActivityInfosWithMode[activityInfo.mode_tag] == nil then
      for mode_tag, _ in ipairs(self.AllActivityInfosWithMode) do
        self.AllActivityInfosWithMode[mode_tag][actv_id] = activityInfo
      end
    else
      self.AllActivityInfosWithMode[activityInfo.mode_tag][actv_id] = activityInfo
    end
  end
end

-- Original source @ActivityServer.lua, lines 929-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitRelatedAct2Table]
ActivityServer.InitRelatedAct2Table = function(self)
  self.ActivityInfosByGroupWithMode = {
    {},
    {}
  }
  for groupID, activityList in pairs(self.ActivityInfosByGroup) do
    for i, activityInfo in ipairs(activityList) do
      if self.ActivityInfosByGroupWithMode[activityInfo.mode_tag] == nil then
        for mode_tag, _ in ipairs(self.ActivityInfosByGroupWithMode) do
          if self.ActivityInfosByGroupWithMode[mode_tag][groupID] == nil then
            self.ActivityInfosByGroupWithMode[mode_tag][groupID] = {}
          end
          table.insert(self.ActivityInfosByGroupWithMode[mode_tag][groupID], activityInfo)
        end
      else
        if self.ActivityInfosByGroupWithMode[activityInfo.mode_tag][groupID] == nil then
          self.ActivityInfosByGroupWithMode[activityInfo.mode_tag][groupID] = {}
        end
        table.insert(self.ActivityInfosByGroupWithMode[activityInfo.mode_tag][groupID], activityInfo)
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 951-970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitRelatedBannerTable]
ActivityServer.InitRelatedBannerTable = function(self)
  self.BannerFilterInfosByIDWithMode = {
    {},
    {}
  }
  for id, bannerList in pairs(self.BannerFilterInfosByID) do
    for i, bannerInfo in ipairs(bannerList) do
      if self.BannerFilterInfosByIDWithMode[bannerInfo.mode_tag] == nil then
        for mode_tag, _ in ipairs(self.BannerFilterInfosByIDWithMode) do
          if self.BannerFilterInfosByIDWithMode[mode_tag][id] == nil then
            self.BannerFilterInfosByIDWithMode[mode_tag][id] = {}
          end
          table.insert(self.BannerFilterInfosByIDWithMode[mode_tag][id], bannerInfo)
        end
      else
        if self.BannerFilterInfosByIDWithMode[bannerInfo.mode_tag][id] == nil then
          self.BannerFilterInfosByIDWithMode[bannerInfo.mode_tag][id] = {}
        end
        table.insert(self.BannerFilterInfosByIDWithMode[bannerInfo.mode_tag][id], bannerInfo)
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 973-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateRelatedActTableByID]
ActivityServer.UpdateRelatedActTableByID = function(self, actv_id)
  local mode = self:CheckIsInMode()
  local activityInfo = self.AllActivityInfos[actv_id]
  local groupID = self:GetGroupIDByActivityID(actv_id)
  if self.AllActivityInfosWithMode[mode] then
    self.AllActivityInfosWithMode[mode][actv_id] = activityInfo
  end
  local groupTable = self.ActivityInfosByGroupWithMode[mode] and self.ActivityInfosByGroupWithMode[mode][groupID]
  if groupTable then
    for index, value in ipairs(groupTable) do
      if value.actv_id == actv_id then
        groupTable[index] = activityInfo
        break
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 994-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:PullSpecialActivityInfos]
ActivityServer.PullSpecialActivityInfos = function(self)
  self:_PullTheSpringFestival()
  self:_PullMPCommanderRank()
end

-- Original source @ActivityServer.lua, lines 1001-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckActivityExistsByID]
ActivityServer.CheckActivityExistsByID = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if activityInfo then
    return true
  end
  return false
end

-- Original source @ActivityServer.lua, lines 1011-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetBannerInfosByID]
ActivityServer.GetBannerInfosByID = function(self, ID)
  if self.BannerInfosByID == nil or not next(self.BannerInfosByID) then
    logwarning("[ActivityServer] GetBannerInfosByID BannerInfosByID is nil or {}.")
    return nil
  end
  return self.BannerInfosByID[ID]
end

-- Original source @ActivityServer.lua, lines 1022-1031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetFilterBannerInfosByID]
ActivityServer.GetFilterBannerInfosByID = function(self, ID)
  local bannerListByID = self:CheckFilterStatus() and self.BannerFilterInfosByIDWithMode[self:CheckIsInMode()] or self.BannerFilterInfosByID
  local bannerInfos = bannerListByID[ID]
  if bannerListByID == nil or bannerInfos == nil then
    logwarning("[ActivityServer] GetFilterBannerInfosByID BannerFilterInfosByID is nil or {}. ID = ", ID)
    return nil
  end
  return bannerInfos
end

-- Original source @ActivityServer.lua, lines 1035-1058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityGroups]
ActivityServer.GetActivityGroups = function(self)
  local activityInfosByGroup = self:CheckFilterStatus() and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  if activityInfosByGroup == nil then
    logwarning("[ActivityServer] GetActivityGroups ActivityInfosByGroup is nil.")
    return nil
  end
  local activityGroups = {}
  for key, val in pairs(activityInfosByGroup) do
    if 0 < key then
      table.insert(activityGroups, key)
    end
  end
  activityGroups = table.unique(activityGroups, true)
  table.sort(activityGroups, function(a, b)
    return a < b
  end)
  return activityGroups
end

-- Original source @ActivityServer.lua, lines 1063-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityInfosByGroupID]
ActivityServer.GetActivityInfosByGroupID = function(self, groupID)
  local activityInfosByGroup = self:CheckFilterStatus() and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  if activityInfosByGroup == nil then
    logwarning("[ActivityServer] GetActivityInfosByGroupID ActivityInfosByGroup is nil.")
    return nil
  end
  return activityInfosByGroup[groupID]
end

-- Original source @ActivityServer.lua, lines 1076-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityIDsByGroupID]
ActivityServer.GetActivityIDsByGroupID = function(self, groupID, bActiveGlobal)
  local activityInfosByGroup = self:CheckFilterStatus(bActiveGlobal) and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  if activityInfosByGroup == nil then
    logwarning("[ActivityServer] GetActivityIDsByGroupID ActivityInfosByGroup is nil.")
    return nil
  end
  local activityIDs = {}
  local finishedActivityIDs = {}
  for key, activityInfos in pairs(activityInfosByGroup) do
    if key == groupID then
      for activityID, activityInfo in ipairs(activityInfos) do
        local bFinish = self:IsActivityCompleted(activityID)
        if bFinish then
          table.insert(finishedActivityIDs, activityInfo.actv_id)
        else
          table.insert(activityIDs, activityInfo.actv_id)
        end
      end
    end
  end
  for _, id in ipairs(finishedActivityIDs) do
    table.insert(activityIDs, id)
  end
  return activityIDs
end

-- Original source @ActivityServer.lua, lines 1105-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTabByActvType]
ActivityServer.GetTabByActvType = function(self, actv_type, bActiveGlobal)
  if actv_type == nil then
    return
  end
  local activityInfosByGroup = self:CheckFilterStatus(bActiveGlobal) and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  for group_id, infos in pairs(activityInfosByGroup or {}) do
    for index, info in ipairs(infos or {}) do
      if info.actv_type == actv_type then
        return group_id, index
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 1122-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityInfoByActivityID]
ActivityServer.GetActivityInfoByActivityID = function(self, activityID)
  local activityList = self:CheckFilterStatus() and self.AllActivityInfosWithMode[self:CheckIsInMode()] or self.AllActivityInfos
  local activityInfo = activityList[activityID]
  if activityInfo == nil then
    logwarning("[ActivityServer] GetActivityInfoByActivityID failed, activityID:", activityID)
  end
  return activityInfo
end

-- Original source @ActivityServer.lua, lines 1131-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityInfoByPandoraAppID]
ActivityServer.GetActivityInfoByPandoraAppID = function(self, appID)
  local activityID = self.PandoraToActivityIDMap[appID]
  if not activityID then
    return
  end
  local activityInfo = self.AllActivityInfos[activityID]
  return activityInfo
end

-- Original source @ActivityServer.lua, lines 1142-1145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityInfoByActivityIDAndTag]
ActivityServer.GetActivityInfoByActivityIDAndTag = function(self, activityID, activityTag)
  return self:GetActivityInfoByActivityID(activityID)
end

-- Original source @ActivityServer.lua, lines 1150-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTypeByActivityID]
ActivityServer.GetActivityTypeByActivityID = function(self, activityID)
  local activityList = self:CheckFilterStatus() and self.AllActivityInfosWithMode[self:CheckIsInMode()] or self.AllActivityInfos
  local activityInfo = activityList[activityID]
  if activityInfo == nil then
    logwarning("[ActivityServer] GetActivityTypeByActivityID failed, activityID:", activityID)
  else
    return activityInfo.actv_type
  end
  return ActivityType.ActivityTypeUnknown
end

-- Original source @ActivityServer.lua, lines 1165-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetGroupIDByActivityID]
ActivityServer.GetGroupIDByActivityID = function(self, activityID)
  local activityList = self:CheckFilterStatus() and self.AllActivityInfosWithMode[self:CheckIsInMode()] or self.AllActivityInfos
  local activityInfo = activityList[activityID]
  if activityInfo == nil then
    logwarning("[ActivityServer] GetGroupIDByActivityID failed, activityID:", activityID)
  else
    return activityInfo.tab_belonging
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1180-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTabByActivityID]
ActivityServer.GetActivityTabByActivityID = function(self, activityID, bActiveGlobal)
  local activityList = self:CheckFilterStatus(bActiveGlobal) and self.AllActivityInfosWithMode[self:CheckIsInMode()] or self.AllActivityInfos
  local activityInfo = activityList[activityID]
  local groupID
  if activityInfo ~= nil then
    groupID = activityInfo.tab_belonging
  end
  local activityIDs = {}
  local activityInfosByGroup = self:CheckFilterStatus(bActiveGlobal) and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  for key, activityinfos in pairs(activityInfosByGroup) do
    if key == groupID then
      for key, activity in ipairs(activityinfos) do
        table.insert(activityIDs, activity.actv_id)
      end
    end
  end
  local index
  for key, activityid in ipairs(activityIDs) do
    if activityid == activityID then
      index = key
    end
  end
  return groupID, activityID
end

-- Original source @ActivityServer.lua, lines 1208-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTabNumByActivityID]
ActivityServer.GetActivityTabNumByActivityID = function(self, activityID)
  local activityInfosByGroup = self:CheckFilterStatus() and self.ActivityInfosByGroupWithMode[self:CheckIsInMode()] or self.ActivityInfosByGroup
  local groupID = self:GetGroupIDByActivityID(activityID)
  if groupID and activityInfosByGroup[groupID] then
    return #activityInfosByGroup[groupID]
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1220-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTrackingState]
ActivityServer.GetActivityTrackingState = function(self, activityID)
  local activityList = self:CheckFilterStatus() and self.AllActivityInfosWithMode[self:CheckIsInMode()] or self.AllActivityInfos
  local activityInfo = activityList[activityID]
  if activityInfo ~= nil then
    return activityInfo.is_tracking
  end
  return false
end

-- Original source @ActivityServer.lua, lines 1233-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetPlayerInfo]
ActivityServer.GetPlayerInfo = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.player_info
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1245-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTaskInfosByActivityID]
ActivityServer.GetTaskInfosByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.task_info
  end
  logwarning("[ActivityServer] GetTaskInfosByActivityID is nil. activityID:" .. activityID)
  return nil
end

-- Original source @ActivityServer.lua, lines 1258-1266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetJumpTaskInfosByActivityID]
ActivityServer.GetJumpTaskInfosByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo and activityInfo.jump_to_config then
    return activityInfo.jump_to_config
  end
  logwarning("[ActivityServer] GetJumpTaskInfosByActivityID is nil. activityID:" .. activityID)
  return nil
end

-- Original source @ActivityServer.lua, lines 1271-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetRefreshTimeByActivityID]
ActivityServer.GetRefreshTimeByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.next_refresh_time
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1283-1290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetStartDateByActivityID]
ActivityServer.GetStartDateByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.start_date
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1295-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetEndDateByActivityID]
ActivityServer.GetEndDateByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.end_date
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1308-1319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTaskInfo]
ActivityServer.GetTaskInfo = function(self, activityID, taskID)
  local taskInfos = self:GetTaskInfosByActivityID(activityID)
  if taskInfos then
    for _, taskInfo in ipairs(taskInfos) do
      if taskInfo.taskID == taskID then
        return taskInfo
      end
    end
  end
  logwarning("[ActivityServer] GetTaskInfo is nil. TaskID:" .. taskID)
  return nil
end

-- Original source @ActivityServer.lua, lines 1324-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetMilestonesReward]
ActivityServer.GetMilestonesReward = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.milestone_award
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1334-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetMilestonesRewardByIDAndTag]
ActivityServer.GetMilestonesRewardByIDAndTag = function(self, activityID, activityTag)
  return self:GetMilestonesReward(activityID)
end

-- Original source @ActivityServer.lua, lines 1341-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetRecruitsMilestonesTask]
ActivityServer.GetRecruitsMilestonesTask = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    if activityInfo.actv_type == ActivityType.ActivityTypeRecruitGrowthMilestone then
      return activityInfo.recruit_ms_tasks
    elseif activityInfo.actv_type == ActivityType.ActivityTypeRecruitNewMilestone then
      return activityInfo.task_info
    end
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1358-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityInfosByType]
ActivityServer.GetActivityInfosByType = function(self, activityType)
  local activityList = {}
  for _, activityInfo in pairs(self.AllActivityInfos) do
    if activityInfo.actv_type == activityType then
      table.insert(activityList, activityInfo)
    end
  end
  return activityList
end

-- Original source @ActivityServer.lua, lines 1372-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityBrowseReddotByActivityID]
ActivityServer.GetActivityBrowseReddotByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.listing_tips
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 1382-1393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_UpdateLocalCurrenNum]
ActivityServer.UpdateLocalCurrenNum = function(self, currencyID, currencyNum)
  if currencyID == nil or currencyNum == nil then
    return
  end
  local updateActIdList = self._currencyHashMap[currencyID]
  if updateActIdList then
    for _, activityID in pairs(updateActIdList) do
      self.AllActivityInfos[activityID].currency_num = currencyNum
      self.Events.evtActivityTaskCurrencyChange:Invoke(currencyID, currencyNum)
    end
  end
end

-- Original source @ActivityServer.lua, lines 1395-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateLocalCurrenNumByCycle]
ActivityServer.UpdateLocalCurrenNumByCycle = function(self, activityList)
  for _, activityInfo in pairs(activityList or {}) do
    if activityInfo.currency_id ~= 0 then
      self:_UpdateLocalCurrenNum(activityInfo.currency_id, activityInfo.currency_num)
    end
  end
end

-- Original source @ActivityServer.lua, lines 1404-1414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_UpdateServerCurrenNum]
ActivityServer.UpdateServerCurrenNum = function(self, currency_id, currency_num)
  if currency_id == nil or currency_num == nil then
    return
  end
  if self._currenMap == nil then
    self._currenMap = {}
  end
  self._currenMap[currency_id] = currency_num
  self:_RefreshCurrencyNum(currency_id, currency_num)
end

-- Original source @ActivityServer.lua, lines 1417-1419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetCurrenNum]
ActivityServer.GetCurrenNum = function(self, currency_id)
  return self._currenMap and self._currenMap[currency_id]
end

-- Original source @ActivityServer.lua, lines 1424-1429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateLocalActivityCurrency]
ActivityServer.UpdateLocalActivityCurrency = function(self, activityList)
  self:UpdateLocalCurrenNumByCycle(activityList)
  self:SendLogisticsCurrencyNum()
end

-- Original source @ActivityServer.lua, lines 1432-1478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetCurrencyColumn]
ActivityServer.GetCurrencyColumn = function(self, currencyId)
  local list = {}
  if self.AllActivityInfos == nil then
    return list
  end
  for index, info in ipairs(self._currency_infos or {}) do
    local actId = info.use_activity_info and info.use_activity_info.activity_id
    if actId and self.AllActivityInfos[actId] then
      local child = {}
      for _, act in ipairs(info.get_activity_infos or {}) do
        if act.activity_id then
          local activity = self.AllActivityInfos[act.activity_id]
          if activity then
            local time = activity.end_date
            local isEnd = true
            if type(time) == "number" then
              isEnd = time <= Facade.ClockManager:GetServerTimestamp()
            end
            time = activity.start_date
            if type(time) == "number" and time <= Facade.ClockManager:GetServerTimestamp() and not isEnd then
              table.insert(child, act)
            end
          end
        end
      end
      table.insert(list, {
        list = child,
        id = info.id,
        num = info.num,
        desc = info.use_activity_info.desc,
        act_id = info.use_activity_info.activity_id,
        jump_id = info.use_activity_info.jump_id
      })
    end
  end
  if currencyId then
    for index, value in ipairs(list or {}) do
      if value.id == currencyId then
        return value
      end
    end
    return nil
  end
  return list
end

-- Original source @ActivityServer.lua, lines 1481-1489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateServerActivityCurrency]
ActivityServer.UpdateServerActivityCurrency = function(self, currencyList)
  for _, value in pairs(currencyList or {}) do
    self:_UpdateServerCurrenNum(value.id, value.num)
  end
  local itemId = ECurrencyItemId.CooperateVoucher
  local num = self:_GetCollectionItemNum(itemId)
  self:_UpdateServerCurrenNum(itemId, num)
end

-- Original source @ActivityServer.lua, lines 1494-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateServerActivityInfoList]
ActivityServer.UpdateServerActivityInfoList = function(self, actv_infos, currency_infos)
  for _, activityInfo in pairs(actv_infos or {}) do
    local actID = activityInfo.actv_id
    local groupID = activityInfo.tab_belonging
    if self.AllActivityInfos[actID] then
      activityInfo = self:HandleActivityLocalizeText(activityInfo)
      self:SortTaskByState(activityInfo.task_info, activityInfo.actv_type)
      self.AllActivityInfos[actID] = activityInfo
      self.Events.evtActivityUpdateRedDot:Invoke({activityInfo})
      if self.ActivityInfosByGroup[groupID] then
        for index, value in ipairs(self.ActivityInfosByGroup[groupID]) do
          if value.actv_id == actID then
            self.ActivityInfosByGroup[groupID][index] = activityInfo
            break
          end
        end
      end
      self:UpdateRelatedActTableByID(actID)
    end
  end
  self:UpdateServerActivityCurrency(currency_infos)
end

-- Original source @ActivityServer.lua, lines 1523-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:Calculateprogress]
ActivityServer.Calculateprogress = function(self, task1)
  if task1 and 1 < #task1 and task1[1].objectives and 1 <= #task1[1].objectives then
    for index, value in ipairs(task1) do
      if value.objectives and 1 <= #value.objectives then
        if value.objectives[1].progress_max ~= 0 then
          value.objectives[1].num = value.objectives[1].progress / value.objectives[1].progress_max
        else
          value.objectives[1].num = 0
        end
        if value.state == 4 then
          value.objectives[1].num = -1
        end
      end
    end
  end
  return task1
end

-- Original source @ActivityServer.lua, lines 1546-1582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SortTaskByState]
ActivityServer.SortTaskByState = function(self, taskList, activityType)
  if not taskList or not next(taskList) then
    return
  end
  if activityType then
    for _, type in ipairs(self._sortShieldList) do
      if type == activityType then
        return
      end
    end
  end
  for i = 2, #taskList do
    local key = taskList[i]
    local j = i - 1
    while 0 < j do
      local bSwap = false
      if taskList[j].state == ActivityTaskState.ActivityTaskStateRewarded and key.state ~= ActivityTaskState.ActivityTaskStateRewarded then
        bSwap = true
      elseif taskList[j].state ~= ActivityTaskState.ActivityTaskStateCompleted and key.state == ActivityTaskState.ActivityTaskStateCompleted then
        bSwap = true
      elseif taskList[j].state == key.state and key.weight and taskList[j].weight < key.weight then
        bSwap = true
      end
      if bSwap then
        taskList[j + 1] = taskList[j]
        j = j - 1
      else
        break
      end
    end
    taskList[j + 1] = key
  end
end

-- Original source @ActivityServer.lua, lines 1585-1606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOneClickRewardClaimReq]
ActivityServer.SendOneClickRewardClaimReq = function(self, activityID, taskLine, fCallback)
  local function OnCSActivityResponse(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.actv_infos)
      
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID, nil)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendOneClickRewardClaimReq failed. res.result: %s activityID: %s, taskLine: %s", res.result, activityID, taskLine))
    end
    if fCallback then
      fCallback(res)
    end
  end

  taskLine = setdefault(taskLine, 0)
  local Req = pb.CSActivityOneClickRewardClaimReq:New()
  Req.actv_id = activityID
  Req.task_line = taskLine
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityResponse)
end

-- Original source @ActivityServer.lua, lines 1609-1626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendDailyTaskRefreshReq]
ActivityServer.SendDailyTaskRefreshReq = function(self, activityID, taskId)
  local function OnCSActivityResponse(res)
    if res.result == 0 then
      res.actv_info = self:HandleActivityLocalizeText(res.actv_info)
      
      self.AllActivityInfos[activityID].task_info = res.actv_info.task_info
      self.AllActivityInfos[activityID].available_refresh_times = res.actv_info.available_refresh_times
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      logPb(string.format("SendDailyTaskRefreshReq failed. res.result: %s activityID: %s, taskId: %s", res.result, activityID, taskId))
      return
    end
  end

  local Req = pb.CSActivityRefreshDailyActivityReq:New()
  Req.actv_id = activityID
  Req.task_id = taskId
  Req:Request(OnCSActivityResponse)
end

-- Original source @ActivityServer.lua, lines 1629-1653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityTaskReceiveAwardReq]
ActivityServer.SendActivityTaskReceiveAwardReq = function(self, activityID, taskId, fCallback)
  local function OnCSActivityResponse(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.actv_infos)
      
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID, taskId)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityTaskReceiveAwardReq failed. res.result: %s activityID: %s, taskId: %s", res.result, activityID, taskId))
    end
    if fCallback then
      fCallback(res)
    end
  end

  local Req = pb.CSActivityTaskReceiveAwardReq:New()
  Req.tasks = {}
  local task = pb.CSActivityTask:New()
  task.actv_id = activityID
  task.task_id = taskId
  table.insert(Req.tasks, task)
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityResponse)
end

-- Original source @ActivityServer.lua, lines 1656-1672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityInstallPropReq]
ActivityServer.SendActivityInstallPropReq = function(self, activityID, props, del_props)
  local function OnInstallFunc(res)
    if res.result == 0 then
      if res.moss_construct_info and self.AllActivityInfos and self.AllActivityInfos[activityID] then
        self.AllActivityInfos[activityID].moss_construct_info = res.moss_construct_info
      end
      self.Events.evtHardwareInfoUpdate:Invoke(activityID)
    end
  end

  local req = pb.CSActivityInstallPropReq:New()
  if req and activityID and props and del_props then
    req.activity_id = activityID
    req.props = props
    req.del_props = del_props
    req:Request(OnInstallFunc)
  end
end

-- Original source @ActivityServer.lua, lines 1675-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendReceiveMSAwardReq]
ActivityServer.SendReceiveMSAwardReq = function(self, activityID)
  local function OnMSAwardReqFunc(res)
    if res.result == 0 and res.activity_info then
      self:UpdateLocalActivityCurrency()
      
      local change = {}
      local info = self:GetActivityInfoByActivityID(activityID or 0)
      if info then
        for index, value in ipairs(info.milestone_award or {}) do
          if value.prop and value.prop[1] and value.prop[1].received == false then
            change[index] = true
          end
        end
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID, change)
    end
  end

  if activityID == nil then
    return
  end
  local req
  if self:GetActivityTypeByActivityID(activityID) == ActivityType.ActivityTypeConstructMoss then
    req = pb.CSActivityMossReceiveMSAwardReq:New()
  else
    req = pb.CSActivityRelinkReceiveMSAwardReq:New()
  end
  if req then
    req.activity_id = activityID
    req:Request(OnMSAwardReqFunc)
  end
end

-- Original source @ActivityServer.lua, lines 1713-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityAnimationUpdateReq]
ActivityServer.SendActivityAnimationUpdateReq = function(self, activityID)
  local function OnAnimationUpdateFunc(res)
    if res.result == 0 then
      if res.moss_construct_info and self.AllActivityInfos and self.AllActivityInfos[activityID] then
        self.AllActivityInfos[activityID].moss_construct_info = res.moss_construct_info
      end
      self.Events.evtActivityTaskChange:Invoke(activityID)
    end
  end

  local req = pb.CSActivityAnimationUpdateReq:New()
  if req and activityID then
    req.activity_id = activityID
    req:Request(OnAnimationUpdateFunc)
  end
end

-- Original source @ActivityServer.lua, lines 1730-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetDrawData]
ActivityServer.GetDrawData = function(self, activityID)
  local info = self:GetActivityInfoByActivityID(activityID or 0)
  if info then
    local txt = info.details
    if info.info3 and 0 < string.len(info.info3) then
      txt = info.info3
    end
    local data = {
      desc = info.desc,
      details = txt
    }
    return data
  end
end

-- Original source @ActivityServer.lua, lines 1747-1752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_RefreshCurrencyNum]
ActivityServer.RefreshCurrencyNum = function(self, itemId, num)
  if itemId and num then
    Server.CurrencyServer:RefreshCurrencyNum(itemId, num, num)
  end
end

-- Original source @ActivityServer.lua, lines 1755-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_GetCollectionItemNum]
ActivityServer.GetCollectionItemNum = function(self, itemId)
  local itemData = Server.CollectionServer:GetCollectionItemById(itemId)
  if itemData then
    return itemData.num
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 1764-1783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendLogisticsCurrencyNum]
ActivityServer.SendLogisticsCurrencyNum = function(self, activityID)
  local function OnCurrencyFunc(res)
    if res.result == 0 then
      for index, info in pairs(self.AllActivityInfos or {}) do
        if info and info.currency_id == res.currency_id then
          info.currency_num = res.currency_num
        end
      end
      self:UpdateServerActivityCurrency()
      self:UpdateServerActivityCurrency({
        {
          id = res.currency_id,
          num = res.currency_num
        }
      })
    end
  end

  local req = pb.CSActivityGetCurrencyReq:New()
  if req and activityID then
    req.activity_id = activityID
    req:Request(OnCurrencyFunc)
  end
end

-- Original source @ActivityServer.lua, lines 1786-1791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetLotteryPoolId]
ActivityServer.GetLotteryPoolId = function(self, activityID)
  local info = self:GetActivityInfoByActivityID(activityID or 0)
  if info and info.lottery_info then
    return info.lottery_info.LotteryPoolId
  end
end

-- Original source @ActivityServer.lua, lines 1794-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetLotteryVoucherId]
ActivityServer.GetLotteryVoucherId = function(self, activityID)
  local info = self:GetActivityInfoByActivityID(activityID or 0)
  if info and info.lottery_info then
    return info.lottery_info.lottery_item_id or 0
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 1803-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetVoucherEndTime]
ActivityServer.GetVoucherEndTime = function(self)
  for key, info in pairs(self.AllActivityInfos or {}) do
    if info and info.actv_type == ActivityType.ActivityTypeLotteryTemplate and info.lottery_info then
      return info.lottery_info.currency_effective_day or 0
    end
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 1815-1829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetLogisticsInfo]
ActivityServer.GetLogisticsInfo = function(self, currencyId)
  local actv_type = ActivityType.ActivityTypeLotteryTemplate
  if currencyId == ECurrencyItemId.CooperateVoucher then
    actv_type = ActivityType.ActivityLotteryDrawPanel
  end
  for key, info in pairs(self.AllActivityInfos or {}) do
    if info and info.actv_type == actv_type and info.lottery_info then
      return info.lottery_info.get_currency_info_list
    end
  end
end

-- Original source @ActivityServer.lua, lines 1832-1839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetCurrencyNum]
ActivityServer.GetCurrencyNum = function(self, currency_id)
  for index, info in pairs(self.AllActivityInfos or {}) do
    if info and info.currency_id == currency_id then
      return info.currency_num or 0
    end
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 1843-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityReceiveMilestoneAwardReq]
ActivityServer.SendActivityReceiveMilestoneAwardReq = function(self, activityID, itemIndex, fCallback)
  local function OnCSActivityReceiveMilestoneAwardRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.actv_infos)
      
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityMilestoneAward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityReceiveMilestoneAwardReq failed. res.result: %s activityID: %s, itemIndex: %s", res.result, activityID, itemIndex))
    end
    if fCallback then
      fCallback(res)
    end
  end

  local Req = pb.CSActivityReceiveMilestoneAwardReq:New()
  Req.actv_id = activityID
  Req.stages = {itemIndex}
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityReceiveMilestoneAwardRes)
end

-- Original source @ActivityServer.lua, lines 1865-1883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityExchangeMilestoneAwardReq]
ActivityServer.SendActivityExchangeMilestoneAwardReq = function(self, activityID, itemIndex)
  local function OnCSActivityExchangeMilestoneAwardRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency({
        res.actv_info
      })
      self:UpdateServerActivityInfoList({
        res.actv_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityMilestoneAward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityExchangeMilestoneAwardReq failed. res.result: %s activityID: %s, itemIndex: %s", res.result, activityID, itemIndex))
      return
    end
  end

  local Req = pb.CSActivityExchangeMilestoneAwardReq:New()
  Req.actv_id = activityID
  Req.stages = {itemIndex}
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityExchangeMilestoneAwardRes)
end

-- Original source @ActivityServer.lua, lines 1885-1909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityReceiveFinalAwardReq]
ActivityServer.SendActivityReceiveFinalAwardReq = function(self, activityID, type, fCallback)
  local function OnCSActivityReceiveFinalAwardReq(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityMilestoneAward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityReceiveFinalAwardReq failed. res.result: %s activityID: %s, type: %s", res.result, activityID, type))
    end
    if fCallback then
      fCallback(res)
    end
  end

  local Req = pb.CSActivityReceiveFinalAwardReq:New()
  local activityIDs = {}
  table.insert(activityIDs, activityID)
  local newbieTypeList = {}
  table.insert(newbieTypeList, type)
  Req.actv_ids = activityIDs
  Req.newbie_type_list = newbieTypeList
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityReceiveFinalAwardReq)
end

-- Original source @ActivityServer.lua, lines 1913-1933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFilingSeqAwardReq]
ActivityServer.SendFilingSeqAwardReq = function(self, activityID, timeline, seqIdx)
  local function OnCSActivityReceiveSequenceAwardReq(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList(res.activity_infos)
      
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtFilingOnSequenceItemReceived:Invoke(timeline, seqIdx)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityReceiveSequenceAwardReq:New()
  Req.activity_id = activityID
  Req.task_line = timeline
  Req.sequence_order = seqIdx
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityReceiveSequenceAwardReq)
end

-- Original source @ActivityServer.lua, lines 1936-1950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFilingFirstOpenReq]
ActivityServer.SendFilingFirstOpenReq = function(self, activityID)
  local function OnCSActivityArchiveFirstOpenReq(res)
    if res.result == 0 then
      self.AllActivityInfos[activityID].archive_info.is_first = false
      
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityArchiveFirstOpenReq:New()
  Req.activity_id = activityID
  Req:Request(OnCSActivityArchiveFirstOpenReq)
end

-- Original source @ActivityServer.lua, lines 1953-1975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFilingAudioFinishReq]
ActivityServer.SendFilingAudioFinishReq = function(self, activityID, timeline, seqIdx, bIsEnd)
  local function OnCSActivityArchiveAudioFinishReq(res)
    if res.result == 0 then
      local tasklines = self.AllActivityInfos[activityID].archive_info.task_line_info_list
      
      for index, value in ipairs(tasklines) do
        if value.task_line == timeline then
          value.last_sequence_order = value.last_sequence_order + 1
        end
      end
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtFilingAudioFinish:Invoke(seqIdx, bIsEnd)
    else
      return
    end
  end

  local Req = pb.CSActivityArchiveAudioFinishReq:New()
  Req.activity_id = activityID
  Req.task_line = timeline
  Req.sequence_order = seqIdx
  Req:Request(OnCSActivityArchiveAudioFinishReq)
end

-- Original source @ActivityServer.lua, lines 1978-2000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFilingSubmitPropsReq]
ActivityServer.SendFilingSubmitPropsReq = function(self, activityID, taskId, prop)
  local function OnCSActivityArchiveFirstOpenReq(res)
    if res.result == 0 then
      local activityInfo = res.actv_info
      
      self.AllActivityInfos[activityInfo.actv_id] = activityInfo
      self.Events.evtActivityUpdateRedDot:Invoke({activityInfo})
      self:UpdateServerActivityInfoList({
        res.actv_info
      })
      self:UpdateLocalActivityCurrency({
        res.actv_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityFilingSubmitProps:Invoke(taskId)
    else
      return
    end
  end

  local Req = pb.CSActivityCollectionSubmitPropsReq:New()
  Req.activity_id = activityID
  Req.task_id = taskId
  Req.props = {}
  table.insert(Req.props, prop)
  Req:Request(OnCSActivityArchiveFirstOpenReq)
end

-- Original source @ActivityServer.lua, lines 2004-2026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendSignAwardReq]
ActivityServer.SendSignAwardReq = function(self, activityID, dayIndex, callback, optType, modeConfig)
  optType = optType or 0

  local function OnSignRes(res)
    if res.result == 0 and res.activity_info then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self.Events.evtActivityUpdateSign:Invoke()
      self.Events.evtSignResArrive:Invoke(res.data_change, res.expand_info)
      loginfo("[ActivityServer] SendSignAwardReq successful.")
      if callback then
        callback(res)
      end
    else
      logPb(string.format("SendSignAwardReq failed. res.result: %s activityID: %s, dayIndex: %s", res.result, activityID, dayIndex))
      return
    end
  end

  local req = pb.CSActivityRecvAttendAwardReq:New()
  req.activity_id = activityID
  req.day_number = dayIndex
  req.type = optType
  req.mode_config = modeConfig
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  req:Request(OnSignRes)
end

-- Original source @ActivityServer.lua, lines 2029-2046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendSignReq]
ActivityServer.SendSignReq = function(self, activityID)
  local function OnSignRes(res)
    if res.result == 0 and res.activity_info then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self:UpdateLocalCurrenNumByCycle({
        res.activity_info
      })
      self.Events.evtActivityUpdateSign:Invoke()
      self.Events.evtSignResArrive:Invoke(res.data_change, res.expand_info)
      loginfo("[ActivityServer] SendSignReq successful.")
    else
      logPb(string.format("SendSignReq failed. res.result: %s activityID: %s", res.result, activityID))
      return
    end
  end

  local req = pb.CSActivityAttendReq:New()
  req.activity_id = activityID
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  req:Request(OnSignRes)
end

-- Original source @ActivityServer.lua, lines 2049-2063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_PullMPCommanderRank]
ActivityServer.PullMPCommanderRank = function(self)
  local activityInfos = self:GetActivityInfosByType(ActivityType.ActivityTypeMPCommander)
  if not activityInfos or next(activityInfos) == nil then
    return
  end
  self.CommanderRankInfos = {}
  self.CommanderSelfRankNo = nil
  for _, activityInfo in ipairs(activityInfos) do
    if activityInfo then
      local rankType = activityInfo.mp_commander_info and activityInfo.mp_commander_info.rank_type
      self:_FetchCommanderRankPages(1, rankType)
      break
    end
  end
end

-- Original source @ActivityServer.lua, lines 2065-2095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_FetchCommanderRankPages]
ActivityServer.FetchCommanderRankPages = function(self, currentPage, rankType)
  local function OnCSRankGetListRes(res)
    if res.result ~= 0 then
      logPb(string.format("_FetchCommanderRankPages failed. res.result: %s", res.result))
      
      return
    end
    if res.self_rank_no then
      self.CommanderSelfRankNo = res.self_rank_no
    end
    if res.list and 0 < #res.list then
      for _, item in ipairs(res.list) do
        table.insert(self.CommanderRankInfos, item)
      end
    end
    if res.page_max and currentPage < res.page_max - 1 then
      self:_FetchCommanderRankPages(currentPage + 1, rankType)
    else
    end
  end

  local req = pb.CSRankGetListReq:New()
  req.rank_data_type = rankType or RankDataType.ACTIVITY_SCORE
  req.page_num = currentPage
  req.page_size = 100
  req:Request(OnCSRankGetListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @ActivityServer.lua, lines 2098-2100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetRankInfos]
ActivityServer.GetRankInfos = function(self)
  return self.CommanderRankInfos
end

-- Original source @ActivityServer.lua, lines 2103-2105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetSelfRankNo]
ActivityServer.GetSelfRankNo = function(self)
  return self.CommanderSelfRankNo
end

-- Original source @ActivityServer.lua, lines 2108-2123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySBCAdjustReq]
ActivityServer.SendActivitySBCAdjustReq = function(self, activityID, newsID, bAuto)
  local function OnCSActivitySBCAdjustRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityRadioAdjustChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivitySBCAdjustReq:New()
  Req.activity_id = activityID
  Req.news_id = newsID
  Req.is_auto = bAuto
  Req:Request(OnCSActivitySBCAdjustRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 2125-2139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySBCChangeRewardReq]
ActivityServer.SendActivitySBCChangeRewardReq = function(self, activityID, rewardIDs)
  local function OnCSActivitySBCChangeRewardRes(res)
    if res.result == 0 then
      self.Events.evtActivityPreselectionUpdate:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivitySBCChangeRewardReq:New()
  Req.activity_id = activityID
  Req.reward_ids = rewardIDs
  Req:Request(OnCSActivitySBCChangeRewardRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 2142-2156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityStarFireChargeTowerReq]
ActivityServer.SendActivityStarFireChargeTowerReq = function(self, activityID, taskID)
  local function OnCSActivityStarFireChargeTowerRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityStarFireChargeTowerReq:New()
  Req.activity_id = activityID
  Req.task_id = taskID
  Req:Request(OnCSActivityStarFireChargeTowerRes)
end

-- Original source @ActivityServer.lua, lines 2159-2166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityPasswordBoxes]
ActivityServer.GetActivityPasswordBoxes = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.password_boxes
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2168-2185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityExchangePasswordReq]
ActivityServer.SendActivityExchangePasswordReq = function(self, index, activityID, boxID, digitIndex)
  local function OnCSActivityExchangeReq(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.actv_info
      })
      self.Events.evtActivityExchangeReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityExchangeChange:Invoke(index, activityID, boxID, digitIndex)
    else
      return
    end
  end

  local Req = pb.CSActivityExchangePasswordReq:New()
  Req.actv_id = activityID
  Req.box_id = boxID
  Req.digit_idx = digitIndex
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityExchangeReq)
end

-- Original source @ActivityServer.lua, lines 2189-2196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityExchangeItem]
ActivityServer.GetActivityExchangeItem = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.exchange_item
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2199-2220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityExchangeReq]
ActivityServer.SendActivityExchangeReq = function(self, activityID, exchangeID)
  local function OnCSActivityExchangeRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.actv_infos)
      
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      self.Events.evtActivityExchangeChange:Invoke(activityID, exchangeID)
      self.Events.evtActivityExchangeReward:Invoke(res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityExchangeReq failed. res.result: %s activityID: %s exchangeID: %s", res.result, activityID, exchangeID))
      return
    end
  end

  local Req = pb.CSActivityExchangeReq:New()
  Req.exchanges = {}
  local exchanges = pb.CSActivityExchange:New()
  exchanges.actv_id = activityID
  exchanges.exchange_id = {exchangeID}
  table.insert(Req.exchanges, exchanges)
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityExchangeRes)
end

-- Original source @ActivityServer.lua, lines 2223-2244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityMPExchangeReq]
ActivityServer.SendActivityMPExchangeReq = function(self, activityID, exchangeID)
  local function OnCSActivityExchangeRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.actv_infos)
      
      self:UpdateServerActivityInfoList(res.actv_infos, res.currency_infos)
      self.Events.evtActivityExchangeChange:Invoke(activityID, exchangeID)
      self.Events.evtActivityMPExchangeReward:Invoke(activityID, res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityMPExchangeReq failed. res.result: %s activityID: %s exchangeID: %s", res.result, activityID, exchangeID))
      return
    end
  end

  local Req = pb.CSActivityExchangeReq:New()
  Req.exchanges = {}
  local exchanges = pb.CSActivityExchange:New()
  exchanges.actv_id = activityID
  exchanges.exchange_id = {exchangeID}
  table.insert(Req.exchanges, exchanges)
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityExchangeRes)
end

-- Original source @ActivityServer.lua, lines 2247-2267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityPropExchangeReq]
ActivityServer.SendActivityPropExchangeReq__L2247_2267 = function(self, activityID, exchangeID, plan_id, time)
  local function OnCSActivityExchangeRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency(res.activity_infos)
      
      self:UpdateServerActivityInfoList(res.activity_infos, res.currency_infos)
      self.Events.evtActivityExchangeChange:Invoke(activityID, exchangeID)
      self.Events.evtActivitySOLExchangeReward:Invoke(activityID, res.data_change, res.expand_info)
    else
      logPb(string.format("SendActivityPropExchangeReq failed. res.result: %s activityID: %s exchangeID: %s", res.result, activityID, exchangeID))
      return
    end
  end

  local Req = pb.CSActivityPropExchangeReq:New()
  Req.activity_id = activityID or 0
  Req.exchange_id = exchangeID or 0
  Req.plan_id = plan_id
  Req.time = time
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  Req:Request(OnCSActivityExchangeRes)
end

-- Original source @ActivityServer.lua, lines 2270-2286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityUnlockExchangeReq]
ActivityServer.SendActivityUnlockExchangeReq = function(self, activityID, exchangeID)
  local function OnCSActivityExchangeRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityUnlockExchangeChange:Invoke(activityID, exchangeID)
    else
      logPb(string.format("SendActivityUnlockExchangeReq failed. res.result: %s activityID: %s exchangeID: %s", res.result, activityID, exchangeID))
      return
    end
  end

  local Req = pb.CSActivityUnlockExchangeReq:New()
  Req.activity_id = activityID or 0
  Req.exchange_id = exchangeID or 0
  Req:Request(OnCSActivityExchangeRes)
end

-- Original source @ActivityServer.lua, lines 2289-2301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendRelinkExchangeReq]
ActivityServer.SendRelinkExchangeReq = function(self, activityID)
  local function OnExchangeRes(res)
    if res.result == 0 and res.activity_infos then
      self:UpdateServerActivityInfoList(res.activity_infos)
      
      self:UpdateLocalActivityCurrency(res.activity_infos)
      self.Events.evtActivityExchangeChange:Invoke(activityID)
      self.Events.evtActivityExchangeReward:Invoke(res.data_change, res.expand_info)
    end
  end

  local Req = pb.CSActivityRelinkExchangeReq:New()
  Req.activity_id = activityID or 0
  Req:Request(OnExchangeRes)
end

-- Original source @ActivityServer.lua, lines 2304-2313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityStarDecryptReq]
ActivityServer.SendActivityStarDecryptReq = function(self, activityID)
  local function OnActivityStarDecryptRes(res)
    self:UpdateServerActivityInfoList({
      res.actv_info
    })
    self:UpdateLocalActivityCurrency({
      res.actv_info
    })
    self.Events.evtActivityStarDecrypt:Invoke(res, activityID)
  end

  local Req = pb.CSActivityStarDecryptReq:New()
  Req.act_id = activityID or 0
  Req:Request(OnActivityStarDecryptRes)
end

-- Original source @ActivityServer.lua, lines 2317-2331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityAnswerReq]
ActivityServer.SendActivityAnswerReq = function(self, activityID, iTaskID, iGoalID, iAnswer)
  local function OnActivityAnswerRes(res)
    if res.result == 0 and res.activity_info then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self.Events.evtActivityAnswerRes:Invoke(res, activityID, iTaskID, iGoalID, iAnswer)
    end
  end

  local Req = pb.CSActivityAnswerReq:New()
  Req.activity_id = activityID or 0
  Req.task_id = iTaskID or 0
  Req.goal_id = iGoalID or 0
  Req.answer = iAnswer or 0
  Req:Request(OnActivityAnswerRes)
end

-- Original source @ActivityServer.lua, lines 2334-2345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityTriggerReq_RoleSurvey]
ActivityServer.SendActivityTriggerReq_RoleSurvey = function(self, activityID)
  local function OnActivityTriggerRes(res)
    if res.result == 0 and res.activity_info then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self.Events.evtActivityTriggerRes:Invoke(activityID, res)
    end
  end

  local Req = pb.CSActivityTriggerReq:New()
  Req.activity_id = activityID or 0
  Req:Request(OnActivityTriggerRes)
end

-- Original source @ActivityServer.lua, lines 2347-2357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivityTriggerReq]
ActivityServer.SendActivityTriggerReq = function(self, activityID)
  local function OnActivityTriggerRes(res)
    if res.result == 0 and res.activity_info then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTriggerRes:Invoke(activityID, res)
    end
  end

  local Req = pb.CSActivityTriggerReq:New()
  Req.activity_id = activityID or 0
  Req:Request(OnActivityTriggerRes)
end

-- Original source @ActivityServer.lua, lines 2360-2379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UnTrackInfo]
ActivityServer.UnTrackInfo = function(self, activityID, trackactivityID, trackSign)
  local function OnCSActivityUnTrackReq(res)
    if res.result == 0 then
      for idx, activityInfo in ipairs(res.actv_infos) do
        self.AllActivityInfos[activityInfo.actv_id].is_tracking = activityInfo.is_tracking
        
        if trackSign then
          self:TrackInfo(trackactivityID)
        end
      end
      self.Events.evtActivityTrackTaskChange:Invoke(activityID)
    else
      logPb(string.format("UnTrackInfo failed. res.result: %s activityID: %s trackactivityID: %s", res.result, activityID, trackactivityID))
      return
    end
  end

  local Req = pb.CSActivityUntrackReq:New()
  Req.actv_id = {activityID}
  Req:Request(OnCSActivityUnTrackReq)
end

-- Original source @ActivityServer.lua, lines 2381-2397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:TrackInfo]
ActivityServer.TrackInfo = function(self, activityID)
  local function OnCSActivityTrackReq(res)
    if res.result == 0 then
      for idx, activityInfo in ipairs(res.actv_infos) do
        self.AllActivityInfos[activityInfo.actv_id].is_tracking = activityInfo.is_tracking
      end
      self.Events.evtActivityTrackTaskChange:Invoke(activityID)
    else
      logPb(string.format("TrackInfo failed. res.result: %s activityID: %s", res.result, activityID))
      return
    end
  end

  local Req = pb.CSActivityTrackReq:New()
  Req.actv_id = {activityID}
  Req:Request(OnCSActivityTrackReq)
end

-- Original source @ActivityServer.lua, lines 2403-2410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityName]
ActivityServer.GetActivityName = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo then
    return activityInfo.name
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2413-2420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityDesc]
ActivityServer.GetActivityDesc = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo then
    return activityInfo.desc
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2423-2425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityMaxTracking]
ActivityServer.GetActivityMaxTracking = function(self)
  return self.max_tracking_num
end

-- Original source @ActivityServer.lua, lines 2428-2435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityNewbieList]
ActivityServer.GetActivityNewbieList = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo then
    return activityInfo.classify_config
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2440-2447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetNewbieInfoByActivityID]
ActivityServer.GetNewbieInfoByActivityID = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if activityInfo ~= nil then
    return activityInfo.newbie_challenge_info
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 2454-2459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityTable]
ActivityServer.InitActivityTable = function(self)
  for activityID, activityRow in pairs(self.Tables.ActivityTable) do
    local activityStruct = ActivityTableStruct:New(activityRow)
    self.AllActivityConfig[activityID] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2464-2466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityConfigByActivityID]
ActivityServer.GetActivityConfigByActivityID = function(self, activityID)
  return self.AllActivityConfig[tostring(activityID)]
end

-- Original source @ActivityServer.lua, lines 2473-2478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityTaskTable]
ActivityServer.InitActivityTaskTable = function(self)
  for taskID, activityTaskRow in pairs(self.Tables.ActivityTaskTable) do
    local activityTaskStruct = ActivityTableTaskStruct:New(activityTaskRow)
    self.AllTaskConfig[taskID] = activityTaskStruct
  end
end

-- Original source @ActivityServer.lua, lines 2483-2485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTaskConfigByTaskID]
ActivityServer.GetTaskConfigByTaskID = function(self, taskID)
  return self.AllTaskConfig[tostring(taskID)]
end

-- Original source @ActivityServer.lua, lines 2492-2497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityConstTable]
ActivityServer.InitActivityConstTable = function(self)
  for activityConstId, activityConstRow in pairs(self.Tables.ActivityConstTable) do
    local activityStruct = ActivityConstStruct:New(activityConstRow)
    self.AllConstConfig[activityConstId] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2500-2505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitNewbieChallengeTable]
ActivityServer.InitNewbieChallengeTable = function(self)
  for activityConstId, activityConstRow in pairs(self.Tables.NewbieChallengeTable) do
    local activityStruct = ActivityChallengeStruct:New(activityConstRow)
    self.AllNewbieChallengeConfig[activityConstId] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2508-2513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityTaskGoalsTable]
ActivityServer.InitActivityTaskGoalsTable = function(self)
  for activityConstId, activityConstRow in pairs(self.Tables.ActivityTaskGoalsTable) do
    local activityStruct = ActivityTaskGoalsStruct:New(activityConstRow)
    self.AllActivityTaskGoalsConfig[activityConstId] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2515-2520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityThemeEventTechTable]
ActivityServer.InitActivityThemeEventTechTable = function(self)
  for Id, Row in pairs(self.Tables.ActivityThemeEventTech) do
    local activityStruct = ActivityThemeEventTechStruct:New(Row)
    self.AllActivityThemeEventTechConfig[Id] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2522-2527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitActivityQuestionTable]
ActivityServer.InitActivityQuestionTable = function(self)
  for Id, Row in pairs(self.Tables.ActivityQuestion) do
    local activityStruct = ActivityQuestionStruct:New(Row)
    self.ActivityQuestionConfig[Row.GoalID] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2529-2534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitTeachingManualTable]
ActivityServer.InitTeachingManualTable = function(self)
  for Id, Row in pairs(self.Tables.ActivityTeachingManual) do
    local activityStruct = ActivityTeachingManualStruct:New(Row)
    self.ActivityTeachingManualConfig[Row.ID] = activityStruct
  end
end

-- Original source @ActivityServer.lua, lines 2536-2558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:InitLocalCustomTable]
ActivityServer.InitLocalCustomTable = function(self)
  self._sortShieldList = {
    [1] = ActivityType.ActivityTypeOrderedTemplate,
    [2] = ActivityType.ActivityTypeKillProducer,
    [3] = ActivityType.ActivityTypeRecruitNewMilestone,
    [4] = ActivityType.ActivityTypeRecruitTraining,
    [5] = ActivityType.ActivityTypeStarFire,
    [6] = ActivityType.ActivityTypeSingleTaskTemplate,
    [7] = ActivityType.ActivityTypeSurveyBoss,
    [8] = ActivityType.ActivityTypeThemeActStar
  }
  self._modeLearningList = {
    [1] = {
      EGameFlowStageType.SafeHouse,
      EGameFlowStageType.ModeHallToSafeHouse,
      EGameFlowStageType.GameToSafeHouse
    },
    [2] = {
      EGameFlowStageType.Lobby
    }
  }
end

-- Original source @ActivityServer.lua, lines 2563-2565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityConstValue]
ActivityServer.GetActivityConstValue = function(self, constID)
  return self.AllConstConfig[tostring(constID)]
end

-- Original source @ActivityServer.lua, lines 2567-2569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTaskTypeValue]
ActivityServer.GetActivityTaskTypeValue = function(self)
  return self.AllNewbieChallengeConfig
end

-- Original source @ActivityServer.lua, lines 2571-2573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetActivityTaskGoalsValue]
ActivityServer.GetActivityTaskGoalsValue = function(self, constID)
  return self.AllActivityTaskGoalsConfig[tostring(constID)]
end

-- Original source @ActivityServer.lua, lines 2580-2591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckIsInMode]
ActivityServer.CheckIsInMode = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  for modeType, modeValues in pairs(self._modeLearningList) do
    for _, value in ipairs(modeValues) do
      if value == gameFlowType then
        return modeType
      end
    end
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 2594-2613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:RefreshActivityInfosByGroup]
ActivityServer.RefreshActivityInfosByGroup = function(self)
  local removeTempIds = {}
  for key, activityInfos in ipairs(self.ActivityInfosByGroup) do
    local removeTempInfos = {}
    for key, activity in ipairs(activityInfos) do
      if Facade.ClockManager:GetLocalTimestamp() > activity.end_date then
        table.insert(removeTempInfos, key)
      end
    end
    for i = #removeTempInfos, 1, -1 do
      table.remove(activityInfos, removeTempInfos[i])
    end
    if next(activityInfos) == nil then
      table.insert(removeTempIds, key)
    end
  end
  for i = #removeTempIds, 1, -1 do
    table.remove(self.ActivityInfosByGroup, removeTempIds[i])
  end
end

-- Original source @ActivityServer.lua, lines 2616-2637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:FilterActivityInfosByModeLearning]
ActivityServer.FilterActivityInfosByModeLearning = function(self, res)
  if res ~= nil and res.result == 0 and res.actv_infos ~= nil then
    if self:CheckIsInMode() == EActGameMode.SOL then
      for i = #res.actv_infos, 1, -1 do
        if res.actv_infos[i].mode_leaning == EActGameMode.MP and res.actv_infos[i].actv_type ~= ActivityType.ActivityTypeDaily then
          table.remove(res.actv_infos, i)
        end
      end
    elseif self:CheckIsInMode() == EActGameMode.MP then
      for i = #res.actv_infos, 1, -1 do
        if res.actv_infos[i].mode_leaning == EActGameMode.SOL and res.actv_infos[i].actv_type ~= ActivityType.ActivityTypeDaily then
          table.remove(res.actv_infos, i)
        end
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 2640-2657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:FilterBannerInfosByModeConfig]
ActivityServer.FilterBannerInfosByModeConfig = function(self, res)
  if res ~= nil and res.result == 0 and res.banners ~= nil then
    if self:CheckIsInMode() == EActGameMode.SOL then
      for i = #res.banners, 1, -1 do
        if res.banners[i].mode_visibility and res.banners[i].mode_visibility == EActGameMode.MP then
          table.remove(res.banners, i)
        end
      end
    elseif self:CheckIsInMode() == EActGameMode.MP then
      for i = #res.banners, 1, -1 do
        if res.banners[i].mode_visibility and res.banners[i].mode_visibility == EActGameMode.SOL then
          table.remove(res.banners, i)
        end
      end
    end
  end
end

-- Original source @ActivityServer.lua, lines 2661-2665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckFilterStatus]
ActivityServer.CheckFilterStatus = function(self, bActiveGlobal)
  return false
end

-- Original source @ActivityServer.lua, lines 2669-2679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetFilterActByModeTag]
ActivityServer.GetFilterActByModeTag = function(self)
  local actList = {}
  deepcopy(actList, self.AllActivityInfos)
  for key, value in pairs(actList) do
    if value.mode_tag == self:CheckIsInMode() then
      actList[key] = nil
      break
    end
  end
  return actList
end

-- Original source @ActivityServer.lua, lines 2681-2693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetFilterAct2ByModeTag]
ActivityServer.GetFilterAct2ByModeTag = function(self)
  local actListByGroup = {}
  deepcopy(actListByGroup, self.ActivityInfosByGroup)
  for groupID, actList in pairs(actListByGroup) do
    for key, value in pairs(actList) do
      if value.mode_tag == self:CheckIsInMode() then
        actListByGroup[groupID][key] = nil
        break
      end
    end
  end
  return actListByGroup
end

-- Original source @ActivityServer.lua, lines 2696-2708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetFilterBannerByModeTag]
ActivityServer.GetFilterBannerByModeTag = function(self)
  local bannerListByID = {}
  deepcopy(bannerListByID, self.BannerFilterInfosByID)
  for id, bannerList in pairs(bannerListByID) do
    for key, value in pairs(bannerList) do
      if value.mode_tag == self:CheckIsInMode() then
        bannerListByID[id][key] = nil
        break
      end
    end
  end
  return bannerListByID
end

-- Original source @ActivityServer.lua, lines 2716-3524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotState]
ActivityServer.GetReddotState = function(self, activityID)
  local function handleTask(activityID)
    return self:GetReddotStateByTask(activityID)
  end

  local function handleTaskAndExchange(activityID, activityInfo)
    return self:GetReddotStateByTaskAndExchange(activityID, activityInfo)
  end

  local function handleWeaponDelivery(activityID, activityInfo)
    if self:GetReddotStateByTaskAndExchange(activityID, activityInfo) then
      return true
    end
    return self:GetReddotStateByMPWeaponApply(activityInfo)
  end

  local function handleMilestone(activityID, activityInfo)
    if self:GetReddotStateByTask(activityID) then
      return true
    end
    return self:GetReddotStateByMilestone(activityID, activityInfo.currency_num)
  end

  local function handleFinalAward(activityID, activityInfo)
    return self:GetReddotStateByFinalAward(activityID, activityInfo.final_award, activityInfo.final_award_received)
  end

  local function handleRecruitTraining(activityID)
    if self:GetReddotStateByTask(activityID) then
      return true
    end
    return self:GetReddotStateByNovFinalAward(activityID)
  end

  local function handleAttend(activityID, activityInfo)
    if activityInfo.attend_info then
      local attendInfo = activityInfo.attend_info
      for _, value in ipairs(attendInfo.states) do
        if value.state == 1 then
          return true
        end
      end
    end
    return false
  end

  local function handleAttendNew(activityID, activityInfo)
    if not activityInfo.attend_info then
      return false
    end
    local attendInfo = activityInfo.attend_info
    if not attendInfo.states then
      return false
    end
    local attendTimes = attendInfo.attend_times or 0
    for _, dayState in ipairs(attendInfo.states) do
      if dayState.day and attendTimes >= dayState.day and dayState.daily_award then
        for _, award in ipairs(dayState.daily_award) do
          if not award.received then
            return true
          end
        end
      end
    end
    return false
  end

  local function handlePasswordTopic(activityID, activityInfo)
    if self:GetReddotStateByTask(activityID) then
      return true
    end
    local passwordList = activityInfo.password_boxes
    if passwordList then
      local unlockPassboxNum = 0
      for _, passwordBox in ipairs(passwordList) do
        if passwordBox.unlocked == true then
          unlockPassboxNum = unlockPassboxNum + 1
        end
      end
      return self:GetReddotStateByMilestone(activityID, unlockPassboxNum)
    end
    return false
  end

  local function handleConstructMoss(activityID, activityInfo)
    if self:GetReddotStateByTask(activityID) then
      return true
    elseif self:GetReddotStateByMilestone(activityID, activityInfo.currency_num) then
      return true
    elseif activityInfo.moss_construct_info and activityInfo.moss_construct_info.calculate_info then
      local data = activityInfo.moss_construct_info.calculate_info
      if data.last_hardware_value < data.current_hardware_value or data.last_software_value < data.current_software_value then
        return true
      end
    end
    local max = 0
    if activityInfo.moss_construct_info and activityInfo.moss_construct_info.calculate_info and activityInfo.moss_construct_info.calculate_info.max_power then
      max = activityInfo.moss_construct_info.calculate_info.max_power
    end
    for index, value in ipairs(self:GetMilestonesReward(activityID) or {}) do
      if value.prop and value.prop[1] and value.prop[1].received == false and max >= value.currency_num then
        return true
      end
    end
    return false
  end

  local function handleFiling(activityID, activityInfo)
    if self:GetReddotStateByFiling(activityInfo) then
      return true
    end
    return false
  end

  local function handleMorgenGame(activityID, activityInfo)
    return self:GetReddotStateByMorgenGame(activityInfo)
  end

  local function handleStarFire(activityID, activityInfo)
    if self:GetReddotStateByStarFire(activityInfo) then
      return true
    end
    return false
  end

  local function handleCollectionTemplate(activityID, activityInfo)
    return false
  end

  local function handleRelink(activityID, activityInfo)
    for index, task in ipairs(activityInfo.task_info or {}) do
      if task.state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    end
    local max = 0
    if activityInfo.relink_info and activityInfo.relink_info.total_use_time then
      max = activityInfo.relink_info.total_use_time
    end
    for index, value in ipairs(activityInfo.milestone_award or {}) do
      if value.prop and value.prop[1] and value.prop[1].received == false and max >= value.currency_num then
        return true
      end
    end
    return false
  end

  local function handleRoleSurvey(activityID, activityInfo)
    if self:IsRoleSurveyClueStageRedDot(activityInfo) then
      return true
    end
    if self:IsRoleSurveyInfoTaskStageRedDot(activityInfo) then
      return true
    end
    if self:IsRoleSurveyInfoTaskAllRedDot(activityInfo) then
      return true
    end
    if self:IsRoleSurveyBossReward(activityInfo) then
      return true
    end
    if self:IsRoleSurveyExchangeRedDot(activityInfo) then
      return true
    end
    return false
  end

  local function handleStars(activityID, activityInfo)
    return self:IsStarsRedDot(activityInfo)
  end

  local function handleMakeDrink(activityID, activityInfo)
    for index, task in ipairs(activityInfo.task_info or {}) do
      if task.task_line == MakeDrinkTaskLine.MakeDrinkTaskLineNormal and task.state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    end
    if activityInfo.make_drink_info then
      local count = activityInfo.make_drink_info.total_make_time or 0
      for index, value in ipairs(activityInfo.milestone_award or {}) do
        if value.currency_num and count >= value.currency_num and value.prop and value.prop[1] and value.prop[1].received == false then
          return true
        end
      end
    end
    return false
  end

  local function handleSheOneCard(activityID, activityInfo)
    local cards = self:GetCards(activityID)
    for index, task in ipairs(activityInfo.task_info or {}) do
      if task.state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    end
    for index, card in ipairs(cards or {}) do
      if card then
        local isBool = self:GetUserBoolean("ACT_KEY_SPRING" .. card.id, true)
        if isBool and card.num > 0 then
          return true
        end
      end
    end
    for index, reward in ipairs(self:GetNewYearCard(activityID, EActSubInteractive.Next6) or {}) do
      if reward.tag == 1 then
        local isBool = true
        for _, card in ipairs(cards or {}) do
          if card.type == 3 and card.num <= 0 then
            isBool = false
            break
          end
        end
        if reward.buy_count < reward.buy_limit and isBool then
          return true
        end
      elseif reward.tag == 2 then
        local isBool = true
        for _, cost in ipairs(reward.costs or {}) do
          for _, card in ipairs(cards or {}) do
            if card.id == cost.id then
              if card.num < cost.num then
                isBool = false
              end
              break
            end
          end
        end
        local _bool = self:GetUserBoolean("ACT_KEY_SPRING" .. reward.reward_item, true)
        if isBool and _bool and reward.buy_count < reward.buy_limit then
          return true
        end
      end
    end
    if self:IsReddotCardHolder(activityID) then
      return true
    end
    return false
  end

  local function handleExchange(activityID, activityInfo)
    return self:GetReddotStateByExchange(activityID)
  end

  local function handleRadio(activityID, activityInfo)
    return false
  end

  local function handleAhsarahEveDinner(activityID, activityInfo)
    if self:GetRewardReddotByMaEveDinner(activityID) then
      return true
    end
    if self:GetMilestoneReddotByMaEveDinner(activityID) then
      return true
    end
    return false
  end

  local function handlePandoraSubUI(activityID, activityInfo)
    local bAppRedDot = false
    local appID = activityInfo.pandora_info and activityInfo.pandora_info.app_id
    if appID then
      bAppRedDot = Server.GameletServer:IsAppIDRedDot(appID)
    end
    return bAppRedDot
  end

  local function handleSimple(activityID, activityInfo)
    if activityInfo.simple_milestone_info then
      local count = activityInfo.simple_milestone_info.current_score
      loginfo("ActivitySimpleMilestonesPanel: Server reddot = ", activityInfo.simple_milestone_info.is_first_show)
      for index, value in ipairs(activityInfo.milestone_award or {}) do
        if count and value.currency_num and count >= value.currency_num and value.prop and value.prop[1] and value.prop[1].received == false then
          return true
        end
      end
      if activityInfo.simple_milestone_info.is_first_show then
        return true
      end
    end
    return false
  end

  local function handleSubscription(activityID, activityInfo)
    if activityInfo.info3 then
      local isSubscribe = self:ReddotSubscribe(activityInfo.info3)
      for index, task in ipairs(activityInfo.task_info or {}) do
        if task.state ~= ActivityTaskState.ActivityTaskStateRewarded and isSubscribe then
          return true
        end
      end
    end
    return false
  end

  local function handleCommonStore(activityID, activityInfo)
    if activityInfo.exchange_pages then
      local pageUnlockTimes = {}
      for index, page in ipairs(activityInfo.exchange_pages) do
        for _, id in ipairs(page.exchange_ids or {}) do
          pageUnlockTimes[id] = page.unlock_time
        end
      end
      for _, reward in ipairs(activityInfo.prop_exchange_items or {}) do
        local needNum = reward.plans[1].prop[1].num or 0
        local currencyId = reward.plans[1].prop[1].id or 0
        local haveNum = Server.CurrencyServer:GetNumByItemId(currencyId)
        local curTime = Facade.ClockManager:GetServerTimestamp()
        if curTime > pageUnlockTimes[reward.exchange_id] and reward.is_focus and curTime > reward.unlock_time and curTime > reward.next_refresh_time and reward.exchange_count_max > reward.exchanged_count and needNum <= haveNum then
          return true
        end
      end
    end
    return false
  end

  local function handleFangzhouStore(activityID, activityInfo)
    if activityInfo.arknights_exchange_info then
      local times = {}
      for index, page in ipairs(activityInfo.arknights_exchange_info.page_info or {}) do
        for _, id in ipairs(page.exchange_ids or {}) do
          times[id] = page.unlock_time
        end
      end
      for _, reward in ipairs(activityInfo.prop_exchange_items or {}) do
        local id = reward.prop and reward.prop.id
        local num = reward.prop and reward.prop.num
        local currency_id = 0
        local currency_num = 0
        for _, plan in ipairs(reward.plans or {}) do
          currency_id = plan.prop and plan.prop[1] and plan.prop[1].id
          currency_num = plan.prop and plan.prop[1] and plan.prop[1].num
          break
        end
        local data = {
          id = id or 0,
          num = num or 0,
          max = reward.exchange_count_max or 0,
          min = reward.exchanged_count or 0,
          uuid = reward.exchange_id or 0,
          currencyId = currency_id or 0,
          currencyNum = currency_num or 0,
          refreshTime = reward.next_refresh_time or 0,
          releaseTime = reward.unlock_time or 0
        }
        
        local function IsTimeExpired(time)
          if type(time) == "number" then
            return time <= Facade.ClockManager:GetServerTimestamp()
          else
            return true
          end
        end
        
        local function IsHave(max, min)
          if type(max) == "number" and type(min) == "number" then
            return 0 < max - min, max - min
          end
          return false, 0
        end
        
        local function IsHaved(Id)
          if Server.CollectionServer:IsOwnedWeaponSkin(Id) then
            return true
          end
          for index, head in ipairs(Server.RoleInfoServer:GetAvatarTbl() or {}) do
            if head.Islock and head.AvatarID == id then
              return true
            end
          end
          for index, brand in ipairs(Server.RoleInfoServer:GetMilitaryTbl() or {}) do
            if brand.Islock and brand.AvatarID == id then
              return true
            end
          end
          for key, hero in pairs(Server.HeroServer:GetHeroData() or {}) do
            if hero and hero.hero_id and Server.HeroServer:IsAccessoryUnlocked(tostring(hero.hero_id), id) then
              return true
            end
          end
          return false
        end
        
        local function IsCurrency(propId)
          for key, value in pairs(ECurrencyItemId or {}) do
            if value == propId then
              return true
            end
          end
          return false
        end
        
        local function GetPropNum(propId)
          if IsCurrency(propId) then
            return Server.CurrencyServer:GetNumByItemId(propId)
          else
            local num = Server.InventoryServer:GetItemNumById(propId)
            if num == 0 then
              local itemData = Server.CollectionServer:GetCollectionItemById(propId)
              if itemData and itemData.num and 0 < itemData.num then
                return itemData.num
              end
              num = Server.ActivityServer:GetCurrenNum(propId)
              if num then
                return num
              else
                return 0
              end
            else
              return num
            end
          end
        end
        
        local function IsCanExchange(propId, propNum)
          local _num = GetPropNum(propId)
          if _num then
            return propNum <= _num
          else
            return false
          end
        end
        
        local function GetExchange(data)
          if data then
            num = num or 1
            if not IsTimeExpired(data.releaseTime) then
              return 0
            end
            if not IsTimeExpired(data.refreshTime) then
              return 1
            end
            if not IsHave(data.max, data.min) then
              return 2
            end
            if IsCanExchange(data.currencyId, data.currencyNum * num) then
              return 4
            else
              return 3
            end
          end
          return -1
        end
        
        if data and IsTimeExpired(times[data.uuid]) then
          data.min = IsHaved(data.id) and data.max or data.min
          if reward.is_focus then
            do
              local state = GetExchange(data)
              if state == 4 then
                return true
              end
            end
          end
        end
      end
    end
    return false
  end

  local function handleArkRecruit(activityID, activityInfo)
    if self:GetReddotStateByTask(activityID) then
      return true
    end
    return self:IsArkRecruitRedDot(activityID, activityInfo.arknights_recruit_info)
  end

  local function handleTara(activityID, activityInfo)
    local info = activityInfo.ahsarah_travel_info
    local isReddot = false
    if info then
      local isItOptional = false
      local isAccomplish = false
      for index, data in ipairs(info.line_infos or {}) do
        local count = 0
        for _, message in ipairs(data.messages or {}) do
          if message.progress and count < message.progress then
            count = message.progress
          end
          if activityID and data.hero_id and message.progress and data.progress then
            local key = activityID .. data.hero_id .. message.progress
            local isNewReddot = self:GetUserInt(key, 0)
            if isNewReddot < 2 and message.progress > data.progress then
              self:SetUserInt(key, 1)
            end
            isNewReddot = self:GetUserInt(key, 0)
            if data.progress >= message.progress then
              if isNewReddot == 1 then
                isReddot = true
              end
              for _, relay in ipairs(message.relays or {}) do
                if not relay.received and relay.rewards and 0 < #relay.rewards then
                  isReddot = true
                end
              end
            end
          end
        end
        if not data.received and data.progress and count <= data.progress then
          isReddot = true
        end
        if data.state == 0 then
          isItOptional = true
        end
        if data.state == 1 and data.received and data.progress and count <= data.progress then
          isAccomplish = true
        end
      end
      if isItOptional and isAccomplish then
        isReddot = true
      end
    end
    return isReddot
  end

  local function handleLottery(activityID, activityInfo)
    return false
  end

  local function handleAlphaCard(activityID, activityInfo)
    return not self:IsActivityBrowsed(activityID)
  end

  local function handleOperatorSkin(activityID, activityInfo)
    if self:CheckOperatorSkinExchangeable(activityInfo) then
      return true
    end
    local heroSkinExchangeInfo = setdefault(activityInfo.hero_skin_exchange_info, {})
    if not heroSkinExchangeInfo.daily_reward_received then
      return true
    end
    local heroSkinSequenceInfo = setdefault(heroSkinExchangeInfo.sequence_info, {})
    for chapterId, chapterInfo in ipairs(heroSkinSequenceInfo) do
      local bIsCompleted = self:CheckOperatorSkinChapterCompleted(activityInfo, chapterId)
      if bIsCompleted and not chapterInfo.received then
        return true
      end
    end
    return false
  end

  local function handleRedEnvelope(activityID, activityInfo)
    return self:GetReddotStateByRedEnvelope(activityID, activityInfo)
  end

  local function handleHavvkDesign(activityID, activityInfo)
    return self:GetReddotStateByHavvkDesign(activityID, activityInfo)
  end

  local function handleRainbowSixSiegeMainPanel(activityID, activityInfo)
    return self:GetReddotStateByRainbowSixSiegeMainPanel(activityID, activityInfo)
  end

  local function handleWhiteoutOperation(activityID, activityInfo)
    return self:GetReddotStateByWhiteoutOperation(activityID)
  end

  local function handleH5Template(activityID, activityInfo)
    local arr = string.split(activityInfo.info3, ",") or {}
    if #arr ~= 3 then
      return
    end
    local specialRedDotProviderID = math.tointeger(arr[3])
    local providerInfo = ActivityConfig.SpecialReddotProviderRegistry[specialRedDotProviderID]
    if not providerInfo then
      return false
    end
    local result = providerInfo.checkFunc(activityID)
    loginfo("ActivityServer:GetReddotState handleH5Template ", activityID, activityInfo.name, providerInfo.dbgName, result)
    return result
  end

  local function handleMPPointDifference(activityID, activityInfo)
    if activityInfo and activityInfo.mp_point_difference_info then
      local max = activityInfo.mp_point_difference_info.max_history_mp_point_difference or 0
      for i, v in ipairs(activityInfo.milestone_award or {}) do
        for j, w in ipairs(v.prop or {}) do
          if v.currency_num and w.received == false and max >= v.currency_num then
            return true
          end
        end
      end
    end
    return false
  end

  local activityType = self:GetActivityTypeByActivityID(activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if activityInfo then
    if activityInfo.isPreview then
      return false
    end
    local handlers = {
      [ActivityType.ActivityTypeExchangeTask] = handleTask,
      [ActivityType.ActivityTypeExchangeTaskV2] = handleTask,
      [ActivityType.ActivityTypeGenericTemplate] = handleTask,
      [ActivityType.ActivityTypeSingleTaskTemplate] = handleTask,
      [ActivityType.ActivityTypeTestingWeaponTemplate] = handleTask,
      [ActivityType.ActivityTypeKillProducer] = handleTask,
      [ActivityType.ActivityTypeMilestoneTask] = handleMilestone,
      [ActivityType.ActivityTypeMilestoneTaskV2] = handleMilestone,
      [ActivityType.ActivityTypeRecruitGrowthMilestone] = handleMilestone,
      [ActivityType.ActivityTypeRecruitNewMilestone] = handleMilestone,
      [ActivityType.ActivityTypeUnlockPasswordBox] = handlePasswordTopic,
      [ActivityType.ActivityTypeDaily] = handleFinalAward,
      [ActivityType.ActivityTypeOrderedTemplate] = handleFinalAward,
      [ActivityType.ActivityTypeRecruitTraining] = handleRecruitTraining,
      [ActivityType.ActivityTypeRecruitAttend] = handleAttend,
      [ActivityType.ActivityTypeRecruitAttendNew] = handleAttendNew,
      [ActivityType.ActivityTypeAttend7Day] = handleAttend,
      [ActivityType.ActivityTypeAttend] = handleAttend,
      [ActivityType.ActivityTypeConstructMoss] = handleConstructMoss,
      [ActivityType.ActivityTypeArchive] = handleFiling,
      [ActivityType.ActivityTypeStarFire] = handleStarFire,
      [ActivityType.ActivityTypeCollectionTemplate] = handleCollectionTemplate,
      [ActivityType.ActivityTypeRelink] = handleRelink,
      [ActivityType.ActivityTypeSurveyBoss] = handleRoleSurvey,
      [ActivityType.ActivityTypeThemeActStar] = handleStars,
      [ActivityType.ActivityTypeMakeDrink] = handleMakeDrink,
      [ActivityType.ActivityTypeSheOneCard] = handleSheOneCard,
      [ActivityType.ActivityTypeSOLEquipmentDelivery] = handleTaskAndExchange,
      [ActivityType.ActivityTypeSOLComponentDelivery] = handleTaskAndExchange,
      [ActivityType.ActivityTypeMPComponentDelivery] = handleTaskAndExchange,
      [ActivityType.ActivityTypeWeaponDelivery] = handleWeaponDelivery,
      [ActivityType.ActivityTypeNormal] = handleFinalAward,
      [ActivityType.ActivityTypeAttend7Day] = handleAttend,
      [ActivityType.ActivityTypeFlexibleAttend] = handleTask,
      [ActivityType.ActivityTypeMPVehicleDelivery] = handleTask,
      [ActivityType.ActivityTypeMPCommander] = handleTask,
      [ActivityType.ActivityTypeSBC] = handleRadio,
      [ActivityType.ActivityTypePandora] = handlePandoraSubUI,
      [ActivityType.ActivityTypePandoraWithTask] = handlePandoraSubUI,
      [ActivityType.ActivityTypeAnythingExchangeCurrency] = handleExchange,
      [ActivityType.ActivityTypeAnythingExchange] = handleExchange,
      [ActivityType.ActivityTypeSimpleMilestone] = handleSimple,
      [ActivityType.ActivityTypeSubscription] = handleSubscription,
      [ActivityType.ActivityTypeArknightsExchange] = handleFangzhouStore,
      [ActivityType.ActivityTypeArknightsRecruit] = handleArkRecruit,
      [ActivityType.ActivityTypeAhsarahTravel] = handleTara,
      [ActivityType.ActivityTypeLotteryTemplate] = handleLottery,
      [ActivityType.ActivityTypePageExchange] = handleCommonStore,
      [ActivityType.ActivityTypeArknightsGame] = handleMorgenGame,
      [ActivityType.ActivityTypeHeroSkinExchange] = handleOperatorSkin,
      [ActivityType.ActivityTypeMa1RedEnvelope] = handleRedEnvelope,
      [ActivityType.ActivityTypeAhsarahEveDinner] = handleAhsarahEveDinner,
      [ActivityType.ActivityTypeHaavkOperation] = handleHavvkDesign,
      [ActivityType.ActivityTypeRollChallenge] = handleMilestone,
      [ActivityType.ActivityTypeH5Template] = handleH5Template,
      [ActivityType.ActivityTypeRainbowSix] = handleRainbowSixSiegeMainPanel,
      [ActivityType.ActivityTypeWhiteoutOperation] = handleWhiteoutOperation,
      [ActivityType.ActivityTypeMPPointDifference] = handleMPPointDifference,
      [ActivityType.ActivityTypeRainbowSixAlphaPack] = handleAlphaCard
    }
    local handler = handlers[activityType]
    if handler then
      local handlerResult = handler(activityID, activityInfo)
      return handlerResult
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3527-3568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetRewardReddotByMaEveDinner]
ActivityServer.GetRewardReddotByMaEveDinner = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if not activityInfo then
    return false
  end
  local dinnerInfo = activityInfo.ahsarah_eve_dinner_info
  if not dinnerInfo then
    return false
  end
  local totalTopFoodCardNum = 0
  local cardList = dinnerInfo.card_list or {}
  local configTable = Facade.TableManager:GetTable("ActivityEveDinnerCards")
  if configTable then
    for _, card in ipairs(cardList or {}) do
      for _, value in pairs(configTable) do
        if value.ID == card.item_id and value.type == 1 and value.rarity == 4 then
          totalTopFoodCardNum = totalTopFoodCardNum + 1
        end
      end
    end
  end
  if not dinnerInfo.has_get_handbook_reward and dinnerInfo.handbook_reward_required_collected_num and totalTopFoodCardNum >= dinnerInfo.handbook_reward_required_collected_num then
    return true
  end
  if not dinnerInfo.has_get_message_reward then
    local totalScore = dinnerInfo.total_score and dinnerInfo.total_score / 10 or 0
    if dinnerInfo.message_reward_required_score and totalScore >= dinnerInfo.message_reward_required_score then
      return true
    end
    local totalMessageNum = dinnerInfo.message_infos and #dinnerInfo.message_infos or 0
    if dinnerInfo.message_reward_required_num and totalMessageNum >= dinnerInfo.message_reward_required_num then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3571-3585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetMilestoneReddotByMaEveDinner]
ActivityServer.GetMilestoneReddotByMaEveDinner = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if activityInfo then
    local currencyNum = activityInfo.currency_num or 0
    for index, value in ipairs(activityInfo.milestone_award or {}) do
      if value.currency_num and currencyNum >= value.currency_num and value.prop and value.prop[1] and value.prop[1].received == false then
        return true
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3588-3601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetCommentReddotByMaEveDinner]
ActivityServer.GetCommentReddotByMaEveDinner = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if activityInfo and activityInfo.ahsarah_eve_dinner_info then
    for index, message in ipairs(activityInfo.ahsarah_eve_dinner_info.message_infos or {}) do
      for _, value in ipairs(message.relays or {}) do
        if value.rewards and #value.rewards > 0 and value.received == false then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3606-3646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByEmbeddedActivity]
ActivityServer.GetReddotStateByEmbeddedActivity = function(self, activityInfo, armedForceMode)
  if activityInfo.mode_tag ~= 0 and activityInfo.mode_tag ~= armedForceMode then
    return false
  end
  local info3 = activityInfo.info3 or ""
  local info3Parts = info3:split(":")
  if not info3Parts or #info3Parts ~= 2 then
    return false
  end
  local rewardType = tonumber(info3Parts[1])
  if rewardType == 1 then
    if self:GetReddotStateByMilestone(activityInfo.actv_id, activityInfo.currency_num) then
      return true
    end
  elseif self:GetReddotStateByExchange(activityInfo.actv_id) then
    return true
  end
  for _, info in pairs(activityInfo.multi_act_aggregation_info.aggregation_infos) do
    local subActvId = info.activity_id
    local subActvInfo = self:GetActivityInfoByActivityID(subActvId)
    if subActvInfo and (subActvInfo.mode_tag == 0 or subActvInfo.mode_tag == armedForceMode) and self:GetReddotStateByTask(subActvId) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3648-3663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsActivityBrowsed]
ActivityServer.IsActivityBrowsed = function(self, activityID)
  if not activityID then
    logerror(string.format("[ActivityBrowsed] IsActivityBrowsed activityID error! activityID: %s", activityID))
    return false
  end
  local extraInfo = self.ActivityExtraInfos[activityID]
  if not extraInfo then
    return false
  end
  return extraInfo.is_view
end

-- Original source @ActivityServer.lua, lines 3665-3710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SetActivityBrowsed]
ActivityServer.SetActivityBrowsed = function(self, activityID)
  if not activityID then
    logerror(string.format("[ActivityBrowsed] SetActivityBrowsed activityID error! activityID: %s", activityID))
    return
  end
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if not activityInfo then
    logerror(string.format("[ActivityBrowsed] SetActivityBrowsed activityInfo error! activityID: %s", activityID))
    return
  end
  local isView = self:IsActivityBrowsed(activityID)
  if isView then
    return
  end

  local function CSActivityUpdateExtraRes(res)
    if res.result ~= 0 then
      logerror(string.format("[ActivityBrowsed] CSActivityUpdateExtraRes failed. res.result: %s activityID: %s", tostring(res.result), activityID))
      return
    end
    local extraInfo = self.ActivityExtraInfos[activityID] or {activity_id = activityID, is_view = true}
    extraInfo.is_view = true
    self.ActivityExtraInfos[activityID] = extraInfo
    self.Events.evtActivityUpdateRedDot:Invoke({activityInfo})
  end

  local Req = pb.CSActivityUpdateExtraInfoReq:New()
  local extraInfo = pb.ActivityExtraInfo:New()
  extraInfo.activity_id = activityID
  extraInfo.is_view = true
  Req.activity_id = activityID
  Req.extra_info = extraInfo
  Req:Request(CSActivityUpdateExtraRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 3713-3721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SetAlphaCardBrowsed]
ActivityServer.SetAlphaCardBrowsed = function(self)
  local activityInfos = self:GetActivityInfosByType(ActivityType.ActivityTypeRainbowSixAlphaPack)
  local activityInfo = activityInfos and activityInfos[1]
  if not activityInfo or not activityInfo.actv_id then
    return
  end
  self:SetActivityBrowsed(activityInfo.actv_id)
end

-- Original source @ActivityServer.lua, lines 3724-3743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateExtraCondition]
ActivityServer.GetReddotStateExtraCondition = function(self, activityID)
  local activityInfo = self.AllActivityInfos[activityID]
  if not activityInfo then
    return false
  end
  local baseRedDotState = self:GetReddotState(activityID)
  local bNewActivity = not self:IsActivityBrowsed(activityID) and activityInfo.listing_tips
  local bInActiveTime = self:IsActivityStarted(activityID)
  local bNotCompleted = not self:IsActivityCompleted(activityID)
  local tabInfo = (self._tabInfoInclDisabled or {})[activityInfo.tab_belonging]
  local bListed = tabInfo and tabInfo.isAlive and tabInfo.isAlive > 0
  local isActivityModule = activityInfo.module_type == 1
  if not tabInfo and isActivityModule then
    logerror("[ActivityServer] GetReddotStateExtraCondition: tabInfo is nil Red dot suppressed: ", activityID, activityInfo.name)
  end
  return (baseRedDotState or bNewActivity) and bInActiveTime and bListed and bNotCompleted and isActivityModule
end

-- Original source @ActivityServer.lua, lines 3746-3754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByTask]
ActivityServer.GetReddotStateByTask = function(self, activityID)
  local taskInfoList = self:GetTaskInfosByActivityID(activityID)
  for _, taskInfo in ipairs(taskInfoList or {}) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3757-3767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckItemInMPInventory]
ActivityServer.CheckItemInMPInventory = function(self, propId)
  if isinvalid(propId) then
    return false
  end
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
    if item.id == propId then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3770-3808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByTaskAndExchange]
ActivityServer.GetReddotStateByTaskAndExchange = function(self, activityID, activityInfo)
  local exchangeFields = {
    [EActGameMode.SOL] = "prop_exchange_items",
    [EActGameMode.MP] = "exchange_item"
  }
  local bSolUnlocked, bMpUnlocked = true, true
  for index, exchangeField in pairs(exchangeFields) do
    for _, value in ipairs(activityInfo[exchangeField] or {}) do
      local propID = value.prop and value.prop.id
      if index == EActGameMode.SOL then
        if not value.unlocked then
          bSolUnlocked = false
          break
        end
      elseif not self:CheckItemInMPInventory(propID) then
        bMpUnlocked = false
        break
      end
    end
    if not (bSolUnlocked or bMpUnlocked) then
      break
    end
  end
  if bSolUnlocked and bMpUnlocked then
    return false
  end
  local taskInfoList = self:GetTaskInfosByActivityID(activityID)
  for _, taskInfo in ipairs(taskInfoList or {}) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted and (not ((taskInfo.task_line ~= EActGameMode.SOL or bSolUnlocked) and (taskInfo.task_line ~= EActGameMode.MP or bMpUnlocked)) or taskInfo.task_line ~= EActGameMode.SOL and taskInfo.task_line ~= EActGameMode.MP) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3811-3826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByMPWeaponApply]
ActivityServer.GetReddotStateByMPWeaponApply = function(self, activityInfo)
  local currencyID = activityInfo.currency_id or 0
  local currencyNum = self:GetCurrenNum(currencyID) or activityInfo.currency_num
  for _, value in ipairs(activityInfo.exchange_item or {}) do
    local propID = value.prop and value.prop.id
    local unlockNeedNum = value.currency_num or 0
    local bMpUnlocked = self:CheckItemInMPInventory(propID) or value.unlocked
    if not bMpUnlocked and currencyNum ~= 0 and currencyNum >= unlockNeedNum then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3829-3856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByMilestone]
ActivityServer.GetReddotStateByMilestone = function(self, activityID, currencyNum)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if not activityInfo then
    return false
  end
  local mileStones = self:GetMilestonesReward(activityID)
  if currencyNum == nil then
    currencyNum = activityInfo.currency_num
  end
  for _, milestone in ipairs(mileStones or {}) do
    if currencyNum and currencyNum >= milestone.currency_num then
      if milestone.need_choose then
        if not Filter.AnyMatch(milestone.prop, function(prop)
          return prop.received
        end) then
          return true
        end
      elseif not milestone.prop[1].received then
        return true
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3858-3918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByExchange]
ActivityServer.GetReddotStateByExchange = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  if not activityInfo then
    return false
  end

  local function IsTimeValid(time)
    local curTime = TimeUtil.GetCurrentTime()
    if time and type(time) == "number" then
      return time < curTime
    else
      return true
    end
  end

  local function IsLimitValid(min, max)
    if min and max and type(max) == "number" and type(min) == "number" then
      return 0 < max - min
    else
      return false
    end
  end

  local function ExchangeItemHasRedDot(exchangeItem)
    if not exchangeItem.is_focus then
      return false
    end
    if not IsTimeValid(exchangeItem.unlock_time) then
      return false
    end
    if not IsLimitValid(exchangeItem.exchanged_count, exchangeItem.exchange_count_max) then
      return false
    end
    for _, exchangePlan in ipairs(exchangeItem.plans or {}) do
      if self:CheckExchangeCostList(exchangePlan.prop) then
        return true
      end
    end
    return false
  end

  for _, exchangeItem in ipairs(activityInfo.exchange_item or {}) do
    if ExchangeItemHasRedDot(exchangeItem) then
      return true
    end
  end
  for _, exchangeItem in ipairs(activityInfo.prop_exchange_items or {}) do
    if ExchangeItemHasRedDot(exchangeItem) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3921-3941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByFinalAward]
ActivityServer.GetReddotStateByFinalAward = function(self, activityID, finalAward, bReceived)
  local bfinalRewardFlag = false
  if finalAward and next(finalAward) then
    bfinalRewardFlag = true
  end
  local taskInfoList = self:GetTaskInfosByActivityID(activityID)
  for _, taskInfo in ipairs(taskInfoList or {}) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    elseif taskInfo.state < ActivityTaskState.ActivityTaskStateRewarded then
      bfinalRewardFlag = false
    end
  end
  if bfinalRewardFlag and not bReceived then
    return true
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3944-3983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByNovFinalAward]
ActivityServer.GetReddotStateByNovFinalAward = function(self, activityID)
  local newbieChallengeInfo = self:GetNewbieInfoByActivityID(activityID)
  local classifyConfig = self:GetActivityNewbieList(activityID)
  local taskInfoList = self:GetTaskInfosByActivityID(activityID)
  if newbieChallengeInfo then
    for _, finalAward in ipairs(newbieChallengeInfo.final_award_list or {}) do
      if finalAward.final_award then
        local goalTypeList = {}
        for _, value in ipairs(classifyConfig) do
          if value.newbie_task_type == finalAward.final_award_type then
            for _, goalType in ipairs(value.included_goal_types) do
              table.insert(goalTypeList, goalType)
            end
            break
          end
        end
        local bfinalRewardFlag = true
        for _, taskInfo in ipairs(taskInfoList or {}) do
          for _, goalType in ipairs(goalTypeList) do
            if taskInfo.objectives and taskInfo.objectives[1] and taskInfo.objectives[1].goal_type == goalType and taskInfo.state < ActivityTaskState.ActivityTaskStateCompleted then
              bfinalRewardFlag = false
              break
            end
          end
          if not bfinalRewardFlag then
            break
          end
        end
        if bfinalRewardFlag and not finalAward.final_award.received then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 3986-4044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByStarFire]
ActivityServer.GetReddotStateByStarFire = function(self, activityInfo)
  local allTask = activityInfo.task_info
  local starFireInfo = activityInfo.star_fire_info
  if allTask == nil or starFireInfo == nil or starFireInfo.daily_info == nil then
    return false
  end
  local dailyTask = starFireInfo.daily_info.task_info
  local extraTask = starFireInfo.task_info
  if dailyTask == nil or extraTask == nil then
    return false
  end
  for _, task in ipairs(dailyTask) do
    if task.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  local taskMap = {}
  for _, extra in ipairs(extraTask) do
    taskMap[extra.task_id] = extra.stage
  end
  for index, task in ipairs(allTask) do
    if taskMap[task.task_id] then
      allTask[index].stage = taskMap[task.task_id]
    end
  end
  for _, task in ipairs(allTask) do
    if task.stage == 2 then
      if task.state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    elseif task.stage == 3 then
      local bReceived = activityInfo.final_award and activityInfo.final_award[1] and activityInfo.final_award[1].received
      if task.state == ActivityTaskState.ActivityTaskStateCompleted and not bReceived then
        return true
      end
    elseif task.sequence_order == 1 then
      if task.state == ActivityTaskState.ActivityTaskStateCompleted then
        return true
      end
    elseif task.sequence_order == 2 and task.state == ActivityTaskState.ActivityTaskStateAccepted then
      local currencyNum = activityInfo.currency_num
      local chargeNum = task.objectives and task.objectives[1] and task.objectives[1].progress_max
      if currencyNum and chargeNum and currencyNum >= chargeNum then
        return true
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4047-4066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByAdjustTimes]
ActivityServer.GetReddotStateByAdjustTimes = function(self, activityID, activityInfo)
  local sbcInfo = activityInfo.sbc_info
  if not sbcInfo then
    return false
  end
  local awardTimeList = sbcInfo.award_adjust_time or {}
  local totalTuningTimes = sbcInfo.total_adjust_time or 0
  if totalTuningTimes == 0 then
    return false
  end
  for index, value in ipairs(awardTimeList) do
    if value <= totalTuningTimes then
      local key = "ACT_SBC_ADJUST_TIMES_" .. activityID .. "_" .. index
      local isReached = self:GetUserBoolean(key, false)
      if not isReached then
        return true
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4069-4092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByFiling]
ActivityServer.GetReddotStateByFiling = function(self, activityInfo)
  local taskGroups = {}
  local tasks = activityInfo.task_info
  local seqAwards = activityInfo.archive_info.sequence_award_list
  for i, v in ipairs(tasks) do
    taskGroups[v.task_line] = taskGroups[v.task_line] or {}
    taskGroups[v.task_line][v.sequence_order] = taskGroups[v.task_line][v.sequence_order] or {}
    table.insert(taskGroups[v.task_line][v.sequence_order], v)
  end
  local bReceived = false
  for i, lineTasks in ipairs(taskGroups) do
    bReceived = bReceived or self:GetReddotStateByFilingLine(seqAwards, lineTasks, i)
  end
  if activityInfo.final_award_received then
    return bReceived
  else
    bReceived = bReceived or self:GetReddotStateByFilingFinal(activityInfo.archive_info, tasks)
  end
  return bReceived
end

-- Original source @ActivityServer.lua, lines 4095-4110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByFilingFinal]
ActivityServer.GetReddotStateByFilingFinal = function(self, archive_info, tasks)
  local bSendReq = false
  if archive_info then
    local needNum = archive_info.final_award_task_num
    local nowNum = 0
    for i, task in ipairs(tasks) do
      if task.state == 3 or task.state == 4 then
        nowNum = nowNum + 1
      end
    end
    bSendReq = needNum <= nowNum
  end
  return bSendReq
end

-- Original source @ActivityServer.lua, lines 4113-4119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByFilingLine]
ActivityServer.GetReddotStateByFilingLine = function(self, seqAwards, tasks, lineIdx)
  local bReceived = false
  for i, seqTasks in ipairs(tasks) do
    bReceived = bReceived or self:GetReddotStateByFilingSeq(seqAwards, seqTasks, lineIdx, i)
  end
  return bReceived
end

-- Original source @ActivityServer.lua, lines 4122-4139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByFilingSeq]
ActivityServer.GetReddotStateByFilingSeq = function(self, seqAwards, seqTasks, lineIdx, seqIdx)
  local bIsFinished = true
  for i, task in ipairs(seqTasks) do
    for j, goal in ipairs(task.objectives) do
      bIsFinished = bIsFinished and goal.completed
    end
  end
  for i, seq in ipairs(seqAwards) do
    if seq.task_line == lineIdx and seq.sequence == seqIdx and seq.received then
      return false
    end
  end
  return bIsFinished
end

-- Original source @ActivityServer.lua, lines 4141-4178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyOptionRedDot]
ActivityServer.IsRoleSurveyOptionRedDot = function(self, tActivityInfo)
  local tClueSelectedTask = {}
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 2 then
      table.insert(tClueSelectedTask, v)
    end
  end
  local tOptionRewardTask = tClueSelectedTask[1]
  local iOptionGoalID = 0
  if tOptionRewardTask and tOptionRewardTask.objectives[1] then
    iOptionGoalID = tOptionRewardTask.objectives[1].id
  end
  local iOptionStatus = 0
  for index, answer in pairs(tActivityInfo.answers or {}) do
    if answer and answer.task_id == tOptionRewardTask.task_id and answer.goal_id == iOptionGoalID then
      iOptionStatus = 1
    end
  end
  if iOptionStatus == 0 then
    return true
  elseif iOptionStatus == 1 then
    if tClueSelectedTask[1].state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
    return false
  end
end

-- Original source @ActivityServer.lua, lines 4180-4190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyClueTaskTabRedDot]
ActivityServer.IsRoleSurveyClueTaskTabRedDot = function(self, tActivityInfo)
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 1 and v.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4192-4216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyInfoTaskRedDot]
ActivityServer.IsRoleSurveyInfoTaskRedDot = function(self, tActivityInfo, tInfoTask)
  local iClueCount = tActivityInfo.currency_num or 0
  local iClueNeed = 0
  if tInfoTask.objectives[1] then
    iClueNeed = tInfoTask.objectives[1].progress_max
  end
  if tInfoTask.state == ActivityTaskState.ActivityTaskStateAccepted then
    if iClueCount < iClueNeed then
      return false
    else
      return true
    end
  elseif tInfoTask.state == ActivityTaskState.ActivityTaskStateCompleted then
    return true
  elseif tInfoTask.state == ActivityTaskState.ActivityTaskStateRewarded then
    return false
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4218-4228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyClueStageRedDot]
ActivityServer.IsRoleSurveyClueStageRedDot = function(self, tActivityInfo)
  if self:IsRoleSurveyOptionRedDot(tActivityInfo) then
    return true
  end
  if self:IsRoleSurveyClueTaskTabRedDot(tActivityInfo) then
    return true
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4230-4240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyInfoTaskStageRedDot]
ActivityServer.IsRoleSurveyInfoTaskStageRedDot = function(self, tActivityInfo)
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 3 and self:IsRoleSurveyInfoTaskRedDot(tActivityInfo, v) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4242-4285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyInfoTaskAllRedDot]
ActivityServer.IsRoleSurveyInfoTaskAllRedDot = function(self, tActivityInfo)
  local tInfoTask = {}
  local tBossTask = {}
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 3 then
      table.insert(tInfoTask, v)
    elseif v.task_line == 4 then
      table.insert(tBossTask, v)
    end
  end
  local bInfoFinish = true
  for k, v in pairs(tInfoTask) do
    if v.state ~= ActivityTaskState.ActivityTaskStateRewarded then
      bInfoFinish = false
    end
  end
  local bBossFeat = false
  if tBossTask[1] and (tBossTask[1].state == ActivityTaskState.ActivityTaskStateCompleted or tBossTask[1].state == ActivityTaskState.ActivityTaskStateRewarded) then
    bBossFeat = true
  end
  local bAuth = tActivityInfo.survey_boss_info.triggered
  if bBossFeat then
    return false
  elseif bAuth then
    return false
  elseif bInfoFinish then
    return true
  else
    return false
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4287-4302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyBossReward]
ActivityServer.IsRoleSurveyBossReward = function(self, tActivityInfo)
  local tBossTask = {}
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 4 then
      table.insert(tBossTask, v)
    end
  end
  if tBossTask[1].state == ActivityTaskState.ActivityTaskStateCompleted and not tActivityInfo.final_award_received then
    return true
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4304-4321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyExchangeLock]
ActivityServer.IsRoleSurveyExchangeLock = function(self, tActivityInfo)
  local tInfoTask = {}
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.task_line == 3 then
      table.insert(tInfoTask, v)
    end
  end
  local bInfoFinish = true
  for k, v in pairs(tInfoTask) do
    if v.state ~= ActivityTaskState.ActivityTaskStateRewarded then
      bInfoFinish = false
    end
  end
  return not bInfoFinish
end

-- Original source @ActivityServer.lua, lines 4323-4335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyExchangeInfoRedDot]
ActivityServer.IsRoleSurveyExchangeInfoRedDot = function(self, tActivityInfo, exchangeInfo)
  local iExchangeID = exchangeInfo.exchange_id
  local iActivityID = tActivityInfo.actv_id
  local key = "ACTIVITY_REDEEM_" .. iActivityID .. iExchangeID
  local bClick = self:GetUserBoolean(key, false)
  if not self:IsRoleSurveyExchangeLock(tActivityInfo) and not bClick then
    return true
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4337-4345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsRoleSurveyExchangeRedDot]
ActivityServer.IsRoleSurveyExchangeRedDot = function(self, tActivityInfo)
  for iIndex, tExchangeItem in pairs(tActivityInfo.exchange_item or {}) do
    if self:IsRoleSurveyExchangeInfoRedDot(tActivityInfo, tExchangeItem) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4358-4366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsStarsRedDot]
ActivityServer.IsStarsRedDot = function(self, tActivityInfo)
  for k, v in pairs(tActivityInfo.task_info or {}) do
    if v.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4369-4385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:RecordUserConfigKey]
ActivityServer.RecordUserConfigKey = function(self, key)
  if _WITH_EDITOR ~= 1 then
    return
  end
  if not key then
    loginfo("[heimu] ActivityLogic RecordUserConfigKey with a nil key!")
    return
  end
  local cachedKeyList = Facade.ConfigManager:GetArray(ACT_KEY_RECORD, {})
  for _, value in pairs(cachedKeyList or {}) do
    if value == key then
      return
    end
  end
  table.insert(cachedKeyList, key)
  Facade.ConfigManager:SetArray(ACT_KEY_RECORD, cachedKeyList)
end

-- Original source @ActivityServer.lua, lines 4387-4390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SetUserBoolean]
ActivityServer.SetUserBoolean = function(self, key, value)
  self:RecordUserConfigKey(key)
  Facade.ConfigManager:SetUserBoolean(key, value)
end

-- Original source @ActivityServer.lua, lines 4392-4394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetUserBoolean]
ActivityServer.GetUserBoolean = function(self, key, default)
  return Facade.ConfigManager:GetUserBoolean(key, default)
end

-- Original source @ActivityServer.lua, lines 4397-4418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMakeDrink]
ActivityServer.SendMakeDrink = function(self, activityID, drink_id, matarial_ids, make_time)
  if activityID == nil or drink_id == nil or matarial_ids == nil or #matarial_ids == 0 then
    return
  end
  if make_time == nil or 10 < make_time then
    make_time = 10
  end
  make_time = math.floor(make_time)

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, res.data_change)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivityMakeDrinkReq:New()
  Req.activity_id = activityID
  Req.base_drink_id = drink_id
  Req.material_ids = matarial_ids
  Req.move_time = make_time
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4420-4435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendExchangeProps]
ActivityServer.SendExchangeProps = function(self, activityID, task_id)
  if activityID == nil or task_id == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, res.data_change)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivityExchangePropsReq:New()
  Req.activity_id = activityID
  Req.task_id = task_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4441-4459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:_PullTheSpringFestival]
ActivityServer.PullTheSpringFestival = function(self)
  local info = self:GetActivityInfosByType(ActivityType.ActivityTypeSheOneCard)
  if not info or next(info) == nil then
    return
  end
  for _, atv in ipairs(info) do
    if atv then
      if atv.act_theme_she_one_card_info then
        if atv.act_theme_she_one_card_info.is_new_card_received then
          self:UpdateNewYearCard(atv.actv_id, EActSubInteractive.Next3, nil)
        else
          self:UpdateNewYearCard(atv.actv_id, EActSubInteractive.Next3, {})
        end
      end
      self:UpdateNewYearCard(atv.actv_id, EActSubInteractive.Next2, nil)
      self:SendActivitySOCGetShopReq(atv.actv_id)
      break
    end
  end
end

-- Original source @ActivityServer.lua, lines 4462-4472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdateNewYearCard]
ActivityServer.UpdateNewYearCard = function(self, act_id, type_id, data)
  if self._actSheOneCard == nil then
    self._actSheOneCard = {}
  end
  if act_id and type_id then
    if self._actSheOneCard[act_id] == nil then
      self._actSheOneCard[act_id] = {}
    end
    self._actSheOneCard[act_id][type_id] = data
  end
end

-- Original source @ActivityServer.lua, lines 4474-4484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetNewYearCard]
ActivityServer.GetNewYearCard = function(self, act_id, type_id)
  if self._actSheOneCard == nil then
    self._actSheOneCard = {}
  end
  if act_id and type_id then
    local list = self._actSheOneCard[act_id]
    if list then
      return list[type_id]
    end
  end
end

-- Original source @ActivityServer.lua, lines 4487-4504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCSendCardReq]
ActivityServer.SendActivitySOCSendCardReq = function(self, activityID, target_player_id, card_id)
  if activityID == nil or target_player_id == nil or card_id == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next1, nil)
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next1)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCSendCardReq:New()
  Req.activity_id = activityID
  Req.target_player_id = target_player_id
  Req.card_id = card_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4507-4521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCMPFlowsReq]
ActivityServer.SendActivitySOCMPFlowsReq = function(self, activityID)
  if activityID == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next2, res.mp_flows)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next2)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCMPFlowsReq:New()
  Req.activity_id = activityID
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4524-4546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCGetRecvCardsReq]
ActivityServer.SendActivitySOCGetRecvCardsReq = function(self, activityID)
  if activityID == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      local cards = self:GetNewYearCard(activityID, EActSubInteractive.Next3)
      if cards == nil then
        cards = {}
      end
      for index, card in ipairs(res.recv_cards or {}) do
        table.insert(cards, card)
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next3, res.recv_cards)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next3)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCGetRecvCardsReq:New()
  Req.activity_id = activityID
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4549-4563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCSendRecvFlowsReq]
ActivityServer.SendActivitySOCSendRecvFlowsReq = function(self, activityID)
  if activityID == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next4, res.send_recv_flows)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next4)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCSendRecvFlowsReq:New()
  Req.activity_id = activityID
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4566-4582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCDrawReq]
ActivityServer.SendActivitySOCDrawReq = function(self, activityID, drawType)
  if activityID == nil or drawType == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next5, res.cards)
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next5)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCDrawReq:New()
  Req.activity_id = activityID
  Req.draw_type = drawType
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4585-4600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCGetShopReq]
ActivityServer.SendActivitySOCGetShopReq = function(self, activityID)
  if activityID == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next6, res.shop_items)
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next6)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCGetShopReq:New()
  Req.activity_id = activityID
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4603-4626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCCompositeReq]
ActivityServer.SendActivitySOCCompositeReq = function(self, activityID, composite_type)
  if activityID == nil or composite_type == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      local data_change = {}
      for index, card in ipairs(self:GetCards(activityID) or {}) do
        if card.id == res.card_id then
          table.insert(data_change, card)
          break
        end
      end
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next7, data_change)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next7)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCCompositeReq:New()
  Req.activity_id = activityID
  Req.composite_type = composite_type
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4629-4649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActivitySOCExchangeReq]
ActivityServer.SendActivitySOCExchangeReq = function(self, activityID, shop_id)
  if activityID == nil or shop_id == nil then
    return
  end

  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self:UpdateNewYearCard(activityID, EActSubInteractive.Next8, res.data_change)
      self:SendLogisticsCurrencyNum()
      self:SendActivitySOCGetShopReq(activityID)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next8)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivitySOCExchangeReq:New()
  Req.activity_id = activityID
  Req.shop_id = shop_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 4651-4673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsReddotCardHolder]
ActivityServer.IsReddotCardHolder = function(self, activityID, reddotMode)
  local info = self:GetActivityInfoByActivityID(activityID)
  if info == nil then
    return false
  end
  local data = info.act_theme_she_one_card_info
  if data then
    if self:IsReddotByCardHolderId(data.sol_pack_id) and reddotMode ~= 2 then
      local num = Server.InventoryServer:GetItemNumById(data.sol_pack_id)
      if 0 < num and 0 < data.scissor_num then
        return true
      end
    end
    if self:IsReddotByCardHolderId(data.mp_pack_id) and reddotMode ~= 1 and 0 < data.mp_pack_num and 0 < data.scissor_num then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4675-4684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsReddotByCardHolderId]
ActivityServer.IsReddotByCardHolderId = function(self, id, isBool)
  if id == nil then
    return false
  end
  local key = "ACT_KEY_CARD_HOLDER_REDDOT" .. id
  if isBool ~= nil then
    self:SetUserBoolean(key, false)
  end
  return self:GetUserBoolean(key, true)
end

-- Original source @ActivityServer.lua, lines 4686-4738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetCards]
ActivityServer.GetCards = function(self, activityID)
  if activityID == nil then
    return {}
  end
  local heroCards = {}
  local info = self:GetActivityInfoByActivityID(activityID)
  if info and info.act_theme_she_one_card_info then
    local EventShe1CardCards = Facade.TableManager:GetTable("EventShe1CardCards")
    local cards = {}
    for index, card in ipairs(info.act_theme_she_one_card_info.owned_card_list or {}) do
      if card and card.id then
        cards[card.id] = card
      end
    end
    for index, value in pairs(EventShe1CardCards or {}) do
      local card = {
        num = 0,
        id = value.ID,
        type = value.Type,
        name = value.Name,
        desc = value.Desc,
        weight = value.Weight,
        path = value.Asset
      }
      if card.type == 1 then
        card.index = 3
      elseif card.type == 2 then
        card.index = 4
      elseif card.type == 3 then
        card.index = 2
      end
      if cards and cards[card.id] then
        card.num = cards[card.id].num
      end
      table.insert(heroCards, card)
    end
    
    local function func(a, b)
      if a == nil or b == nil then
        return false
      end
      if a.id ~= b.id then
        return a.id > b.id
      end
      return false
    end
    
    table.sort(heroCards, func)
  end
  return heroCards
end

-- Original source @ActivityServer.lua, lines 4744-4770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTDMMandelBrickReq]
ActivityServer.SendTDMMandelBrickReq = function(self, optCallback)
  loginfo("ActivityServer:SendTDMMandelBrickReq")

  local function fOnPrepareMapBoard(res)
    loginfo("ActivityServer:receiveTDMMandelBrickReq", res.result)
    if res.result == 0 then
      self._tdmMandelBrickInfo = {}
      for key, value in pairs(res.drop_list) do
        if value.type_id == MPDropLimitType.MandelBrick or value.type_id == MPDropLimitType.MandelBrickIron then
          value.progress = 0
          if value.total_weight ~= 0 then
            value.progress = math.floor(value.weight / value.total_weight * 100)
          end
          value.bFinish = value.week_num == value.week_limit
          self._tdmMandelBrickInfo[value.type_id] = value
        end
      end
      self.Events.evtMandelInfoUpdate:Invoke()
    end
    if optCallback then
      optCallback(res)
    end
  end

  local req = pb.CSSettlementGetTdmMandelBrickReq:New()
  req:Request(fOnPrepareMapBoard)
end

-- Original source @ActivityServer.lua, lines 4772-4774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTDMMandelBrickInfo]
ActivityServer.GetTDMMandelBrickInfo = function(self)
  return self._tdmMandelBrickInfo
end

-- Original source @ActivityServer.lua, lines 4777-4779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTDMNormalMandelBrickInfo]
ActivityServer.GetTDMNormalMandelBrickInfo = function(self)
  return self._tdmMandelBrickInfo[MPDropLimitType.MandelBrick]
end

-- Original source @ActivityServer.lua, lines 4782-4784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetTDMSpecialMandelBrickInfo]
ActivityServer.GetTDMSpecialMandelBrickInfo = function(self)
  return self._tdmMandelBrickInfo[MPDropLimitType.MandelBrickIron]
end

-- Original source @ActivityServer.lua, lines 4786-4792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckNormalTDMMandelBrickIsDropFinish]
ActivityServer.CheckNormalTDMMandelBrickIsDropFinish = function(self)
  local info = self:GetTDMNormalMandelBrickInfo()
  if info then
    return info.week_num == info.week_limit
  end
  return true
end

-- Original source @ActivityServer.lua, lines 4794-4800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckSpecialTDMMandelBrickIsDropFinish]
ActivityServer.CheckSpecialTDMMandelBrickIsDropFinish = function(self)
  local info = self:GetTDMSpecialMandelBrickInfo()
  if info then
    return info.week_num == info.week_limit
  end
  return true
end

-- Original source @ActivityServer.lua, lines 4803-4808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsActivityStarted]
ActivityServer.IsActivityStarted = function(self, activityID)
  if not self.AllActivityInfos[activityID] then
    return nil
  end
  local now = Facade.ClockManager:GetLocalTimestamp()
  local start_date = self.AllActivityInfos[activityID].start_date
  return start_date ~= nil and start_date ~= 0 and now >= start_date
end

-- Original source @ActivityServer.lua, lines 4811-4814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsActivityCompleted]
ActivityServer.IsActivityCompleted = function(self, activityID)
  if not self.AllActivityInfos[activityID] then
    return nil
  end
  return self.AllActivityInfos[activityID].finished
end

-- Original source @ActivityServer.lua, lines 4816-4822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ClearForecastTimers]
ActivityServer.ClearForecastTimers = function(self)
  for activityID, timer in pairs(self._forecastTimers) do
    ChronoTimer:Cancel(timer)
  end
  self._forecastTimers = {}
end

-- Original source @ActivityServer.lua, lines 4825-4838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ProcessForecastTimers]
ActivityServer.ProcessForecastTimers = function(self, activityInfos)
  if not activityInfos then
    return
  end
  self:ClearForecastTimers()
  for _, activityInfo in pairs(activityInfos) do
    local activityID = activityInfo.actv_id
    if not self:IsActivityStarted(activityID) then
      self._forecastTimers[activityID] = ChronoTimer:New("timestamp", activityInfo.start_date, CreateCallBack(self.OnForecastTimer, self, activityID))
    end
  end
end

-- Original source @ActivityServer.lua, lines 4841-4843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnForecastTimer]
ActivityServer.OnForecastTimer = function(self, activityID)
  self._forecastTimers[activityID] = nil
end

-- Original source @ActivityServer.lua, lines 4845-4847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:HasForecastDataOnly]
ActivityServer.HasForecastDataOnly = function(self, activityID)
  return self.AllActivityInfos[activityID] and self.AllActivityInfos[activityID].isPreview == true
end

-- Original source @ActivityServer.lua, lines 4850-4856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:UpdatePandoraCompletionStatus]
ActivityServer.UpdatePandoraCompletionStatus = function(self, activityInfo)
  local pandoraInfo = activityInfo.pandora_info
  if not pandoraInfo or not pandoraInfo.app_id then
    return
  end
  local isFinished = Server.GameletServer:IsAppIDTaskFinish(pandoraInfo.app_id)
  activityInfo.finished = isFinished
end

-- Original source @ActivityServer.lua, lines 4859-4870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsPandoraDataReady]
ActivityServer.IsPandoraDataReady = function(self, activityInfo)
  if not activityInfo then
    return false
  end
  if activityInfo.actv_type ~= ActivityType.ActivityTypePandora and activityInfo.actv_type ~= ActivityType.ActivityTypePandoraWithTask then
    return true
  end
  local pandoraInfo = activityInfo.pandora_info
  if not pandoraInfo or not pandoraInfo.app_id then
    return false
  end
  return Server.GameletServer:GetActiveApp(pandoraInfo.app_id)
end

-- Original source @ActivityServer.lua, lines 4873-4890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsLocalUser]
ActivityServer.IsLocalUser = function(self, activityID, userId, userType, userBool)
  if activityID == nil or userId == nil or userType == nil then
    return false
  end
  local key = string.format("ACT_KEY_ISUSER_%s_%s_%s", activityID, userId, userType)
  if userBool == nil then
    local isBool = self:GetUserBoolean(key, false)
    if isBool == nil then
      return false
    else
      return isBool
    end
  end
  if type(userBool) == "boolean" then
    self:SetUserBoolean(key, userBool)
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4892-4909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:NumLocalUser]
ActivityServer.NumLocalUser = function(self, activityID, userId, userType, userNum)
  if activityID == nil or userId == nil or userType == nil then
    return 1
  end
  local key = string.format("ACT_KEY_NUMUSER_%s_%s_%s", activityID, userId, userType)
  if userNum == nil then
    local num = self:GetUserInt(key, 1)
    if num == nil then
      return 1
    else
      return num
    end
  end
  if type(userNum) == "number" then
    self:SetUserInt(key, userNum)
  end
  return 1
end

-- Original source @ActivityServer.lua, lines 4912-4914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetUserInt]
ActivityServer.GetUserInt = function(self, key, default)
  return Facade.ConfigManager:GetUserInt(key, default)
end

-- Original source @ActivityServer.lua, lines 4916-4919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SetUserInt]
ActivityServer.SetUserInt = function(self, key, value)
  self:RecordUserConfigKey(key)
  Facade.ConfigManager:SetUserInt(key, value)
end

-- Original source @ActivityServer.lua, lines 4923-4930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsCurrency]
ActivityServer.IsCurrency = function(self, currencyId)
  for key, value in pairs(ECurrencyItemId or {}) do
    if value == currencyId then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 4933-4953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetIndexByCurrencyId]
ActivityServer.GetIndexByCurrencyId = function(self, currencyId)
  local currencyType
  for key, value in pairs(ECurrencyItemId or {}) do
    if value and currencyId and value == currencyId then
      currencyType = key
      break
    end
  end
  for key, value in pairs(ECurrencyClientId or {}) do
    if key and currencyType and key == currencyType then
      return value
    end
  end
  return 0
end

-- Original source @ActivityServer.lua, lines 4958-4992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetPropNumByPropId]
ActivityServer.GetPropNumByPropId = function(self, prop)
  if prop == nil or prop.id == nil then
    return 0
  end
  if self:IsCurrency(prop.id) then
    return Server.CurrencyServer:GetNumByItemId(prop.id)
  else
    local num = Server.InventoryServer:GetItemNumById(prop.id)
    if prop.bind_type == PropBindingType.BindingNotBind then
      num = Server.InventoryServer:GetItemNumByCondition(function(item)
        return item.id == prop.id and item.bindType == prop.bind_type
      end)
    end
    if num == 0 then
      local itemData = Server.CollectionServer:GetCollectionItemById(prop.id)
      if itemData and itemData.num and 0 < itemData.num then
        return itemData.num
      end
      num = self:GetCurrenNum(prop.id)
      if num then
        return num
      else
        return 0
      end
    else
      return num
    end
  end
end

-- Original source @ActivityServer.lua, lines 5000-5014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckExchangeCostList]
ActivityServer.CheckExchangeCostList = function(self, costList, exchangeNum)
  if costList == nil then
    return false
  end
  exchangeNum = exchangeNum or 1
  for _, prop in ipairs(costList or {}) do
    if prop and prop.id and prop.num then
      local cnt = self:GetPropNumByPropId(prop)
      local requiredCnt = prop.num * exchangeNum
      if cnt < requiredCnt then
        return false
      end
    end
  end
  return true
end

-- Original source @ActivityServer.lua, lines 5022-5036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckMilestoneFinalRewardFallback].<upvalue:ItemIsSkinAndIsOwned>
ActivityServer.CheckMilestoneFinalRewardFallback = function(item)
  if item.itemMainType == EItemType.WeaponSkin then
    return Server.CollectionServer:IsOwnedWeaponSkin(item.id, item.gid) or Server.CollectionServer:IsOwnedMeleeSkin(item.id, item.gid)
  end
  if item.itemMainType == EItemType.VehicleSkin then
    return Server.CollectionServer:GetCollectionItemById(item.id, item.gid) ~= nil
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 5039-5041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetMilestoneFinalRewardChoiceInfo].<upvalue:ActivityAwardToItemBase>
ActivityServer.GetMilestoneFinalRewardChoiceInfo = function(award)
  return ItemBase:NewIns(award.prop.id, award.prop.num, award.prop.gid)
end

-- Original source @ActivityServer.lua, lines 5065-5123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetMilestoneFinalRewardChoiceInfo]
ActivityServer.GetMilestoneFinalRewardChoiceInfo__L5065_5123 = function(self, milestoneInfo)
  local milestoneIdx, _ = Filter.FirstMatch(milestoneInfo, Get("need_choose"))
  if not milestoneIdx then
    return false
  end
  local awardList = milestoneInfo[milestoneIdx].prop
  local selectedPropID = milestoneInfo[milestoneIdx].choose_prop_id
  local awardOptions = Table.Transform(awardList, function(idx, award)
    local item = ActivityAwardToItemBase(award)
    local isSkinAndIsOwned = ItemIsSkinAndIsOwned(item)
    local result = {
      awardInfo = award,
      awardIdx = idx,
      item = item,
      isNewSkin = isSkinAndIsOwned == false,
      isOwnedSkin = isSkinAndIsOwned == true
    }
    return {
      {
        item.id,
        result
      }
    }
  end)
  local sortedAwardOptions = Sort.MergeSort(Table.ToList(awardOptions), Sort.Preferenced({
    Sort.By(Get("isNewSkin")),
    Sort.By(Not(Get("isOwnedSkin"))),
    Sort.By(Safe.MakeGetter("awardInfo.priority"))
  }))
  sortedAwardOptions = Sort.Reverse(sortedAwardOptions)
  local _, selectedAward = Filter.FirstMatch(awardOptions, function(awardOption)
    return awardOption.item.id == selectedPropID
  end)
  local received = Filter.AnyMatch(awardOptions, function(awardOption)
    return awardOption.awardInfo.received
  end)
  local result = {
    selectedAward = selectedAward,
    milestoneIdx = milestoneIdx,
    awards = awardOptions,
    sortedAwards = sortedAwardOptions,
    selectedProp = selectedPropID,
    received = received
  }
  return result
end

-- Original source @ActivityServer.lua, lines 5131-5163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckMilestoneFinalRewardFallback]
ActivityServer.CheckMilestoneFinalRewardFallback__L5131_5163 = function(self, activityID, optCallback)
  local activityInfo = self.AllActivityInfos[activityID]
  if not activityInfo then
    return false
  end
  local choiceInfo = self:GetMilestoneFinalRewardChoiceInfo(activityInfo.milestone_award)
  if not choiceInfo then
    return false
  end
  logwarning("[ChoosableMilestone] Checking fallback, current selected:" .. tostring(choiceInfo.selectedAward))
  if choiceInfo.received then
    return false
  end
  local bFallback = choiceInfo.selectedAward == nil or ItemIsSkinAndIsOwned(choiceInfo.selectedAward.item)
  if not bFallback then
    return false
  end
  local _, fallbackAwardInfo = Filter.FirstMatch(choiceInfo.sortedAwards, Not(Get("IsOwnedSkin")))
  if not fallbackAwardInfo then
    logerror("[ChoosableMilestone] Fallback needed but no available option is present.")
    return false
  end
  self:SendSelectFinalMilestoneAwardReq(activityID, fallbackAwardInfo.awardInfo.prop.id, optCallback)
  logwarning("[ChoosableMilestone] Fallback: changing selected reward " .. tostring(choiceInfo.selectedAward) .. " -> " .. tostring(fallbackAwardInfo.item.id))
  return true
end

-- Original source @ActivityServer.lua, lines 5168-5206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendSelectFinalMilestoneAwardReq]
ActivityServer.SendSelectFinalMilestoneAwardReq = function(self, activityID, propID, optCallback)
  local activityInfo = self.AllActivityInfos[activityID]
  if not activityInfo then
    return false
  end
  local milestoneIdx
  for idx, awardInfo in ipairs(activityInfo.milestone_award) do
    if awardInfo.need_choose then
      milestoneIdx = idx
    end
  end
  if not milestoneIdx then
    return false
  end

  local function OnRes(res)
    if res.result ~= 0 then
      logerror("[ChoosableMilestone] Unable to select final reward, error ", res.result)
    end
    local storeSuccess = Safe.SafeSetter(self.AllActivityInfos, {
      activityID,
      "milestone_award",
      milestoneIdx,
      "choose_prop_id"
    }, propID, false)
    if not storeSuccess then
      logerror("Unable to select final reward, error ", res.result)
    end
    logwarning("[ChoosableMilestone] Selected " .. tostring(propID))
    if optCallback then
      optCallback(res)
    end
  end

  local req = pb.CSActivityChangeMilestoneAwardReq:New()
  req.activity_id = activityInfo.actv_id
  req.reward_id = activityInfo.milestone_award[milestoneIdx].reward_id
  req.prop_id = propID
  req:Request(OnRes, {bEnableHighFrequency = true})
  logwarning("[ChoosableMilestone] Try to select " .. tostring(propID))
end

-- Original source @ActivityServer.lua, lines 5212-5234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendPropExchange]
ActivityServer.SendPropExchange = function(self, activity_id, exchange_id, plan_id, time)
  if activity_id == nil or exchange_id == nil or plan_id == nil then
    loginfo("ssy req prop data is nil ?")
    return
  end
  loginfo("ssy req exchange id and plan id ", exchange_id, ", ", plan_id)

  local function OnFunc(res)
    if res.result == 0 then
      loginfo("ssy req exchange success !!!")
      self:UpdateNewYearCard(activity_id, EActSubInteractive.Next1, res.data_change)
      self:UpdateLocalActivityCurrency(res.activity_infos)
      self:UpdateServerActivityInfoList(res.activity_infos, res.currency_infos)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activity_id, EActSubInteractive.Next1)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivityPropExchangeReq:New()
  Req.activity_id = activity_id
  Req.exchange_id = exchange_id
  Req.plan_id = plan_id
  Req.time = time or 1
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5237-5266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActExcFocus]
ActivityServer.SendActExcFocus = function(self, activity_id, exchange_id, is_focus)
  if activity_id == nil or exchange_id == nil or is_focus == nil then
    loginfo("ssy req focus data is nil ?")
    return
  end
  loginfo("ssy req focus id and focus id ", exchange_id, ", ", is_focus)

  local function OnFunc(res)
    if res.result == 0 then
      loginfo("ssy req focus success !!!")
      local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activity_id)
      if activityInfo then
        for index, item in ipairs(activityInfo.prop_exchange_items or {}) do
          if item.exchange_id == exchange_id then
            item.is_focus = is_focus
            break
          end
        end
        self:UpdateServerActivityInfoList({activityInfo})
      end
      self:UpdateNewYearCard(activity_id, EActSubInteractive.Next2, exchange_id)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activity_id, EActSubInteractive.Next2)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivityFocusExchangeReq:New()
  Req.activity_id = activity_id
  Req.exchange_id = exchange_id
  Req.is_focus = is_focus
  Req:Request(OnFunc, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 5269-5298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendActExcPlan]
ActivityServer.SendActExcPlan = function(self, activity_id, exchange_id, plan_id)
  if activity_id == nil or exchange_id == nil or plan_id == nil then
    loginfo("ssy req plan data is nil ?")
    return
  end
  loginfo("ssy req plan id and plan id ", exchange_id, ", ", plan_id)

  local function OnFunc(res)
    if res.result == 0 then
      loginfo("ssy req plan success !!!")
      local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activity_id)
      if activityInfo then
        for index, item in ipairs(activityInfo.prop_exchange_items or {}) do
          if item.exchange_id == exchange_id then
            item.selected_plan = plan_id
            break
          end
        end
        self:UpdateServerActivityInfoList({activityInfo})
      end
      self:UpdateNewYearCard(activity_id, EActSubInteractive.Next3, exchange_id)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activity_id, EActSubInteractive.Next3)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local Req = pb.CSActivityChangeExchangePlanReq:New()
  Req.activity_id = activity_id
  Req.exchange_id = exchange_id
  Req.plan_id = plan_id
  Req:Request(OnFunc, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 5301-5317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendSimulateTime]
ActivityServer.SendSimulateTime = function(self, activity_id, exchange_id)
  if activity_id == nil then
    return
  end
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activity_id)
  if activityInfo then
    for index, item in ipairs(activityInfo.prop_exchange_items or {}) do
      if item.exchange_id == exchange_id then
        item.exchanged_count = 0
        break
      end
    end
    self:UpdateServerActivityInfoList({activityInfo})
  end
  self:UpdateNewYearCard(activity_id, EActSubInteractive.Next3, exchange_id)
  self.Events.evtActivityDataUpdateGeneral:Invoke(activity_id, EActSubInteractive.Next3)
end

-- Original source @ActivityServer.lua, lines 5320-5332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReddotSubscribe]
ActivityServer.ReddotSubscribe = function(self, eventId, status)
  if self._reddotSubscribe == nil then
    self._reddotSubscribe = {}
  end
  if eventId and self._reddotSubscribe then
    if status ~= nil then
      self._reddotSubscribe[eventId] = status
      self.Events.evtActivityDataUpdateGeneral.Invoke("KEY_Subscribe to updates", eventId, status)
    else
      return self._reddotSubscribe[eventId]
    end
  end
end

-- Original source @ActivityServer.lua, lines 5335-5359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFangzhouCollect]
ActivityServer.SendFangzhouCollect = function(self, activity_id, exchange_id, is_focus)
  local function OnFunc(res)
    if res.result then
      local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activity_id)
      
      if activityInfo then
        for index, item in ipairs(activityInfo.prop_exchange_items or {}) do
          if item.exchange_id == exchange_id then
            item.is_focus = is_focus
            break
          end
        end
        self:UpdateServerActivityInfoList({activityInfo})
      end
      self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_" .. (activity_id or "") .. EActSubInteractive.Next1, exchange_id)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  if activity_id and exchange_id then
    local Req = pb.CSActivityFocusExchangeReq:New()
    Req.activity_id = activity_id
    Req.exchange_id = exchange_id
    Req.is_focus = is_focus
    Req:Request(OnFunc, {bEnableHighFrequency = true})
  end
end

-- Original source @ActivityServer.lua, lines 5361-5377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendFangzhouExchange]
ActivityServer.SendFangzhouExchange = function(self, activity_id, exchange_id, plan_id, times)
  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList(res.activity_infos, res.currency_infos)
      
      self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_" .. (activity_id or "") .. EActSubInteractive.Next2, res)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  if activity_id and exchange_id and plan_id then
    local Req = pb.CSActivityPropExchangeReq:New()
    Req.activity_id = activity_id
    Req.exchange_id = exchange_id
    Req.plan_id = plan_id
    Req.time = times or 1
    Req:Request(OnFunc)
  end
end

-- Original source @ActivityServer.lua, lines 5381-5397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendArkRecruitPostReq]
ActivityServer.SendArkRecruitPostReq = function(self, activityID, type, ad)
  local function OnCSActivityArknightsRecruitRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsRecruitReq:New()
  Req.activity_id = activityID
  Req.type = type
  Req.recruit_ad = ad
  Req:Request(OnCSActivityArknightsRecruitRes)
end

-- Original source @ActivityServer.lua, lines 5400-5437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendArkRecruitRefreshAdReq]
ActivityServer.SendArkRecruitRefreshAdReq = function(self, activityID, type, fCallback)
  local function FilterById(filterTable, sourceTable)
    local lookup = {}
    
    for _, id in ipairs(filterTable) do
      lookup[id] = true
    end
    local outTable = {}
    for i, v in ipairs(sourceTable) do
      if lookup[v.id] then
        table.insert(outTable, v)
      end
    end
    return outTable
  end

  local function OnCSActivityArknightsRefreshAdRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
      if fCallback then
        local newADs = res.activity_info.arknights_recruit_info.board_infos[type].candidate_recruit_ads
        local adInfos = FilterById(newADs, res.activity_info.arknights_recruit_info.ad_info)
        fCallback(adInfos)
      end
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsRefreshAdReq:New()
  Req.activity_id = activityID
  Req.type = type
  Req:Request(OnCSActivityArknightsRefreshAdRes)
end

-- Original source @ActivityServer.lua, lines 5440-5467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendArkRecruitChooseHeroReq]
ActivityServer.SendArkRecruitChooseHeroReq = function(self, activityID, type, heroId, fCallback)
  local function OnCSActivityArknightsChooseHeroRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      if fCallback then
        local heroinfos = res.activity_info.arknights_recruit_info.hero_infos
        local heroinfo = {}
        for index, hero in ipairs(heroinfos) do
          if hero.id == heroId then
            heroinfo = hero
            break
          end
        end
        fCallback(res.data_change, res.expand_info, heroinfo)
      end
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsChooseHeroReq:New()
  Req.activity_id = activityID
  Req.type = type
  Req.hero_id = heroId
  Req:Request(OnCSActivityArknightsChooseHeroRes)
end

-- Original source @ActivityServer.lua, lines 5470-5487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendArkRecruitBookAwardReq]
ActivityServer.SendArkRecruitBookAwardReq = function(self, activityID, bIsAll, collectId)
  local function OnCSActivityArknightsReceiveCollectRewardRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsReceiveCollectRewardReq:New()
  Req.activity_id = activityID
  Req.isAll = bIsAll or false
  Req.collect_id = collectId or 0
  Req:Request(OnCSActivityArknightsReceiveCollectRewardRes)
end

-- Original source @ActivityServer.lua, lines 5490-5505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendArkRecruitMpStoneTipsReq]
ActivityServer.SendArkRecruitMpStoneTipsReq = function(self, activityID, fCallBack)
  local function OnCSActivityArknightsUpdateMPMoneyNoticeRes(res)
    if res.result == 0 then
      if fCallBack then
        fCallBack(res.mp_money_update_time)
      end
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsUpdateMPMoneyNoticeReq:New()
  Req.activity_id = activityID
  Req:Request(OnCSActivityArknightsUpdateMPMoneyNoticeRes)
end

-- Original source @ActivityServer.lua, lines 5508-5511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsArkRecruitRedDot]
ActivityServer.IsArkRecruitRedDot = function(self, activityID, recruit_info)
  return self:IsArkRecruitRedDot_Recruit(recruit_info.board_infos) or self:IsArkRecruitRedDot_Book(recruit_info.hero_infos, recruit_info.collect_infos)
end

-- Original source @ActivityServer.lua, lines 5513-5520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsArkRecruitRedDot_Recruit]
ActivityServer.IsArkRecruitRedDot_Recruit = function(self, board_infos)
  for index, value in ipairs(board_infos) do
    if value.state == 2 then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 5522-5540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsArkRecruitRedDot_Book]
ActivityServer.IsArkRecruitRedDot_Book = function(self, heroInfo, collectionInfo)
  local heroIsFullTable = {}
  for index, hero in ipairs(heroInfo) do
    heroIsFullTable[hero.id] = hero.level == 3
  end
  local bReddot = false
  for index, collection in ipairs(collectionInfo) do
    local bReceive = not collection.received
    for i, id in ipairs(collection.hero_ids) do
      if not heroIsFullTable[id] then
        bReceive = false
      end
    end
    bReddot = bReddot or bReceive
  end
  return bReddot
end

-- Original source @ActivityServer.lua, lines 5545-5562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTaraLikeReq]
ActivityServer.SendTaraLikeReq = function(self, activityID, message_id)
  local function OnFunc(res)
    if res.result == 0 then
      if res.activity_info then
        res.activity_info.gold_id = res.gain_currency_id
        
        res.activity_info.gold_num = res.gain_currency_num
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActTaraTrainingTravel:Invoke(true)
    end
  end

  local Req = pb.CSActivityAhsarahTravelLikeReq:New()
  Req.activity_id = activityID
  Req.message_id = message_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5565-5579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTaraCommentReq]
ActivityServer.SendTaraCommentReq = function(self, activityID, message_id, reply_id, player_reply_id)
  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActTaraTrainingTravel:Invoke(true)
    end
  end

  local Req = pb.CSActivityAhsarahTravelReplyReq:New()
  Req.activity_id = activityID
  Req.message_id = message_id
  Req.reply_id = reply_id or 0
  Req.player_reply_id = player_reply_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5582-5594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTaraSwitchReq]
ActivityServer.SendTaraSwitchReq = function(self, activityID, hero_id)
  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActTaraTrainingTravel:Invoke()
    end
  end

  local Req = pb.CSActivityAhsarahTravelTrackReq:New()
  Req.activity_id = activityID
  Req.hero_id = hero_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5597-5610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTaraMinRewardReq]
ActivityServer.SendTaraMinRewardReq = function(self, activityID, reply_id)
  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActTaraTrainingTravel:Invoke(true)
    end
  end

  local Req = pb.CSActivityAhsarahTravelReceiveReplyRewardReq:New()
  Req.activity_id = activityID
  Req.reply_id = reply_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5613-5626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendTaraMaxRewardReq]
ActivityServer.SendTaraMaxRewardReq = function(self, activityID, hero_id)
  local function OnFunc(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActTaraTrainingTravel:Invoke(true)
    end
  end

  local Req = pb.CSActivityAhsarahTravelReceiveLineRewardReq:New()
  Req.activity_id = activityID
  Req.hero_id = hero_id
  Req:Request(OnFunc)
end

-- Original source @ActivityServer.lua, lines 5632-5658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByMorgenGame]
ActivityServer.GetReddotStateByMorgenGame = function(self, activityInfo)
  local morgenInfo = activityInfo.arknights_game_info
  local curCycle = 1
  if morgenInfo.best_match_record.result and morgenInfo.best_match_record.result == 3 then
    curCycle = morgenInfo.best_match_record.cycle + 1
  elseif morgenInfo.best_match_record.time ~= 0 then
    curCycle = morgenInfo.best_match_record.cycle
  end
  for i, reward in ipairs(morgenInfo.rewards) do
    if reward.type == 0 then
      if curCycle > reward.cycle and not reward.received then
        return true
      end
    elseif reward.type == 1 then
      if morgenInfo.gain_money_num >= reward.need_money_num and not reward.received then
        return true
      end
    elseif reward.type == 2 and morgenInfo.meet_reward_npc and not reward.received then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 5661-5680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMorgenGetAwardReq]
ActivityServer.SendMorgenGetAwardReq = function(self, activityID, reward_id, fCallBack)
  local function OnCSMorgenGetAwardRes(res)
    if res.result == 0 then
      if fCallBack then
        fCallBack(res.activity_info.arknights_game_info.rewards)
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsGameReceiveCycleRewardReq:New()
  Req.activity_id = activityID
  Req.reward_id = reward_id
  Req:Request(OnCSMorgenGetAwardRes)
end

-- Original source @ActivityServer.lua, lines 5683-5698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMorgenExploreStartReq]
ActivityServer.SendMorgenExploreStartReq = function(self, activityID, fCallBack)
  local function OnCSActivityArknightsGameExploreStartRes(res)
    if res.result == 0 then
      if fCallBack then
        fCallBack(res.records)
      end
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsGameExploreStartReq:New()
  Req.activity_id = activityID
  Req:Request(OnCSActivityArknightsGameExploreStartRes)
end

-- Original source @ActivityServer.lua, lines 5701-5716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMorgenExploreEndReq]
ActivityServer.SendMorgenExploreEndReq = function(self, activityID, event_id)
  local function OnCSActivityArknightsGameExploreEndRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityArknightsGameExploreEndReq:New()
  Req.activity_id = activityID
  Req.event_id = event_id
  Req:Request(OnCSActivityArknightsGameExploreEndRes)
end

-- Original source @ActivityServer.lua, lines 5719-5735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMagicTowerStartReq]
ActivityServer.SendMagicTowerStartReq = function(self, activityID)
  local function OnCSActivityArknightsGameStartRes(res)
    if res.result == 0 then
      logwarning("[Magic_Tower] GameStartRes Success!")
    else
      logwarning("[Magic_Tower] GameStartRes Failed!")
      return
    end
  end

  local Req = pb.CSActivityArknightsGameStartReq:New()
  Req.activity_id = activityID
  Req:Request(OnCSActivityArknightsGameStartRes)
end

-- Original source @ActivityServer.lua, lines 5738-5761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMagicTowerEndReq]
ActivityServer.SendMagicTowerEndReq = function(self, activityID, gainMoneyNum, exitType, level, isMeetRewardNpc, gameState, checkSum)
  local function OnCSActivityArknightsGameEndRes(res)
    if res.result == 0 then
      logwarning("[Magic_Tower] GameEndRes Success!")
      
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityMagicTowerLmbChange:Invoke(res.gain_money_num)
    else
      logerror("[Magic_Tower] GameEndRes Failed!")
      return
    end
  end

  local Req = pb.CSActivityArknightsGameEndReq:New()
  Req.activity_id = activityID
  Req.gain_money_num = gainMoneyNum
  Req.result = exitType
  Req.level = level
  Req.meet_reward_npc = isMeetRewardNpc
  Req.game_state = gameState
  Req.checksum = checkSum
  Req:Request(OnCSActivityArknightsGameEndRes)
end

-- Original source @ActivityServer.lua, lines 5774-5799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendDogTagCollectionModifyPosReq]
ActivityServer.SendDogTagCollectionModifyPosReq = function(self, activityID, dogTagGID, dogTagID, opType)
  self._dogTagModifyPosLastTime = self._dogTagModifyPosLastTime or 0
  local currentTime = os.clock()
  if currentTime - self._dogTagModifyPosLastTime < 0.2 then
    logwarning("[Dog_Tag_Pos_Req] 狗牌位置修改协议冷却中，跳过发送: ", dogTagGID, opType)
    return false
  end
  self._dogTagModifyPosLastTime = currentTime

  local function OnActivityRes(res)
    loginfo("[Dog_Tag_Pos_Req] 收到回包: ", dogTagGID, opType, tostring(res.result))
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDogTagPosChange:Invoke(activityID, opType, dogTagGID)
    end
  end

  local Req = pb.CSActivityDogTagCollectionModifyPosReq:New()
  loginfo("[Dog_Tag_Pos_Req] 发送请求: ", dogTagGID, opType)
  Req.activity_id = activityID
  Req.dog_tag_gid = dogTagGID
  Req.dog_tag_id = dogTagID
  Req:Request(OnActivityRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @ActivityServer.lua, lines 5802-5813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendDogTagCollectionSubmitReq]
ActivityServer.SendDogTagCollectionSubmitReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDogTagSubmit:Invoke(activityID, res.reward_id)
    end
  end

  local Req = pb.CSActivityDogTagCollectionSubmitReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5816-5837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendDogTagCollectionPreSelectRewardReq]
ActivityServer.SendDogTagCollectionPreSelectRewardReq = function(self, activityID, rewardInfos)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDogTagPreSelect:Invoke(activityID)
    end
  end

  local Req = pb.CSActivityDogTagCollectionPreSelectRewardReq:New()
  Req.activity_id = activityID
  Req.select_reward = {}
  for _, value in ipairs(rewardInfos) do
    local dogTagRewardInfo = pb.DogTagRewardInfo:New()
    dogTagRewardInfo.id = value.id
    dogTagRewardInfo.state = value.state
    dogTagRewardInfo.slot = value.slot
    table.insert(Req.select_reward, dogTagRewardInfo)
  end
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5840-5859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendDogTagCollectionGetRewardReq]
ActivityServer.SendDogTagCollectionGetRewardReq = function(self, activityID, rewardInfo)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityExchangeReward:Invoke(res.data_change)
      self.Events.evtActivityDogTagSubmit:Invoke(activityID)
    end
  end

  local Req = pb.CSActivityDogTagCollectionGetRewardReq:New()
  Req.activity_id = activityID
  local dogTagRewardInfo = pb.DogTagRewardInfo:New()
  dogTagRewardInfo.id = rewardInfo.id
  dogTagRewardInfo.state = rewardInfo.state
  dogTagRewardInfo.slot = rewardInfo.slot
  Req.reward_info = dogTagRewardInfo
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5864-5877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqNewYearEveComment]
ActivityServer.ReqNewYearEveComment = function(self, activityID, message_id, reply_id, player_reply_id)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerReplyReq:New()
  Req.activity_id = activityID
  Req.message_id = message_id
  Req.reply_id = reply_id
  Req.player_reply_id = player_reply_id
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5880-5891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqNewYearEveReceive]
ActivityServer.ReqNewYearEveReceive = function(self, activityID, reply_id)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityExchangeReward:Invoke(res.data_change, res.expand_info)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerReceiveReplyRewardReq:New()
  Req.activity_id = activityID
  Req.reply_id = reply_id
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5895-5906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardReq]
ActivityServer.SendMaEveDinnerGetCardReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next1, res.cards)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerDrawReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5909-5919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardFlowsReq]
ActivityServer.SendMaEveDinnerGetCardFlowsReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next2, res.card_flows)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerCardFlowsReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5922-5932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardPackFlowsReq]
ActivityServer.SendMaEveDinnerGetCardPackFlowsReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next3, res.card_pack_flows)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerCardPackFlowsReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5935-5947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnCSMaEveDinnerNewCardNtf]
ActivityServer.OnCSMaEveDinnerNewCardNtf = function(self, ntf)
  local activityID = ntf and ntf.activity_id
  if not activityID then
    return
  end
  local bActivityValid = self.AllActivityInfos[activityID] and not self.AllActivityInfos[activityID].isPreview
  if bActivityValid then
    if self.AllActivityInfos[activityID] and self.AllActivityInfos[activityID].ahsarah_eve_dinner_info then
      self.AllActivityInfos[activityID].ahsarah_eve_dinner_info.is_new_card_received = true
    end
    Server.ActivityServer:InitSingleActivityInfo(activityID)
  end
end

-- Original source @ActivityServer.lua, lines 5949-5969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:OnCSActivityCurrencyChangeNtf]
ActivityServer.OnCSActivityCurrencyChangeNtf = function(self, ntf)
  logerror("ActivityServer:OnCSActivityCurrencyChangeNtf received ntf, updating currency infos and activity infos if needed.")
  if not ntf or not ntf.infos then
    return
  end
  self._currency_infos = self._currency_infos or {}
  for _, newInfo in ipairs(ntf.infos) do
    for _, oldInfo in ipairs(self._currency_infos) do
      if oldInfo.id == newInfo.id then
        oldInfo.num = newInfo.num
        break
      end
    end
  end
  self:UpdateServerActivityCurrency(ntf.infos)
end

-- Original source @ActivityServer.lua, lines 5972-5985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardUnreadListReq]
ActivityServer.SendMaEveDinnerGetCardUnreadListReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      if self.AllActivityInfos[activityID] and self.AllActivityInfos[activityID].ahsarah_eve_dinner_info then
        self.AllActivityInfos[activityID].ahsarah_eve_dinner_info.is_new_card_received = false
      end
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next4, res.unread_cards)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerCardUnreadReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 5988-6001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerSendCardReq]
ActivityServer.SendMaEveDinnerSendCardReq = function(self, activityID, playerID, cardID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next5)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerSendCardReq:New()
  Req.activity_id = activityID
  Req.target_player_id = playerID
  Req.card_id = cardID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6004-6015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardEventFlowsReq]
ActivityServer.SendMaEveDinnerGetCardEventFlowsReq = function(self, activityID, cardID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next6, cardID, res.card_event_flows)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerCardEventFlowsReq:New()
  Req.activity_id = activityID
  Req.card_id = cardID
  Req:Request(OnActivityRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 6018-6049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerDoEventReq]
ActivityServer.SendMaEveDinnerDoEventReq = function(self, activityID, eventID, slotInfos)
  local function OnActivityRes(res)
    if res.result == 0 then
      local data = {
        eventEndingID = res.ending_id,
        
        animationID = res.animation_id,
        desc = res.desc,
        slotInfos = res.slot_infos,
        newCardList = res.new_card_list
      }
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityID, EActSubInteractive.Next7, data)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerExcuteReq:New()
  Req.activity_id = activityID
  Req.event_id = eventID
  Req.slot_infos = {}
  for _, value in ipairs(slotInfos) do
    local slotInfo = pb.ActSlotInfo:New()
    slotInfo.slot_id = value.slotID
    slotInfo.slot_type = value.slotType
    slotInfo.item_id = value.itemID
    table.insert(Req.slot_infos, slotInfo)
  end
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6052-6066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMaEveDinnerGetCardRewardReq]
ActivityServer.SendMaEveDinnerGetCardRewardReq = function(self, activityID, rewardID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityExchangeChange:Invoke(activityID)
      self.Events.evtActivityExchangeReward:Invoke(res.data_change, res.expand_info)
    end
  end

  local Req = pb.CSActivityAhsarahEveDinnerGetRewardReq:New()
  Req.activity_id = activityID
  Req.reward_id = rewardID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6074-6101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOperatorSkinDailyAwardReceiveReq]
ActivityServer.SendOperatorSkinDailyAwardReceiveReq = function(self, activityId, fCallback)
  if not activityId then
    logwarning("ActivityServer:SendOperatorSkinDailyAwardReceiveReq missing requried parameters")
    return
  end

  local function fOnHeroSkinExchangeReceiveDailyRewawrd(res)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityTaskChange:Invoke(activityId)
      self.Events.evtActivityUpdateRedDot:Invoke({
        res.activity_info
      })
    else
      logerror("[OperatorSkin] ActivityHeroSkinExchangeReceiveDailyRewardRes failed ", activityId)
    end
  end

  local req = pb.CSActivityHeroSkinExchangeReceiveDailyRewardReq:New()
  req.activity_id = activityId
  req:Request(fOnHeroSkinExchangeReceiveDailyRewawrd)
end

-- Original source @ActivityServer.lua, lines 6109-6139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOperatorSkinReceiveChapterReward]
ActivityServer.SendOperatorSkinReceiveChapterReward = function(self, activityId, timeline, chapterId, fCallback)
  if not activityId then
    logwarning("ActivityServer:SendOperatorSkinReceiveChapterReward missing required parameters")
    return
  end

  local function fOnActivityReceiveSequenceAwardReq(res)
    if res.result == 0 then
      if fCallback then
        fCallback(res)
      end
      self:UpdateServerActivityInfoList(res.activity_infos, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityId)
      self.Events.evtFilingOnSequenceItemReceived:Invoke(timeline, chapterId)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityUpdateRedDot:Invoke(res.activity_infos)
    end
  end

  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  local req = pb.CSActivityReceiveSequenceAwardReq:New()
  req.activity_id = activityId
  req.task_line = timeline or 0
  req.sequence_order = chapterId or 0
  req:Request(fOnActivityReceiveSequenceAwardReq)
end

-- Original source @ActivityServer.lua, lines 6146-6171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOperatorSkinPlayChapterVideo]
ActivityServer.SendOperatorSkinPlayChapterVideo = function(self, activityId, chapterId, fCallback)
  if not activityId or not chapterId then
    logwarning("ActivityServer:SendOperatorSkinPlayChapterVideo missing required parameters")
    return
  end

  local function fOnActivityTrigger(res)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, nil)
    else
      logerror("[OperatorSkin] ActivityTriggerRes failed ", activityId, chapterId)
    end
  end

  local req = pb.CSActivityTriggerReq:New()
  req.activity_id = activityId
  req.sequence_id = chapterId
  req:Request(fOnActivityTrigger)
end

-- Original source @ActivityServer.lua, lines 6179-6218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOperatorSkinExchangeCollect]
ActivityServer.SendOperatorSkinExchangeCollect = function(self, activityId, exchangeId, bIsCollect, fCallback)
  if not (activityId and exchangeId) or bIsCollect == nil then
    logwarning("ActivityServer:SendOperatorSkinExchangeCollect missing required parameters")
    return
  end

  local function fOnActivityFocusExchangeRes(res)
    if res.result == 0 then
      local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
      if activityInfo then
        for _, exchangeItem in ipairs(activityInfo.prop_exchange_items or {}) do
          if exchangeItem.exchange_id == exchangeId then
            exchangeItem.is_focus = bIsCollect
            break
          end
        end
        self:UpdateServerActivityInfoList({activityInfo}, nil)
        self.Events.evtActivityUpdateRedDot:Invoke({activityInfo})
      end
      if fCallback then
        fCallback()
      end
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityId, EActSubInteractive.Next2)
    else
      logerror("[OperatorSkin] ActivityFocusExchangeRes failed ", activityId, exchangeId, bIsCollect)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local req = pb.CSActivityFocusExchangeReq:New()
  req.activity_id = activityId
  req.exchange_id = exchangeId
  req.is_focus = bIsCollect
  req:Request(fOnActivityFocusExchangeRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 6227-6257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendOperatorSkinExchange]
ActivityServer.SendOperatorSkinExchange = function(self, activityId, exchangeId, planId, time, fCallback)
  if not (activityId and exchangeId) or not planId then
    logwarning("ActivityServer:SendOperatorSkinExchange missing requried parameters")
    return
  end
  loginfo("ActivityServer:SendOperatorSkinExchange exchangeId:", exchangeId, " planId:", planId)

  local function fOnAction(res)
    if res.result == 0 then
      if fCallback then
        fCallback(res)
      end
      self:UpdateLocalActivityCurrency(res.activity_infos)
      self:UpdateServerActivityInfoList(res.activity_infos, res.currency_infos)
      self.Events.evtActivityUpdateRedDot:Invoke(res.activity_infos)
      self.Events.evtActivityDataUpdateGeneral:Invoke(activityId, EActSubInteractive.Next1)
    end
    self.Events.evtActivityDataUpdateGeneral:Invoke("KEY_ErrorTipIfNeeded", res)
  end

  local req = pb.CSActivityPropExchangeReq:New()
  req.activity_id = activityId
  req.exchange_id = exchangeId
  req.plan_id = planId
  req.time = time or 1
  req:Request(fOnAction)
end

-- Original source @ActivityServer.lua, lines 6263-6270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinChapterInfo]
ActivityServer.GetOperatorSkinChapterInfo = function(self, activityInfo, chapterId)
  local heroSkinExchangeInfo = setdefault(activityInfo, {}).hero_skin_exchange_info
  local heroSkinSequenceInfo = setdefault(heroSkinExchangeInfo, {}).sequence_info
  return heroSkinSequenceInfo and heroSkinSequenceInfo[chapterId]
end

-- Original source @ActivityServer.lua, lines 6276-6287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinChapterTaskInfos]
ActivityServer.GetOperatorSkinChapterTaskInfos = function(self, activityInfo, chapterId)
  local taskInfos = setdefault(setdefault(activityInfo, {}).task_info, {})
  local chapterTaskInfos = {}
  for _, taskInfo in ipairs(taskInfos) do
    if taskInfo.sequence_order == chapterId then
      table.insert(chapterTaskInfos, taskInfo)
    end
  end
  return chapterTaskInfos
end

-- Original source @ActivityServer.lua, lines 6292-6296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinTaskStarNum]
ActivityServer.GetOperatorSkinTaskStarNum = function(self, taskInfo)
  local award = taskInfo and taskInfo.awards and taskInfo.awards[1]
  return award and award.prop and award.prop.num or 0
end

-- Original source @ActivityServer.lua, lines 6301-6305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsOperatorSkinTaskCompleted]
ActivityServer.IsOperatorSkinTaskCompleted = function(self, taskInfo)
  local taskState = taskInfo and taskInfo.state
  return taskState == ActivityTaskState.ActivityTaskStateCompleted or taskState == ActivityTaskState.ActivityTaskStateRewarded
end

-- Original source @ActivityServer.lua, lines 6311-6330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinChapterCompletedStarCount]
ActivityServer.GetOperatorSkinChapterCompletedStarCount = function(self, activityInfo, chapterId)
  local completedStarNum = 0
  local chapterInfo = self:GetOperatorSkinChapterInfo(activityInfo, chapterId)
  if not chapterInfo then
    loginfo("ActivityServer:GetOperatorSkinChapterCompletedStarCount chapter not found ", chapterId)
    return completedStarNum
  end
  local chapterTaskInfos = self:GetOperatorSkinChapterTaskInfos(activityInfo, chapterId)
  for _, taskInfo in ipairs(chapterTaskInfos) do
    if self:IsOperatorSkinTaskCompleted(taskInfo) then
      completedStarNum = completedStarNum + self:GetOperatorSkinTaskStarNum(taskInfo)
    end
  end
  return completedStarNum
end

-- Original source @ActivityServer.lua, lines 6338-6350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckOperatorSkinChapterCompleted]
ActivityServer.CheckOperatorSkinChapterCompleted = function(self, activityInfo, chapterId)
  local chapterInfo = self:GetOperatorSkinChapterInfo(activityInfo, chapterId)
  if not chapterInfo then
    loginfo("ActivityServer:CheckOperatorSkinChapterCompleted chapter not found ", chapterId)
    return false
  end
  local chapterRequiredStarNum = chapterInfo.required_star_num
  local completedStarNum = self:GetOperatorSkinChapterCompletedStarCount(activityInfo, chapterId)
  return chapterRequiredStarNum <= completedStarNum
end

-- Original source @ActivityServer.lua, lines 6359-6376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinChapterUnlockedTimestamp]
ActivityServer.GetOperatorSkinChapterUnlockedTimestamp = function(self, activityInfo, chapterId)
  local chapterInfo = self:GetOperatorSkinChapterInfo(activityInfo, chapterId)
  local chapterTaskInfos = self:GetOperatorSkinChapterTaskInfos(activityInfo, chapterId)
  if not (chapterInfo and chapterTaskInfos) or #chapterTaskInfos == 0 then
    return false, activityInfo and activityInfo.next_refresh_time
  end
  local chapterTaskInfo = chapterTaskInfos[1]
  local chapterStartTime = chapterTaskInfo and chapterTaskInfo.start_time
  local curTimestamp = Facade.ClockManager:GetServerTimestamp()
  return chapterStartTime <= curTimestamp, chapterStartTime
end

-- Original source @ActivityServer.lua, lines 6381-6422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:CheckOperatorSkinExchangeable]
ActivityServer.CheckOperatorSkinExchangeable = function(self, activityInfo)
  if not activityInfo then
    return false
  end

  local function IsExpireFunc(time)
    local curTime = TimeUtil.GetCurrentTime()
    if time and type(time) == "number" then
      return time < curTime
    else
      return true
    end
  end

  local function IsRemainingFunc(min, max)
    if min and max and type(max) == "number" and type(min) == "number" then
      return 0 < max - min
    else
      return false
    end
  end

  for index, item in ipairs(activityInfo.prop_exchange_items or {}) do
    if item.is_focus and IsExpireFunc(item.unlock_time) and IsRemainingFunc(item.exchanged_count, item.exchange_count_max) then
      for _, plan in ipairs(item.plans or {}) do
        for _, prop in ipairs(plan.prop or {}) do
          if self:CheckExchangeCostList({prop}) then
            return true
          end
          break
        end
        break
      end
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 6428-6433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinChapterRewards]
ActivityServer.GetOperatorSkinChapterRewards = function(self, activityInfo, chapterId)
  local chapterInfo = self:GetOperatorSkinChapterInfo(activityInfo, chapterId)
  local chapterRewards = chapterInfo and chapterInfo.rewards
  return chapterRewards or {}
end

-- Original source @ActivityServer.lua, lines 6439-6490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetOperatorSkinModuleKey]
ActivityServer.GetOperatorSkinModuleKey = function(self, activityId, activityType)
  local function fNewData(moduleKey, id, type)
    if _WITH_EDITOR then
      local bMissingModuleKey = not moduleKey or moduleKey == ""
      
      local bMissingIdAndType = not id and not type
      if bMissingModuleKey or bMissingIdAndType then
        return {id = -1, type = -1}
      end
    end
    return {
      moduleKey = moduleKey,
      id = id,
      type = type
    }
  end

  local function fCheckData(item)
    return item.id == activityId or item.type == activityType
  end

  local moduleKeyMaps = {
    fNewData("ZoyaGraffitiOnly", nil, ActivityType.ActivityTypeHeroSkinExchange)
  }
  local bHDDownloadStatus = LiteDownloadManager:IsHDDownloadStatus()
  for idx, moduleKeyItem in ipairs(moduleKeyMaps) do
    if fCheckData(moduleKeyItem) then
      local moduleName = moduleKeyItem.moduleKey
      if bHDDownloadStatus then
        moduleName = LiteDownloadManager:GetHDRuntimeNameByModuleName(moduleName)
      end
      loginfo("ActivityServer:GetOperatorSkinModuleKey [", idx, "] ", moduleKeyItem.moduleKey)
      return moduleName
    end
  end
  return nil
end

-- Original source @ActivityServer.lua, lines 6496-6526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendEmbeddedWishReopenReq]
ActivityServer.SendEmbeddedWishReopenReq = function(self, activityId, subActivityId, fCallback)
  local req = pb.CSActivityAggregationSetReturnReq:New()
  req.activity_id = activityId
  req.sub_activity_id = subActivityId
  req.want_return = true

  local function Callback(res)
    if res.result == 0 then
      local activityInfo = self.AllActivityInfos[activityId]
      if activityInfo then
        for _, aggregationInfo in pairs(activityInfo.multi_act_aggregation_info.aggregation_infos) do
          if aggregationInfo.activity_id == subActivityId then
            aggregationInfo.want_return = true
            break
          end
        end
      end
    else
      logerror("ActivityServer:SendEmbeddedWishReopenReq failed with code ", res.result)
    end
    if fCallback then
      fCallback(res)
    end
  end

  req:Request(Callback)
end

-- Original source @ActivityServer.lua, lines 6532-6545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMa1RedEnvelopeReceiveFreeRedEnvelopeReq]
ActivityServer.SendMa1RedEnvelopeReceiveFreeRedEnvelopeReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityMa1RedEnvelopeReceiveRewardReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6548-6562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMa1RedEnvelopeSavePicReq]
ActivityServer.SendMa1RedEnvelopeSavePicReq = function(self, activityID, chosenContentID, picPlayerInfos)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityMa1RedEnvelopeSavePicReq:New()
  Req.activity_id = activityID
  Req.chosen_content_id = chosenContentID
  Req.pic_player_info = picPlayerInfos
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6565-6580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMa1RedEnvelopeMakeReq]
ActivityServer.SendMa1RedEnvelopeMakeReq = function(self, activityID, type, num, bIsFirst)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtMa1RedEnvelopeMakeTaskReward:Invoke(res.data_change, res.expand_info, bIsFirst)
    else
      return
    end
  end

  local Req = pb.CSActivityMa1RedEnvelopeMakeReq:New()
  Req.activity_id = activityID
  Req.type = type
  Req.num = num
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6583-6588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMa1RedEnvelopeGetPicReq]
ActivityServer.SendMa1RedEnvelopeGetPicReq = function(self, activityID, playerID, fCallback)
  local Req = pb.CSActivityMa1RedEnvelopeGetPicReq:New()
  Req.activity_id = activityID
  Req.player_id = playerID
  Req:Request(fCallback, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 6590-6603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendMa1RedEnvelopeGetHistoryReq]
ActivityServer.SendMa1RedEnvelopeGetHistoryReq = function(self, activityID, historyType, fCallback)
  local function OnActivityRes(res)
    if res.result == 0 then
      fCallback(historyType, res.events or {})
    else
      fCallback(historyType, {})
    end
  end

  local Req = pb.CSActivityMa1RedEnvelopeGetHistoryReq:New()
  Req.activity_id = activityID
  Req.history_type = historyType
  Req:Request(OnActivityRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 6605-6608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByRedEnvelope]
ActivityServer.GetReddotStateByRedEnvelope = function(self, activityID, activityInfo)
  local allInfo = activityInfo.ma1_red_envelope_info
  return not allInfo.free_red_envelope_received and Server.RoleInfoServer.seasonLevel >= tonumber(allInfo.free_red_envelope_level)
end

-- Original source @ActivityServer.lua, lines 6610-6621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByHavvkDesign]
ActivityServer.GetReddotStateByHavvkDesign = function(self, activityID, activityInfo)
  local allInfo = activityInfo.haavk_operation_info
  if allInfo == nil or allInfo.daily_received == nil then
    return false
  end
  if allInfo.daily_received_time >= allInfo.daily_received_max_time then
    return false
  end
  return not allInfo.daily_received
end

-- Original source @ActivityServer.lua, lines 6626-6670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByRainbowSixSiegeMainPanel]
ActivityServer.GetReddotStateByRainbowSixSiegeMainPanel = function(self, activityID, activityInfo)
  if activityInfo.finished then
    return false
  end
  local bHasDailyReddot = activityInfo.rainbow_six_info and activityInfo.rainbow_six_info.daily_award_valid and not activityInfo.rainbow_six_info.daily_award_received
  local taskInfos = self:GetTaskInfosByActivityID(activityID)
  local bHasTaskReddot = false
  for _, taskInfo in ipairs(taskInfos or {}) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      bHasTaskReddot = true
      break
    end
  end
  local curLevel = activityInfo.currency_num
  local rewards = self:GetMilestonesReward(activityID)
  local bHasRewardReddot = false
  for _, reward in ipairs(rewards or {}) do
    local rewardLevel = reward.currency_num
    if curLevel < rewardLevel then
      break
    end
    local rewardProp = reward.prop and reward.prop[1]
    local rewardRecevied = rewardProp and rewardProp.received
    if not rewardRecevied then
      bHasRewardReddot = true
      break
    end
  end
  return bHasDailyReddot or bHasTaskReddot or bHasRewardReddot
end

-- Original source @ActivityServer.lua, lines 6679-6693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignReceiveFreeRewardReq]
ActivityServer.SendHavvkDesignReceiveFreeRewardReq = function(self, activityID, fCallback)
  local function OnActivityRes(res)
    if res.result == 0 then
      fCallback()
      
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationReceiveFreeOperationReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6696-6709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignReceiveDailyRewardReq]
ActivityServer.SendHavvkDesignReceiveDailyRewardReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationReceiveDailyRewardReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6712-6725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignStartReq]
ActivityServer.SendHavvkDesignStartReq = function(self, activityID, pay_way)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtHavvkDesignStartDesign:Invoke(4)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationStartReq:New()
  Req.activity_id = activityID
  Req.pay_way = pay_way
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6728-6740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignRefreshItemReq]
ActivityServer.SendHavvkDesignRefreshItemReq = function(self, activityID)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationRefreshReq:New()
  Req.activity_id = activityID
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6743-6760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignLockItemReq]
ActivityServer.SendHavvkDesignLockItemReq = function(self, activityID, choice_id, lock, fcallback)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityTaskChange:Invoke(activityID)
      if fcallback then
        fcallback(lock)
      end
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationLockReq:New()
  Req.activity_id = activityID
  Req.choice_id = choice_id
  Req.lock = lock
  Req:Request(OnActivityRes, {bEnableHighFrequency = true})
end

-- Original source @ActivityServer.lua, lines 6763-6783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignNestStepReq]
ActivityServer.SendHavvkDesignNestStepReq = function(self, activityID, choice_id, fCallback)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      if fCallback then
        logerror("ActivityServer:SendHavvkDesignNestStepReq fCallback")
        logerror("ActivityServer:SendHavvkDesignNestStepReq res.data_change:")
        logtable(res.data_change)
        fCallback(res.operation, res.data_change, res.expand_info)
      end
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationChooseReq:New()
  Req.activity_id = activityID
  Req.choice_id = choice_id
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6786-6800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendHavvkDesignPrefabReq]
ActivityServer.SendHavvkDesignPrefabReq = function(self, activityID, operation_id)
  local function OnActivityRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskChange:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      return
    end
  end

  local Req = pb.CSActivityHaavkOperationExchangeReq:New()
  Req.activity_id = activityID
  Req.operation_id = operation_id
  Req:Request(OnActivityRes)
end

-- Original source @ActivityServer.lua, lines 6807-6829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:SendRainbowSixRecevieDailyReward]
ActivityServer.SendRainbowSixRecevieDailyReward = function(self, activityId, fCallback)
  local function fRecevied(res)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
      self:UpdateLocalActivityCurrency({
        res.activity_info
      })
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
      self.Events.evtActivityTaskChange:Invoke(activityId)
      self.Events.evtActivityUpdateRedDot:Invoke({
        res.activity_info
      })
    else
      logerror("ActivityServer:SendRainbowSixRecevieDailyReward failed, result:", res.result)
    end
  end

  local req = pb.CSActivityRainbowSixReceiveDailyRewardReq:New()
  req.activity_id = activityId
  req:Request(fRecevied)
end

-- Original source @ActivityServer.lua, lines 6835-6853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqWhiteoutOperationSelectAndMove]
ActivityServer.ReqWhiteoutOperationSelectAndMove = function(self, activityID, nodeID, option_ids)
  local req = pb.CSActivityWhiteoutOperationSelectAndMoveReq:New()
  req.activity_id = activityID
  req.node_id = nodeID
  req.option_ids = {}
  for _, optionID in ipairs(option_ids or {}) do
    table.insert(req.option_ids, optionID)
  end

  local function fOnReqWhiteoutOperationSelectAndMoveRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
    else
      logerror("[ActivityServer] ReqWhiteoutOperationSelectAndMove failed, result:", res.result)
    end
  end

  req:Request(fOnReqWhiteoutOperationSelectAndMoveRes)
end

-- Original source @ActivityServer.lua, lines 6859-6878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqWhiteoutOperationBacktrack]
ActivityServer.ReqWhiteoutOperationBacktrack = function(self, activityID, nodeID, fCallback)
  local req = pb.CSActivityWhiteoutOperationBacktrackReq:New()
  req.activity_id = activityID
  req.node_id = nodeID

  local function fOnReqWhiteoutOperationBacktrackRes(res)
    local bSuccess = res.result == 0
    if bSuccess then
      self:UpdateServerActivityInfoList({
        res.activity_info
      }, res.currency_infos)
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
    else
      logerror("[ActivityServer] ReqWhiteoutOperationBacktrack failed, result:", res.result)
    end
    if fCallback then
      fCallback(bSuccess)
    end
  end

  req:Request(fOnReqWhiteoutOperationBacktrackRes)
end

-- Original source @ActivityServer.lua, lines 6881-6896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqWhiteoutOperationReceiveAvatar]
ActivityServer.ReqWhiteoutOperationReceiveAvatar = function(self, activityID, endingID)
  local req = pb.CSActivityWhiteoutOperationReceiveAvatarReq:New()
  req.activity_id = activityID
  req.ending_id = endingID

  local function fOnReqWhiteoutOperationReceiveAvatarRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      logerror("[ActivityServer] ReqWhiteoutOperationReceiveAvatar failed, result:", res.result)
    end
  end

  req:Request(fOnReqWhiteoutOperationReceiveAvatarRes)
end

-- Original source @ActivityServer.lua, lines 6899-6915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqWhiteoutOperationConfirmEnding]
ActivityServer.ReqWhiteoutOperationConfirmEnding = function(self, activityID, endingID)
  local req = pb.CSActivityWhiteoutOperationConfirmEndingReq:New()
  req.activity_id = activityID
  req.ending_id = endingID

  local function fOnReqWhiteoutOperationConfirmEndingRes(res)
    if res.result == 0 then
      self:UpdateServerActivityInfoList({
        res.activity_info
      })
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
      self.Events.evtActivityTaskReward:Invoke(res.data_change, res.expand_info)
    else
      logerror("[ActivityServer] ReqWhiteoutOperationConfirmEnding failed, result:", res.result)
    end
  end

  req:Request(fOnReqWhiteoutOperationConfirmEndingRes)
end

-- Original source @ActivityServer.lua, lines 6920-6935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqWhiteoutOperationGetEndingPathInfo]
ActivityServer.ReqWhiteoutOperationGetEndingPathInfo = function(self, activityID, fCallback)
  local req = pb.CSActivityWhiteoutOperationGetEndingPathInfoReq:New()
  req.activity_id = activityID

  local function fOnReqWhiteoutOperationGetEndingPathInfoRes(res)
    local bSuccess = res.result == 0
    if not bSuccess then
      logerror("[ActivityServer] ReqWhiteoutOperationGetEndingPathInfo failed, result:", res.result)
    end
    if fCallback then
      fCallback(bSuccess, res)
    end
  end

  req:Request(fOnReqWhiteoutOperationGetEndingPathInfoRes)
end

-- Original source @ActivityServer.lua, lines 6952-6955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetWhiteoutOperationInfo]
ActivityServer.GetWhiteoutOperationInfo = function(self, activityID)
  local activityInfo = self:GetActivityInfoByActivityID(activityID)
  return activityInfo and activityInfo.whiteout_operation_info or nil
end

-- Original source @ActivityServer.lua, lines 6961-6972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:IsWhiteoutSpecialMissionClaimable]
ActivityServer.IsWhiteoutSpecialMissionClaimable = function(self, activityID, taskID)
  if not taskID or taskID == 0 then
    return false
  end
  local taskInfoList = self:GetTaskInfosByActivityID(activityID)
  if not taskInfoList then
    return false
  end
  for _, taskInfo in ipairs(taskInfoList) do
    if taskInfo.task_id == taskID and taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 6977-6984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByWhiteoutMission]
ActivityServer.GetReddotStateByWhiteoutMission = function(self, activityID)
  for _, taskID in pairs(self.WhiteoutSpecialMissionTaskIDs) do
    if self:IsWhiteoutSpecialMissionClaimable(activityID, taskID) then
      return true
    end
  end
  return false
end

-- Original source @ActivityServer.lua, lines 6992-7014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByWhiteoutEnding]
ActivityServer.GetReddotStateByWhiteoutEnding = function(self, activityID)
  local whiteoutInfo = self:GetWhiteoutOperationInfo(activityID)
  if not whiteoutInfo or not whiteoutInfo.ending_list then
    return false
  end
  local bAvatarReceivable = false
  local bConfirmable = false
  local bAnyConfirmed = false
  for _, endingInfo in ipairs(whiteoutInfo.ending_list) do
    if endingInfo then
      if endingInfo.ending_type ~= 0 and not endingInfo.is_received then
        bAvatarReceivable = true
      end
      if endingInfo.ending_type == 1 then
        bConfirmable = true
      elseif endingInfo.ending_type == 2 then
        bAnyConfirmed = true
      end
    end
  end
  return bAvatarReceivable or bConfirmable and not bAnyConfirmed
end

-- Original source @ActivityServer.lua, lines 7019-7024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:GetReddotStateByWhiteoutOperation]
ActivityServer.GetReddotStateByWhiteoutOperation = function(self, activityID)
  if self:GetReddotStateByWhiteoutMission(activityID) then
    return true
  end
  return self:GetReddotStateByWhiteoutEnding(activityID)
end

-- Original source @ActivityServer.lua, lines 7030-7047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqActivityEvaluate]
ActivityServer.ReqActivityEvaluate = function(self, activityID, list, text)
  local req = pb.CSActivityEvaluateReq:New()
  req.actv_id = activityID
  req.evaluate_info_list = list
  req.free_feedback_text = text

  local function fOnReqActivityEvaluateRes(res)
    if res.result == 0 then
      loginfo("[ActivityServer] ReqActivityEvaluate success")
      local activityInfo = self:GetActivityInfoByActivityID(activityID)
      activityInfo.survey_state = 3
      self:UpdateServerActivityInfoList({activityInfo})
      self.Events.evtActivityInfoUpdate:Invoke(activityID)
    end
  end

  loginfo("[ActivityServer] ReqActivityEvaluate", req)
  req:Request(fOnReqActivityEvaluateRes)
end

-- Original source @ActivityServer.lua, lines 7050-7063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ActivityServer][string:ReqActivityEvaluateGetQuestionList]
ActivityServer.ReqActivityEvaluateGetQuestionList = function(self, activityID)
  local req = pb.CSActivityEvaluateGetReq:New()
  req.actv_id = activityID

  local function fOnReqActivityEvaluateGetQuestionListRes(res)
    if res.result == 0 then
      self.Events.evtActivityEvaluateGetQuestionList:Invoke(res.word_cloud_ratio_list, res.is_show)
    else
      logerror("[ActivityServer] ReqActivityEvaluateGetQuestionList failed, result:", res.result)
    end
  end

  req:Request(fOnReqActivityEvaluateGetQuestionListRes)
end

return ActivityServer
