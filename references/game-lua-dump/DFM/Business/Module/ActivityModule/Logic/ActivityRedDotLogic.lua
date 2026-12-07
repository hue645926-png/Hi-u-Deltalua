-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.Logic.ActivityRedDotLogic
-- Debug source: @ActivityRedDotLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/Logic/ActivityRedDotLogic.lua
-- Native chunk: module_bytecode/000158_ActivityRedDotLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityRedDotLogic = {}
local ReddotTrieLogic = require("DFM.Business.Module.ReddotTrieModule.Logic.ReddotTrieLogic")
local RedDotAgent = require("DFM.Business.DataStruct.Common.Base.DFUtil.RedDotAgent")
local Filter = require("DFM.Business.DataStruct.Common.Base.Filter")
local GameletConfig = require("DFM.Business.Module.GameletModule.GameletConfig")
local Table = require("DFM.Business.DataStruct.Common.Base.Table")
local Deep = require("DFM.Business.DataStruct.Common.Base.Deep")
local ActivityExtraRedDotProcessFuncMap = {
  [ActivityType.ActivityTypeRollChallenge] = function(activityInfo)
    local manager = ActivityRedDotLogic.Manager
    local key = ActivityRedDotLogic.KeyForActivity(activityInfo.actv_id)
    local data = Server.ActivityServer:GetReddotState(activityInfo.actv_id)
    manager:CreateNode(key)
    manager:SetDataByKey(key, data)
  end
}
local ActivityExtraRedDotCleanupFuncMap = {
  [ActivityType.ActivityTypeRollChallenge] = function(activityId)
    local manager = ActivityRedDotLogic.Manager
    local key = ActivityRedDotLogic.KeyForActivity(activityId)
    manager:RemoveNode(key)
  end
}
local Manager
ActivityRedDotLogic.Manager = nil

local function EnsureKeySafeToUse(key)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Activity)
  if observer:GetReddotDataNodeByKey(key) == nil then
    observer:AddReddotDataNode(key)
  end
  return key
end

function ActivityRedDotLogic.KeyForActivity(activityID)
  return EnsureKeySafeToUse(string.format("Activity%d", activityID))
end

function ActivityRedDotLogic.KeyForMode(armedForceMode)
  return EnsureKeySafeToUse(string.format("Mode%d", armedForceMode))
end

function ActivityRedDotLogic.KeyForModeAndTab(armedForceMode, tabID)
  return EnsureKeySafeToUse(string.format("Mode%dTab%d", armedForceMode, tabID))
end

function ActivityRedDotLogic.KeyForTab(tabID, bIsListening)
  return EnsureKeySafeToUse(string.format("Tab%d", tabID))
end

function ActivityRedDotLogic.KeyForAll()
  return EnsureKeySafeToUse("AllActivities")
end

function ActivityRedDotLogic.KeyForRoot()
  return EnsureKeySafeToUse("Root")
end

function ActivityRedDotLogic.KeyForActivitySeparateMode(activityID, mode)
  return ActivityRedDotLogic.KeyForActivity(activityID) .. "Mode" .. tostring(mode)
end

local KeyForActivity = ActivityRedDotLogic.KeyForActivity
local KeyForActivitySeparateMode = ActivityRedDotLogic.KeyForActivitySeparateMode
local KeyForMode = ActivityRedDotLogic.KeyForMode
local KeyForModeAndTab = ActivityRedDotLogic.KeyForModeAndTab
local KeyForTab = ActivityRedDotLogic.KeyForTab
local KeyForAll = ActivityRedDotLogic.KeyForAll
local KeyForRoot = ActivityRedDotLogic.KeyForRoot

function ActivityRedDotLogic.Init(observer)
  Manager = RedDotAgent.New(observer)
  ActivityRedDotLogic.Manager = Manager
  local uniqueModes = {
    EArmedForceMode.SOL,
    EArmedForceMode.MP,
    EArmedForceMode.BHD
  }
  Manager:CreateSet(KeyForAll())
  Manager:CreateSet(KeyForRoot())
  for _, mode in pairs(uniqueModes) do
    Manager:CreateSet(KeyForMode(mode)):AddToSet(KeyForRoot())
  end
  LogUtil.LogWarning("[ActivityRedDotLogic] Init end")
  GameletConfig.evtPandoraShowRedpoint:AddListener(ActivityRedDotLogic.OnEvtPandoraShowRedpoint)
  return Manager
