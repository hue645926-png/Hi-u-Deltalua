-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic
-- Debug sources: @RebornGrowthLineLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RebornGrowthLineLogic = {}

-- Original source @RebornGrowthLineLogic.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:DoSomeThingProcess]
RebornGrowthLineLogic.DoSomeThingProcess = function(...)
end

-- Original source @RebornGrowthLineLogic.lua, lines 16-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:ShowMainPanelProcess]
RebornGrowthLineLogic.ShowMainPanelProcess = function(...)
  if not Server.RebornGrowthLineServer:IsRebornGrowthLineOpen() then
    logerror("RebornGrowthLineLogic.ShowMainPanelProcess, growthLine not open!!!")
    Module.CommonTips:ShowSimpleTip(Module.RebornGrowthLine.Config.Loc.TheEventIsOver)
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.RebornGrowthLineMainPanel, nil, nil, ...)
end

-- Original source @RebornGrowthLineLogic.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:OnMainPanelCreateFinished]
RebornGrowthLineLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.RebornGrowthLine.Field:SetMainPanel(uiIns)
end

-- Original source @RebornGrowthLineLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:CloseMainPanelProcess]
RebornGrowthLineLogic.CloseMainPanelProcess = function()
end

-- Original source @RebornGrowthLineLogic.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetBossSaeedLevelRow]
RebornGrowthLineLogic.GetBossSaeedLevelRow = function(level)
  local bossSaeedLevelTable = Module.RebornGrowthLine.Config.BossSaeedLevelTable or {}
  return bossSaeedLevelTable[level]
end

-- Original source @RebornGrowthLineLogic.lua, lines 38-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetLevelRowByMajorLevel]
RebornGrowthLineLogic.GetLevelRowByMajorLevel = function(majorLevel)
  for k, v in pairs(Module.RebornGrowthLine.Config.BossSaeedLevelTable or {}) do
    if v.MajorPhaseID == majorLevel then
      return v
    end
  end
  logerror("RebornGrowthLineLogic.GetLevelRowByMajorLevel, levelRow not found", majorLevel)
  return nil
end

-- Original source @RebornGrowthLineLogic.lua, lines 48-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetBossInfoById]
RebornGrowthLineLogic.GetBossInfoById = function(bossId)
  loginfo("RebornGrowthLineLogic.GetBossInfoById", bossId)
  bossId = bossId or 1
  local HeroHelperTool = require("DFM.StandaloneLua.BusinessTool.HeroHelperTool")
  local bossLevel = Server.RebornGrowthLineServer:GetBossLevelById(bossId)
  local levelRow
  local bossName = ""
  local bossNickName = ""
  if bossId == 1 then
    levelRow = RebornGrowthLineLogic.GetBossSaeedLevelRow(bossLevel)
    local bossSaeedHeroIdTable = Module.RebornGrowthLine.Config.BossSaeedHeroIdTable or {}
    bossNickName = HeroHelperTool.GetHeroName(bossSaeedHeroIdTable.BossSaeed)
    bossName = HeroHelperTool.GetHeroTitle(bossSaeedHeroIdTable.BossSaeed)
  end
  return {
    level = bossLevel,
    majorLevel = levelRow and levelRow.MajorPhaseID or 1,
    name = bossName,
    nickName = bossNickName
  }
end

-- Original source @RebornGrowthLineLogic.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetQuestPrerequestName]
RebornGrowthLineLogic.GetQuestPrerequestName = function()
  local questLine = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  return questLine and questLine.textPrerequestQuestName or "?"
end

-- Original source @RebornGrowthLineLogic.lua, lines 79-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetCurLevelInfo]
RebornGrowthLineLogic.GetCurLevelInfo = function()
  local level = Server.RebornGrowthLineServer:GetBossLevelById()
  local levelRow = RebornGrowthLineLogic.GetBossSaeedLevelRow(level)
  local majorLevel = levelRow and levelRow.MajorPhaseID or 1
  local majorName = levelRow and levelRow.MajorPhaseDesc or ""
  local minorName = levelRow and levelRow.MinorPhaseDesc or ""
  return {
    level = level,
    majorLevel = majorLevel,
    majorName = majorName,
    minorName = minorName
  }
