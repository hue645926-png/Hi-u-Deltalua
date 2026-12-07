-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic
-- Debug sources: @MusicPlayerWidgetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MusicPlayerWidgetLogic = {}

-- Original source @MusicPlayerWidgetLogic.lua, lines 12-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:InitMusicList]
MusicPlayerWidgetLogic.InitMusicList = function()
  local MusicDataTable = Facade.TableManager:GetTable("MusicPlayerWidgetData")
  if not MusicDataTable then
    logerror("[MusicPlayerWidgetLogic.InitMusicList] MusicDataTable is nil")
    return
  end
  local lastInfo = Module.MusicPlayer.Field:GetMusicPlayerWidgetInfo()
  local lastCurEvtName
  if lastInfo then
    lastCurEvtName = lastInfo.musicList and lastInfo.musicList[lastInfo.curIndex] and lastInfo.musicList[lastInfo.curIndex].AudioEventName
  end
  lastCurEvtName = lastCurEvtName or Module.MusicPlayer:ReadIniString(Module.MusicPlayer.Config.IniKey.LastMusicEventName)
  local MusicPlayerWidgetInfo = {}
  MusicPlayerWidgetInfo.musicList = {}
  MusicPlayerWidgetInfo.unlockedMusicMap = lastInfo and lastInfo.unlockedMusicMap or {}
  MusicPlayerWidgetInfo.musicPlayPosRecords = lastInfo and lastInfo.musicPlayPosRecords or {}
  MusicPlayerWidgetInfo.curIndex = lastInfo and lastInfo.curIndex or 1
  MusicPlayerWidgetInfo.palyMode = lastInfo and lastInfo.palyMode or 1
  MusicPlayerWidgetInfo.isPlaying = lastInfo and lastInfo.isPlaying
  MusicPlayerWidgetInfo.is3D = lastInfo and lastInfo.is3D
  if not lastInfo then
    MusicPlayerWidgetInfo.isPlaying = Module.MusicPlayer:ReadIsPlaying()
    MusicPlayerWidgetInfo.is3D = false
    MusicPlayerWidgetInfo.palyMode = tonumber(Module.MusicPlayer:ReadIniString(Module.MusicPlayer.Config.IniKey.PlayMode)) or 1
  end
  local musicList = {}
  for _, dataRow in pairs(MusicDataTable) do
    local musicData = {
      Name = dataRow.Name,
      Desc = dataRow.Desc,
      Icon = dataRow.Icon,
      AudioEventName = dataRow.AudioEventName,
      SortOrder = dataRow.SortOrder,
      bLimited = dataRow.bLimited,
      LimitedHeroFashionId = dataRow.LimitedHeroFashionId
    }
    table.insert(musicList, musicData)
  end
  MusicPlayerWidgetInfo.musicList = musicList
  Module.MusicPlayer.Field:SetMusicPlayerWidgetInfo(MusicPlayerWidgetInfo)
  table.sort(MusicPlayerWidgetInfo.musicList, function(a, b)
    local isUnlockedA = MusicPlayerWidgetLogic.IsUnlockedMusic(a.AudioEventName) and 1 or 0
    local isUnlockedB = MusicPlayerWidgetLogic.IsUnlockedMusic(b.AudioEventName) and 1 or 0
    if isUnlockedA == isUnlockedB then
      return a.SortOrder < b.SortOrder
    end
    return isUnlockedA > isUnlockedB
  end)
  loginfo("[MusicPlayerWidgetLogic.InitMusicList] lastCurEvtName  = " .. tostring(lastCurEvtName))
  if lastCurEvtName and MusicPlayerWidgetLogic.IsUnlockedMusic(lastCurEvtName) then
    for i, musicData in ipairs(MusicPlayerWidgetInfo.musicList) do
      if lastCurEvtName == musicData.AudioEventName then
        MusicPlayerWidgetLogic.SetCurMusicIndex(i)
        loginfo("[MusicPlayerWidgetLogic.InitMusicList] found lastCurEvtName index  = " .. tostring(i))
        break
      end
    end
  else
    for i, musicData in ipairs(MusicPlayerWidgetInfo.musicList) do
      if MusicPlayerWidgetLogic.IsUnlockedMusic(musicData.AudioEventName) then
        MusicPlayerWidgetLogic.SetCurMusicIndex(i)
        break
      end
    end
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetMusicList]
MusicPlayerWidgetLogic.GetMusicList = function()
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.GetMusicList] MusicPlayerWidgetInfo is nil")
    return nil
  end
  local musicList = MusicPlayerWidgetInfo.musicList
  return musicList
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 98-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SetPlayAndPauseIcon]
MusicPlayerWidgetLogic.SetPlayAndPauseIcon = function(inWidget, evtName, isNewIcon)
  local PauseIcon = isNewIcon and Module.MusicPlayer.Config.MusicPlayerIconSoucre.Pause_New or Module.MusicPlayer.Config.MusicPlayerIconSoucre.Pause
  local PlayIcon = isNewIcon and Module.MusicPlayer.Config.MusicPlayerIconSoucre.Play_New or Module.MusicPlayer.Config.MusicPlayerIconSoucre.Play
  local isDownloading = MusicPlayerWidgetLogic.IsMusicDownloading(evtName)
  if isDownloading then
    if inWidget then
      inWidget:AsyncSetImagePath(PauseIcon)
    end
    return PauseIcon
  end
  local isDownloaded = MusicPlayerWidgetLogic.IsMusicDownloaded(evtName)
  local hasDownloadPercent = MusicPlayerWidgetLogic.GetMusicDownloadProgress(evtName) ~= 0
  if not isDownloaded and hasDownloadPercent then
    if inWidget then
      inWidget:AsyncSetImagePath(Module.MusicPlayer.Config.MusicPlayerIconSoucre.Continue)
    end
    return Module.MusicPlayer.Config.MusicPlayerIconSoucre.Continue
  end
  if not isDownloaded then
    if inWidget then
      inWidget:AsyncSetImagePath(Module.MusicPlayer.Config.MusicPlayerIconSoucre.DownLoad)
    end
    return Module.MusicPlayer.Config.MusicPlayerIconSoucre.DownLoad
  end
  local isPlaying = MusicPlayerWidgetLogic.IsPlayingInMusicList(evtName)
  if isPlaying then
    if inWidget then
      inWidget:AsyncSetImagePath(PauseIcon)
    end
    return PauseIcon
  else
    if inWidget then
      inWidget:AsyncSetImagePath(PlayIcon)
    end
    return PlayIcon
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 140-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:IsUnlockedMusic]
MusicPlayerWidgetLogic.IsUnlockedMusic = function(evtName)
  local musicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not musicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.IsUnlockedMusic] musicPlayerWidgetInfo is nil")
    return false
  end
  local MusicDataTable = Facade.TableManager:GetTable("MusicPlayerWidgetData")
  local dataRow = MusicDataTable and MusicDataTable[evtName]
  if not dataRow then
    logerror("[MusicPlayerWidgetLogic.IsUnlockedMusic] dataRow is nil")
    return false
  end
  local isLimited = dataRow.bLimited
  local isUnlocked = false
  local unlockWay
  if isLimited then
    if dataRow.LimitedHeroFashionId then
      local fashionId = dataRow.LimitedHeroFashionId
      local isFashionUnlocked = Server.HeroServer:GetHeroRelevantUnlockState(fashionId)
      if isFashionUnlocked then
        isUnlocked = true
      else
        local fashionData = HeroHelperTool.GetFashionDataRow(fashionId)
        if not fashionData then
          logerror("[MusicPlayerWidgetLogic.IsUnlockedMusic] fashionData is nil")
          unlockWay = "None"
          return false
        else
          unlockWay = Module.MusicPlayer.Config.Loc.ConditionPlayWithHeroFashion
          local fashionName = fashionData.Name
          unlockWay = StringUtil.Key2StrFormat(unlockWay, {FashonName = fashionName})
        end
        isUnlocked = false
      end
    end
  else
    isUnlocked = true
  end
  if musicPlayerWidgetInfo.unlockedMusicMap then
    musicPlayerWidgetInfo.unlockedMusicMap[evtName] = isUnlocked
  end
  return isUnlocked, unlockWay
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 188-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:NextMusic]
MusicPlayerWidgetLogic.NextMusic = function(isAutoPlay)
  local info = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not info then
    logerror("[MusicPlayerWidgetLogic.NextMusic] MusicPlayerWidgetInfo is nil")
    return
  end
  local playMode = info.palyMode
  local curMusicName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not curMusicName then
    logerror("[MusicPlayerWidgetLogic.PlayMusic] curMusicName is nil")
    return
  end
  loginfo(string.format("[MusicPlayerWidgetLogic.NextMusic] curMusicName:%s , playMode:%s  , isAutoPlay:%s", curMusicName, playMode, tostring(isAutoPlay)))
  if isAutoPlay then
    if playMode == 1 then
      MusicPlayerWidgetLogic.RestartMusic(curMusicName)
    elseif playMode == 2 then
      local nextName = MusicPlayerWidgetLogic.FindNextMusicName()
      if not nextName then
        logerror("[MusicPlayerWidgetLogic.NextMusic] nextName is nil")
        return
      end
      MusicPlayerWidgetLogic.PlayMusic(nextName)
    elseif playMode == 3 then
      MusicPlayerWidgetLogic.RandomPlayMusic()
    end
  else
    local nextName = MusicPlayerWidgetLogic.FindNextMusicName()
    if not nextName then
      logerror("[MusicPlayerWidgetLogic.NextMusic] nextName is nil")
      return
    end
    MusicPlayerWidgetLogic.PlayMusic(nextName)
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 228-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:PreMusic]
MusicPlayerWidgetLogic.PreMusic = function()
  local info = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local playMode = info.palyMode
  local curMusicName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not curMusicName then
    logerror("[MusicPlayerWidgetLogic.PreMusic] curMusicName is nil")
    return
  end
  loginfo(string.format("[MusicPlayerWidgetLogic.PreMusic] curMusicName:%s , playMode:%s ", curMusicName, playMode))
  local preName = MusicPlayerWidgetLogic.FindPreMusicName()
  if not preName then
    logerror("[MusicPlayerWidgetLogic.PreMusic] nextName is nil")
    return
  end
  MusicPlayerWidgetLogic.PlayMusic(preName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 249-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:RestartMusic]