end

function ActivityRedDotLogic.GetManager()
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Activity)
  return observer.Manager
end

function ActivityRedDotLogic.HasInitialized()
  return bInitialized
end

ActivityRedDotLogic.ActivityTypeSeparateModeFuncMap = {
  [ActivityType.ActivityTypeMultiActAggregation] = {
    [EArmedForceMode.SOL] = function(activityInfo)
      return Server.ActivityServer:GetReddotStateByEmbeddedActivity(activityInfo, EArmedForceMode.SOL)
    end,
    [EArmedForceMode.MP] = function(activityInfo)
      return Server.ActivityServer:GetReddotStateByEmbeddedActivity(activityInfo, EArmedForceMode.MP)
    end
  }
}
local ActivityTypeSeparateModeFuncMap = ActivityRedDotLogic.ActivityTypeSeparateModeFuncMap
local knownActivities = {}

function ActivityRedDotLogic.ProcessAllActivityInfo(activityInfos, bIsFullUpdate)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Activity)
  local removedActivities = {}
  if bIsFullUpdate then
    removedActivities = Deep.DeepCopy(knownActivities, 1)
    for _, activityInfo in pairs(activityInfos) do
      removedActivities[activityInfo.actv_id] = nil
    end
  end
  Manager:StartBatch()
  Manager:CreateSet(KeyForRoot())
  local uniqueModes = {
    EArmedForceMode.SOL,
    EArmedForceMode.MP
  }
  local uniqueTabs = {}
  for _, activityInfo in pairs(activityInfos) do
    uniqueTabs[activityInfo.tab_belonging] = true
  end
  for tab, _ in pairs(uniqueTabs) do
    local set = Manager:CreateSet(KeyForTab(tab))
    if set then
      set:AddToSet(KeyForRoot())
    end
  end
  Manager:CreateSet(KeyForRoot())
  for _, mode in pairs(uniqueModes) do
    local set = Manager:CreateSet(KeyForMode(mode))
    if set then
      set:AddToSet(KeyForRoot())
    end
    for tab, _ in pairs(uniqueTabs) do
      local set = Manager:CreateSet(KeyForModeAndTab(mode, tab))
      if set then
        set:AddToSet(KeyForMode(mode))
      end
    end
  end
  Manager:CreateSet(KeyForAll())
  for _, activityInfo in pairs(activityInfos) do
    ActivityRedDotLogic.ProcessActivityInfo(activityInfo)
  end
  if bIsFullUpdate then
    for activityId in pairs(removedActivities) do
      ActivityRedDotLogic.RemoveActivity(activityId)
    end
  end
  Manager:BatchNotify()
end

function ActivityRedDotLogic._InnerProcessActivityInfoSeparatedModes(activityInfo, reddotFuncByMode)
  if not activityInfo then
    return
  end
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Activity)
  local activityID = activityInfo.actv_id
  local tab = activityInfo.tab_belonging
  local activityKey = KeyForActivity(activityID)
  local activityNode = Manager:CreateSet(activityKey, {
    KeyForAll()
  })
  activityNode:AddToSet(KeyForTab(tab))
  for mode = 1, 2 do
    local separateModeKey = KeyForActivitySeparateMode(activityID, mode)
    local separateModeNode = Manager:CreateNode(separateModeKey, {activityKey})
    if not reddotFuncByMode[mode] then
      Manager:SetDataByKey(separateModeKey, false)
    else
      local rdData = reddotFuncByMode[mode](activityInfo)
      Manager:SetDataByKey(separateModeKey, rdData)
    end
    separateModeNode:AddToSet(KeyForModeAndTab(mode, tab))
  end
end

