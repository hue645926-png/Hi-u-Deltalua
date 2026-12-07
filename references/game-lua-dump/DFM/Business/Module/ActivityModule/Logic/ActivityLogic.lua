-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.Logic.ActivityLogic
-- Debug source: @ActivityLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/Logic/ActivityLogic.lua
-- Native chunk: module_bytecode/000157_ActivityLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityConfig = require("DFM.Business.Module.ActivityModule.ActivityConfig")
local ActivityRedDotLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityRedDotLogic")
local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local Safe = require("DFM.Business.DataStruct.Common.Base.Safe")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder
local ModuleTextLocalization = Facade.TableManager:GetTable("ModuleTextLocalization")
local HeroDataTable = Facade.TableManager:GetTable("Hero/HeroData")
local ACT_KEY_RECORD = "ACT_KEY_RECORD"
local ACT_INVALID = "ACT_INVALID"
local ACT_KEY_BETA_ENABLED = "ACT_KEY_BETA_ENABLED"
local ActivityLogic = {}
local ACTIVITY_CDN_ROOT = "Resource/Texture/Activity/"

function ActivityLogic.GetActivityCDNUrl(shortUrl)
  if not shortUrl or shortUrl == "" then
    return ""
  end
  return ACTIVITY_CDN_ROOT .. tostring(shortUrl)
end

function ActivityLogic.DoSomeThingProcess(...)
end

function ActivityLogic.ShowActivityPanelProcess(_groupID, activityID, bSendLog, leavingWay)
  local modeFilter = Module.Activity.Field:IsFilterByModeOn() and Server.ArmedForceServer:GetCurArmedForceMode() or nil
  local groupPresentationInfo = ActivityLogic.GetActivityGroupPresentationInfo(modeFilter)
  if Safe.SafeGetter(groupPresentationInfo, {
    1,
    "activities",
    1
  }) == nil then
    Module.CommonTips:ShowSimpleTip(ActivityConfig.Loc.NetworkFailure)
    Server.ActivityServer:InitActivityInfo()
    return
  end
  if _groupID and activityID and bSendLog == true then
    local mainpanel = Module.Activity.Field:GetMainPanel()
    local sort
    if mainpanel and mainpanel._GetActivitySortInTab then
      sort = mainpanel:_GetActivitySortInTab(activityID, _groupID)
    end
    LogAnalysisTool.DoSendActivityClientReportLog(5, tostring(_groupID), tostring(activityID), 0, nil, nil, sort)
  end
  local mainpanel = Module.Activity.Field:GetMainPanel()
  if mainpanel and mainpanel:IsInViewport() then
    mainpanel:Jump(_groupID, activityID, true)
    return
  end
  Server.ActivityServer:InitActivityInfo()
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSyetemActivity, UIName2ID.ActivityMainPanel, nil, ActivityLogic.OnMainPanelCreateFinished, nil, _groupID, activityID, bSendLog, leavingWay)
end

function ActivityLogic.ShowActPerspectiveProcess(flag)
  Server.ActivityServer:OnSetActPersonalized(flag)
end

function ActivityLogic.OnMainPanelCreateFinished(uiIns)
  Module.Activity.Field:SetMainPanel(uiIns)
end

function ActivityLogic.CloseMainPanelProcess()
  local mainpanel = Module.Activity.Field:GetMainPanel()
  if mainpanel then
    Facade.UIManager:CloseUI(mainpanel)
    Module.Activity.Field:SetMainPanel()
  end
end

function ActivityLogic.GetDailyUnLockInfo(modeLearn, actvType)
  if actvType ~= ActivityType.ActivityTypeDaily then
    return nil
  end
  local moduleUnlockInfo
  if modeLearn == 1 then
    moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleDailyTaskSOL)
  elseif modeLearn == 2 then
    moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleDailyTaskMP)
  end
  return moduleUnlockInfo
end

function ActivityLogic.GoForward(uiIns, anim)
  if not ActivityLogic.CheckClickInterval(1.0) then
    return
  end
  local currGroup = Module.Activity.Field:GetLasSelectedActivityGroupID()
  local currActivity = Module.Activity.Field:GetLastEnteredActivityID()
  Module.Activity.Config.evtNewGoBackward:Invoke(uiIns, anim)
end

function ActivityLogic.GoBackward(uiIns, anim)
  if not ActivityLogic.CheckClickInterval(1.0) then
    return
  end
  local currGroup = Module.Activity.Field:GetLasSelectedActivityGroupID()
  local currActivity = Module.Activity.Field:GetLastEnteredActivityID()
  Module.Activity.Config.evtNewGoForward:Invoke(uiIns, anim)
end

function ActivityLogic.JumpByID(Id)
  if Id then
    if Id == 0 then
      Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.Notjump)
    else
      Module.Jump:JumpByID(Id, nil, nil, nil, Module.Jump.Config.EJumpSourceType.Activity)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.JumpParamErrpr)
  end
end

function ActivityLogic.CanEnterActivity(activityInfo)
  if not activityInfo then
    return false
  end
  local now = Facade.ClockManager:GetLocalTimestamp()
  local unlockInfo = ActivityLogic.GetDailyUnLockInfo(activityInfo.mode_leaning, activityInfo.actv_type)
  local bDailyTaskLocked = unlockInfo and not unlockInfo.bIsUnlocked or false
  local bIsPreviewLocked = activityInfo.start_date ~= nil and now < activityInfo.start_date
  local bIsFinished = activityInfo.end_date ~= nil and activityInfo.end_date ~= 0 and now > activityInfo.end_date
  return not bDailyTaskLocked and not bIsPreviewLocked and not bIsFinished
end

function ActivityLogic.FilterTableByAnother(tableA, tableB, bReserve)
  if not tableA or not tableB then
    return false
  end
  bReserve = bReserve or true
  if bReserve == true then
    for i = #tableA, 1, -1 do
      local found = false
      for _, v in ipairs(tableB) do
        if tableA[i] == v then
          found = true
          break
        end
      end
      if not found then
        table.remove(tableA, i)
      end
    end
  else
    for i = #tableA, 1, -1 do
      local found = false
      for _, v in ipairs(tableB) do
        if tableA[i] == v then
          found = true
          break
        end
      end
      if found then
        table.remove(tableA, i)
      end
    end
  end
  return true
end

function ActivityLogic._GetBtnUiIns(parentUI, uiSlot, widgetType)
  if not uiSlot then
    return
  end
  if parentUI._ListWidgetByParentUI == nil then
    parentUI._ListWidgetByParentUI = {}
  end
  local uiIns, instanceID
  if widgetType == nil then
    Facade.UIManager:ClearSubUIByParent(parentUI, uiSlot)
    parentUI._ListWidgetByParentUI = nil
  elseif widgetType == 0 then
    for key, value in pairs(parentUI._ListWidgetByParentUI or {}) do
      if key == 1 then
        Facade.UIManager:RemoveSubUI(parentUI, UIName2ID.ActivityCommonButtonV2S1, value)
      else
        Facade.UIManager:RemoveSubUI(parentUI, UIName2ID.ActivityCommonButtonV2S2, value)
      end
    end
    parentUI._ListWidgetByParentUI = {}
  elseif widgetType == 1 then
    uiIns, instanceID = Facade.UIManager:AddSubUI(parentUI, UIName2ID.ActivityCommonButtonV2S1, uiSlot)
  elseif widgetType == 2 then
    uiIns, instanceID = Facade.UIManager:AddSubUI(parentUI, UIName2ID.ActivityCommonButtonV2S2, uiSlot)
  end
  if uiIns and instanceID then
    local btn = getfromweak(uiIns)
    if btn and parentUI._ListWidgetByParentUI then
      parentUI._ListWidgetByParentUI[widgetType] = instanceID
      return btn
    end
  end
  return nil
end

function ActivityLogic.GetCommonTaskIsCompleted(activityID, taskInfos)
  if not activityID then
    return false
  end
  local taskList = taskInfos or Server.ActivityServer:GetTaskInfosByActivityID(activityID) or {}
  for _, taskInfo in ipairs(taskList) do
    if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
      return true
    end
  end
  return false
end

