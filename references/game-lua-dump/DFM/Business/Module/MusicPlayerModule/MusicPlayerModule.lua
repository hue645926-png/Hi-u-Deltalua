-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MusicPlayerModule.MusicPlayerModule
-- Debug sources: @MusicPlayerModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MusicPlayerModule = {}

-- Original source @MusicPlayerModule.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:Ctor]
MusicPlayerModule.Ctor = function(self)
end

-- Original source @MusicPlayerModule.lua, lines 24-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnInitModule]
MusicPlayerModule.OnInitModule = function(self)
  loginfo("[MusicPlayerModule:OnInitModule] Init Module")

  local function reqFinishFunc()
    loginfo("[MusicPlayerModule:OnInitModule] Load Hero List Req Finished")
    MusicPlayerWidgetLogic.InitMusicList()
  end

  if not Server.HeroServer:HasStatisticsInfo() then
    Server.HeroServer:DoLoadHeroListReq(reqFinishFunc)
  else
    MusicPlayerWidgetLogic.InitMusicList()
  end
  self:RegisterEvents()
end

-- Original source @MusicPlayerModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnLoadModule]
MusicPlayerModule.OnLoadModule = function(self)
  loginfo("[MusicPlayerModule:OnLoadModule] Load Module")
end

-- Original source @MusicPlayerModule.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnUnloadModule]
MusicPlayerModule.OnUnloadModule = function(self)
  loginfo("[MusicPlayerModule:OnUnloadModule] Unload Module")
end

-- Original source @MusicPlayerModule.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnDestroyModule]
MusicPlayerModule.OnDestroyModule = function(self)
  loginfo("[MusicPlayerModule:OnDestroyModule] Destroy Module")
  self:StopMusic()
  self:UnregisterEvents()
end

-- Original source @MusicPlayerModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnGameFlowChangeLeave]
MusicPlayerModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @MusicPlayerModule.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnGameFlowChangeEnter]
MusicPlayerModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:CheckAndPlayMusic()
end

-- Original source @MusicPlayerModule.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:RegisterEvents]
MusicPlayerModule.RegisterEvents = function(self)
  Facade.SoundManager:AddMainMusicPlayBeginListener(self._OnMainMusicPlayBegin, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtBossModeChanged, self.OnBossModeChanged, self)
end

-- Original source @MusicPlayerModule.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:UnregisterEvents]
MusicPlayerModule.UnregisterEvents = function(self)
  Facade.SoundManager:RemoveMainMusicPlayBeginListener(self._OnMainMusicPlayBegin, self)
  self:RemoveAllLuaEvent()
end

-- Original source @MusicPlayerModule.lua, lines 100-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnBossModeChanged]
MusicPlayerModule.OnBossModeChanged = function(self, isNewBossMode, bossType)
  local bBossMode, bossType = Server.GameModeServer:CheckMatchModeIsBossMode()
  loginfo("[MusicPlayerModule:OnBossModeChanged] OnBossModeChanged" .. " isNewBossMode:" .. tostring(isNewBossMode) .. " bossType:" .. tostring(bossType) .. " bBossMode:" .. tostring(bBossMode))
  if bBossMode and bossType == 1 then
    Facade.SoundManager:PlayLobbyMusicByName(Module.MusicPlayer.Config.MusicEvtNames.SolBossSaidEnable)
  else
    Facade.SoundManager:PlayLobbyMusicByName(Module.MusicPlayer.Config.MusicEvtNames.SolBossSaidDisable)
  end
  self:CheckAndPlayMusic()
end

-- Original source @MusicPlayerModule.lua, lines 114-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnTimerTick]
MusicPlayerModule.OnTimerTick = function(self)
  if not MusicPlayerWidgetLogic then
    logerror("[MusicPlayerModule:OnMusicPlayerPlayCompleted] MusicPlayerWidgetLogic is nil")
    return
  end
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  local real_isPlaying = Facade.SoundManager:IsMusicPlaying(curMusicEvtName)
  local percent = Facade.SoundManager:GetMusicPlayPercent(curMusicEvtName)
  local bIsCompeleted = false
  local lastPercent = self.Field:GetMusicLastPercent()
  if lastPercent ~= -1 then
    local delta = math.abs(percent - lastPercent)
    if delta == 0 or 0.99 < delta then
      bIsCompeleted = true
    end
  end
  loginfo(string.format("[MusicPlayerModule:OnTimerTick] curMusicEvtName:%s , percent:%s , lastPercent:%s ", curMusicEvtName, tostring(percent), tostring(lastPercent)))
  if bIsCompeleted then
    loginfo(string.format("[MusicPlayerModule:OnTimerTick] music play completed evtName:%s", curMusicEvtName))
    self:OnMusicPlayerPlayCompleted(curMusicEvtName)
    return
  end
  if real_isPlaying and percent ~= 0 then
    MusicPlayerWidgetLogic.UpdateMusicPosRecord(curMusicEvtName, percent)
    self.Field:SetCurMusicPercent(percent)
    self.Field:SetMusicLastPercent(percent)
  end