end

-- Original source @RebornGrowthLineLogic.lua, lines 93-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetBossBGImg]
RebornGrowthLineLogic.GetBossBGImg = function(bossId, isUnlocked)
  loginfo("RebornGrowthLineLogic.GetBossBGImg", bossId, isUnlocked)
  bossId = bossId or 1
  local bossBGImgTable = Module.RebornGrowthLine.Config.BossHomepageBackgroundTable or {}
  local bgImgRow = bossBGImgTable and bossBGImgTable[bossId]
  local unlockedImg = bgImgRow and bgImgRow.PrologueQuestUnlockedBgPath
  local lockedImg = bgImgRow and bgImgRow.PrologueQuestlockedBgPath
  return isUnlocked and unlockedImg or lockedImg
end

-- Original source @RebornGrowthLineLogic.lua, lines 103-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetBossUpgradeAudioRowByMajorId]
RebornGrowthLineLogic.GetBossUpgradeAudioRowByMajorId = function(majorId)
  loginfo("RebornGrowthLineLogic.GetBossUpgradeAudioRowByMajorId", majorId)
  for k, v in pairs(Module.RebornGrowthLine.Config.BossUpgradeAudioTable or {}) do
    if v.EffectiveLevel == majorId then
      return v
    end
  end
  logerror("RebornGrowthLineLogic.GetBossUpgradeAudioRowByMajorId, audioRow not found", majorId)
  return nil
end

-- Original source @RebornGrowthLineLogic.lua, lines 115-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GenItemsByRewardInfo]
RebornGrowthLineLogic.GenItemsByRewardInfo = function(rewardInfo)
  local items = {}
  if rewardInfo then
    for k, v in pairs(rewardInfo.rewards or {}) do
      local item = ItemHelperTool.CreateItemByPropInfo(v)
      table.insert(items, item)
    end
    for k, v in pairs(rewardInfo.formula_reward or {}) do
      local item = ItemBase:New(0, 1)
      item.itemIconPath = v.icon or ""
      item.name = LocalizeTool.GetTransStr(v.name or "") or "?"
      item.subName = ""
      item.description = LocalizeTool.GetTransStr(v.desc or "") or "?"
      item.length = 0
      item.isFormulaReward = true
      table.insert(items, item)
    end
  end
  return items
end

-- Original source @RebornGrowthLineLogic.lua, lines 136-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:ReceiveAwards]
RebornGrowthLineLogic.ReceiveAwards = function()
  local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
  local lineInfo = Server.RebornGrowthLineServer:FetchGrowthLineInfo()
  local notReceivedLevels = {}
  local itemList = {}
  for k, v in pairs(lineInfo and lineInfo.milestone_award or {}) do
    if v.level <= lineInfo.level and (#v.rewards > 0 or 0 < #v.formula_reward) and not v.received then
      table.insert(notReceivedLevels, v.level)
      table.append(itemList, Module.RebornGrowthLine:GenItemsByRewardInfo(v))
    end
  end
  local meleeSkinList = {}
  for k, v in pairs(itemList or {}) do
    if RebornGrowthLineLogic.CheckIsMeleeSkinByItemInfo(v) then
      local skinLevel = WeaponHelperTool.GetMeleeWeaponSkinLevel(v.id)
      table.insert(meleeSkinList, {itemInfo = v, level = skinLevel})
    end
  end
  table.sort(meleeSkinList, function(a, b)
    return a.level < b.level
  end)
  for k, v in pairs(meleeSkinList) do
    if k ~= #meleeSkinList then
      table.removebyvalue(itemList, v.itemInfo)
    end
  end

  local function fReceiveCallback()
    local title = Module.RebornGrowthLine.Config.Loc.ReceiveSuccess or ""
    Module.Reward:OpenRewardPanel(title, nil, itemList, nil, nil, true, true)
  end

  Server.RebornGrowthLineServer:ReqReceiveMilestoneAward(notReceivedLevels, fReceiveCallback)
end

-- Original source @RebornGrowthLineLogic.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:CheckIsMeleeSkinByItemInfo]
RebornGrowthLineLogic.CheckIsMeleeSkinByItemInfo = function(itemInfo)
  return itemInfo and itemInfo.itemMainType == EItemType.WeaponSkin and itemInfo.itemSubType == ItemConfig.EWeaponItemType.Melee
