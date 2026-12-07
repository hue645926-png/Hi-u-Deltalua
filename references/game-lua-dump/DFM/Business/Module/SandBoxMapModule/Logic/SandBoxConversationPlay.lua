-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay
-- Debug sources: @SandBoxConversationPlay.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxConversationPlay = {}

-- Original source @SandBoxConversationPlay.lua, lines 9-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:ConversationPlayMain]
SandBoxConversationPlay.ConversationPlayMain = function(time, subTime, style)
  local GameModeSvr = Server.GameModeServer
  local conversationQueue = Module.SandBoxMap.Field.conversationQueue
  local unPlayedConversation = GameModeSvr.unPlayedConversation
  local libraryID = SandBoxConversationPlay.GetLibraryID(time, subTime)
  if 0 < libraryID then
    conversationQueue.Text, conversationQueue.Audio = SandBoxConversationPlay.GetConversation(unPlayedConversation, libraryID, style)
  end
end

-- Original source @SandBoxConversationPlay.lua, lines 19-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetLibraryID]
SandBoxConversationPlay.GetLibraryID = function(time, subTime)
  local probs = Module.SandBoxMap.Field.conversationProbs
  local LibraryProbs = {}
  for index, row in pairs(probs) do
    if row.Time == time and row.SubTime == subTime then
      table.insert(LibraryProbs, {
        LibraryID = row.LibraryID,
        LibraryProb = row.LibraryProb
      })
    end
  end
  local len = SandBoxConversationPlay.GetElementNum(LibraryProbs)
  local libraryID = 0
  if len == 1 then
    libraryID = LibraryProbs[1].LibraryID
    return libraryID
  end
  for i = 1, len - 1 do
    if math.random() < LibraryProbs[i].LibraryProb then
      libraryID = LibraryProbs[i].LibraryID
      return libraryID
    end
  end
  return LibraryProbs[len].LibraryID and LibraryProbs[len].LibraryID or 0
end

-- Original source @SandBoxConversationPlay.lua, lines 44-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetConversation]
SandBoxConversationPlay.GetConversation = function(unPlayedConversation, libraryID, style)
  if not unPlayedConversation[libraryID] then
    return
  end
  local sentences = unPlayedConversation[libraryID].Sentences
  if next(sentences) == nil then
    sentences = SandBoxConversationPlay.GetAllSentences(libraryID)
    unPlayedConversation[libraryID].Sentences = sentences
  end
  local len = SandBoxConversationPlay.GetElementNum(sentences)
  local idx = math.random(1, len)
  local text = ""
  local audioEvent = sentences[idx].Audio
  if sentences[idx].SpeakerCN ~= "" and style then
    text = string.format(style, sentences[idx].SpeakerCN, sentences[idx].LinesCN)
  elseif not style then
    text = string.format("%s . %s", sentences[idx].SpeakerCN, sentences[idx].LinesCN)
  else
    text = sentences[idx].LinesCN
  end
  table.remove(unPlayedConversation[libraryID].Sentences, idx)
  return text, audioEvent
end

-- Original source @SandBoxConversationPlay.lua, lines 73-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetAllSentences]
SandBoxConversationPlay.GetAllSentences = function(libraryID)
  local conversationLines = Module.SandBoxMap.Field.conversationLines
  local sentences = {}
  for index, row in pairs(conversationLines) do
    if row.Key == libraryID then
      table.insert(sentences, {
        key = row.key,
        SpeakerCN = row.SpeakerCN,
        LinesCN = row.LinesCN,
        Audio = row.Audio
      })
    end
  end
  return sentences
end

-- Original source @SandBoxConversationPlay.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetElementNum]
SandBoxConversationPlay.GetElementNum = function(rawTable)
  local len = 1
  for key, value in pairs(rawTable) do
    if value then
      len = len + 1
    end
  end
  return len - 1
end

-- Original source @SandBoxConversationPlay.lua, lines 97-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetAllUnPlayed]
SandBoxConversationPlay.GetAllUnPlayed = function()
  local conversationLines = Module.SandBoxMap.Field.conversationLines
  local GameModeSvr = Server.GameModeServer
  local unPlayedConversation = GameModeSvr.unPlayedConversation
  local pos = 1
  local sentences = {}
  local convLen = SandBoxConversationPlay.GetElementNum(conversationLines)
  while 0 < pos do
    if pos > convLen then
      return
    end
    sentences = SandBoxConversationPlay.GetAllSentences(conversationLines[pos].Key)
    local LibraryID = conversationLines[pos].Key
    unPlayedConversation[LibraryID] = {
      LibraryID = conversationLines[pos].Key,
      Sentences = sentences
    }
    local senLen = SandBoxConversationPlay.GetElementNum(sentences)
    pos = pos + senLen
  end