function ActivityLogic.SetClaimBtnType(activityID, uiIns, bReceive)
  local bReward, txtStyle
  local textStyleTable = {
    [1] = "Highlight01",
    [2] = "Basic_White(50%)"
  }
  if bReceive == nil then
    bReward = Server.ActivityServer:GetReddotState(activityID)
  else
    bReward = bReceive
  end
  if bReward then
    uiIns:SetFinishType(0)
    txtStyle = 1
  else
    uiIns:SetFinishType(1)
    txtStyle = 2
  end
  uiIns:BP_SetMainTitle(Module.Activity.Config.Loc.RewardAll)
  local dfCommonButton = uiIns:Wnd("DFCommonButton", DFCommonButtonOnly)
  if dfCommonButton then
    if bReward then
      dfCommonButton:Visible()
    else
      dfCommonButton:HitTestInvisible()
    end
    local textBlockMain = uiIns:Wnd("DFCommonButton", DFCommonButtonOnly):Wnd("TextBlockMain", UITextBlock)
    if textBlockMain then
      local color = Facade.ColorManager:GetSlateColor(textStyleTable[txtStyle])
      textBlockMain:SetDefaultColorAndOpacity(color)
    end
  end
  return bReward
end

function ActivityLogic.GetFirstReward_Milestone(activityInfo)
  local currency = activityInfo.currency_num
  for milestoneIdx, reward in ipairs(activityInfo.milestone_award) do
    if currency >= reward.currency_num then
      local received = false
      for propIdx, prop in pairs(reward.prop) do
        if prop.received then
          received = true
        end
      end
      if not received then
        return milestoneIdx
      end
    end
  end
  return nil
end

function ActivityLogic.CanClaimFinalReward_Milestone(activityInfo)
  local milestoneIdx = activityInfo.milestone_award and #activityInfo.milestone_award
  if not milestoneIdx or not activityInfo.milestone_award[milestoneIdx] then
    return false
  end
  local reward = activityInfo.milestone_award[milestoneIdx]
  local currency = activityInfo.currency_num
  if currency < reward.currency_num then
    return false
  end
  for _, prop in pairs(reward.prop) do
    if prop.received then
      return false
    end
  end
  return true
end

function ActivityLogic.GetFirstReward_Tasks(activityInfo)
  for taskIdx, task in ipairs(activityInfo.task_info) do
    if task.state == ActivityTaskState.ActivityTaskStateCompleted then
      return taskIdx
    end
  end
  return nil
end

function ActivityLogic.MoveToRewardIndex(activityID, currencyNum)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityID)
  if not activityInfo then
    return false
  end
  local milestonesReward = Server.ActivityServer:GetMilestonesReward(activityID)
  if not milestonesReward then
    return false
  end
  local totalNum = currencyNum
  if not totalNum or type(totalNum) ~= "number" then
    totalNum = activityInfo.currency_num
    if not totalNum or totalNum == 0 then
      return false
    end
  end
  for index, milestones in ipairs(milestonesReward) do
    local rewardNum = milestones.currency_num or 0
    local bReceive = milestones.prop and milestones.prop[1] and milestones.prop[1].received or false
    if totalNum >= rewardNum and not bReceive then
      return index
    end
  end
  return false
end

function ActivityLogic.MoveToTargetByFrame(caller, textIns, progressIns, maxNum, source, target, startAnim, endAnim, fCallBack, frameCount, formatKey)
  loginfo("[heimu] ----- MoveToTargetByFrame Prepare -----")
  if isinvalid(caller) or isinvalid(textIns) or type(textIns.SetText) ~= "function" or tonumber(source) == nil or tonumber(target) == nil or target <= source then
    if fCallBack then
      fCallBack(false)
    end
    return
  end
  frameCount = setdefault(frameCount, 60)
  local defaultFormat = "%s/%s"
  local singleFormat = "%s"
  local step = 0.5
  local oneTime = 1 / frameCount
  
  local function onPlayAnim(anim)
    if caller and caller[anim] then
      loginfo("[heimu] updateText onPlayAnim")
      caller:PlayAnimation(caller[anim], 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
  
  local function onStopAnim(anim)
    if caller and caller[anim] then
      loginfo("[heimu] updateText onStopAnim")
      caller:PlayAnimation(caller[anim], caller[anim]:GetEndTime(), 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
  
  local function updateText()
    local function updateDisplay()
      if maxNum then
        local percent = math.min(source / maxNum, 1)
        
        progressIns:SetPercent(percent)
        local formatStr = formatKey or defaultFormat
        textIns:SetText(string.format(formatStr, math.floor(source), maxNum))
      else
        textIns:SetText(string.format(singleFormat, math.floor(source)))
      end
    end
    
    if not caller._bActUIShow then
      source = target
      updateDisplay()
      logwarning("[heimu] updateText UI isHide: ", caller)
      if startAnim then
        onStopAnim(startAnim)
      end
      if fCallBack then
        fCallBack(false)
      end
      return
    end
    source = source + step
    updateDisplay()
    if source < target then
      Timer.DelayCall(oneTime, function()
        updateText()
      end)
    else
      source = target
      updateDisplay()
      if endAnim then
        loginfo("[heimu] updateText successfully ended!")
        onPlayAnim(endAnim)
      else
        logwarning("[heimu] updateText error!!!")
        onStopAnim(endAnim)
      end
      if fCallBack then
        fCallBack(true)
      end
    end
  end
  
  if startAnim then
    onPlayAnim(startAnim)
  end
  updateText()
end

function ActivityLogic.truncateDecimal(num, decimalPlaces)
  if not num or type(num) ~= "number" then
    return num
  end
  decimalPlaces = decimalPlaces or 1
  local multiplier = 10 ^ decimalPlaces
  return math.floor(num * multiplier) / multiplier
end

function ActivityLogic.SelectByWeight(itemGroup, weightKey)
  weightKey = weightKey or "weight"
  if not itemGroup or #itemGroup == 0 then
    return nil
  end
  local totalWeight = 0
  for _, item in ipairs(itemGroup) do
    totalWeight = totalWeight + (item[weightKey] or 0)
  end
  if totalWeight <= 0 then
    return nil
  end
  local randomValue = math.random(1, totalWeight)
  local accumulatedWeight = 0
  for _, item in ipairs(itemGroup) do
    accumulatedWeight = accumulatedWeight + (item[weightKey] or 0)
    if randomValue <= accumulatedWeight then
      return item
    end
  end
  return nil
end

function ActivityLogic.CheckClickInterval(offsetTime)
  if offsetTime == nil or offsetTime < 0 then
    offsetTime = 0.1
  end
  local _localClicktime = Module.Activity.Field:GetClickTime() + offsetTime
  if offsetTime < _localClicktime and _localClicktime > Facade.ClockManager:GetLocalTimestamp() then
    return false
  end
  Module.Activity.Field:SetClickTime(Facade.ClockManager:GetLocalTimestamp())
  return true
end

function ActivityLogic.IsH5Activity(activityID)
  if activityID == nil then
    return false
  end
  local activityType = Server.ActivityServer:GetActivityTypeByActivityID(activityID)
  if activityType ~= ActivityType.ActivityTypeH5Template then
    return false
  end
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityID)
  if activityInfo and activityInfo.info3 then
    local arr = string.split(activityInfo.info3, ",") or {}
    if #arr == 1 then
      return true
    elseif #arr == 2 then
      if arr[1] == "0" then
        return true
      else
        return false
      end
    end
  end
  return false
end

function ActivityLogic.GetSubUiInst(caller, uiNavId, container, itemType, index)
  if caller == nil or uiNavId == nil or container == nil then
    return
  end
  if caller.subInstIdMap == nil then
    caller.subInstIdMap = {}
  end
  if caller.subInstIdMap[uiNavId] == nil then
    caller.subInstIdMap[uiNavId] = {}
  end
  if caller.subInstIdMap[uiNavId][tostring(container)] == nil then
    caller.subInstIdMap[uiNavId][tostring(container)] = {}
  end
  local uiIns, instanceID
  if itemType == nil then
    Facade.UIManager:ClearSubUIByParent(caller, container)
    caller.subInstIdMap[uiNavId][tostring(container)] = nil
  elseif itemType == 0 then
    for key, instanceID in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
      Facade.UIManager:RemoveSubUI(caller, uiNavId, instanceID)
    end
    caller.subInstIdMap[uiNavId][tostring(container)] = nil
  elseif itemType == 1 then
    if caller.subInstIdMap[uiNavId][tostring(container)] then
      local length = #caller.subInstIdMap[uiNavId][tostring(container)]
      if index and index <= length then
        for key, instId in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
          if key == index then
            uiIns, instanceID = Facade.UIManager:GetSubUI(caller, uiNavId, instId)
            local btn = getfromweak(uiIns)
            if btn then
              btn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
              return btn, instanceID
            end
          end
        end
      end
    end
    uiIns, instanceID = Facade.UIManager:AddSubUI(caller, uiNavId, container)
  elseif itemType == -1 then
    for key, instId in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
      uiIns, instanceID = Facade.UIManager:GetSubUI(caller, uiNavId, instId)
      local btn = getfromweak(uiIns)
      if btn then
        btn:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
    return
  end
  if uiIns and instanceID then
    local btn = getfromweak(uiIns)
    if btn then
      table.insert(caller.subInstIdMap[uiNavId][tostring(container)], instanceID)
      btn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      return btn, instanceID
    end
  end
  return nil
end

function ActivityLogic.GetRewardInfo(data)
  local prizeGroups = {}
  if data ~= nil and data.group_list ~= nil then
    local groupProbTotal = 0
    local prizeGroupsMap = {}
    for id, giftGroupInfo in ipairs(data.group_list) do
      groupProbTotal = groupProbTotal + giftGroupInfo.prob
      declare_if_nil(prizeGroupsMap, giftGroupInfo.group_id, {})
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "items", {})
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "core_flag", giftGroupInfo.core_flag)
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "prob", giftGroupInfo.prob)
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "time_assured", giftGroupInfo.time_assured)
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_main", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and Module.Activity.Config.Loc.CorePrize or Module.Activity.Config.Loc.OtherPrize)
      declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_sub", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and Module.Activity.Config.Loc.CorePrizeCurrentProb or Module.Activity.Config.Loc.OtherPrizeCurrentProb)
      for _, propInfo in ipairs(giftGroupInfo.prop_list) do
        local prop = propInfo.prop_info
        local item = ActivityLogic.GetWeaponSkinItem(prop)
        if prop and item and propInfo then
          item.prob = propInfo.real_prob * 100
          item.group_id = giftGroupInfo.group_id
          item.owned = not propInfo.restore_flag and 0 < propInfo.hit_sum
          item.restore_flag = propInfo.restore_flag
          item.prob_showed = propInfo.prob_showed ~= nil and propInfo.prob_showed * 100 or nil
          item.acquisition_guaranteed = propInfo.acquisition_guaranteed
          item.bound_flag = propInfo.bound_flag
          item.core_flag = giftGroupInfo.core_flag
          if item.id == data.show_id1 then
            item.show_id1 = true
          end
          if item.id == data.show_id2 then
            item.show_id2 = true
          end
          table.insert(prizeGroupsMap[item.group_id].items, item)
        end
      end
    end
    for key, value in pairs(prizeGroupsMap) do
      table.insert(prizeGroups, prizeGroupsMap[key])
    end
    table.sort(prizeGroups, ActivityLogic.PrizeGroupSort)
  end
  return prizeGroups