end

-- Original source @RebornGrowthLineLogic.lua, lines 171-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:PlayArchiveAudio]
RebornGrowthLineLogic.PlayArchiveAudio = function(voiceData)
  loginfo("RebornGrowthLineLogic.PlayArchiveAudio", voiceData and voiceData.Sequence)
  if not voiceData then
    logerror("RebornGrowthLineLogic.PlayArchiveAudio, No Voice Data!")
    return
  end
  local Field = Module.RebornGrowthLine.Field
  local savedVoiceData = Field:GetVoiceData()
  if not savedVoiceData or savedVoiceData.Sequence ~= voiceData.Sequence then
    local voiceGroup = RebornGrowthLineLogic.GenVoiceGroup(voiceData)
    Field:SetVoiceData(voiceData)
    Field:SetVoiceGroup(voiceGroup)
    Field:SetVoiceIndex(0)
  end
  local voiceGroup = Field:GetVoiceGroup() or {}
  local curIndex = Field:GetVoiceIndex() or 0
  curIndex = curIndex + 1
  Field:SetVoiceIndex(curIndex)
  local voiceItem = voiceGroup[curIndex]
  if voiceItem then
    local event = voiceItem and voiceItem.AudioEvent
    if event then
      local evtPath = FLuaHelper.SoftObjectPtrToString(event)
      if evtPath and evtPath ~= "" then
        local function OnAudioResLoadFinished(mapPath2ResIns)
          local audioEvent = mapPath2ResIns[evtPath]
          
          if audioEvent and isvalid(audioEvent) then
            local function fEndCallback(playingId)
              loginfo("RebornGrowthLineLogic.PlayArchiveAudio, Audio Play End", playingId)
              
              local fieldPlayingId = Field:GetAudioPlayingId()
              if playingId == tostring(fieldPlayingId) then
                local voiceData = Field:GetVoiceData()
                local playingVoiceData = Field:GetVoiceDataByPlayingId(fieldPlayingId)
                if playingVoiceData and voiceData and playingVoiceData.Sequence == voiceData.Sequence then
                  RebornGrowthLineLogic.PlayArchiveAudio(voiceData)
                else
                  logwarning("RebornGrowthLineLogic.PlayArchiveAudio, Audio Play End, But Not current Sequence!", voiceData and voiceData.Sequence, playingVoiceData and playingVoiceData.Sequence)
                end
              end
              Field:SetVoiceDataByPlayingId(nil, tonumber(playingId))
            end
            
            local playingId = Facade.SoundManager:PlayAudioEvtWithEndCallback(audioEvent, fEndCallback)
            loginfo("RebornGrowthLineLogic.PlayArchiveAudio, Audio Play Start", playingId)
            Field:SetAudioPlayingId(playingId)
            Field:SetVoiceDataByPlayingId(voiceData, playingId)
            RebornGrowthLineLogic.ShowSubTitle(voiceItem.SpeakerName, voiceItem.SubTitleText, Field:GetVoiceData())
          else
            logerror("RebornGrowthLineLogic.PlayArchiveAudio, Load Failed!", evtPath, voiceData.Audio, curIndex)
            RebornGrowthLineLogic.PlayArchiveAudio(voiceData)
          end
        end
        
        Facade.ResourceManager:AsyncLoadResource(nil, evtPath, OnAudioResLoadFinished)
      else
        logerror("RebornGrowthLineLogic.PlayArchiveAudio, evtPath not valid!", evtPath, voiceData.Audio, curIndex)
        RebornGrowthLineLogic.PlayArchiveAudio(voiceData)
      end
    else
      logerror("RebornGrowthLineLogic.PlayArchiveAudio, No Audio Event!", voiceData.Audio, curIndex)
      RebornGrowthLineLogic.PlayArchiveAudio(voiceData)
    end
  else
    loginfo("RebornGrowthLineLogic.PlayArchiveAudio, No More Audio!", voiceData.Audio, #voiceGroup, curIndex)
    Field:SetVoiceData(nil)
    Facade.UIManager:CloseUIByHandle(Field:GetSubtitleTipsHandle())
    Module.RebornGrowthLine.Field:SetSubTitleTipsHandle(nil)
    Module.RebornGrowthLine.Config.evtArchiveAudioPlayEnd:Invoke(voiceData)
  end
end

-- Original source @RebornGrowthLineLogic.lua, lines 243-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:IsAudioPlaying]
RebornGrowthLineLogic.IsAudioPlaying = function(voiceData)
  local savedVoiceData = Module.RebornGrowthLine.Field:GetVoiceData()
  if voiceData and savedVoiceData and voiceData.Sequence == savedVoiceData.Sequence then
    local voiceGroup = Module.RebornGrowthLine.Field:GetVoiceGroup(voiceData) or {}
    local voiceIndex = Module.RebornGrowthLine.Field:GetVoiceIndex() or 0
    loginfo("RebornGrowthLineLogic.IsAudioPlaying", voiceIndex, #voiceGroup)
    return voiceIndex <= #voiceGroup
  else
    return false
  end
end

-- Original source @RebornGrowthLineLogic.lua, lines 256-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:StopArchiveAudio]
RebornGrowthLineLogic.StopArchiveAudio = function()
  loginfo("RebornGrowthLineLogic.StopArchiveAudio")
  local playingId = Module.RebornGrowthLine.Field:GetAudioPlayingId()
  if playingId and 0 < playingId then
    local UGPAudioStatics = import("GPAudioStatics")
    UGPAudioStatics.StopPlayingByPlayingId(playingId, 0)
    Facade.UIManager:CloseUIByHandle(Module.RebornGrowthLine.Field:GetSubtitleTipsHandle())
    Module.RebornGrowthLine.Field:SetSubTitleTipsHandle(nil)
    local playingVoiceData = Module.RebornGrowthLine.Field:GetVoiceDataByPlayingId(playingId)
    if playingVoiceData then
      Module.RebornGrowthLine.Config.evtArchiveAudioPlayEnd:Invoke(playingVoiceData)
    else
      logwarning("RebornGrowthLineLogic.StopArchiveAudio, No Playing Voice Data!", playingId)
    end
    Module.RebornGrowthLine.Field:SetVoiceDataByPlayingId(nil, playingId)
    Module.RebornGrowthLine.Field:SetVoiceData(nil)
  end