end

-- Original source @SandBoxConversationPlay.lua, lines 118-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:ConversationPlay]
SandBoxConversationPlay.ConversationPlay = function()
  local text = ""
  local audioName = ""
  local loc = Module.SandBoxMap.Config.Loc
  local playingId = 0
  if next(Module.SandBoxMap.Field.conversationQueue) ~= nil then
    text = Module.SandBoxMap.Field.conversationQueue.Text
    audioName = tostring(Module.SandBoxMap.Field.conversationQueue.Audio)
    if audioName and audioName ~= "" then
      local audioTable = Facade.TableManager:GetTable("SubtitleSequenceTable_SandBox")
      if not audioTable[audioName] then
        SandBoxConversationPlay.TextOnly(text)
        return
      end
      if not audioTable[audioName].SubtitleItems then
        logerror("SubtitleItems is nil")
        return
      end
      local event = audioTable[audioName].SubtitleItems[1].AudioEvent
      local evtPath = FLuaHelper.SoftObjectPtrToString(event)
      if evtPath and evtPath ~= "" then
        local function OnAudioResLoadFinished(mapPath2ResIns)
          loginfo("Asset Load Finished", evtPath)
          
          local audioEvent = mapPath2ResIns[evtPath]
          if audioEvent and isvalid(audioEvent) then
            playingId = Facade.SoundManager:PlayAudioEvtWithEndCallback(audioEvent, SandBoxConversationPlay.OnConversationFinish, SandBoxConversationPlay)
            Module.SandBoxMap.Field:SetConversationId(playingId)
            Module.SandBoxMap.Field:ResetIdleTime()
          else
            logerror("Load Failed!", evtPath)
          end
        end
        
        Facade.ResourceManager:AsyncLoadResource(nil, evtPath, OnAudioResLoadFinished)
      else
        loginfo("Path Is Invalid,please ensure asset is valid!")
      end
    else
      SandBoxConversationPlay.OnConversationFinish()
      return
    end
    local type = type(text)
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(text)
    Module.SandBoxMap.Config.evtConversationRebornTextSet:Invoke(text)
  end
end

-- Original source @SandBoxConversationPlay.lua, lines 167-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:TextOnly]
SandBoxConversationPlay.TextOnly = function(text)
  Module.SandBoxMap.Config.evtConversationTextSet:Invoke(text)
  Module.SandBoxMap.Config.evtConversationRebornTextSet:Invoke(text)
  Timer.DelayCall(3, function()
    SandBoxConversationPlay.OnConversationFinish()
  end)
end

-- Original source @SandBoxConversationPlay.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:OnConversationFinish]
SandBoxConversationPlay.OnConversationFinish = function()
  Module.SandBoxMap.Field.conversationQueue.Text = ""
  Module.SandBoxMap.Field.conversationQueue.Audio = ""
  Module.SandBoxMap.Config.evtConversationTextSet:Invoke("")
  Module.SandBoxMap.Config.evtConversationRebornTextSet:Invoke("")
end

-- Original source @SandBoxConversationPlay.lua, lines 185-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:CheckPriorityByTime]
SandBoxConversationPlay.CheckPriorityByTime = function(time)
  local probsTable = Module.SandBoxMap.Field.conversationProbs
  for _, row in pairs(probsTable) do
    if row.Time == time then
      return row.Priority
    end
  end
  return 0
end

-- Original source @SandBoxConversationPlay.lua, lines 195-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetRowsByTime]
SandBoxConversationPlay.GetRowsByTime = function(time)
  local probsTable = Module.SandBoxMap.Field.conversationProbs
  local rows = {}
  for _, row in pairs(probsTable) do
    if row.Time == time then
      table.insert(rows, row)
    end
  end
  return rows
end

-- Original source @SandBoxConversationPlay.lua, lines 206-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.Logic.SandBoxConversationPlay][string:GetAllSentencesNum]
SandBoxConversationPlay.GetAllSentencesNum = function(time, subTime)
  local libraryID = SandBoxConversationPlay.GetLibraryID(time, subTime)
  if 0 < libraryID then
    local sentences = SandBoxConversationPlay.GetAllSentences(libraryID)
    return #sentences
  end
  return 0
end

return SandBoxConversationPlay