end

function ActivityLogic.GetWeaponSkinItem(prop)
  if prop == nil or prop.id == nil then
    return
  end
  if prop.num == nil then
    prop.num = 1
  end
  if prop.gid == nil then
    prop.gid = 0
  end
  if prop.components == nil then
    prop.components = {}
  end
  local itemData = ItemBase:New(prop.id, prop.num, prop.gid)
  if itemData == nil then
    return
  end
  itemData.bindType = PropBindingType.BindingNotBind
  itemData.exceedPercent = prop.exceed_percent or 0
  if itemData.SetRawPropInfo and itemData.GetFeature then
    local weapon = itemData:GetFeature(EFeatureType.Weapon)
    if weapon and weapon.IsWeapon and weapon:IsWeapon() then
      local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(prop.id, EArmedForceMode.SOL)
      if itemPresetId then
        local rawPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId)
        if rawPropInfo then
          itemData:SetRawPropInfo(rawPropInfo)
        end
      end
    else
      itemData:SetRawPropInfo(prop)
    end
  end
  return itemData
end

function ActivityLogic.HandleLocalizeText(text)
  if not text or text == "" then
    return ""
  end
  local str = LocalizeTool.GetTransStr(text or "")
  return str
end

function ActivityLogic.ReplaceSpecialStr(input, pattern, replacement)
  if not pattern or not replacement then
    pattern = "\\n"
    replacement = "\n"
  end
  local output = string.gsub(input, pattern, replacement)
  return output
end

function ActivityLogic.PrizeGroupSort(a, b)
  if a.core_flag then
    return a.core_flag
  else
    return false
  end
end

function ActivityLogic.GetRewardHistoryInfo(info)
  local list = {}
  
  local function sortfunc(a, b)
    if a and b and a.open_time and b.open_time and a.open_time > b.open_time then
      return true
    end
    return false
  end
  
  if info then
    table.sort(info, sortfunc)
  end
  for key, historyInfo in ipairs(info or {}) do
    local add_props = historyInfo.add_props
    if add_props then
      for i = #add_props, 1, -1 do
        table.insert(list, {
          historyInfo = historyInfo,
          prop = add_props[i]
        })
      end
    end
  end
  return list
end

function ActivityLogic.OnPlayAnim(caller, animName, isLoop, isToStartFrame, isStopAllAnim, startTime, isReverse)
  if caller and type(caller) == "table" then
    if caller.animNameOnlyList == nil then
      caller.animNameOnlyList = {}
    end
    
    local function stopAllAnimFunc()
      caller:StopAllAnimations()
      for key, anim in pairs(caller.animNameOnlyList or {}) do
        if anim then
          caller:PlayWidgetAnimAt(anim, anim:GetEndTime())
        end
      end
    end
    
    if animName then
      if caller.animNameOnlyList[tostring(animName)] == nil then
        caller.animNameOnlyList[tostring(animName)] = animName
      end
      if isStopAllAnim then
        stopAllAnimFunc()
      else
        caller:StopAnimation(animName)
      end
      local num = isLoop and 0 or 1
      local isFristFrame = false
      if type(isToStartFrame) == "boolean" then
        isFristFrame = isToStartFrame
      end
      local time = 0
      if startTime and type(startTime) == "number" then
        time = startTime
      end
      local direction = isReverse and EUMGSequencePlayMode.Reverse or EUMGSequencePlayMode.Forward
      caller:PlayAnimation(animName, time, num, direction, 1, isFristFrame)
    else
      stopAllAnimFunc()
      caller.animNameOnlyList = nil
    end
  end
end

function ActivityLogic.RecordUserConfigKey(key)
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

function ActivityLogic.ClearUserConfigKey()
  if _WITH_EDITOR ~= 1 then
    return
  end
  local cachedKeyList = Facade.ConfigManager:GetArray(ACT_KEY_RECORD, {})
  for _, value in pairs(cachedKeyList or {}) do
    Facade.ConfigManager:SetUserString(value, ACT_INVALID)
  end
end

function ActivityLogic.SetUserString(key, value)
  if value == ACT_INVALID then
    loginfo("[heimu] ActivityLogic SetUserString with an invalid key!")
    return
  end
  ActivityLogic.RecordUserConfigKey(key)
  Facade.ConfigManager:SetUserString(key, value)
end

function ActivityLogic.SetUserBoolean(key, value)
  ActivityLogic.RecordUserConfigKey(key)
  Facade.ConfigManager:SetUserBoolean(key, value)
end

function ActivityLogic.SetUserInt(key, value)
  ActivityLogic.RecordUserConfigKey(key)
  Facade.ConfigManager:SetUserInt(key, value)
end

function ActivityLogic.GetUserString(key, default)
  local str = Facade.ConfigManager:GetUserString(key, default)
  if str == ACT_INVALID then
    return default
  end
  return str
end

function ActivityLogic.GetUserBoolean(key, default)
  return Facade.ConfigManager:GetUserBoolean(key, default)
end

function ActivityLogic.GetUserInt(key, default)
  return Facade.ConfigManager:GetUserInt(key, default)
end

function ActivityLogic.AddReddot(coller, widget, isBool)
  if coller and coller.reddotInsts == nil then
    coller.reddotInsts = {}
  end
  if coller and coller.reddotInsts then
    if widget and isBool then
      if coller.reddotInsts[widget] == nil then
        coller.reddotInsts[widget] = Module.ReddotTrie:CreateReddotIns(widget, nil, nil, nil, FVector2D(0, 12))
      end
      if coller.reddotInsts[widget] and coller.reddotInsts[widget].SetReddotVisible then
        coller.reddotInsts[widget]:SetReddotVisible(true, EReddotType.Normal)
      end
    elseif widget then
      if coller.reddotInsts[widget] and coller.reddotInsts[widget].SetReddotVisible then
        coller.reddotInsts[widget]:SetReddotVisible(false)
      end
      coller.reddotInsts[widget] = nil
    end
  end
end

function ActivityLogic.IsHave(max, min)
  if max and min and type(max) == "number" and type(min) == "number" then
    local num = max - min
    return 0 < num, num
  end
  return false, 0
end

function ActivityLogic.IsTimeExpired(time)
  if type(time) == "number" then
    return time <= ActivityLogic.GetCurTime()
  else
    return true
  end
end

