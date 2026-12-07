-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.SandBoxMapField
-- Debug sources: @SandBoxMapField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapField = {}

-- Original source @SandBoxMapField.lua, lines 20-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:Ctor]
SandBoxMapField.Ctor = function(self)
  self.sandBoxCtrl = nil
  self.curSelectedMain = 0
  self.curSelectedSub = 0
  self.curSelectedPlayerNumMode = 0
  self.curSelectedMapID = 0
  self.heightPercentageChangeHandler = nil
  self.curWorldEntCfg = -1
  self.curSubMode = -1
  self._jumpMapId = -1
  self._jumpGameRule = -1
  self.flagInGuideOnlyUnlockOneMap = false
  self._selectedMatchMode = {}
  self.enterSOLPlayerIdList = {}
  self.guideUnlockMapList = nil
  self.bGuideDisableSelectMode = false
  self.startGame = false
  self.conversationProbs = Facade.TableManager:GetTable("ConversationProbs")
  self.conversationLines = Facade.TableManager:GetTable("ConversationLines")
  self.uiAudioTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
  self.mapConfig = Facade.TableManager:GetTable("MapConfig")
  self.conversationQueue = {Text = "", Audio = ""}
  self.coolingTime = -1
  self.idleTime = 0
  self.callingCD = -1
  self.selectGroup = -1
  self._bMutilPerson = true
  self._bBackupMutilPerson = true
  self._bMultiPersonCanChange = true
  self._bGMCanPlayMapInSeq = true
  self._groupHideStateList = {
    false,
    false,
    false,
    false,
    true,
    false,
    false
  }
  self.buildings = {}
  self.textActors = {}
  self.poiActors = {}
  self.selectActors = {}
  self.growthActors = {}
  self._targetItemList = {}
  self._arenaMatchModes = {}
  self._bossType = 0
  self:ResetData()
end

-- Original source @SandBoxMapField.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:OnClearField]
SandBoxMapField.OnClearField = function(self)
  self.buildings = {}
  self.textActors = {}
  self.poiActors = {}
  self.selectActors = {}
  self.growthActors = {}
end

-- Original source @SandBoxMapField.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetCfgIDList]
SandBoxMapField.GetCfgIDList = function(self)
  return cfgIDList
end

-- Original source @SandBoxMapField.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_GetRaidShowReddotData]
SandBoxMapField.GetRaidShowReddotData = function(self)
  local tipRecordServer = Server.TipsRecordServer
  self._alreadyShowReddotList = tipRecordServer:GetArray(tipRecordServer.keys.StrategicSelectionRaidUnlock, 1)
end

-- Original source @SandBoxMapField.lua, lines 94-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetRaidShowReddotData]
SandBoxMapField.SetRaidShowReddotData = function(self, raid_id)
  raid_id = tostring(raid_id)
  for _, v in pairs(self._alreadyShowReddotList) do
    if v == raid_id then
      return
    end
  end
  table.insert(self._alreadyShowReddotList, raid_id)
  local tipRecordServer = Server.TipsRecordServer
  tipRecordServer:SetArray(tipRecordServer.keys.StrategicSelectionRaidUnlock, self._alreadyShowReddotList)
end

-- Original source @SandBoxMapField.lua, lines 106-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckRaidNeedShowReddot]
SandBoxMapField.CheckRaidNeedShowReddot = function(self, raid_id)
  if not self._alreadyShowReddotList then
    self:_GetRaidShowReddotData()
  end
  raid_id = tostring(raid_id)
  for _, v in pairs(self._alreadyShowReddotList) do
    if v == raid_id then
      return false
    end
  end
  return true
end

-- Original source @SandBoxMapField.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_GetPlayUnlockAnimData]
SandBoxMapField.GetPlayUnlockAnimData = function(self)
  local tipRecordServer = Server.TipsRecordServer
  self._alreadyPlayUnlockAnimList = tipRecordServer:GetArray(tipRecordServer.keys.StrategicSelectionUnlockAnim, 1)
end

-- Original source @SandBoxMapField.lua, lines 127-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:StartPlayUnlockAnim]
SandBoxMapField.StartPlayUnlockAnim = function(self)
  loginfo("[SandBoxMapTargetItem] StartPlayUnlockAnim")
  self:_RecordPlayUnlockAnimData()
  Module.SandBoxMap.Config.evtOnUnlockAnimFinished:Invoke(self:GetNextPlayUnlockAnimId())
end

-- Original source @SandBoxMapField.lua, lines 133-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckHadPlayUnlockAnim]
SandBoxMapField.CheckHadPlayUnlockAnim = function(self, entranceIdx)
  if not self._alreadyPlayUnlockAnimList then
    self:_GetPlayUnlockAnimData()
  end
  local alreadyPlay = 0
  for index, value in ipairs(self._alreadyPlayUnlockAnimList) do
    if tonumber(value) == entranceIdx then
      alreadyPlay = 1
      break
    end
  end
  loginfo("[SandBoxMapTargetItem] CheckHadPlayUnlockAnim:", entranceIdx, alreadyPlay)
  return alreadyPlay
end

-- Original source @SandBoxMapField.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:AddPlayUnlockAnimList]
SandBoxMapField.AddPlayUnlockAnimList = function(self, entranceIdx)
  local alreadyPlay = self:CheckHadPlayUnlockAnim(entranceIdx)
  if alreadyPlay == 0 then
    table.insert(self._alreadyPlayUnlockAnimList, entranceIdx)
    self._bNeedRecordUnlockState = true
  end
  self._playUnlockAnimList = self._playUnlockAnimList or {}
  table.insert(self._playUnlockAnimList, entranceIdx)
  loginfo("[SandBoxMapTargetItem] AddPlayUnlockAnimList:", entranceIdx)
end

-- Original source @SandBoxMapField.lua, lines 159-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_RecordPlayUnlockAnimData]
SandBoxMapField.RecordPlayUnlockAnimData = function(self)
  if self._bNeedRecordUnlockState == true then
    local tipRecordServer = Server.TipsRecordServer
    tipRecordServer:SetArray(tipRecordServer.keys.StrategicSelectionUnlockAnim, self._alreadyPlayUnlockAnimList)
  end
end

-- Original source @SandBoxMapField.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ClearPlayUnlockAnimList]
SandBoxMapField.ClearPlayUnlockAnimList = function(self)
  loginfo("[SandBoxMapTargetItem] ClearPlayUnlockAnimList")
  self._playUnlockAnimList = nil
  self._PlayUnlockAnimIndex = 0
  self._bNeedRecordUnlockState = false