MusicPlayerWidgetLogic.RestartMusic = function(evtName)
  loginfo("[MusicPlayerWidgetLogic.RestartMusic] evtName = " .. evtName)
  local curIndex = MusicPlayerWidgetLogic.FindIndexByMusicName(evtName)
  if not curIndex then
    logerror("[MusicPlayerWidgetLogic.RestartMusic] curIndex is nil")
    return
  end
  MusicPlayerWidgetLogic.UpdateMusicPosRecord(evtName, 0)
  MusicPlayerWidgetLogic.PlayMusic(evtName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 260-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:RandomPlayMusic]
MusicPlayerWidgetLogic.RandomPlayMusic = function()
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  if not musicList or #musicList == 0 then
    logerror("[MusicPlayerWidgetLogic.RandomPlayMusic] musicList is nil")
    return
  end
  MusicPlayerWidgetLogic.PauseMusic(MusicPlayerWidgetLogic.GetCurMusicEvtName())
  local curIndex = MusicPlayerWidgetLogic.GetCurMusicIndex()
  local randomIndex = math.random(1, #musicList)
  local whileCount = 0
  while randomIndex == curIndex or not MusicPlayerWidgetLogic.IsUnlockedMusic(musicList[randomIndex].AudioEventName) do
    randomIndex = math.random(1, #musicList)
    whileCount = whileCount + 1
    if 100 < whileCount then
      logerror("[MusicPlayerWidgetLogic.RandomPlayMusic] whileCount is too large")
      return
    end
  end
  local musicData = MusicPlayerWidgetLogic.GetCurMusicDataByIndex(randomIndex)
  if not musicData then
    logerror("[MusicPlayerWidgetLogic.RandomPlayMusic] musicData is nil")
    return
  end
  local musicName = musicData.AudioEventName
  MusicPlayerWidgetLogic.PlayMusic(musicName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 294-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:PlayMusic]
MusicPlayerWidgetLogic.PlayMusic = function(evtName)
  loginfo("[MusicPlayerWidgetLogic.PlayMusic] evtName = " .. evtName)
  local isDownloaded = MusicPlayerWidgetLogic.IsMusicDownloaded(evtName)
  if not isDownloaded then
    logerror("[MusicPlayerWidgetLogic.PlayMusic] evtName is not downloaded")
    return
  end
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.PlayMusic] MusicPlayerWidgetInfo is nil")
    return
  end
  local index = MusicPlayerWidgetLogic.FindIndexByMusicName(evtName)
  if not index then
    logerror("[MusicPlayerWidgetLogic.PlayMusic] index is nil")
    return
  end
  MusicPlayerWidgetLogic.SetCurMusicIndex(index)
  MusicPlayerWidgetLogic.SetMusicInfoIsPlaying(true)
  local curPos = MusicPlayerWidgetLogic.GetMusicRecordPos(evtName)
  local playState = 1
  Facade.SoundManager:StopMusicByName(curMusicEvtName, 0)
  if MusicPlayerWidgetInfo.is3D then
    MusicPlayerWidgetLogic.SetPlayTypeByRTPC(1)
  else
    MusicPlayerWidgetLogic.SetPlayTypeByRTPC(0)
  end
  Facade.SoundManager:PlayLobbyMusicByName(evtName)
  Module.MusicPlayer:EnableUpdateCurMuiscPercent(true)
  Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange:Invoke(evtName, playState)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 337-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SeekMusicByPercent]