end

-- Original source @RebornGrowthLineLogic.lua, lines 276-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GenVoiceGroup]
RebornGrowthLineLogic.GenVoiceGroup = function(voiceData)
  local audioName = tostring(voiceData and voiceData.Audio)
  local audioTable = Facade.TableManager:GetTable("SubtitleSequenceTable_SandBox")
  local audioTableRow = audioTable and audioTable[audioName]
  local subTitles = audioTableRow and audioTableRow.SubtitleItems
  local subTitleList = {}
  for k, v in pairs(subTitles or {}) do
    table.insert(subTitleList, v)
  end
  return subTitleList
end

-- Original source @RebornGrowthLineLogic.lua, lines 288-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:ShowSubTitle]
RebornGrowthLineLogic.ShowSubTitle = function(speakerName, content, voiceData)
  voiceData = voiceData or {}
  local subTitleHandle = Module.RebornGrowthLine.Field:GetSubtitleTipsHandle()
  local isHandleValid = subTitleHandle and not hasdestroy(subTitleHandle)
  local subTitleIns = isHandleValid and subTitleHandle:GetUIIns()

  local function fGetInsCallback(subTitleIns)
    speakerName = speakerName ~= "" and speakerName or voiceData.SpeakerCN or "?"
    content = content ~= "" and content or voiceData.LinesCN or "?"
    subTitleIns:ShowSubTitle(speakerName, content)
  end

  if subTitleIns then
    fGetInsCallback(subTitleIns)
  else
    subTitleHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RebornGrowthLineBossArchiveSubTitle, fGetInsCallback)
    Module.RebornGrowthLine.Field:SetSubTitleTipsHandle(subTitleHandle)
  end