end

-- Original source @SandBoxMapField.lua, lines 173-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetNextPlayUnlockAnimId]
SandBoxMapField.GetNextPlayUnlockAnimId = function(self)
  if not self._playUnlockAnimList then
    loginfo("[SandBoxMapTargetItem] GetNextPlayUnlockAnimId -1")
    return -1
  end
  self._PlayUnlockAnimIndex = self._PlayUnlockAnimIndex or 0
  self._PlayUnlockAnimIndex = self._PlayUnlockAnimIndex + 1
  if not self._playUnlockAnimList[self._PlayUnlockAnimIndex] then
    self:ClearPlayUnlockAnimList()
    loginfo("[SandBoxMapTargetItem] GetNextPlayUnlockAnimId end -1")
    return -1
  end
  loginfo("[SandBoxMapTargetItem] GetNextPlayUnlockAnimId", self._playUnlockAnimList[self._PlayUnlockAnimIndex])
  return self._playUnlockAnimList[self._PlayUnlockAnimIndex]
end

-- Original source @SandBoxMapField.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetRaidRewardGetInfo]
SandBoxMapField.GetRaidRewardGetInfo = function(self, raid)
  local alreadyGetMap = Server.GameModeServer:GetRaidRewardGetInfo()
  if not alreadyGetMap[raid] then
    return 0
  end
  return alreadyGetMap[raid]
end

-- Original source @SandBoxMapField.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetSelectedMatchMode]
SandBoxMapField.SetSelectedMatchMode = function(self, matchMode)
  self._selectedMatchMode = matchMode
  Module.SandBoxMap.Config.evtOnMatchModeSelected:Invoke()
end

-- Original source @SandBoxMapField.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSelectedMatchMode]
SandBoxMapField.GetSelectedMatchMode = function(self)
  return self._selectedMatchMode
end

-- Original source @SandBoxMapField.lua, lines 209-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSelectedMapId]
SandBoxMapField.GetSelectedMapId = function(self)
  if self._selectedMatchMode then
    return self._selectedMatchMode.map_id or 0
  else
    return 0
  end
end

-- Original source @SandBoxMapField.lua, lines 217-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:FixedMatchModeByMultiPerson]
SandBoxMapField.FixedMatchModeByMultiPerson = function(self)
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    return
  end
  if not self._bMultiPersonCanChange then
    loginfo("[SandBoxMapField] current mode cant change MatchModeInfo by multiPerson State!")
    return
  end
  if not self._selectedMatchMode then
    logwarning("[SandBoxMapField] MatchModeInfo is null,cant change multiPerson State!")
    return
  end
  loginfo(string.format("[SandBoxMapField] MatchModeId=%d,before change by multiperson", self._selectedMatchMode.match_mode_id))
  local res = 0
  local matchModeInfo
  if self._bMutilPerson then
    res, matchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(tonumber(cfgIDList[self.selectGroup + 1]), self._selectedMatchMode.sub_mode, 3)
  else
    res, matchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(tonumber(cfgIDList[self.selectGroup + 1]), self._selectedMatchMode.sub_mode, 1)
  end
  if matchModeInfo then
    self._selectedMatchMode = matchModeInfo
  end
  loginfo(string.format("[SandBoxMapField] MatchModeId=%d,after change by multiperson:%s", self._selectedMatchMode.match_mode_id, tostring(self._bMutilPerson)))
end

-- Original source @SandBoxMapField.lua, lines 243-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_TeamTypeToMemberNumber]
SandBoxMapField.TeamTypeToMemberNumber = function(self, teamType)
  if teamType == MatchSubMode.MatchSubModeSolo then
    return 1
  elseif teamType == MatchSubMode.MatchSubModeDouble then
    return 2
  elseif teamType == MatchSubMode.MatchSubModeThreeMember then
    return 3
  elseif teamType == MatchSubMode.MatchSubModeFourMember then
    return 4
  elseif teamType == MatchSubMode.MatchSubModeTwentyMember then
    return 20
  else
    return 0
  end
end

-- Original source @SandBoxMapField.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetCurrAddMemberType]
SandBoxMapField.SetCurrAddMemberType = function(self, addMemberType)
  self._addMemberType = addMemberType
end

-- Original source @SandBoxMapField.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetCurrAddMemberType]
SandBoxMapField.GetCurrAddMemberType = function(self)
  return self._addMemberType or MapBoardAddMemberType.AutoAddMember
end

-- Original source @SandBoxMapField.lua, lines 260-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetCameraFOV]
SandBoxMapField.SetCameraFOV = function(self, widget)
  local function fAdaptCamera(self, widget)
    if IsHD() then
      if not isvalid(self.sandBoxCtrl) then
        self.sandBoxCtrl = ASandBoxMap.Get(GetWorld())
        
        if not isvalid(self.sandBoxCtrl) then
          return
        end
      end
      local cam = UGameplayBlueprintHelper.FindComponentByClass(self.sandBoxCtrl.MainCamera, UCameraComponent)
      if cam then
        local view = UWidgetLayoutLibrary.GetViewportSize(GetGameInstance())
        local size = widget:GetCachedGeometry():GetLocalSize()
        local standard = 24
        if size.Y ~= 0 then
          cam:SetFieldOfView(view.X / view.Y / (size.X / size.Y) * standard)
        end
      end
    end
  end

  Timer.DelayCall(0.1, fAdaptCamera, self, widget)
end

-- Original source @SandBoxMapField.lua, lines 283-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:InitSandBoxCtrl]
SandBoxMapField.InitSandBoxCtrl = function(self)
  self:ResetData()
  Facade.UIManager:SetEnableWorldRendering(false)
  loginfo("[SandBoxMap] Enter sandBoxMap")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_EnterMap)
end

-- Original source @SandBoxMapField.lua, lines 341-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:DestroySandBoxCtrl]
SandBoxMapField.DestroySandBoxCtrl = function(self)
  Facade.UIManager:SetEnableWorldRendering(true)
  self._targetItemList = {}
end

-- Original source @SandBoxMapField.lua, lines 360-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetTargetItem]
SandBoxMapField.SetTargetItem = function(self, itemList)
  loginfo("[SandBoxMap] SetTargetItem!")
  self._targetItemList = itemList or {}
end

-- Original source @SandBoxMapField.lua, lines 365-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetTargetItem]
SandBoxMapField.GetTargetItem = function(self, group)
  return self._targetItemList[group + 1]