MusicPlayerWidgetLogic.SeekMusicByPercent = function(evtName, percent)
  loginfo("[MusicPlayerWidgetLogic.SeekMusicByPercent] evtName = " .. evtName .. ", percent = " .. percent)
  if percent == 1 then
    Module.MusicPlayer:OnMusicPlayerPlayCompleted(evtName)
    return
  end
  if not evtName or not percent then
    logerror("[MusicPlayerWidgetLogic.SeekMusicByPercent] evtName or percent is nil")
    return
  end
  local isPlaying = Facade.SoundManager:IsMusicPlaying(evtName)
  if not isPlaying then
    loginfo("[MusicPlayerWidgetLogic.SeekMusicByPercent] evtName is not playing")
    return
  end
  MusicPlayerWidgetLogic.UpdateMusicPosRecord(evtName, percent)
  MusicPlayerWidgetLogic.PlayMusic(evtName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 357-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:PauseMusic]
MusicPlayerWidgetLogic.PauseMusic = function(evtName, isChangePlayingState)
  loginfo("[MusicPlayerWidgetLogic.PauseMusic] evtName = " .. evtName .. ", isChangePlayingState = " .. tostring(isChangePlayingState))
  if not evtName then
    logerror("[MusicPlayerWidgetLogic.PauseMusic] evtName is nil")
    return
  end
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  local bIsCurMusic = evtName == curMusicEvtName
  local playState = 2
  if bIsCurMusic then
    Module.MusicPlayer:EnableUpdateCurMuiscPercent(false)
  end
  if isChangePlayingState and bIsCurMusic then
    MusicPlayerWidgetLogic.SetMusicInfoIsPlaying(false)
  end
  Facade.SoundManager:StopMusicByName(evtName, 500)
  MusicPlayerWidgetLogic.OpenDefaultLobbyBGMAndStopMusics()
  Module.MusicPlayer.Config.Events.evtOnMusicPlayerPlayStateChange:Invoke(evtName, playState)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 383-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SwitchCurMusicPalyState]