function ActivityLogic.AddTimer(caller, timerId, CallBack)
  if caller == nil then
    return
  end
  if caller.addCallBackList == nil then
    caller.addCallBackList = {}
  end
  if caller.addLocalTimer == nil then
    local function timeFunc(caller)
      if caller then
        for key, value in pairs(caller.addCallBackList or {}) do
          if type(value) == "function" then
            value()
          end
        end
      end
    end
    
    caller.addLocalTimer = Timer:NewIns(0.002, 0)
    caller.addLocalTimer:AddListener(timeFunc, caller)
    caller.addLocalTimer:Start()
  end
  if timerId and CallBack then
    if caller.addCallBackList then
      caller.addCallBackList[timerId] = SafeCallBack(CallBack, caller)
    end
  elseif timerId then
    if caller.addCallBackList then
      caller.addCallBackList[timerId] = nil
    end
  else
    if caller.addCallBackList then
      caller.addCallBackList = nil
    end
    caller.addLocalTimer:Stop()
    caller.addLocalTimer:Release()
    caller.addLocalTimer = nil
  end
end

function ActivityLogic.GetTextColor(list, txt)
  local colors = {
    [1] = Module.Activity.Config.Loc.Red,
    [2] = Module.Activity.Config.Loc.Yellow,
    [3] = "<customstyle color=\"C003\">{data}</>"
  }
  local montage = Module.Activity.Config.Loc.Montage
  
  local function GetLocalize(comTxt)
    if comTxt and type(comTxt) == "string" and string.starts_with(comTxt, "LOC_") then
      return ActivityLogic.HandleLocalizeText(comTxt)
    end
    return comTxt
  end
  
  local function GetColorFunc(data)
    if data and data.txt then
      local comTxt = GetLocalize(data.txt)
      if data.color then
        local color = colors[data.color]
        if color then
          return StringUtil.Key2StrFormat(color, {data = comTxt})
        end
      end
      return comTxt
    end
    return ""
  end
  
  local function GetMontageFunc(str, data)
    str = GetLocalize(str) or ""
    data = GetLocalize(data) or ""
    return StringUtil.Key2StrFormat(montage, {data1 = str, data2 = data})
  end
  
  local str
  if list and type(list) == "table" then
    for index, value in ipairs(list or {}) do
      if str then
        str = GetMontageFunc(str, GetColorFunc(value))
      else
        str = GetColorFunc(value)
      end
    end
  elseif txt then
    str = GetMontageFunc(list, txt)
  end
  return str or ""
end

function ActivityLogic.GetCurrencyStr(currencyId, currencyNum, color)
  if currencyId == nil or currencyNum == nil then
    return ""
  end
  local num
  local currencyStr = Module.Activity.Config.Loc.CurrencyStr
  local img = Module.Currency:GetRichTxtImgByItemId(currencyId)
  num = MathUtil.GetNumberFormatStr(currencyNum)
  if num and color then
    num = ActivityLogic.GetTextColor({
      {txt = num, color = color}
    })
  end
  if currencyStr and img and num then
    return StringUtil.Key2StrFormat(currencyStr, {img = img, num = num})
  else
    return ""
  end
end

function ActivityLogic.GetCurrencyWithSizeStr(currencyId, currencyNum, size, color)
  if currencyId == nil or currencyNum == nil then
    return ""
  end
  size = tostring(setdefault(size, 50))
  local fmt = Module.Activity.Config.Loc.CurrencyWithSizeStr
  local imgStr = Module.Currency:GetRichTxtImgByItemId(currencyId)
  local numStr = MathUtil.GetNumberFormatStr(currencyNum)
  if numStr and color then
    numStr = ActivityLogic.GetTextColor({
      {txt = numStr, color = color}
    })
  end
  if fmt and imgStr and numStr then
    return StringUtil.Key2StrFormat(fmt, {
      img = imgStr,
      num = numStr,
      imgWidth = size,
      imgHeight = size
    })
  else
    return ""
  end
end

function ActivityLogic.GetPlayerOpenId(player_id)
  if player_id == nil then
    return ""
  end
  local strId = ULuautils.GetUInt64String(player_id)
  if strId then
    return Module.RoleInfo:GOpenIdEncryption(strId)
  end
  return ""
end

function ActivityLogic.SetUIVisibility(widget, isBool)
  if isinvalid(widget) or type(widget.SetVisibility) ~= "function" then
    return
  end
  if isBool then
    widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    widget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function ActivityLogic.SetUIVisible(widget, isBool, disType)
  if widget and widget.SetVisibility then
    if isBool == true then
      if disType == 1 then
        widget:SetVisibility(ESlateVisibility.Visible)
        return
      elseif disType == 0.5 then
        widget:SetVisibility(ESlateVisibility.HitTestInvisible)
        return
      elseif disType == 0 then
        widget:SetVisibility(ESlateVisibility.HitTestSelfOnly)
        return
      end
      widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      widget:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

function ActivityLogic.SetWidgetVisible(widget, isBool, enable, child, nothing)
  if widget and widget.SetVisibility then
    if isBool and nothing then
      widget:SetVisibility(ESlateVisibility.HitTestInvisible)
    elseif isBool and child then
      widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    elseif isBool and enable then
      widget:SetVisibility(ESlateVisibility.Visible)
    elseif isBool then
      widget:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    else
      widget:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

function ActivityLogic.SetItemData(widget, itemData)
  if widget then
    if itemData then
      if widget.InitItem then
        widget:InitItem(itemData)
      end
      if widget.UpdateUI then
        widget:UpdateUI(itemData, true)
      end
      ActivityLogic.SetWidgetVisible(widget, true, true)
    else
      ActivityLogic.SetWidgetVisible(widget)
    end
  end
end

function ActivityLogic.GetCurTime()
  return Facade.ClockManager:GetServerTimestamp()
end

function ActivityLogic.GetTimeStr(time, isBool)
  if time and type(time) == "number" then
    local curTime = ActivityLogic.GetCurTime()
    isBool = isBool == nil and true or isBool
    if isBool then
      time = time - curTime
    end
    if 86400 <= time then
      return TimeUtil.TransTimestamp2DDHH_CNStr(time)
    elseif 3600 <= time then
      return TimeUtil.TransTimestamp2HHMM_CNStr(time)
    elseif 0 <= time then
      return TimeUtil.TransTimestamp2MMSS_CNStr(time)
    end
  end
end

function ActivityLogic.SetTextBlockLocalize(widget, comTxt)
  local localize = comTxt
  if comTxt and string.starts_with(comTxt, "LOC_") then
    localize = ActivityLogic.HandleLocalizeText(comTxt)
  end
  ActivityLogic.SetTextBlock(widget, localize)
end

function ActivityLogic.SetTextBlock(widget, comTxt)
  if widget then
    if comTxt and type(comTxt) == "string" and string.starts_with(comTxt, "LOC_") then
      comTxt = ActivityLogic.HandleLocalizeText(comTxt)
    end
    if widget.SetMainTxt then
      if comTxt then
        widget:SetMainTxt(comTxt)
      end
      return
    end
    if widget.SetTitle then
      if comTxt then
        widget:SetTitle(comTxt)
      end
      return
    end
    if widget.SetMainTitle then
      if comTxt then
        widget:SetMainTitle(comTxt)
      end
      return
    end
    if widget.BP_SetMainTitle then
      if comTxt then
        widget:BP_SetMainTitle(comTxt)
      end
      return
    end
    if widget.SetText and comTxt then
      widget:SetText(comTxt)
      widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      widget:SetVisibility(ESlateVisibility.Collapsed)
    end
    if widget.PlayAnim_ComputeTextBlock then
      widget:PlayAnim_ComputeTextBlock()
    end
  end
end

function ActivityLogic.SetImgByPath(widget, data, outZise)
  if widget then
    outZise = outZise or true
    local path
    if data and type(data) == "table" then
      if data.itemMainType == EItemType.Adapter then
        RuntimeIconTool.SetItemIcon(data, widget)
        return
      elseif data.itemMainType == EItemType.VehicleSkin then
        RuntimeIconTool.SetItemIcon(data, widget)
        return
      elseif data.itemIconPath then
        path = data.itemIconPath
      else
        RuntimeIconTool.SetItemIcon(data, widget)
        return
      end
    else
      path = data
    end
    if widget.AsyncSetImageIconPathAllState then
      if path then
        widget:AsyncSetImageIconPathAllState(path, outZise)
      end
      return
    end
    if widget.SetCDNImage then
      if path then
        local url = ActivityLogic.GetActivityCDNUrl(path)
        widget:SetCDNImage(url, outZise, Module.CDNIcon.Config.ECdnTagEnum.Activity)
      end
      return
    end
    if widget.AsyncSetImagePath then
      if path then
        widget:AsyncSetImagePath(path, outZise)
        ActivityLogic.SetWidgetVisible(widget, true, true)
      else
        ActivityLogic.SetWidgetVisible(widget)
      end
    end
  end