end

-- Original source @SandBoxMapField.lua, lines 369-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:PlayTargetAnim]
SandBoxMapField.PlayTargetAnim = function(self, group)
  local target = self:GetTargetItem(group)
  if target and not hasdestroy(target) then
    if not self:CheckGroupIsHide(group) and (group == 0 or Server.GameModeServer:CheckHasModeByEntranceId(tonumber(cfgIDList[group + 1]))) then
      target:PlayEnterAnimation()
      loginfo("[SandBoxMap]Lua Sequence group:" .. tostring(group))
    else
      loginfo(string.format("[SandBoxMap]Lua Sequence group:%s is locked by config!", tostring(group)))
    end
  else
    loginfo(string.format("[SandBoxMap]Lua Sequence group:%s not exist!", tostring(group)))
  end
end

-- Original source @SandBoxMapField.lua, lines 383-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckGroupIsHide]
SandBoxMapField.CheckGroupIsHide = function(self, group)
  return self._groupHideStateList[group + 1]
end

-- Original source @SandBoxMapField.lua, lines 387-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:IsFirstEnterSOL]
SandBoxMapField.IsFirstEnterSOL = function(self, entranceId)
  if Server.RoleInfoServer.playerId == nil then
    return true
  end
  if self.enterSOLPlayerIdList[Server.RoleInfoServer.playerId] then
    if self.enterSOLPlayerIdList[Server.RoleInfoServer.playerId][tostring(entranceId)] then
      return false
    else
      self.enterSOLPlayerIdList[Server.RoleInfoServer.playerId][tostring(entranceId)] = entranceId
      return true
    end
  else
    self.enterSOLPlayerIdList[Server.RoleInfoServer.playerId] = {}
    self.enterSOLPlayerIdList[Server.RoleInfoServer.playerId][tostring(entranceId)] = entranceId
    return true
  end
end

-- Original source @SandBoxMapField.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetEntranceInfo]
SandBoxMapField.SetEntranceInfo = function(self, worldEntranceCfg)
  self.worldEntranceCfg = worldEntranceCfg
end

-- Original source @SandBoxMapField.lua, lines 409-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetEntranceInfo]
SandBoxMapField.GetEntranceInfo = function(self)
  return self.worldEntranceCfg
end

-- Original source @SandBoxMapField.lua, lines 413-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:PlayGuideAnim]
SandBoxMapField.PlayGuideAnim = function(self, group)
  local target = self:GetTargetItem(group)
  if target and not hasdestroy(target) then
    target:PlayGuideAnim()
  else
    logerror(string.format("[SandBoxMap]PlayGuideAnim group:%s not exist!", tostring(group)))
  end
end

-- Original source @SandBoxMapField.lua, lines 422-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:StopGuideAnim]
SandBoxMapField.StopGuideAnim = function(self, group)
  local target = self:GetTargetItem(group)
  if target and not hasdestroy(target) then
    target:StopGuideAnim()
  else
    logerror(string.format("[SandBoxMap]StopGuideAnim group:%s not exist!", tostring(group)))
  end
end

-- Original source @SandBoxMapField.lua, lines 431-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetStartGame]
SandBoxMapField.SetStartGame = function(self, bStart)
  logerror("[SandBoxMapField] SetStartGame", bStart)
  self.startGame = bStart
end

-- Original source @SandBoxMapField.lua, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetStartGame]
SandBoxMapField.GetStartGame = function(self)
  return self.startGame
end

-- Original source @SandBoxMapField.lua, lines 440-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckIsStartGame]
SandBoxMapField.CheckIsStartGame = function(self, bCallback)
  bCallback = setdefault(bCallback, true)
  if self.startGame and bCallback then
    Module.SandBoxMap:StartGameHandle()
  end
  return self.startGame
end

-- Original source @SandBoxMapField.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ClickTargetItem]
SandBoxMapField.ClickTargetItem = function(self, group)
  Module.SandBoxMap.Config.evtBpCallLuaClick:Invoke(group)
end

-- Original source @SandBoxMapField.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetSelectGroup]
SandBoxMapField.SetSelectGroup = function(self, group)
  self.selectGroup = group
end

-- Original source @SandBoxMapField.lua, lines 456-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSelectGroup]
SandBoxMapField.GetSelectGroup = function(self)
  return self.selectGroup
end

-- Original source @SandBoxMapField.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ClickReward]
SandBoxMapField.ClickReward = function(self)
  self.clickRewardCount = self.clickRewardCount + 1
end

-- Original source @SandBoxMapField.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetClickRewardCount]
SandBoxMapField.GetClickRewardCount = function(self)
  return self.clickRewardCount
end

-- Original source @SandBoxMapField.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ClickQuestion]
SandBoxMapField.ClickQuestion = function(self)
  self.clickQuestionCount = self.clickQuestionCount + 1
end

-- Original source @SandBoxMapField.lua, lines 472-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetClickQuestionCount]
SandBoxMapField.GetClickQuestionCount = function(self)
  return self.clickQuestionCount
end

-- Original source @SandBoxMapField.lua, lines 476-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetEntranceClick]
SandBoxMapField.SetEntranceClick = function(self, idx)
  if self.entranceClickInfo[idx] then
    self.entranceClickInfo[idx] = self.entranceClickInfo[idx] + 1
  else
    self.entranceClickInfo[idx] = 1
  end
end

-- Original source @SandBoxMapField.lua, lines 484-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetEntranceClickInfo]
SandBoxMapField.GetEntranceClickInfo = function(self)
  local str = ""
  for key, value in pairs(self.entranceClickInfo) do
    str = str .. key .. ":" .. tostring(value) .. ","
  end
  return str
end

-- Original source @SandBoxMapField.lua, lines 492-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ResetData]
SandBoxMapField.ResetData = function(self)
  logerror("[SandBoxMap] resetData")
  self:SetStartGame(false)
  self.selectGroup = -1
  self.clickRewardCount = 0
  self.clickQuestionCount = 0
  self.entranceClickInfo = {}
  self.enableLineTrace = true
  self._selectedMatchMode = {}
  self._MultiType = nil
  self._bMutilPerson = true
  self._targetItemList = {}
  self:InitPointHideInfo()
  self._bossType = 0
end

-- Original source @SandBoxMapField.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetEnableLineTrace]
SandBoxMapField.SetEnableLineTrace = function(self, bEnable)
  self.enableLineTrace = bEnable