MusicPlayerWidgetLogic.SwitchCurMusicPalyState = function()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not curMusicEvtName then
    logerror("[MusicPlayerWidgetLogic.SwitchCurMusicPalyState] curMusicEvtName is nil")
    return
  end
  local isPlaying = MusicPlayerWidgetLogic.IsPlayingInMusicList(curMusicEvtName)
  if isPlaying then
    MusicPlayerWidgetLogic.PauseMusic(curMusicEvtName, true)
  else
    MusicPlayerWidgetLogic.PlayMusic(curMusicEvtName)
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 398-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetCurMusicEvtName]
MusicPlayerWidgetLogic.GetCurMusicEvtName = function()
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  local curIndex = MusicPlayerWidgetLogic.GetCurMusicIndex()
  if not musicList then
    logerror("[MusicPlayerWidgetLogic.GetCurMusicEvtName] musicList is nil")
    return
  end
  if not musicList[curIndex] then
    loginfo("[MusicPlayerWidgetLogic.GetCurMusicEvtName] music data is nil , curIndex = " .. curIndex)
    return
  end
  return musicList[curIndex].AudioEventName
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 413-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:ShowMusicDetailPanel]
MusicPlayerWidgetLogic.ShowMusicDetailPanel = function(fOnCreatedPanel, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID.MusicPlayerListPop, fOnCreatedPanel, nil, ...)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 417-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SetCurMusicIndex]
MusicPlayerWidgetLogic.SetCurMusicIndex = function(index)
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  local oldIndex = MusicPlayerWidgetInfo.curIndex
  if not musicList or #musicList == 0 then
    logerror("[MusicPlayerWidgetLogic.SetCurMusicIndex] musicList is nil")
    return
  end
  if not index or index < 1 or index > #musicList then
    logerror("[MusicPlayerWidgetLogic.SetCurMusicIndex] index is invalid")
    return
  end
  if oldIndex ~= index then
    MusicPlayerWidgetLogic.PauseMusic(MusicPlayerWidgetLogic.GetCurMusicEvtName())
    MusicPlayerWidgetLogic.UpdateMusicPosRecord(musicList[index].AudioEventName, 0)
  end
  MusicPlayerWidgetInfo.curIndex = index
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 437-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetCurMusicIndex]
MusicPlayerWidgetLogic.GetCurMusicIndex = function()
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.GetCurMusicIndex] MusicPlayerWidgetInfo is nil")
    return -1
  end
  return MusicPlayerWidgetInfo.curIndex
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 446-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetMusicPlayerInfo]
MusicPlayerWidgetLogic.GetMusicPlayerInfo = function()
  local musicPlayerWidgetInfo = Module.MusicPlayer.Field:GetMusicPlayerWidgetInfo()
  if not musicPlayerWidgetInfo then
    MusicPlayerWidgetLogic.InitMusicList()
    musicPlayerWidgetInfo = Module.MusicPlayer.Field:GetMusicPlayerWidgetInfo()
  end
  return musicPlayerWidgetInfo
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 455-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetCurMusicData]
MusicPlayerWidgetLogic.GetCurMusicData = function()
  local curIndex = MusicPlayerWidgetLogic.GetCurMusicIndex()
  return MusicPlayerWidgetLogic.GetCurMusicDataByIndex(curIndex)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 460-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetCurMusicDataByIndex]