end

function ActivityLogic.AddComponent(itemView, uiNavId, addTxt, location, maxTxt, color)
  if itemView == nil or itemView.FindOrAdd == nil or itemView.EnableComponent == nil then
    return
  end
  local CompId, SlotPos
  if uiNavId == UIName2ID.IVTextIconComponent then
    location = location or 1
    if location == 1 then
      CompId = EComp.TopLeftIconText
      SlotPos = EIVSlotPos.TopLeft
    elseif location == 2 then
      CompId = EComp.TopRightIconText
      SlotPos = EIVSlotPos.TopRight
    elseif location == 3 then
      CompId = EComp.BottomLeftIconText
      SlotPos = EIVSlotPos.BottomLeft
    elseif location == 4 then
      CompId = EComp.BottomRightIconText
      SlotPos = EIVSlotPos.BottomRight
    end
  elseif uiNavId == UIName2ID.IVItemSelectedComponent then
    CompId = EComp.PutInSafebox
    SlotPos = EIVSlotPos.BorderLayer
  elseif uiNavId == UIName2ID.IVGreyMask then
    CompId = EComp.ItemMark
    SlotPos = EIVSlotPos.MaskLayer
  elseif uiNavId == UIName2ID.IVGetMaskComponent then
    CompId = EComp.ExpireMask
    SlotPos = EIVSlotPos.MaskLayer
  elseif uiNavId == UIName2ID.ActivityRadioItemV3 then
    CompId = EComp.ExpireMask
    SlotPos = EIVSlotPos.MaskLayer
  elseif uiNavId == UIName2ID.IVCommonItemAnimComp then
    CompId = EComp.UseAnim
    SlotPos = EIVSlotPos.MaskLayer
  elseif uiNavId == UIName2ID.IVTextQualityComponent then
    CompId = EComp.TopLeftNewTag
    SlotPos = EIVSlotPos.TopLeft
  end
  if uiNavId == nil or CompId == nil or SlotPos == nil then
    return
  end
  local addWidget = itemView:FindOrAdd(CompId, uiNavId, SlotPos, EIVCompOrder.Order1)
  if addWidget and addWidget.ShowTwoTextOnly and addTxt and maxTxt then
    if type(addTxt) == "number" and type(maxTxt) == "number" then
      if addTxt < maxTxt and addWidget.SetTextColorAndOpacity then
        addWidget:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
      end
      addWidget:ShowTwoTextOnly(addTxt, ActivityLogic.GetTextColor(Module.Activity.Config.Loc.Slash, maxTxt))
    else
      addWidget:ShowTwoTextOnly(addTxt, maxTxt)
    end
  elseif addWidget and addWidget.ShowTextOnly and addTxt then
    if addWidget.SetTextColorAndOpacity and color then
      addWidget:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
    end
    addWidget:ShowTextOnly(addTxt)
  elseif addWidget and addWidget.RefreshComponent and itemView.SetAnchorIfOverFlow and addTxt then
    addWidget:RefreshComponent()
    itemView:SetAnchorIfOverFlow()
  end
  if addTxt then
    itemView:EnableComponent(CompId, true)
  else
    itemView:EnableComponent(CompId, false)
  end
  return addWidget
end

function ActivityLogic.PlayAddWidgetAnim(addWidget, isBool)
  if addWidget then
    if isBool then
      ActivityLogic.OnPlayAnim(addWidget, addWidget.WBP_CommonItemTemplate_in_special_02, true)
    else
      ActivityLogic.OnPlayAnim(addWidget)
    end
  end
end

function ActivityLogic.SetAddTxtWidgetColor(addWidget, color, index)
  local list = {
    [1] = "LightNegative",
    [2] = "Basic_White(50%)"
  }
  if addWidget and color and type(color) == "number" then
    if index == 1 then
      if addWidget.SetTextColorAndOpacity and list[color] then
        addWidget:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor(list[color]))
      end
    elseif addWidget.SetSecTextColorAndOpacity and list[color] then
      addWidget:SetSecTextColorAndOpacity(Facade.ColorManager:GetSlateColor(list[color]))
    end
  end
end

function ActivityLogic.GetNumStr(num)
  if num == nil or type(num) ~= "number" then
    return num
  end
  local flag
  if 1000000 <= num then
    num = math.floor(num / 1000000)
    flag = "M"
  elseif 1000 <= num then
    num = math.floor(num / 1000)
    flag = "K"
  end
  local numStr = MathUtil.GetNumberFormatStr(num)
  if flag then
    numStr = numStr .. flag
  end
  return numStr
end

function ActivityLogic.IsCurrency(currencyId)
  for key, value in pairs(ECurrencyItemId or {}) do
    if value == currencyId then
      return true
    end
  end
  return false
end

function ActivityLogic.InitFriendRank(IconWidget, TextWidget, FriendInfo)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    if FriendInfo.sol_attended then
      local rankInfo = Module.Ranking:GetMinorDataByScore(FriendInfo.sol_rank_score)
      TextWidget:SetText(rankInfo.RankName)
      IconWidget:SetRankingIconByScore(FriendInfo.sol_rank_score)
    else
      IconWidget:SetRankIconNone()
      TextWidget:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
    end
  elseif FriendInfo.mp_attended then
    local rankInfo = Module.Tournament:GetRankDataByScore(FriendInfo.mp_rank_score)
    TextWidget:SetText(rankInfo.Name)
    IconWidget:SetTournamentIconByScore(FriendInfo.mp_rank_score)
  else
    IconWidget:SetRankIconNone()
    TextWidget:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
  end
end

function ActivityLogic.RemoveObjTimerByWidget(caller, uiIns)
  if isinvalid(uiIns) then
    Timer.FastRemoveObjTimer(caller)
    return true
  end
  return false
end

function ActivityLogic.GetHeroInfosByWeaponId(weaponId)
  weaponId = setdefault(weaponId, 0)
  local armIdList = Server.InventoryServer:GetMPFitArmIdListByItemId(weaponId)
  local heroList = {}
  if armIdList and next(armIdList) then
    for heroId, heroInfo in pairs(HeroDataTable) do
      for _, armId in ipairs(armIdList) do
        if heroInfo.ArmedForceId == armId and Server.HeroServer:IsHeroUserSelectable(heroId) then
          table.insert(heroList, heroInfo)
          break
        end
      end
    end
  end
  return heroList
end

function ActivityLogic.GetHeroInfosByArmId(armId)
  armId = setdefault(armId, 0)
  local heroList = {}
  for heroId, heroInfo in pairs(HeroDataTable) do
    if heroInfo.ArmedForceId == armId and Server.HeroServer:IsHeroUserSelectable(heroId) then
      table.insert(heroList, heroInfo)
    end
  end
  return heroList
end

function ActivityLogic.CheckItemInMPInventory(propId)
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

function ActivityLogic.GetErrorTipText(errorCode)
  if errorCode == 0 then
    return
  end
  return Module.CommonTips:GetErrCode2String(errorCode)
end

local Sort = require("DFM.Business.DataStruct.Common.Base.Sort")
local Time = require("DFM.Business.DataStruct.Common.Base.Time")

function ActivityLogic.GetEventTabOverrideConfig()
  local now = Facade.ClockManager:GetLocalTimestamp()
  local overrideConfigTable = Facade.TableManager:GetTable("Activity/EventTabOverride")
  local allConfig = {}
  for idx, overrideConfig in ipairs(overrideConfigTable) do
    local converted = {
      tabID = overrideConfig.TabID,
      tabName = overrideConfig.TabName,
      tabIcon = overrideConfig.TabIcon,
      priority = overrideConfig.Priority,
      startDate = Time.ParseTime(overrideConfig.StartDate),
      endDate = Time.ParseTime(overrideConfig.EndDate)
    }
    if Time.TestRange(now, converted.startDate, converted.endDate) == "current" and (allConfig[overrideConfig.TabID] == nil or allConfig[overrideConfig.TabID].priority < converted.priority) then
      allConfig[overrideConfig.TabID] = converted
    end
  end
  return allConfig
end