end

-- Original source @SandBoxMapField.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetEnableLineTrace]
SandBoxMapField.GetEnableLineTrace = function(self)
  return self.enableLineTrace
end

-- Original source @SandBoxMapField.lua, lines 519-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetMutilPerson]
SandBoxMapField.SetMutilPerson = function(self, bMutil)
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    return
  end
  self._bMutilPerson = bMutil
  self:SetCachedMultiType(bMutil)
end

-- Original source @SandBoxMapField.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetMutilPerson]
SandBoxMapField.GetMutilPerson = function(self)
  return self._bMutilPerson
end

-- Original source @SandBoxMapField.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetMutilPersonCanChange]
SandBoxMapField.SetMutilPersonCanChange = function(self, bCanClick)
  self._bMultiPersonCanChange = bCanClick
end

-- Original source @SandBoxMapField.lua, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetMutilPersonCanChange]
SandBoxMapField.GetMutilPersonCanChange = function(self)
  return self._bMultiPersonCanChange
end

-- Original source @SandBoxMapField.lua, lines 554-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSelectModeMultiPerson]
SandBoxMapField.GetSelectModeMultiPerson = function(self)
  local bIsNight = Server.GameModeServer:CheckMatchModeIsNightMode(self._selectedMatchMode)
  local bIsFlood = Server.GameModeServer:CheckMatchModeIsFloodMode(self._selectedMatchMode)
  local bIsPoison = Server.GameModeServer:CheckMatchModeIsPoisonMode(self._selectedMatchMode)
  local bIsBoss = Server.GameModeServer:CheckMatchModeIsBossMode(self._selectedMatchMode)
  return Server.GameModeServer:GetTargetSubModeMultiPersonState(self:GetEntranceInfo().EntranceIdx, self._selectedMatchMode.sub_mode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
end

-- Original source @SandBoxMapField.lua, lines 563-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetCachedMultiType]
SandBoxMapField.GetCachedMultiType = function(self)
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    return 3
  end
  if self._MultiType == nil then
    self._MultiType = Server.GameModeServer:GetMultiPersonFromServer()
  end
  return self._MultiType
end

-- Original source @SandBoxMapField.lua, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetCachedMultiType]
SandBoxMapField.SetCachedMultiType = function(self, bMultiPerson)
  self._MultiType = bMultiPerson and 3 or 1
end

-- Original source @SandBoxMapField.lua, lines 577-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SyncMultiTypeToServer]
SandBoxMapField.SyncMultiTypeToServer = function(self)
  local multiState = self:GetSelectModeMultiPerson()
  if multiState == 0 then
    Server.GameModeServer:SetMultiPerson(self:GetMutilPerson())
  elseif multiState == 3 then
    Server.GameModeServer:SetMultiPerson(true)
  else
    Server.GameModeServer:SetMultiPerson(false)
  end
end

-- Original source @SandBoxMapField.lua, lines 590-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GMSetPlayMapInSeq]
SandBoxMapField.GMSetPlayMapInSeq = function(self, bPlay)
  self._bGMCanPlayMapInSeq = bPlay
end

-- Original source @SandBoxMapField.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GMGetPlayMapInSeq]
SandBoxMapField.GMGetPlayMapInSeq = function(self)
  return self._bGMCanPlayMapInSeq
end

-- Original source @SandBoxMapField.lua, lines 599-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:HideLine]
SandBoxMapField.HideLine = function(self, bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_Line_01_2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapField.lua, lines 606-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:HideGrow]
SandBoxMapField.HideGrow = function(self, bHide)
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "BP_SpaceCenter_Glow2")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "BP_SpaceCenter_Glow_4")
  if buildActor then
    buildActor:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapField.lua, lines 617-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:HideGroup]
SandBoxMapField.HideGroup = function(self, group, bHide)
  bHide = setdefault(bHide, true)
  if self.buildings[group + 1] then
    self.buildings[group + 1]:SetActorHiddenInGame(bHide)
  end
  if self.textActors[group + 1] then
    self.textActors[group + 1]:SetActorHiddenInGame(bHide)
  end
  if self.poiActors[group + 1] then
    self.poiActors[group + 1]:SetActorHiddenInGame(bHide)
  end
  if self.selectActors[group + 1] then
    self.selectActors[group + 1]:SetActorHiddenInGame(bHide)
  end
  if self.growthActors[group + 1] then
    self.growthActors[group + 1]:SetActorHiddenInGame(bHide)
  end
end

-- Original source @SandBoxMapField.lua, lines 652-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:InitBuildingsGroup]
SandBoxMapField.InitBuildingsGroup = function(self)
  self.buildings = {}
  local buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01C_2")
  if buildActor then
    self.buildings[4] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01D_5")
  if buildActor then
    self.buildings[3] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01E_9")
  if buildActor then
    self.buildings[1] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01F_12")
  if buildActor then
    self.buildings[2] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01I_15")
  if buildActor then
    self.buildings[7] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01J_18")
  if buildActor then
    self.buildings[5] = buildActor
  end
  buildActor = UGPQuestUtils.GetActorByName(GetWorld(), "SM_EFX_Sandbox_01K_2")
  if buildActor then
    self.buildings[6] = buildActor
  end
end

-- Original source @SandBoxMapField.lua, lines 684-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:InitGroupActors]
SandBoxMapField.InitGroupActors = function(self)
  self.textActors = {}
  self.poiActors = {}
  self.selectActors = {}
  self.growthActors = {}
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), APOIActor, POIActors)
  if POIActors:Num() > 0 then
    loginfo("[SandBoxMap] POIActors class get")
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "TextActor") then
        self.textActors[value.Group + 1] = value
      elseif string.starts_with(name, "POI") then
        self.poiActors[value.Group + 1] = value
      elseif string.starts_with(name, "Select") then
        self.selectActors[value.Group + 1] = value
      elseif string.starts_with(name, "Growth") then
        self.growthActors[value.Group + 1] = value
      end
    end
  else
    logerror("[SandBoxMap] POIActors class not exist")
  end
end

-- Original source @SandBoxMapField.lua, lines 710-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ShowSelect]
SandBoxMapField.ShowSelect = function(self, group, bShow)
  bShow = setdefault(bShow, true)
  if self.selectActors[group + 1] then
    self.selectActors[group + 1]:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @SandBoxMapField.lua, lines 717-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ShowBuilding]