MusicPlayerWidgetLogic.GetCurMusicDataByIndex = function(index)
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  if not index or index < 1 or index > #musicList then
    logerror("[MusicPlayerWidgetLogic.GetCurMusicDataByIndex] index is invalid")
    return
  end
  return musicList[index]
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 469-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:UpdateMusicPosRecord]
MusicPlayerWidgetLogic.UpdateMusicPosRecord = function(inEvtName, inPos)
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local lastpercent = MusicPlayerWidgetInfo.musicPlayPosRecords[inEvtName] or 0
  MusicPlayerWidgetInfo.musicPlayPosRecords[inEvtName] = inPos
  loginfo("[MusicPlayerWidgetLogic.UpdateMusicRecord] inEvtName = " .. inEvtName .. ", inPos = " .. inPos .. ", lastpercent = " .. tostring(lastpercent))
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 478-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetMusicRecordPos]
MusicPlayerWidgetLogic.GetMusicRecordPos = function(inEvtName)
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.GetMusicRecordPos] MusicPlayerWidgetInfo is nil")
    return 0
  end
  return MusicPlayerWidgetInfo.musicPlayPosRecords[inEvtName] or 0
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 487-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:FindIndexByMusicName]
MusicPlayerWidgetLogic.FindIndexByMusicName = function(evtName)
  if not evtName or evtName == "" then
    logerror("[MusicPlayerWidgetLogic.FindIndexByMusicName] inMusicName is invalid")
    return
  end
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  for i, musicData in ipairs(musicList) do
    if musicData.AudioEventName == evtName then
      return i
    end
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 500-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:StopAllMusic]
MusicPlayerWidgetLogic.StopAllMusic = function()
  loginfo("[MusicPlayerWidgetLogic.StopAllMusic]")
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not musicList or #musicList == 0 then
    logerror("[MusicPlayerWidgetLogic.StopAllMusic] musicList is nil")
    return
  end
  for i, musicData in ipairs(musicList) do
    if musicData.AudioEventName == curMusicEvtName then
      MusicPlayerWidgetLogic.PauseMusic(musicData.AudioEventName)
    end
  end
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 515-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SwitchPlayMode]
MusicPlayerWidgetLogic.SwitchPlayMode = function(inMode)
  loginfo("[MusicPlayerWidgetLogic.SwitchPlayMode] inMode = " .. inMode)
  if not inMode or inMode < 1 or 3 < inMode then
    logerror("[MusicPlayerWidgetLogic.SwitchPlayMode] inMode is invalid")
    return
  end
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  MusicPlayerWidgetInfo.palyMode = inMode
  Module.MusicPlayer:WriteIniString(Module.MusicPlayer.Config.IniKey.PlayMode, inMode)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 526-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:ClickedControlBtn_Implement]