function ActivityLogic.GetBaseEventTabConfig(includeDisabled)
  local tabConfigTable = Facade.TableManager:GetTable("Activity/EventTabConfig")
  local allTabConfig = {}
  for idx, tabConfig in pairs(tabConfigTable) do
    if tabConfig.IsAlive == 1 or includeDisabled then
      local converted = {
        tabID = tabConfig.TabID,
        tabName = tabConfig.TabName,
        tabIcon = tabConfig.TabIcon,
        tabWeight = tabConfig.TabWeight,
        tabPattern = tabConfig.TabPattern,
        isAlive = tabConfig.IsAlive,
        themeID = tabConfig.ThemeID,
        tabBackground = tabConfig.tabBackground
      }
      allTabConfig[tabConfig.TabID] = converted
    end
  end
  return allTabConfig
end

function ActivityLogic.GetEventTabConfig(includeDisabled)
  local tabConfig = ActivityLogic.GetBaseEventTabConfig(includeDisabled)
  local overrideConfig = ActivityLogic.GetEventTabOverrideConfig()
  for tabID, override in pairs(overrideConfig) do
    if tabConfig[tabID] then
      tabConfig[tabID].tabName = override.tabName
      tabConfig[tabID].tabIcon = override.tabIcon
    end
  end
  return tabConfig
end

local OVERSEAS_NEWBIE_GROUP_ID = 5
local OVERSEAS_SEASON_GROUP_ID = 10

local function GetOverseasGroupOrderBucket(groupID)
  if groupID == OVERSEAS_NEWBIE_GROUP_ID then
    return 0
  end
  if groupID == OVERSEAS_SEASON_GROUP_ID then
    return 1
  end
  return 2
end

local function SortActivityGroupsForOverseas(result, tabsConfig)
  Sort.MergeSort(result, function(a, b)
    local bucketA = GetOverseasGroupOrderBucket(a.groupID)
    local bucketB = GetOverseasGroupOrderBucket(b.groupID)
    if bucketA ~= bucketB then
      return bucketA < bucketB
    end
    return tabsConfig[a.groupID].tabWeight > tabsConfig[b.groupID].tabWeight
  end)
end

function ActivityLogic.GetActivityGroupPresentationInfo(optArmedForceMode)
  local result = {}
  local groupsMap = {}
  local tabsConfig = ActivityLogic.GetEventTabConfig()
  local now = Facade.ClockManager:GetLocalTimestamp()
  for activityID, activityInfo in pairs(Server.ActivityServer.AllActivityInfos) do
    local modeTag = activityInfo.mode_tag
    local groupID = activityInfo.tab_belonging
    if (modeTag == 0 or optArmedForceMode == nil or modeTag == optArmedForceMode) and activityInfo.module_type == 1 and tabsConfig[activityInfo.tab_belonging] and (Time.TestRange(now, activityInfo.start_date, activityInfo.end_date) == "current" or activityInfo.isPreview) then
      if groupsMap[groupID] == nil then
        groupsMap[groupID] = {}
      end
      table.insert(groupsMap[groupID], activityID)
    end
  end
  for groupID, groupActivities in pairs(groupsMap) do
    table.insert(result, {
      groupID = groupID,
      themeID = tabsConfig[groupID].themeID,
      activities = groupActivities
    })
  end
  if REGION_OVERSEAS then
    SortActivityGroupsForOverseas(result, tabsConfig)
  else
    Sort.MergeSort(result, function(a, b)
      return tabsConfig[a.groupID].tabWeight > tabsConfig[b.groupID].tabWeight
    end)
  end
  for _, group in ipairs(result) do
    Sort.MergeSort(group.activities, Sort.Preferenced({
      function(a, b)
        return Server.ActivityServer.AllActivityInfos[a].is_important == true and Server.ActivityServer.AllActivityInfos[b].finished ~= true
      end,
      function(a, b)
        return Server.ActivityServer.AllActivityInfos[a].finished ~= true and Server.ActivityServer.AllActivityInfos[b].finished == true
      end,
      function(a, b)
        return Server.ActivityServer.AllActivityInfos[a].order_weight > Server.ActivityServer.AllActivityInfos[b].order_weight
      end
    }))
  end
  return result
end

function ActivityLogic.SetActivityBrowsed(activityID)
  local key = "ACTIVITY_HOMEPAGE_BROWSE_" .. activityID
  ActivityLogic.SetUserBoolean(key, true)
  ActivityRedDotLogic.ProcessActivityInfo(Server.ActivityServer:GetActivityInfoByActivityID(activityID))
end

function ActivityLogic.IsActivityBrowsed(activityID)
  local key = "ACTIVITY_HOMEPAGE_BROWSE_" .. activityID
  return ActivityLogic.GetUserBoolean(key, false)
end

EActivityShowItemDetailResult = {
  Fail = nil,
  Detail3D = 1,
  DetailPop = 2
}

function ActivityLogic.ShowItemDetail3D(itemData, btn, optHidePopupCallback)
  if itemData == nil then
    return EActivityShowItemDetailResult.Fail
  end
  if itemData.name then
    loginfo("ShowItemDetail3D open name = ", itemData.name)
  end
  if itemData.itemMainType == EItemType.WeaponSkin then
    Module.Collection:ShowWeaponSkinDetailPage(itemData, optHidePopupCallback)
    return EActivityShowItemDetailResult.Detail3D
  elseif itemData.itemMainType == EItemType.Adapter then
    Module.Collection:ShowHangingDetailPage(itemData, optHidePopupCallback)
    return EActivityShowItemDetailResult.Detail3D
  elseif itemData.itemMainType == EItemType.Fashion then
    Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryAccessoriesPreview, nil, nil, itemData.id)
    return EActivityShowItemDetailResult.Detail3D
  else
    Module.ItemDetail:OpenItemDetailPanel(itemData, btn)
    return EActivityShowItemDetailResult.DetailPop
  end
end

function ActivityLogic.GetIndexByCurrencyId(currencyId)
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

function ActivityLogic.GetPropNumByPropId(propId)
  if propId == nil then
    return 0
  end
  if ActivityLogic.IsCurrency(propId) then
    return Module.Currency:GetNumByItemId(propId)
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

function ActivityLogic.IsActivityIDStackUI(iActivityID)
  if iActivityID then
    local activityType = Server.ActivityServer:GetActivityTypeByActivityID(iActivityID)
    local stackUIActivityTypes = {
      ActivityType.ActivityTypeMandelBrick,
      ActivityType.ActivityTypeHeroSkinExchange
    }
    if table.contains(stackUIActivityTypes, activityType) then
      return true
    end
  end
  return false
end

function ActivityLogic.OpenStackUIActivity(iActivityID)
  if iActivityID then
    local activityType = Server.ActivityServer:GetActivityTypeByActivityID(iActivityID)
    if activityType == ActivityType.ActivityTypeMandelBrick then
      Facade.UIManager:AsyncShowUI(UIName2ID.StoreActivityMandelDrawOnly, nil, nil, nil, 1)
      return
    elseif activityType == ActivityType.ActivityTypeHeroSkinExchange then
      if not ActivityLogic.CheckOperatorSkinModuleDownloaded(activityID) then
        Module.CommonTips:ShowSimpleTip(ActivityConfig.Loc.OperatorSkinNeedDownload)
        return
      end
      Facade.UIManager:AsyncShowUI(UIName2ID.OperatorSkinMainEnterPanelMa1, nil, nil, iActivityID, false)
      return
    end
  end
end