end

-- Original source @MusicPlayerModule.lua, lines 155-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:EnableUpdateCurMuiscPercent]
MusicPlayerModule.EnableUpdateCurMuiscPercent = function(self, bIsEnable)
  self.Field:SetMusicLastPercent(-1)
  self.Field:SetCurMusicPercent(0)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
  if bIsEnable then
    self.tickHandle = Timer:NewIns(TICK_TIME, 0)
    self.tickHandle:AddListener(self.OnTimerTick, self)
    self.tickHandle:Start()
  end
end

-- Original source @MusicPlayerModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:OnMusicPlayerPlayCompleted]
MusicPlayerModule.OnMusicPlayerPlayCompleted = function(self, evtName)
  MusicPlayerWidgetLogic.NextMusic(true)
end

-- Original source @MusicPlayerModule.lua, lines 185-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:CheckAndPlayMusic]
MusicPlayerModule.CheckAndPlayMusic = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local binPlayingGameFlow = PlayingGameFlowType[curGameFlow] or false
  local musicInfo = self.Field:GetMusicPlayerWidgetInfo()
  loginfo(string.format("[MusicPlayerModule:CheckAndPlayMusic] curGameFlow:%s", curGameFlow))
  if not binPlayingGameFlow then
    loginfo("[MusicPlayerModule:CheckAndPlayMusic] not in playing gameFlowType, not play music")
    self:StopMusic()
    return
  end
  if not musicInfo then
    logerror("[MusicPlayerModule:CheckAndPlayMusic] musicInfo is nil")
    self:StopMusic()
    return
  end
  if not musicInfo.isPlaying then
    loginfo("[MusicPlayerModule:CheckAndPlayMusic] musicInfo.isPlaying is false, not play music")
    self:StopMusic()
    return
  end
  MusicPlayerWidgetLogic.StopDefaultLobbyBGM()
  local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
  if not curMusicEvtName or curMusicEvtName == "" then
    loginfo("[MusicPlayerModule:CheckAndPlayMusic] curMusicEvtName is nil, play default music")
    return
  end
  local real_isPlaying = Facade.SoundManager:IsMusicPlaying(curMusicEvtName)
  if not real_isPlaying then
    MusicPlayerWidgetLogic.PlayMusic(curMusicEvtName)
  end
  loginfo(string.format("[MusicPlayerModule:CheckAndPlayMusic] play music:%s", curMusicEvtName))
end

-- Original source @MusicPlayerModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:StopMusic]
MusicPlayerModule.StopMusic = function(self)
  MusicPlayerWidgetLogic.StopAllMusic()
end

-- Original source @MusicPlayerModule.lua, lines 230-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:IsPlayingMusic]
MusicPlayerModule.IsPlayingMusic = function(self)
  local info = self.Field:GetMusicPlayerWidgetInfo()
  return info and info.isPlaying or false
end

-- Original source @MusicPlayerModule.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:SetMuiscMode_3D]
MusicPlayerModule.SetMuiscMode_3D = function(self)
  MusicPlayerWidgetLogic.SetIs3DPlay(true)
end

-- Original source @MusicPlayerModule.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:SetMuiscMode_2D]
MusicPlayerModule.SetMuiscMode_2D = function(self)
  MusicPlayerWidgetLogic.SetIs3DPlay(false)
end

-- Original source @MusicPlayerModule.lua, lines 244-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:SetLobbyMusicPlayerPos]
MusicPlayerModule.SetLobbyMusicPlayerPos = function(self, pos)
  local playerActor = Facade.SoundManager:GetLobbyMusicPlayerActor()
  if not isvalid(playerActor) then
    logerror("[MusicPlayerModule:SetLobbyMusicPlayerPos] playerActor is nil")
    return
  end
  loginfo(string.format("[MusicPlayerModule:SetLobbyMusicPlayerPos] pos:%s", tostring(pos)))
  playerActor:K2_SetActorLocation(pos, false, FHitResult(), false)
end

-- Original source @MusicPlayerModule.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:WriteIsPlaying]
MusicPlayerModule.WriteIsPlaying = function(self, bIsPlaying)
  self:WriteIniString(self.Config.IniKey.IsPlaying, bIsPlaying and "True" or "False")