SandBoxMapField.ShowBuilding = function(self, group, bShow)
  bShow = setdefault(bShow, true)
  if self.buildings[group + 1] then
    self.buildings[group + 1]:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @SandBoxMapField.lua, lines 724-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ShowTextActor]
SandBoxMapField.ShowTextActor = function(self, group, bShow)
  bShow = setdefault(bShow, true)
  if self.textActors[group + 1] then
    self.textActors[group + 1]:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @SandBoxMapField.lua, lines 731-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:InitPointHideInfo]
SandBoxMapField.InitPointHideInfo = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointForest) == EFirstLockResult.Open then
    self._groupHideStateList[2] = false
  else
    self._groupHideStateList[2] = true
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointDam) == EFirstLockResult.Open then
    self._groupHideStateList[3] = false
  else
    self._groupHideStateList[3] = true
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointAerospace) == EFirstLockResult.Open then
    self._groupHideStateList[4] = false
  else
    self._groupHideStateList[4] = true
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointCoda) == EFirstLockResult.Open then
    self._groupHideStateList[5] = false
  else
    self._groupHideStateList[5] = true
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointBuck) == EFirstLockResult.Open then
    self._groupHideStateList[6] = false
  else
    self._groupHideStateList[6] = true
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.MapBoardSnakePointVal) == EFirstLockResult.Open then
    self._groupHideStateList[7] = false
  else
    self._groupHideStateList[7] = true
  end
end

-- Original source @SandBoxMapField.lua, lines 769-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetPointIdByGroup]
SandBoxMapField.GetPointIdByGroup = function(self, group)
  return tonumber(cfgIDList[group + 1])
end

-- Original source @SandBoxMapField.lua, lines 773-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckShowTextActor]
SandBoxMapField.CheckShowTextActor = function(self)
  for k, v in pairs(cfgIDList) do
    if not self:CheckGroupIsHide(k - 1) then
      self:ShowTextActor(k - 1)
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 781-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:EnableTextTick]
SandBoxMapField.EnableTextTick = function(self, bEnable)
  local POIActors
  POIActors = UGameplayStatics.GetAllActorsOfClass(GetWorld(), APOIActor, POIActors)
  if POIActors:Num() > 0 then
    for key, value in pairs(POIActors) do
      local name = UKismetSystemLibrary.GetDisplayName(value)
      if string.starts_with(name, "TextActor") then
        local wc = UGameplayBlueprintHelper.GetComponentByName(value, UWidgetComponent, "POIMessage")
        if wc then
          wc:SetComponentTickEnabled(bEnable)
        end
        wc = UGameplayBlueprintHelper.GetComponentByName(value, UWidgetComponent, "POIMessageDepth")
        if wc then
          wc:SetComponentTickEnabled(bEnable)
        end
      end
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 801-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetJumpMapId]
SandBoxMapField.SetJumpMapId = function(self, mapId)
  loginfo("[SandBoxMapField] SetJumpMapId:", mapId)
  self._jumpMapId = mapId
end

-- Original source @SandBoxMapField.lua, lines 806-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetJumpMapId]
SandBoxMapField.GetJumpMapId = function(self)
  loginfo("[SandBoxMapField] GetJumpMapId:", self._jumpMapId)
  return self._jumpMapId
end

-- Original source @SandBoxMapField.lua, lines 811-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:StopAnimByStartGame]
SandBoxMapField.StopAnimByStartGame = function(self, group)
  loginfo("[SandBoxMapField] StopAnimByStartGame:", group)
  if self.sandBoxCtrl then
    self.sandBoxCtrl:StopAnimByStartGame(group)
  end
end

-- Original source @SandBoxMapField.lua, lines 818-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:EnableGrowthTick]
SandBoxMapField.EnableGrowthTick = function(self, bEnable)
  for key, value in pairs(self.growthActors) do
    value:SetTickable(bEnable)
  end
end

-- Original source @SandBoxMapField.lua, lines 824-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ResetMultiState]
SandBoxMapField.ResetMultiState = function(self)
  loginfo("[SandBoxMapField] ResetMultiState")
  self._MultiType = nil
end

-- Original source @SandBoxMapField.lua, lines 829-834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:PlayAllTextAnim]
SandBoxMapField.PlayAllTextAnim = function(self)
  loginfo("[SandBoxMapField] PlayAllTextAnim")
  for key, value in pairs(cfgIDList) do
    self:PlayTargetAnim(key - 1)
  end
end

-- Original source @SandBoxMapField.lua, lines 836-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetArenaMatchModes]
SandBoxMapField.SetArenaMatchModes = function(self, modes, bSaved)
  modes = modes or {}
  bSaved = setdefault(bSaved, true)
  loginfo("[SandBoxMapField] SetArenaMatchModes", #modes)
  self._arenaMatchModes = modes
  if bSaved then
    local savedModes = {}
    for i = 1, #self._arenaMatchModes do
      table.insert(savedModes, self._arenaMatchModes[i].match_mode_id)
    end
    Facade.ConfigManager:SetUserArray("ArenaSelectModes", savedModes)
  end
end

-- Original source @SandBoxMapField.lua, lines 850-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetArenaMatchModes]
SandBoxMapField.GetArenaMatchModes = function(self)
  loginfo("[SandBoxMapField] GetArenaMatchModes")
  return self._arenaMatchModes
end

-- Original source @SandBoxMapField.lua, lines 855-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetTempArenaMatchModes]
SandBoxMapField.GetTempArenaMatchModes = function(self)
  loginfo("[SandBoxMapField] GetTempArenaMatchModes")
  self._tempArenaMatchModes = self._tempArenaMatchModes or {}
  return self._tempArenaMatchModes
end

-- Original source @SandBoxMapField.lua, lines 862-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckIsSelectAllArenaMatchMode]
SandBoxMapField.CheckIsSelectAllArenaMatchMode = function(self)
  loginfo("[SandBoxMapField] CheckIsSelectAllArenaMatchMode")
  self:RefreshTempArenaMatchMode()
  local selectModes = self:GetTempArenaMatchModes()
  local validModes = self:GetValidAndDownloadArenaMatchMode(Server.GameModeServer:GetArenaPointIds()[1])
  local validCount = #validModes

  local function fCheckInSelect(mode)
    for key, value in pairs(selectModes) do
      if mode.match_mode_id == value.match_mode_id then
        return true
      end
    end
    return false
  end

  local selectCount = 0
  for key, value in pairs(validModes) do
    if fCheckInSelect(value) then
      selectCount = selectCount + 1
    end
  end
  return validCount <= selectCount