MusicPlayerWidgetLogic.ClickedControlBtn_Implement = function(inEvtName)
  if not inEvtName then
    logerror("[MusicPlayerWidgetLogic:ClickedControlBtn_Implement] inEvtName is nil")
    return
  end
  local isDownloading = MusicPlayerWidgetLogic.IsMusicDownloading(inEvtName)
  local isDownLoaded = MusicPlayerWidgetLogic.IsMusicDownloaded(inEvtName)
  if isDownloading then
    MusicPlayerWidgetLogic.StopDownloadMusic(inEvtName)
    return
  end
  if not isDownLoaded then
    MusicPlayerWidgetLogic.StartDownloadMusic(inEvtName)
    return
  end
  local isUnlocked = MusicPlayerWidgetLogic.IsUnlockedMusic(inEvtName)
  local isPlaying
  if isUnlocked then
    isPlaying = MusicPlayerWidgetLogic.IsPlayingInMusicList(inEvtName)
    if isPlaying then
      MusicPlayerWidgetLogic.PauseMusic(inEvtName, true)
    else
      MusicPlayerWidgetLogic.PlayMusic(inEvtName)
    end
  end
  loginfo("[MusicPlayerWidgetLogic:ClickedControlBtn_Implement] " .. inEvtName .. " isPlaying = " .. tostring(isPlaying) .. ", isDownLoaded = " .. tostring(isDownLoaded) .. ", isDownloading = " .. tostring(isDownloading) .. ", isUnlocked = " .. tostring(isUnlocked))
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 558-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetPlayMode]
MusicPlayerWidgetLogic.GetPlayMode = function()
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  return MusicPlayerWidgetInfo.palyMode
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 563-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:IsPlayingInMusicList]
MusicPlayerWidgetLogic.IsPlayingInMusicList = function(musicName)
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if curMusicEvtName == musicName and MusicPlayerWidgetInfo.isPlaying then
    return true
  end
  return false
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 572-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:IsMusicDownloaded]
MusicPlayerWidgetLogic.IsMusicDownloaded = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  local isDownLoaded = LiteDownloadManager:IsDownloadedByModuleName(musicModuleName)
  return isDownLoaded
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 578-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:IsMusicDownloading]
MusicPlayerWidgetLogic.IsMusicDownloading = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(musicModuleName)
  return isDownloading
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 584-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:StartDownloadMusic]
MusicPlayerWidgetLogic.StartDownloadMusic = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  LiteDownloadManager:DownloadByModuleName(musicModuleName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 589-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:StopDownloadMusic]
MusicPlayerWidgetLogic.StopDownloadMusic = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  LiteDownloadManager:CancelByModuleName(musicModuleName)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 594-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetMusicDownloadProgress]
MusicPlayerWidgetLogic.GetMusicDownloadProgress = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  local progress = LiteDownloadManager:GetDownloadProgressInfoByModuleName(musicModuleName)
  return progress and progress.PercentValue or 0
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 600-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:GetMusicPackageSize]
MusicPlayerWidgetLogic.GetMusicPackageSize = function(musicName)
  local musicModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MusicPlayer)
  local packageSize = LiteDownloadManager:GetRemainderSizeByModuleName(musicModuleName)
  packageSize = packageSize / 1024 / 1024
  packageSize = math.floor(packageSize * 100) / 100
  if packageSize <= 0 then
    packageSize = 0.1
  end
  return packageSize
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:StopDefaultLobbyBGM]
MusicPlayerWidgetLogic.StopDefaultLobbyBGM = function()
  Facade.SoundManager:PlayLobbyMusicByName("Music_Lobby_Player_Playing")
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 615-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:OpenDefaultLobbyBGMAndStopMusics]
MusicPlayerWidgetLogic.OpenDefaultLobbyBGMAndStopMusics = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local isSolMode = Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) and true or false
  local selecetedEvt = Module.MusicPlayer.Config.MusicEvtNames.OpenDefaultLobbyBGMAndStopMusics
  if isSolMode then
    local bBossMode, bossType = Server.GameModeServer:CheckMatchModeIsBossMode()
    if bBossMode and bossType == 1 then
      selecetedEvt = Module.MusicPlayer.Config.MusicEvtNames.SolBossSaidMain
    end
    loginfo("[MusicPlayerWidgetLogic.OpenDefaultLobbyBGMAndStopMusics] isSolMode = true, bBossMode = " .. tostring(bBossMode) .. ", bossType = " .. tostring(bossType))
  end
  Facade.SoundManager:PlayLobbyMusicByName(selecetedEvt)
  loginfo("[MusicPlayerWidgetLogic.OpenDefaultLobbyBGMAndStopMusics] selecetedEvt = " .. tostring(selecetedEvt))
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 632-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SetIs3DPlay]
MusicPlayerWidgetLogic.SetIs3DPlay = function(bIs3D)
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.Is3DMusic] MusicPlayerWidgetInfo is nil")
    return
  end
  MusicPlayerWidgetInfo.is3D = bIs3D
  loginfo("[MusicPlayerWidgetLogic.SetIs3DPlay] bIs3D = " .. tostring(bIs3D))
  MusicPlayerWidgetLogic.SetPlayTypeByRTPC(bIs3D and 1 or 0)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 645-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SetPlayTypeByRTPC]