function ActivityLogic.ShowRewardPop(data_change, tittle)
  if data_change == nil then
    Module.CommonTips:ShowSimpleTip(ActivityConfig.Loc.SentViaEmail)
    return
  end
  local itemList = {}
  for _, reward in ipairs(data_change.prop_changes or {}) do
    local e = PropChangeType
    local t = reward.change_type
    if (t == e.Add or t == e.PropChangeNone or t == e.Modify or t == e.SendBuyMail) and reward.prop and reward.prop.num > 0 then
      local itemData = ActivityLogic.GetWeaponSkinItem(reward.prop)
      if itemData then
        table.insert(itemList, itemData)
      end
    end
  end
  for _, propChange in ipairs(data_change.currency_changes or {}) do
    if propChange.delta and propChange.currency_id then
      table.insert(itemList, ItemBase:NewIns(propChange.currency_id, propChange.delta))
      itemList[#itemList].src_id = propChange.src_id
    end
  end
  if #itemList == 0 then
    return
  end
  tittle = tittle or ActivityConfig.Loc.GetReward
  Module.Reward:OpenRewardPanel(tittle, nil, itemList, nil, nil, nil, true)
end

function ActivityLogic.GetBoxIndex(coller, position)
  if coller and position then
    if position == 0 then
      coller.isDFScrollBox = true
    end
    if coller.isDFScrollBox then
      return position + 1
    else
      return position
    end
  else
    return 1
  end
end

function ActivityLogic.SetCommonBtn(btn, isBool)
  if btn then
    if isBool == true then
      if btn.SetIsEnabledStyle then
        btn:SetIsEnabledStyle(true)
      elseif btn.SetBtnEnable then
        btn:SetBtnEnable(true)
      end
    elseif isBool == false then
      if btn.SetIsEnabledStyle then
        btn:SetIsEnabledStyle(false)
      elseif btn.SetBtnEnable then
        btn:SetBtnEnable(false)
      end
    elseif isBool == nil and btn.SetBtnEnable then
      btn:SetBtnEnable(false)
    end
  end
end

function ActivityLogic.AddBtnOnClicked(coller, btn, btnIndex, callback)
  if coller and btn and btnIndex and callback and btn.RemoveEvent and btn.Event and type(callback) == "function" then
    btn:RemoveEvent("OnClicked")
    btn:RemoveEvent("OnDeClicked")
    btn:Event("OnClicked", callback, coller, btnIndex, 2)
    btn:Event("OnDeClicked", callback, coller, btnIndex, 3)
    if IsHD() then
      btn:RemoveEvent("OnHovered")
      btn:RemoveEvent("OnUnhovered")
      btn:Event("OnHovered", callback, coller, btnIndex, 1)
      btn:Event("OnUnhovered", callback, coller, btnIndex, 0)
    else
      btn:RemoveEvent("OnPressed")
      btn:RemoveEvent("OnReleased")
      btn:Event("OnPressed", callback, coller, btnIndex, 1)
      btn:Event("OnReleased", callback, coller, btnIndex, 0)
    end
  end
end

function ActivityLogic.OpenStackUI(UINavID, coller, ...)
  local function func(uiIns)
  end
  
  Facade.UIManager:AsyncShowUI(UINavID, func, coller, ...)
end

function ActivityLogic.SetZOrder(widget, ZOrder)
  if widget and ZOrder and UWidgetLayoutLibrary.SlotAsCanvasSlot then
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
    if canvasSlot and canvasSlot.SetZOrder then
      canvasSlot:SetZOrder(ZOrder)
    end
  end
end

function ActivityLogic._OnGetRewardPopPanelTypeList(itemList)
  local rewardPopPanelTypeList = {}
  for _, item in pairs(itemList or {}) do
    local rewardPopPanelType
    if item.itemMainType == EItemType.Receiver or item.itemMainType == EItemType.Weapon then
      rewardPopPanelType = Module.Reward.Config.EShowPopPanelType.WeaponGain
    end
    if rewardPopPanelType then
      logwarning("[OnActReward] ActivityMainPanel _OnGetIsShowSpecialRewardPanels return false: ", tostring(item.id), tostring(item.name), tostring(item.itemMainType))
      table.insert(rewardPopPanelTypeList, rewardPopPanelType)
    end
  end
  return rewardPopPanelTypeList
end

function ActivityLogic.IsPointInWidgets(point, widgets)
  for _, widget in pairs(widgets) do
    local geometry = widget:GetCachedGeometry()
    if geometry:IsUnderLocation(point) then
      return true
    end
  end
  return false
end

function ActivityLogic.GetKey(...)
  local str = "KEY_"
  for index, value in ipairs(table.pack(...) or {}) do
    str = str .. tostring(value)
  end
  return str
end

function ActivityLogic.GetData(id, num, max, min, uuid, currencyId, currencyNum, refreshTime, releaseTime)
  local data = {
    id = id or 0,
    num = num or 0,
    max = max or 0,
    min = min or 0,
    uuid = uuid or "",
    currencyId = currencyId or 0,
    currencyNum = currencyNum or 0,
    refreshTime = refreshTime or 0,
    releaseTime = releaseTime or 0
  }
  if data.uuid == "" then
    data.uuid = ActivityLogic.GetKey(data.id, data.num, data.max, data.currencyId, data.currencyNum)
  end
  return data
end

function ActivityLogic.GetCDN(data)
  if data then
    local url = data.cdn
    if string.len(url or "") > 0 then
      return url
    end
  end
end

function ActivityLogic.ExtendData(data, key, value)
  if data then
    data[key] = value
  end
end

function ActivityLogic.GetExchange(data, num)
  if data then
    num = num or 1
    if not ActivityLogic.IsTimeExpired(data.releaseTime) then
      return 0
    end
    if not ActivityLogic.IsTimeExpired(data.refreshTime) then
      return 1
    end
    if not ActivityLogic.IsHave(data.max, data.min) then
      return 2
    end
    if ActivityLogic.IsCanExchange(data.currencyId, data.currencyNum * num) then
      return 4
    else
      return 3
    end
  end
  return -1
end

function ActivityLogic.IsCanExchange(currencyIdOrProps, exchangeNum)
  if currencyIdOrProps == nil then
    return false
  end
  exchangeNum = exchangeNum or 1
  if type(currencyIdOrProps) == "number" then
    local num = ActivityLogic.GetPropNumByPropId(currencyIdOrProps)
    if num then
      return exchangeNum <= num
    else
      return false
    end
  end
  if type(currencyIdOrProps) == "table" then
    for index, prop in ipairs(currencyIdOrProps or {}) do
      if prop and prop.id and prop.num then
        local num = ActivityLogic.GetPropNumByPropId(prop.id)
        local max = prop.num * exchangeNum
        if num < max then
          return false
        end
      end
    end
    return true
  end
  return false
end

function ActivityLogic.IsHaved(id)
  if Server.CollectionServer:IsOwnedWeaponSkin(id) then
    return true
  end
  local heads = Server.RoleInfoServer:GetAvatarTbl()
  for index, head in ipairs(heads or {}) do
    if head.Islock and head.AvatarID == id then
      return true
    end
  end
  local brands = Server.RoleInfoServer:GetMilitaryTbl()
  for index, brand in ipairs(brands or {}) do
    if brand.Islock and brand.AvatarID == id then
      return true
    end
  end
  local heros = Server.HeroServer:GetHeroData()
  for key, hero in pairs(heros or {}) do
    if hero and hero.hero_id and Server.HeroServer:IsAccessoryUnlocked(tostring(hero.hero_id), id) then
      return true
    end
  end
  if Server.CollectionServer:IsOwnedHanging(id) then
    return true
  end
  return false
end

function ActivityLogic.GetObjectData(object, funcName, ...)
  if object and funcName then
    local func = object[funcName]
    if func and type(func) == "function" then
      return func(object, ...)
    else
      return func
    end
  end
end

function ActivityLogic.GetItemDataDesc(itemData)
  if itemData then
    local featureType = ActivityLogic.GetObjectData(ActivityLogic.GetObjectData(itemData, "GetFeature"), "GetFeatureType")
    local desc
    if ItemHelperTool.IsArmedForceUniquePropByItem(itemData) then
      for _, propSubInfo in pairs(Facade.TableManager:GetTable("PresetArmedProps") or {}) do
        if propSubInfo and propSubInfo.PropID == tostring(itemData.id) then
          desc = propSubInfo.Desc
          break
        end
      end
    elseif featureType == EFeatureType.Vehicle then
      if ItemHelperTool.GetMainTypeById(itemData.id) == EItemType.VehicleSkin then
        desc = VehicleHelperTool.GetVehicleDescByID(itemData.id)
      end
    elseif ItemHelperTool.GetMainTypeById(itemData.id) == EItemType.WeaponSkin then
      local data = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
      data = data and data[itemData.id]
      if data == nil then
        data = Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(itemData.id))
      end
      if data then
        desc = data.SkinDescription
      end
    elseif itemData.itemMainType == EItemType.SocialAppearance then
      for key, value in pairs(Facade.TableManager:GetTable("SocialAvatarDataTable") or {}) do
        if value and value.AvatarID == tostring(itemData.id) then
          desc = value.AvatarDescription
          break
        end
      end
    elseif itemData.itemMainType == EItemType.HeroAccessory then
      for key, value in pairs(Facade.TableManager:GetTable("HeroCardData") or {}) do
        if value and value.HeroCardId == tostring(itemData.id) then
          desc = value.CardDescription
          break
        end
      end
    end
    return desc or itemData.description
  end
  return ""
end

function ActivityLogic.GetListData(list, valueName, value)
  if valueName == nil then
    return {}
  end
  for key, data in pairs(list or {}) do
    if ActivityLogic.GetObjectData(data, valueName) == value then
      return data or {}
    end
  end
  return {}
end