end

-- Original source @SandBoxMapField.lua, lines 885-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetValidAndDownloadArenaMatchMode]
SandBoxMapField.GetValidAndDownloadArenaMatchMode = function(self, worldEntranceId)
  loginfo("[SandBoxMapField] GetValidAndDownloadArenaMatchMode", worldEntranceId)
  local validMatchModes = self:GetValidArenaMatchMode(worldEntranceId)
  local canSelectModes = {}
  for key, value in pairs(validMatchModes) do
    if not self:CheckIsNeedDownload(value.map_id) then
      table.insert(canSelectModes, value)
    end
  end
  return canSelectModes
end

-- Original source @SandBoxMapField.lua, lines 897-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckIsNeedDownload]
SandBoxMapField.CheckIsNeedDownload = function(self, mapId)
  loginfo("SandBoxMapField:CheckIsNeedDownload", mapId)
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(Module.ExpansionPackCoordinator:GetModuleNameByMapId(mapId)) then
    return true
  end
  return false
end

-- Original source @SandBoxMapField.lua, lines 907-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:RefreshArenaMatchModes]
SandBoxMapField.RefreshArenaMatchModes = function(self, worldEntranceId)
  loginfo("[SandBoxMapField] RefreshArenaMatchModes", worldEntranceId)
  if Server.TeamServer:IsMember() then
    local matchModes = Server.GameModeServer:GetMatchModes()
    if matchModes and matchModes[1] and matchModes[1].game_rule == MatchGameRule.ArenaGameRule then
      self:SetArenaMatchModes(matchModes, false)
    else
      self:SetArenaMatchModes({}, false)
    end
    return
  end
  local validMatchModes = self:GetValidAndDownloadArenaMatchMode(worldEntranceId)
  local selectedModes = Facade.ConfigManager:GetUserArray("ArenaSelectModes", {})

  local function fCheckModeIsSelect(matchModeId)
    for i = 1, #selectedModes do
      if selectedModes[i] == matchModeId then
        return true
      end
    end
    return false
  end

  if not table.isempty(validMatchModes) and not table.isempty(selectedModes) then
    local bExistCanSelectMap = false
    local canSelectModes = {}
    for i = 1, #validMatchModes do
      if fCheckModeIsSelect(validMatchModes[i].match_mode_id) then
        bExistCanSelectMap = true
        table.insert(canSelectModes, validMatchModes[i])
      end
    end
    if bExistCanSelectMap then
      self:SetArenaMatchModes(canSelectModes)
      return
    end
  end
  self:SetArenaMatchModes(validMatchModes)
end

-- Original source @SandBoxMapField.lua, lines 947-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetValidArenaMatchMode]
SandBoxMapField.GetValidArenaMatchMode = function(self, worldEntranceId)
  local validMatchModes, lockedMatchModes = self:GetArenaMatchMode(worldEntranceId)
  return validMatchModes
end

-- Original source @SandBoxMapField.lua, lines 956-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetArenaMatchMode]
SandBoxMapField.GetArenaMatchMode = function(self, worldEntranceId)
  local ret, matchModes = Server.GameModeServer:GenArenaMatchModesByWorldEntrancCfg(worldEntranceId)
  local validMatchModes = {}
  local lockedMatchModes = {}
  local downloadedMatchModes = {}
  local unDownloadMatchModes = {}
  local downloadedLockedMatchModes = {}
  local unDownloadLockedMatchModes = {}
  if not table.isempty(matchModes) then
    local matchMode = matchModes[1]
    if Server.GameModeServer:CheckArenaIsUnLock(matchMode.game_rule) then
      for key, value in pairs(matchModes) do
        if not Server.GameModeServer:CheckMatchModeIsLocked(value.match_mode_id) then
          if self:CheckIsNeedDownload(value.map_id) then
            table.insert(unDownloadMatchModes, value)
          else
            table.insert(downloadedMatchModes, value)
          end
        elseif self:CheckIsNeedDownload(value.map_id) then
          table.insert(unDownloadLockedMatchModes, value)
        else
          table.insert(downloadedLockedMatchModes, value)
        end
      end
    else
      logerror("[SandBoxMapField] GetArenaMatchMode is locked", worldEntranceId)
    end
  else
    logerror("[SandBoxMapField] GetArenaMatchMode is nil", worldEntranceId)
  end

  local function fSort(modeA, modeB)
    return modeA.map_id < modeB.map_id
  end

  if 1 < #downloadedMatchModes then
    table.sort(downloadedMatchModes, fSort)
  end
  if 1 < #unDownloadMatchModes then
    table.sort(unDownloadMatchModes, fSort)
  end
  if 0 < #downloadedMatchModes then
    for i = 1, #downloadedMatchModes do
      table.insert(validMatchModes, downloadedMatchModes[i])
    end
  end
  if 0 < #unDownloadMatchModes then
    for i = 1, #unDownloadMatchModes do
      table.insert(validMatchModes, unDownloadMatchModes[i])
    end
  end
  if 1 < #downloadedLockedMatchModes then
    table.sort(downloadedLockedMatchModes, fSort)
  end
  if 1 < #unDownloadLockedMatchModes then
    table.sort(unDownloadLockedMatchModes, fSort)
  end
  if 0 < #downloadedLockedMatchModes then
    for i = 1, #downloadedLockedMatchModes do
      table.insert(lockedMatchModes, downloadedLockedMatchModes[i])
    end
  end
  if 0 < #unDownloadLockedMatchModes then
    for i = 1, #unDownloadLockedMatchModes do
      table.insert(lockedMatchModes, unDownloadLockedMatchModes[i])
    end
  end
  return validMatchModes, lockedMatchModes
end

-- Original source @SandBoxMapField.lua, lines 1026-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:AddArenaMatchMode]
SandBoxMapField.AddArenaMatchMode = function(self, matchMode)
  loginfo("[SandBoxMapField] AddArenaMatchMode", matchMode.match_mode_id)
  self:RefreshTempArenaMatchMode()
  for key, value in pairs(self._tempArenaMatchModes) do
    if value.match_mode_id == matchMode.match_mode_id then
      return
    end
  end
  table.insert(self._tempArenaMatchModes, matchMode)
end