function ActivityRedDotLogic.GetModePrioritizedKey(activityId, optActivityTypeHint, armedForceMode)
  if not optActivityTypeHint then
    local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
    logwarning("[ActivityRedDotLogic] GetModePrioritizedKey: activityInfo is nil")
    if not activityInfo then
      return ""
    end
    optActivityTypeHint = activityInfo.actv_type
  end
  if ActivityRedDotLogic.ActivityTypeSeparateModeFuncMap[optActivityTypeHint] then
    return KeyForActivitySeparateMode(activityId, armedForceMode)
  else
    return KeyForActivity(activityId)
  end
end

function ActivityRedDotLogic._InnerProcessBasicActivityInfo(activityInfo)
  if not activityInfo then
    return
  end
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Activity)
  local activityID = activityInfo.actv_id
  local key = KeyForActivity(activityID)
  if Manager.allDataNodes[key] == nil then
    local activityNode = Manager:CreateNode(key)
    activityNode._actv_id = activityID
    activityNode:AddToSet(KeyForAll())
    local tab = activityInfo.tab_belonging
    local mode = activityInfo.mode_tag
    if mode == 0 then
      for mode_ = 1, 2 do
        if Manager:Get(KeyForModeAndTab(mode_, tab)) then
          activityNode:AddToSet(KeyForModeAndTab(mode_, tab))
        end
      end
    elseif Manager:Get(KeyForModeAndTab(mode, tab)) then
      activityNode:AddToSet(KeyForModeAndTab(mode, tab))
    end
    if Manager:Get(KeyForTab(tab)) then
      activityNode:AddToSet(KeyForTab(tab))
    end
  end
  local state = Server.ActivityServer:GetReddotStateExtraCondition(activityID)
  Manager:SetDataByKey(key, state == true)
end

function ActivityRedDotLogic.ProcessActivityInfo(activityInfo)
  if not activityInfo then
    return
  end
  logwarning("ActivityRedDotLogic.ProcessActivityInfo ", activityInfo.actv_id, activityInfo.name)
  knownActivities[activityInfo.actv_id] = activityInfo.actv_type
  if activityInfo.module_type == 1 then
    local separatedModeFuncMap = ActivityTypeSeparateModeFuncMap[activityInfo.actv_type]
    if separatedModeFuncMap then
      ActivityRedDotLogic._InnerProcessActivityInfoSeparatedModes(activityInfo, separatedModeFuncMap)
    else
      ActivityRedDotLogic._InnerProcessBasicActivityInfo(activityInfo)
    end
  end
  local fExtraProcess = ActivityExtraRedDotProcessFuncMap[activityInfo.actv_type]
  if fExtraProcess then
    fExtraProcess(activityInfo)
  end
end

function ActivityRedDotLogic.RemoveActivity(activityId)
  local activityType = knownActivities[activityId]
  if not activityType then
    logerror("ActivityRedDotLogic.RemoveActivity activityType is nil", activityId)
    return
  end
  knownActivities[activityId] = nil
  local key1 = KeyForActivity(activityId)
  local key2 = KeyForActivitySeparateMode(activityId, EArmedForceMode.SOL)
  local key3 = KeyForActivitySeparateMode(activityId, EArmedForceMode.MP)
  logwarning("ActivityRedDotLogic.ProcessActivityInfos remove ", key1, key2, key3)
  Manager:RemoveNode(KeyForActivity(activityId))
  Manager:RemoveNode(KeyForActivitySeparateMode(activityId, EArmedForceMode.SOL))
  Manager:RemoveNode(KeyForActivitySeparateMode(activityId, EArmedForceMode.MP))
  local fExtraCleanup = ActivityExtraRedDotCleanupFuncMap[activityType]
  if fExtraCleanup then
    logwarning("ActivityRedDotLogic.ProcessActivityInfos remove with extra cleanup", activityId)
    fExtraCleanup(activityId)
  end
end

function ActivityRedDotLogic.OnEvtPandoraShowRedpoint(proto)
  local appId = proto.appId
  local activityInfo = Server.ActivityServer:GetActivityInfoByPandoraAppID(appId)
  if not activityInfo then
    return
  end
  ActivityRedDotLogic.ProcessActivityInfo(activityInfo)
end

return ActivityRedDotLogic