end

-- Original source @RebornGrowthLineLogic.lua, lines 310-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:SetConversations]
RebornGrowthLineLogic.SetConversations = function(time)
  if table.isempty(IDtable) then
    RebornGrowthLineLogic.CheckPrerequest(IDtable, time + Module.RebornGrowthLine.Config.BossConversationCheckTable.Prerequest)
    RebornGrowthLineLogic.CheckCompleted(IDtable, time + Module.RebornGrowthLine.Config.BossConversationCheckTable.Challenge)
    RebornGrowthLineLogic.CheckWeeklyProgress(IDtable, time + Module.RebornGrowthLine.Config.BossConversationCheckTable.weeklyMission)
  end
  table.sort(IDtable, function(a, b)
    return a.Priority < b.Priority
  end)
  return table.remove(IDtable, 1)
end

-- Original source @RebornGrowthLineLogic.lua, lines 323-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:CheckPrerequest]
RebornGrowthLineLogic.CheckPrerequest = function(IDtable, time)
  local priority = Module.SandBoxMap:CheckPriorityByTime(time)
  local RebirthStruct = Server.QuestServer:GetRebirthlineById(1)
  local prerequestPoint = RebirthStruct:CalGainedPrerequestPoint()
  if prerequestPoint <= 0 then
    return
  end
  if 3 <= prerequestPoint then
    prerequestPoint = 3
  end
  table.insert(IDtable, {
    Time = time,
    Subtime = prerequestPoint,
    Priority = priority
  })
end

-- Original source @RebornGrowthLineLogic.lua, lines 337-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:CheckCompleted]
RebornGrowthLineLogic.CheckCompleted = function(IDtable, time)
  local priority = Module.SandBoxMap:CheckPriorityByTime(time)
  local completedIDs = RebornGrowthLineLogic.GetAllCompleteIDsByTime(time)
  if not table.isempty(completedIDs) then
    table.sort(completedIDs, function(a, b)
      return a < b
    end)
    local random = math.random(1, #completedIDs)
    table.insert(IDtable, {
      Time = time,
      Subtime = completedIDs[random],
      Priority = priority
    })
  end
end

-- Original source @RebornGrowthLineLogic.lua, lines 351-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:CheckWeeklyProgress]
RebornGrowthLineLogic.CheckWeeklyProgress = function(IDtable, time)
  local priority = Module.SandBoxMap:CheckPriorityByTime(time)
  local RebirthStruct = Server.QuestServer:GetRebirthlineById(1)
  local weeklyProgress = RebirthStruct:GetBossWeeklyProgress()
  local bFinished = false
  if weeklyProgress >= RebirthStruct:GetBossWeeklyTotal() then
    bFinished = true
  end
  table.insert(IDtable, {
    Time = time,
    Subtime = bFinished == true and 1 or 0,
    Priority = priority
  })
end

-- Original source @RebornGrowthLineLogic.lua, lines 362-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RebornGrowthLineModule.Logic.RebornGrowthLineLogic][string:GetAllCompleteIDsByTime]
RebornGrowthLineLogic.GetAllCompleteIDsByTime = function(time)
  local rows = Module.SandBoxMap:GetRowsByTime(time)
  local completedIDs = {}
  for _, row in pairs(rows) do
    if Server.QuestServer:IsQuestCompleted({
      row.SubTime
    }) then
      table.insert(completedIDs, row.subTime)
    end
  end
  return completedIDs
end

return RebornGrowthLineLogic