-- Original source @SandBoxMapField.lua, lines 1037-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:RemoveArenaMatchMode]
SandBoxMapField.RemoveArenaMatchMode = function(self, matchMode)
  loginfo("[SandBoxMapField] RemoveArenaMatchMode", matchMode.match_mode_id)
  self:RefreshTempArenaMatchMode()
  for i = 1, #self._tempArenaMatchModes do
    if self._tempArenaMatchModes[i].match_mode_id == matchMode.match_mode_id then
      table.remove(self._tempArenaMatchModes, i)
      break
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 1048-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:RefreshTempArenaMatchMode]
SandBoxMapField.RefreshTempArenaMatchMode = function(self)
  loginfo("[SandBoxMapField] RefreshTempArenaMatchMode")
  if not self._tempArenaMatchModes then
    self._tempArenaMatchModes = clone(self._arenaMatchModes)
  end
end

-- Original source @SandBoxMapField.lua, lines 1055-1058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ClearTempArenaMatchMode]
SandBoxMapField.ClearTempArenaMatchMode = function(self)
  loginfo("[SandBoxMapField] ClearTempArenaMatchMode")
  self._tempArenaMatchModes = nil
end

-- Original source @SandBoxMapField.lua, lines 1060-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckArenaMatchModeIsChecked]
SandBoxMapField.CheckArenaMatchModeIsChecked = function(self, matchModeId)
  local bChecked = false
  for i = 1, #self._arenaMatchModes do
    if self._arenaMatchModes[i].match_mode_id == matchModeId then
      bChecked = true
      break
    end
  end
  loginfo("[SandBoxMapField] ChackArenaMatchModeIsChecked", matchModeId, bChecked)
  return bChecked
end

-- Original source @SandBoxMapField.lua, lines 1072-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ApplyArenaSelected]
SandBoxMapField.ApplyArenaSelected = function(self)
  loginfo("[SandBoxMapField] ApplyArenaSelected")
  if table.isempty(self._tempArenaMatchModes) then
    loginfo("[SandBoxMapField] ApplyArenaSelected map not change")
    return
  end
  self:SetArenaMatchModes(self._tempArenaMatchModes)
  local matchMode = self._tempArenaMatchModes[1]
  if matchMode then
    if Server.GameModeServer:CheckArenaIsUnLock(matchMode.game_rule) then
      Module.SandBoxMap.Config.evtOnArenaConfirm:Invoke(false)
    else
      local lockReson = Server.GameModeServer:GetArenaLockReason(matchMode.game_rule)
      if lockReson == GameRuleLockReason.GameRuleLockByLevel then
        local needLevel = Server.GameModeServer:GetArenaUnlockLevel(matchMode.game_rule)
        Module.CommonTips:ShowSimpleTip(string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, needLevel))
      elseif lockReson == GameRuleLockReason.GameRuleByOpenTime then
        Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotInOpenTime)
      else
        Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
      end
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 1097-1099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetJumpArenaGameRule]
SandBoxMapField.SetJumpArenaGameRule = function(self, gameRule)
  self._jumpGameRule = gameRule
end

-- Original source @SandBoxMapField.lua, lines 1101-1103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetJumpArenaGameRule]
SandBoxMapField.GetJumpArenaGameRule = function(self)
  return self._jumpGameRule
end

-- Original source @SandBoxMapField.lua, lines 1105-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetTargetUnlock]
SandBoxMapField.SetTargetUnlock = function(self, group)
  local item = self:GetTargetItem(group)
  if item and not hasdestroy(item) then
    loginfo("[SandBoxMapField] SetTargetUnlock", group)
    item:SetUnlockState()
  end
end

-- Original source @SandBoxMapField.lua, lines 1113-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetFocusNavGroup]
SandBoxMapField.SetFocusNavGroup = function(self, navGroup)
  self._focusNavGroup = navGroup
end

-- Original source @SandBoxMapField.lua, lines 1117-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetFocusNavGroup]
SandBoxMapField.GetFocusNavGroup = function(self)
  return self._focusNavGroup
end

-- Original source @SandBoxMapField.lua, lines 1121-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSkuAutoPurchaseState]
SandBoxMapField.GetSkuAutoPurchaseState = function(self, mapId)
  if mapId then
    mapId = tostring(mapId)
  else
    local matchMode = self:GetSelectedMatchMode()
    if matchMode then
      mapId = tostring(matchMode.map_id)
    end
  end
  local tipRecordServer = Server.TipsRecordServer
  self._autoPurchaseMap = tipRecordServer:GetMap(tipRecordServer.keys.SkuAutoPurchaseList)
  if self._autoPurchaseMap[mapId] == nil then
    self._autoPurchaseMap[mapId] = true
    tipRecordServer:SetMap(tipRecordServer.keys.SkuAutoPurchaseList, self._autoPurchaseMap)
  end
  return self._autoPurchaseMap[mapId]
end

-- Original source @SandBoxMapField.lua, lines 1139-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetSkuAutoPurchaseState]
SandBoxMapField.SetSkuAutoPurchaseState = function(self, bAutoPurchase)
  local matchMode = self:GetSelectedMatchMode()
  if matchMode then
    local mapId = tostring(matchMode.map_id)
    local tipRecordServer = Server.TipsRecordServer
    if not self._autoPurchaseMap then
      self._autoPurchaseMap = tipRecordServer:GetMap(tipRecordServer.keys.SkuAutoPurchaseList)
    end
    self._autoPurchaseMap[mapId] = bAutoPurchase
    tipRecordServer:SetMap(tipRecordServer.keys.SkuAutoPurchaseList, self._autoPurchaseMap)
  end
end

-- Original source @SandBoxMapField.lua, lines 1152-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetBossType]
SandBoxMapField.SetBossType = function(self, bossType)
  self._bossType = bossType
end

-- Original source @SandBoxMapField.lua, lines 1156-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetBossType]
SandBoxMapField.GetBossType = function(self)
  if self._bossType == 0 then
    if not Server.GameModeServer:HasSelectMapOrMapIsValid() or not Server.GameModeServer:CheckMatchModeIsBossMode() then
      if Server.RebornGrowthLineServer:IsPrerequestFinished() then
        Server.GameModeServer:SetBossType(1)
      else
        Server.GameModeServer:SetBossType(2)
      end
    end
    self._bossType = Server.GameModeServer:GetBossType()
  end
  return self._bossType
end

-- Original source @SandBoxMapField.lua, lines 1170-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetConversationId]
SandBoxMapField.SetConversationId = function(self, conversationId)
  self._conversationId = conversationId
end

-- Original source @SandBoxMapField.lua, lines 1174-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetConversationId]
SandBoxMapField.GetConversationId = function(self)
  return self._conversationId