MusicPlayerWidgetLogic.SetPlayTypeByRTPC = function(InValue)
  if not InValue or InValue < 0 or 1 < InValue then
    logerror("[MusicPlayerWidgetLogic.SetPlayTypeByRTPC] InValue is invalid")
    return
  end
  loginfo("[MusicPlayerWidgetLogic.SetPlayTypeByRTPC] InValue = " .. InValue)
  local RTPCName = "Lobby_Player_2D3D"
  UGPAudioStatics.SetGlobalRTPCByName(RTPCName, InValue, 0)
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 656-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:SetMusicInfoIsPlaying]
MusicPlayerWidgetLogic.SetMusicInfoIsPlaying = function(inIsPlaying)
  local MusicPlayerWidgetInfo = MusicPlayerWidgetLogic.GetMusicPlayerInfo()
  if not MusicPlayerWidgetInfo then
    logerror("[MusicPlayerWidgetLogic.SetMusicInfoIsPlaying] MusicPlayerWidgetInfo is nil")
    return
  end
  if MusicPlayerWidgetInfo.isPlaying ~= inIsPlaying then
    Module.MusicPlayer:WriteIsPlaying(inIsPlaying)
  end
  MusicPlayerWidgetInfo.isPlaying = inIsPlaying
  loginfo("[MusicPlayerWidgetLogic.SetMusicInfoIsPlaying] inIsPlaying = " .. tostring(inIsPlaying))
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 672-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:FindNextMusicName]
MusicPlayerWidgetLogic.FindNextMusicName = function()
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  if not musicList or #musicList == 0 then
    logerror("[MMusicPlayerWidgetLogic.FindNextMusicName] musicList is nil")
    return
  end
  local curIndex = MusicPlayerWidgetLogic.GetCurMusicIndex()
  local nextIndex = curIndex % #musicList + 1
  MusicPlayerWidgetLogic.PauseMusic(MusicPlayerWidgetLogic.GetCurMusicEvtName())
  local whileCount = 0
  while not MusicPlayerWidgetLogic.IsUnlockedMusic(musicList[nextIndex].AudioEventName) do
    nextIndex = nextIndex % #musicList + 1
    whileCount = whileCount + 1
    if 100 < whileCount then
      logerror("[MusicPlayerWidgetLogic.FindNextMusicName] whileCount is too large")
      return
    end
  end
  local musicData = MusicPlayerWidgetLogic.GetCurMusicDataByIndex(nextIndex)
  if not musicData then
    logerror("[MusicPlayerWidgetLogic.FindNextMusicName] musicData is nil")
    return
  end
  local musicName = musicData.AudioEventName
  return musicName