function ActivityLogic.GetText(Loc_Key, ...)
  if Loc_Key then
    local function Split(str, r, index)
      if str and r and string.len(str) > 0 and string.len(r) > 0 then
        local arr = string.split(str, r)
        
        if arr then
          if index then
            return arr[index]
          end
          return arr
        end
      end
    end
    
    local keys = {}
    for index, value in ipairs(Split(Loc_Key, "}") or {}) do
      local key = Split(value, "{", 2)
      if key then
        table.insert(keys, key)
      end
    end
    local values = table.pack(...)
    local data = {}
    local isAdd = false
    for index, key in ipairs(keys or {}) do
      isAdd = true
      if values and values[index] then
        data[key] = ActivityLogic.LocalizeText(values[index])
      else
        data[key] = ""
      end
    end
    if data and isAdd then
      return StringUtil.Key2StrFormat(ActivityLogic.LocalizeText(Loc_Key), data)
    end
    local count = 0
    for word in string.gmatch(Loc_Key, "%%s") do
      count = count + 1
    end
    for index = 1, count do
      if values and values[index] then
        table.insert(data, ActivityLogic.LocalizeText(values[index]))
      else
        table.insert(data, "")
      end
    end
    return string.format(ActivityLogic.LocalizeText(Loc_Key), unpack(data))
  end
  return ""
end

function ActivityLogic.LocalizeText(txt)
  if txt and type(txt) == "string" and string.starts_with(txt, "LOC_") then
    return LocalizeTool.GetTransStr(txt)
  end
  return txt or ""
end

function ActivityLogic.GetOperatorSkinExchangeItemDatas(activityId)
  local exchangeItemDatas = {}
  loginfo("ActivityLogic.GetOperatorSkinExchangeItemDatas activityId:", activityId)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  if activityInfo then
    for _, exchangeItem in ipairs(activityInfo.prop_exchange_items or {}) do
      table.insert(exchangeItemDatas, ActivityLogic._ConvertExchangeItemData(exchangeItem))
    end
  end
  return exchangeItemDatas
end

function ActivityLogic.GetOperatorSkinExchangeItemDataByExchangeId(activityId, exchangeId)
  loginfo("ActivityLogic.GetOperatorSkinExchangeItemDataByExchangeId activityId:", activityId, " exchangeId:", exchangeId)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  if activityInfo then
    for _, exchangeItem in ipairs(activityInfo.prop_exchange_items or {}) do
      if exchangeItem.exchange_id == exchangeId then
        return ActivityLogic._ConvertExchangeItemData(exchangeItem)
      end
    end
  end
  logwarning("ActivityLogic.GetOperatorSkinExchangeItemDataByExchangeId exchange item not found")
  return nil
end

function ActivityLogic._ConvertExchangeItemData(exchangeItem)
  local id = exchangeItem.prop and exchangeItem.prop.id
  local num = exchangeItem.prop and exchangeItem.prop.num
  local firstExchangeItemPlan = exchangeItem.plans and exchangeItem.plans[1]
  local firstPlanProp = firstExchangeItemPlan and firstExchangeItemPlan.prop and firstExchangeItemPlan.prop[1]
  local planId = firstExchangeItemPlan and firstExchangeItemPlan.plan_id
  local currencyId = firstPlanProp and firstPlanProp.id
  local currencyNum = firstPlanProp and firstPlanProp.num
  local hasNum = ActivityLogic.IsHaved(id) and exchangeItem.exchange_count_max or exchangeItem.exchanged_count
  local exchangeItemData = {
    id = id or 0,
    num = num or 0,
    max = exchangeItem.exchange_count_max or 0,
    min = hasNum,
    uuid = exchangeItem.exchange_id or 0,
    planId = planId or 0,
    collect = exchangeItem.is_focus or false,
    currencyId = currencyId or 0,
    currencyNum = currencyNum or 0,
    refreshTime = exchangeItem.next_refresh_time or 0,
    releaseTime = exchangeItem.unlock_time or 0
  }
  logtable(exchangeItemData, true)
  return exchangeItemData
end

function ActivityLogic.GetOperatorSkinChapterTasks(activityId, chapterId)
  local chapterTasks = {}
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  local chapterTaskInfos = Server.ActivityServer:GetOperatorSkinChapterTaskInfos(activityInfo, chapterId)
  for _, taskInfo in ipairs(chapterTaskInfos) do
    local taskProgress = 0
    local taskProgressMax = 1
    local taskObjective = taskInfo.objectives and taskInfo.objectives[1]
    if taskObjective then
      taskProgress = taskObjective.progress
      taskProgressMax = math.max(taskObjective.progress_max, 1)
    end
    local taskAward = taskInfo.awards and taskInfo.awards[1]
    local taskStarNum = taskAward and taskAward.prop and taskAward.prop.num
    table.insert(chapterTasks, {
      taskId = taskInfo.task_id or 0,
      state = taskInfo.state or 0,
      weight = taskInfo.weight or 1,
      modeTag = taskInfo.mode_tag or 0,
      starNum = taskStarNum or 1,
      desc = taskInfo.desc or "",
      progress = taskProgress,
      progressMax = taskProgressMax
    })
  end
  loginfo("ActivityLogic.GetOperatorSkinChapterTasks activityId:", activityId, " chapterId:", chapterId)
  logtable(chapterTasks, true)
  return chapterTasks
end

function ActivityLogic.GetOperatorSkinChapterRewards(activityId, chapterId)
  local chapterRewards = {}
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  local rewards = Server.ActivityServer:GetOperatorSkinChapterRewards(activityInfo, chapterId)
  loginfo("ActivityLogic.GetOperatorSkinChapterRewards activityId:", activityId, " chapterId:", chapterId)
  logtable(rewards, true)
  for _, reward in ipairs(rewards) do
    table.insert(chapterRewards, {
      itemId = reward.id,
      number = reward.num
    })
  end
  return chapterRewards
end

function ActivityLogic.ShowOperatorSkinDetailPage(itemData, parentWidget)
  if not itemData then
    return false
  end
  loginfo("[OperatorSkin] ShowOperatorSkinDetalPage id:", itemData.id, " name:", itemData.name)
  if itemData.itemMainType == EItemType.WeaponSkin then
    Module.Collection:ShowWeaponSkinDetailPage(itemData)
  elseif itemData.itemMainType == EItemType.Adapter then
    Module.Collection:ShowHangingDetailPage(itemData)
  elseif itemData.itemMainType == EItemType.Fashion then
    Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryAccessoriesPreview, nil, nil, itemData.id)
  else
    Module.ItemDetail:OpenItemDetailPanel(itemData, parentWidget)
  end
  return true
end

function ActivityLogic.CheckOperatorSkinModuleDownloaded(activityId)
  if not LiteDownloadManager:IsSupportLitePackage() then
    return true
  end
  loginfo("ActivityLogic.CheckOperatorSkinModuleDownloaded activityId:", activityId)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
  local activityType = activityInfo and activityInfo.actv_type
  local moduleName = Server.ActivityServer:GetOperatorSkinModuleKey(activityId, activityType)
  if not moduleName then
    return true
  end
  local bDownloaded = ResPathUtil.GetModuleStateByModuleName(moduleName) == 1
  logwarning("ActivityLogic.CheckOperatorSkinModuleDownloaded ", moduleName, " bDownloaded:", bDownloaded)
  if not bDownloaded then
    local function fOnConfirm()
      logwarning("ActivityLogic jump LitePackageMainPanel")
      
      LiteDownloadManager:DownloadByModuleName(moduleName)
      Module.LitePackage:ShowMainPanel()
    end
    
    local pakTotalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleName)
    local pakNowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleName)
    local pakTotalSizeMBStr = string.format("%.1f", (pakTotalSize - pakNowSize) / 1024 / 1024)
    local msg = StringUtil.Key2StrFormat(ActivityConfig.Loc.OperatorSkinDownloadTips, {PakSize = pakTotalSizeMBStr})
    Module.CommonTips:ShowConfirmWindow(msg, fOnConfirm)
  end
  return bDownloaded
end

function ActivityLogic.EnableBetaActivity(activityType)
  if not activityType then
    logwarning("ActivityLogic.EnableBetaActivity missing required params")
    return false
  end
  local cacheActivityTypes = Facade.ConfigManager:GetArray(ACT_KEY_BETA_ENABLED, {})
  if not table.contains(cacheActivityTypes, tostring(activityType)) then
    table.insert(cacheActivityTypes, activityType)
    Facade.ConfigManager:SetArray(ACT_KEY_BETA_ENABLED, cacheActivityTypes)
    loginfo("ActivityLogic.EnableBetaActivity ", activityType)
  else
    logwarning("ActivityLogic.EnableBetaActivity already exists")
  end
  return true
end

function ActivityLogic.IsBetaActivityEnabled(activityType)
  local cacheActivityTypes = Facade.ConfigManager:GetArray(ACT_KEY_BETA_ENABLED, {})
  return table.contains(cacheActivityTypes, tostring(activityType))
end

return ActivityLogic