end

-- Original source @SandBoxMapField.lua, lines 1178-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetModeType]
SandBoxMapField.SetModeType = function(self, modeType)
  self._modeType = modeType
end

-- Original source @SandBoxMapField.lua, lines 1182-1184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetModeType]
SandBoxMapField.GetModeType = function(self)
  return self._modeType
end

-- Original source @SandBoxMapField.lua, lines 1186-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckNeedJumpToArmedForce]
SandBoxMapField.CheckNeedJumpToArmedForce = function(self)
  self._bNeedJumpToArmedForce = setdefault(self._bNeedJumpToArmedForce, false)
  return self._bNeedJumpToArmedForce
end

-- Original source @SandBoxMapField.lua, lines 1191-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetNeedJumpToArmedForce]
SandBoxMapField.SetNeedJumpToArmedForce = function(self, bNeed)
  self._bNeedJumpToArmedForce = bNeed
end

-- Original source @SandBoxMapField.lua, lines 1195-1198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckCanSetJumpToArmedForce]
SandBoxMapField.CheckCanSetJumpToArmedForce = function(self)
  self._bCanSetJumpToArmedForce = setdefault(self._bCanSetJumpToArmedForce, true)
  return self._bCanSetJumpToArmedForce
end

-- Original source @SandBoxMapField.lua, lines 1200-1202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetCanSetJumpToArmedForce]
SandBoxMapField.SetCanSetJumpToArmedForce = function(self, bCan)
  self._bCanSetJumpToArmedForce = bCan
end

-- Original source @SandBoxMapField.lua, lines 1204-1206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckNeedJumpToSandBoxMap]
SandBoxMapField.CheckNeedJumpToSandBoxMap = function(self)
  return self._bNeedJumpToSandBoxMap
end

-- Original source @SandBoxMapField.lua, lines 1208-1210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:SetNeedJumpToSandBoxMap]
SandBoxMapField.SetNeedJumpToSandBoxMap = function(self, bNeed)
  self._bNeedJumpToSandBoxMap = bNeed
end

-- Original source @SandBoxMapField.lua, lines 1212-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckSOLChallengeNeedDownload]
SandBoxMapField.CheckSOLChallengeNeedDownload = function(self)
  local bNeedDownload = false
  self.ModuleKey = nil
  local bNeedUpdateDownload = false
  self._needSolChallengeDownloadModule = {}
  local mapList = Module.LobbySOLChallenge:GetAllMapIdList()
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and not table.isempty(mapList) then
    local moduleName
    local bDownloaded = false
    for key, mapId in pairs(mapList) do
      moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(tostring(mapId))
      bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName)
      if not bDownloaded then
        if not table.contains(self._needSolChallengeDownloadModule, moduleName) then
          table.insert(self._needSolChallengeDownloadModule, moduleName)
        end
        bNeedDownload = true
      end
    end
    if bNeedDownload then
      self.ModuleKey = self._needSolChallengeDownloadModule[1]
      bNeedUpdateDownload = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
    else
      self.ModuleKey = nil
    end
  end
  return bNeedDownload, bNeedUpdateDownload
end

-- Original source @SandBoxMapField.lua, lines 1243-1263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetSOLChallengeNextDownloadKey]
SandBoxMapField.GetSOLChallengeNextDownloadKey = function(self)
  if table.isempty(self._needSolChallengeDownloadModule) then
    self.ModuleKey = nil
    return nil
  end
  if self.ModuleKey then
    if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey) then
      self.ModuleKey = nil
    else
      return self.ModuleKey
    end
  end
  for key, value in pairs(self._needSolChallengeDownloadModule) do
    if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(value) then
      self.ModuleKey = value
      return value
    end
  end
  self.ModuleKey = nil
  return nil
end

-- Original source @SandBoxMapField.lua, lines 1265-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetTotalSize]
SandBoxMapField.GetTotalSize = function(self)
  if table.isempty(self._needSolChallengeDownloadModule) then
    return 0
  end
  local totalSize = 0
  for key, value in pairs(self._needSolChallengeDownloadModule) do
    totalSize = totalSize + Module.ExpansionPackCoordinator:GetTotalSizeByModuleName(value)
  end
  return totalSize
end

-- Original source @SandBoxMapField.lua, lines 1276-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:GetRemainderSize]
SandBoxMapField.GetRemainderSize = function(self)
  if table.isempty(self._needSolChallengeDownloadModule) then
    return 0
  end
  local remaindeSize = 0
  for key, value in pairs(self._needSolChallengeDownloadModule) do
    remaindeSize = remaindeSize + Module.ExpansionPackCoordinator:GetRemainderSizeByModuleName(value)
  end
  return remaindeSize
end

-- Original source @SandBoxMapField.lua, lines 1288-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_OnLitePackDownloaded]
SandBoxMapField.OnLitePackDownloaded = function(self, moduleKey, bSuccess, errorCode)
  loginfo("SandBoxMapField:_OnLitePackDownloaded", moduleKey, bSuccess, errorCode)
  if not bSuccess or errorCode ~= 0 then
    return
  end
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and self:CheckModuleKeyIsSOLChallenge(moduleKey) then
    self.ModuleKey = self:GetSOLChallengeNextDownloadKey()
    if self.ModuleKey then
      Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
      LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 4)
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 1305-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:_OnPackStateChanged]
SandBoxMapField.OnPackStateChanged = function(self, moduleName, packState)
  loginfo("SandBoxMapField:_OnPackStateChanged", moduleName, packState)
  if self:CheckModuleKeyIsSOLChallenge(moduleName) and packState == Module.ExpansionPackCoordinator.Config.PackState.Installed then
    self.ModuleKey = self:GetSOLChallengeNextDownloadKey()
    if self.ModuleKey then
      Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
      LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 4)
    end
  end
end

-- Original source @SandBoxMapField.lua, lines 1318-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:CheckModuleKeyIsSOLChallenge]
SandBoxMapField.CheckModuleKeyIsSOLChallenge = function(self, moduleKey)
  if table.isempty(self._needSolChallengeDownloadModule) then
    return false
  end
  for key, value in pairs(self._needSolChallengeDownloadModule) do
    if moduleKey == value then
      return true
    end
  end
  return false
end

-- Original source @SandBoxMapField.lua, lines 1331-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapField][string:ResetIdleTime]
SandBoxMapField.ResetIdleTime = function(self)
  self.idleTime = 0
end

return SandBoxMapField