end

-- Original source @MusicPlayerWidgetLogic.lua, lines 705-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.Logic.MusicPlayerWidgetLogic][string:FindPreMusicName]
MusicPlayerWidgetLogic.FindPreMusicName = function()
  local musicList = MusicPlayerWidgetLogic.GetMusicList()
  if not musicList or #musicList == 0 then
    logerror("[MusicPlayerWidgetLogic.FindPreMusicName] musicList is nil")
    return
  end
  local curIndex = MusicPlayerWidgetLogic.GetCurMusicIndex()
  local nextIndex = (#musicList + curIndex - 2) % #musicList + 1
  MusicPlayerWidgetLogic.PauseMusic(MusicPlayerWidgetLogic.GetCurMusicEvtName())
  local whileCount = 0
  while not MusicPlayerWidgetLogic.IsUnlockedMusic(musicList[nextIndex].AudioEventName) do
    nextIndex = (#musicList + nextIndex - 2) % #musicList + 1
    whileCount = whileCount + 1
    if 100 < whileCount then
      logerror("[MusicPlayerWidgetLogic.FindPreMusicName] whileCount is too large")
      return
    end
  end
  local musicData = MusicPlayerWidgetLogic.GetCurMusicDataByIndex(nextIndex)
  if not musicData then
    logerror("[MusicPlayerWidgetLogic.FindPreMusicName] musicData is nil")
    return
  end
  local musicName = musicData.AudioEventName
  return musicName
end

return MusicPlayerWidgetLogic