end

-- Original source @MusicPlayerModule.lua, lines 258-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:ReadIsPlaying]
MusicPlayerModule.ReadIsPlaying = function(self)
  local isPlaying = self:ReadIniString(self.Config.IniKey.IsPlaying)
  if isPlaying == "True" then
    return true
  else
    return false
  end
end

-- Original source @MusicPlayerModule.lua, lines 267-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:WriteIniString]
MusicPlayerModule.WriteIniString = function(self, inKey, inString)
  if not inKey then
    logerror("[MusicPlayerModule:WriteMusicPlayerWidgetInfo] inKey is nil")
    return
  end
  if not inString then
    logerror("[MusicPlayerModule:WriteMusicPlayerWidgetInfo] inString is nil")
    return
  end
  local GConfig = FConfigCacheIni.GetGlobalConfig()
  local GGameIni = FConfigCacheIni.LoadGlobalIni("Game")
  FConfigCacheIni.SetString(GConfig, "MusicPlayerModule", tostring(inKey), tostring(inString), GGameIni)
  GConfig:Flush(true, GGameIni)
  loginfo(string.format("[MusicPlayerModule:WriteMusicPlayerWidgetInfo] WriteIniString inKey:%s, inString:%s", tostring(inKey), tostring(inString)))
end

-- Original source @MusicPlayerModule.lua, lines 285-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:ReadIniString]
MusicPlayerModule.ReadIniString = function(self, inKey)
  if not inKey then
    logerror("[MusicPlayerModule:WriteMusicPlayerWidgetInfo] inKey is nil")
    return
  end
  local GConfig = FConfigCacheIni.GetGlobalConfig()
  local GGameIni = FConfigCacheIni.LoadGlobalIni("Game")
  local ret = FConfigCacheIni.GetString(GConfig, "MusicPlayerModule", inKey, GGameIni)
  loginfo(string.format("[MusicPlayerModule:ReadMusicPlayerWidgetInfo] ReadIniString inKey:%s, ret:%s", tostring(inKey), tostring(ret)))
  return ret
end

-- Original source @MusicPlayerModule.lua, lines 298-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MusicPlayerModule.MusicPlayerModule][string:_OnMainMusicPlayBegin]
MusicPlayerModule.OnMainMusicPlayBegin = function(self, eventSoftobjectPaht)
  if eventSoftobjectPaht then
    loginfo(string.format("[MusicPlayerModule:_OnMainMusicPlayBegin] eventSoftobjectPaht:%s", eventSoftobjectPaht.AssetPathName))
    if not MusicPlayerWidgetLogic then
      logerror("[MusicPlayerModule:_OnMainMusicPlayBegin] MusicPlayerWidgetLogic is nil")
      return
    end
    local curMusicEvtName = MusicPlayerWidgetLogic.GetCurMusicEvtName()
    if not curMusicEvtName or curMusicEvtName == "" then
      loginfo("[MusicPlayerModule:_OnMainMusicPlayBegin] curMusicEvtName is nil")
      return
    end
    local isPlaying = self:IsPlayingMusic()
    if not isPlaying then
      loginfo("[MusicPlayerModule:_OnMainMusicPlayBegin] isPlaying is false")
      return
    end
    local audioRow = MusicAudioDataTable[curMusicEvtName]
    if not audioRow then
      logerror(string.format("[MusicPlayerModule:_OnMainMusicPlayBegin] not find audioRow by evtName:%s", tostring(curMusicEvtName)))
      return
    end
    local curPath = FLuaHelper.SoftObjectPtrToString(audioRow.AudioPlaySP)
    if eventSoftobjectPaht.AssetPathName ~= curPath then
      loginfo(string.format("[MusicPlayerModule:_OnMainMusicPlayBegin] eventSoftobjectPaht:%s not equal audioRow.AudioEvent:%s", tostring(eventSoftobjectPaht.AssetPathName), curPath))
      return
    end
    local percent = MusicPlayerWidgetLogic.GetMusicRecordPos(curMusicEvtName) or 0
    loginfo("[MusicPlayerModule:_OnMainMusicPlayBegin] seek music to pos = " .. tostring(percent) .. "  evtName = " .. curMusicEvtName)
    if 0 < percent then
      if 0.99 < percent then
        self:OnMusicPlayerPlayCompleted(curMusicEvtName)
        return
      end
      Facade.SoundManager:SeekMusicToPercent(curMusicEvtName, percent)
    end
    Module.MusicPlayer:WriteIniString(Module.MusicPlayer.Config.IniKey.LastMusicEventName, curMusicEvtName)
  end
end

return MusicPlayerModule
