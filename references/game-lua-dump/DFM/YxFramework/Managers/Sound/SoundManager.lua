-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Sound.SoundManager
-- Debug sources: @SoundManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SoundManager = {}

-- Original source @SoundManager.lua, lines 29-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:Ctor]
SoundManager.Ctor = function(self)
  loginfo("SoundManager:Ctor")
  self._audioResTable = nil
  self._audioPlayer = UDFMUIAudioPlayer.Get(GetGameInstance())
  self._audioPlayer:Init()
  self._audioPlayer:InitAudioAsset()
  self._musicPlayer = UDFMusicPlayer.GetMusicPlayer(GetGameInstance())
  if isvalid(self._musicPlayer) then
    self._musicPlayer.OnMainMusicPlayBegin:Add(self._OnMainMusicPlayBegin, self)
    self._mainMusicPlayBeginCallback = LuaEvent:NewIns("SoundManager:OnMainMusicPlayBegin")
  end
  self._musicPlayer:InitAudioAsset()
  self._audioResStub = ResStub:NewIns("AudioResStub")
  self._playendCallbacks = {}
  self._audioPlayer.OnUIAudioPlayEnd:Add(self._OnAudioPlayEnd, self)
  self._maxDurationChacheMap = {}
end

-- Original source @SoundManager.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:CheckIsOutGame]
SoundManager.CheckIsOutGame = function(self, gameFlowType)
  if gameFlowType ~= EGameFlowStageType.Game and gameFlowType ~= EGameFlowStageType.Hotfix then
    return true
  end
  return false
end

-- Original source @SoundManager.lua, lines 65-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:CheckIsLoadingStage]
SoundManager.CheckIsLoadingStage = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.LoginToModeHall or gameFlowType == EGameFlowStageType.LoginToLobby or gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.LoginToSafeHouse or gameFlowType == EGameFlowStageType.LoginToBattleField or gameFlowType == EGameFlowStageType.LobbyToGame or gameFlowType == EGameFlowStageType.LobbyToLogin or gameFlowType == EGameFlowStageType.SafeHouseToGame or gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToGame or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge then
    return true
  end
end

-- Original source @SoundManager.lua, lines 85-115.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:OnGameFlowChangeEnter]
SoundManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  self._playendCallbacks = {}
  if gameFlowType == EGameFlowStageType.ModeHall then
    self:PlayLobbyStartBGM()
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:PlaySafeHouseStartBGM()
  elseif gameFlowType == EGameFlowStageType.Lobby then
    self:PlayBattlefieldStartBGM()
  end
  if self:CheckIsLoadingStage(gameFlowType) then
    self:PlayIngameMusicByName(GlobalMusicRes.LoadingIn)
    self:PlayUIAudioEvent(GlobalUIAudioRes.InGameSoundOff)
    if (gameFlowType == EGameFlowStageType.LobbyToGame or gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse) and self._musicPlayer and self._musicPlayer.StopAllMusicForce then
      self._musicPlayer:StopAllMusicForce(500)
    end
  end
  self:PreloadAudio(gameFlowType)
end

-- Original source @SoundManager.lua, lines 117-174.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PreloadAudio]
SoundManager.PreloadAudio = function(self, gameFlowType)
  loginfo("SoundManager:PreloadAudio, gameflow:", gameFlowType)
  if gameFlowType == EGameFlowStageType.Login then
    if self._audioPlayer and self._audioPlayer.ReleaseCachedAudio then
      self._audioPlayer:ReleaseCachedAudio()
    end
    return
  end
  if gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.LoginToModeHall then
    if self._audioPlayer and self._audioPlayer.PreloadAudioAssets then
      self._audioPlayer:PreloadAudioAssets(EUIAudioPreloadState.EUAPS_ModeHall)
    end
    return
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.GameToSafeHouse then
    if self._audioPlayer and self._audioPlayer.PreloadAudioAssets then
      self._audioPlayer:PreloadAudioAssets(EUIAudioPreloadState.EUAPS_SOLLobby)
    end
    return
  end
  if gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.GameToLobby then
    if self._audioPlayer and self._audioPlayer.PreloadAudioAssets then
      self._audioPlayer:PreloadAudioAssets(EUIAudioPreloadState.EUAPS_MPLobby)
    end
    return
  end
  if gameFlowType == EGameFlowStageType.LobbyBHD then
    if self._audioPlayer and self._audioPlayer.PreloadAudioAssets then
      self._audioPlayer:PreloadAudioAssets(EUIAudioPreloadState.EUAPS_BHD)
    end
    return
  end
  if gameFlowType == EGameFlowStageType.Game then
    local gameState = UGameplayStatics.GetGameState(GetWorld())
    if not gameState then
      logerror("SoundManager:PreloadAudio() Get gamestate failed!")
      return
    end
    for gamePlayerMode, uiPreloadState in pairs(GlobalGameMode2UIAudioPreloadState) do
      if gamePlayerMode == gameState.DFMGamePlayerMode then
        logerror("SoundManager:PreloadAudio() Request preload audio, gamePlayerMode:", gamePlayerMode, "UIPreloadAudioState:", uiPreloadState)
        if self._audioPlayer and self._audioPlayer.PreloadAudioAssets then
          self._audioPlayer:PreloadAudioAssets(uiPreloadState)
        end
        return
      end
    end
    logerror("SoundManager:PreloadAudio() Get gamestate not in config", gameState.DFMGamePlayerMode)
    return
  end
end

-- Original source @SoundManager.lua, lines 177-194.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:OnGameFlowChangeLeave]
SoundManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.GameSettlement then
    self:PlayUIAudioEvent(GlobalUIAudioRes.InGameSoundOn)
  end
  if self:CheckIsLoadingStage(gameFlowType) then
    self:PlayIngameMusicByName(GlobalMusicRes.LoadingOut)
    if gameFlowType == EGameFlowStageType.LobbyToGame then
      self:PlayUIAudioEvent(GlobalUIAudioRes.InGameSoundOn)
    end
    if self._audioPlayer and self._audioPlayer.ClearStateMap then
      self._audioPlayer:ClearStateMap()
    end
  end
end

-- Original source @SoundManager.lua, lines 196-213.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:Destroy]
SoundManager.Destroy = function(self)
  loginfo("SoundManager:Destroy")
  if isvalid(self._audioPlayer) then
    self._musicPlayer:Reset()
  end
  self._audioResStub:Release()
  self._playendCallbacks = {}
  if isvalid(self._audioPlayer) then
    self._audioPlayer.OnUIAudioPlayEnd:Remove(self._OnAudioPlayEnd, self)
  end
end

-- Original source @SoundManager.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:GetAudioPlayer]
SoundManager.GetAudioPlayer = function(self)
  return self._audioPlayer
end

-- Original source @SoundManager.lua, lines 219-235.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:TryLoadAudioAsset]
SoundManager.TryLoadAudioAsset = function(self, resPath)
  loginfo("SoundManager:TryLoadAudioAsset()", resPath)
  if resPath and resPath ~= "" then
    local function OnAudioResLoadFinished(mapPath2ResIns)
      loginfo("Asset Load Finished", resPath)
      
      local audioEvent = mapPath2ResIns[resPath]
      if audioEvent and isvalid(audioEvent) then
        UGPAudioStatics.Play2DGlobalAudio(audioEvent, false)
      else
        logerror("Load Failed!", resPath)
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(self._audioResStub, resPath, OnAudioResLoadFinished)
  else
    loginfo("Path Is Invalid,please ensure asset is valid!")
  end
end

-- Original source @SoundManager.lua, lines 237-240.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayButtonClickSound]
SoundManager.PlayButtonClickSound = function(self)
  loginfo("PlayButtonClickSound")
  self:PlayUIAudioEvent(GlobalUIAudioRes.UIClick)
end

-- Original source @SoundManager.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayOutgameMusicByName]
SoundManager.PlayOutgameMusicByName = function(self, musicRowName)
  self:PlayMusicByName(musicRowName)
end

-- Original source @SoundManager.lua, lines 256-261.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayMusicByName]
SoundManager.PlayMusicByName = function(self, musicRowName)
  if self._audioPlayer then
    self._audioPlayer:PlayMusicByName(musicRowName)
  end
end

-- Original source @SoundManager.lua, lines 263-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopBGM]
SoundManager.StopBGM = function(self)
  loginfo("StopBGM")
  self:PlayUIAudioEvent(GlobalMusicRes.MusicNone)
end

-- Original source @SoundManager.lua, lines 272-287.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayUIAudioWithEndCallback]
SoundManager.PlayUIAudioWithEndCallback = function(self, evtName, fEndCallback, caller)
  loginfo("SoundManager:PlayUIAudioWithEndCallback()", evtName)
  if self._audioPlayer then
    if self._playendCallbacks[evtName] == nil then
      local tempEvt = LuaEvent:NewIns("SoundManager:PlayEndCallback")
      tempEvt:AddListener(fEndCallback, caller)
      self._playendCallbacks[evtName] = tempEvt
    else
      loginfo("Play back evt exist! Just Add Listener!", evtName)
      local tempEvt = self._playendCallbacks[evtName]
      tempEvt:AddListener(fEndCallback, caller)
    end
    self._audioPlayer:PlayUIAudioWithEndCallback(evtName)
  end
end

-- Original source @SoundManager.lua, lines 293-321.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayAudioEvtWithEndCallback]
SoundManager.PlayAudioEvtWithEndCallback = function(self, audioEvt, fEndCallback, caller)
  loginfo("SoundManager:PlayAudioWithEndCallback()")
  if not audioEvt then
    logerror("Get Invalid Audio Event Asset!")
    return
  end
  if self._audioPlayer then
    local playingID = self._audioPlayer:PlayAudioWithEndCallback(audioEvt)
    if playingID == 0 then
      logerror("Play Audio Failed!!!!!!!", audioEvt)
      logerror(debug.traceback())
      return
    end
    local playindIDStr = tostring(playingID)
    if self._playendCallbacks[playindIDStr] == nil then
      local tempEvt = LuaEvent:NewIns("SoundManager:PlayEndCallback")
      tempEvt:AddListener(fEndCallback, caller)
      self._playendCallbacks[playindIDStr] = tempEvt
    else
      loginfo("Play back evt exist! Just Add Listener!", playindIDStr)
      local tempEvt = self._playendCallbacks[playindIDStr]
      tempEvt:AddListener(fEndCallback, caller)
    end
    return playingID
  end
end

-- Original source @SoundManager.lua, lines 327-357.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayMossAudioEvtWithEndCallback]
SoundManager.PlayMossAudioEvtWithEndCallback = function(self, audioEvt, fEndCallback, caller)
  loginfo("SoundManager:PlayMossAudioWithEndCallback()")
  if not audioEvt then
    logerror("Get Invalid Audio Event Asset!")
    return -1
  end
  if self._audioPlayer then
    local playingID = self._audioPlayer:PlayAudioWithEndCallback(audioEvt)
    if playingID == 0 then
      logerror("Play Audio Failed!!!!!!!", audioEvt)
      logerror(debug.traceback())
      return 0
    end
    local playindIDStr = tostring(playingID)
    if self._playendCallbacks[playindIDStr] == nil then
      local tempEvt = LuaEvent:NewIns("SoundManager:PlayEndCallback")
      tempEvt:AddListener(fEndCallback, caller)
      self._playendCallbacks[playindIDStr] = tempEvt
    else
      loginfo("Play back evt exist! Just Add Listener!", playindIDStr)
      local tempEvt = self._playendCallbacks[playindIDStr]
      tempEvt:RemoveListener(fEndCallback, caller)
      tempEvt:AddListener(fEndCallback, caller)
    end
    return playingID
  end
  return -1
end

-- Original source @SoundManager.lua, lines 359-370.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopMossAudio]
SoundManager.StopMossAudio = function(self, playingID, bRemoveEvt)
  loginfo("SoundManager:StopMossAudio")
  if playingID ~= -1 and playingID ~= 0 then
    loginfo("[SoundManager]  start StopMossVoice:", playingID)
    local evtName = tostring(playingID)
    if bRemoveEvt then
      self._playendCallbacks[evtName] = nil
    end
    UGPAudioStatics.StopPlayingByPlayingId(playingID, 0)
  end
end

-- Original source @SoundManager.lua, lines 386-415.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayUIAudioEvent]
SoundManager.PlayUIAudioEvent = function(self, evtName)
  loginfo("SoundManager:PlayUIAudioEvent()", evtName)
  if self._audioPlayer and GEnableCPPAudioPlayer then
    self._audioPlayer:PlayUIEventByName(evtName, false)
    return
  end
  if not self._audioResTable then
    self._audioResTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
  end
  local audioConfig = self._audioResTable[evtName]
  if audioConfig then
    local audioEvent = audioConfig.AudioPlaySP
    local path = FLuaHelper.SoftObjectPtrToString(audioEvent)
    if path and path ~= "" then
      local audioAsset = self._audioResStub:TryGetResByPath(path)
      if audioAsset and isvalid(audioAsset) then
        UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
      else
        self:TryLoadAudioAsset(path)
      end
    else
      logerror("PlayUIAudioEvent Path Is Invalid")
    end
  else
    logerror(evtName, "PlayUIAudioEvent dont have such row")
  end
end

-- Original source @SoundManager.lua, lines 420-449.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopUIAudioEvent]
SoundManager.StopUIAudioEvent = function(self, evtName)
  loginfo("SoundManager:StopUIAudioEvent()", evtName)
  if self._audioPlayer and GEnableCPPAudioPlayer then
    self._audioPlayer:StopUIEventByName(evtName)
    return
  end
  if not self._audioResTable then
    self._audioResTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
  end
  local audioConfig = self._audioResTable[evtName]
  if audioConfig then
    local audioEvent = audioConfig.AudioStopSP
    local path = FLuaHelper.SoftObjectPtrToString(audioEvent)
    if path and path ~= "" then
      local audioAsset = self._audioResStub:TryGetResByPath(path)
      if audioAsset and isvalid(audioAsset) then
        loginfo("Try Stop " .. evtName)
        UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
      else
        self:TryLoadAudioAsset(path)
      end
    else
      logerror("Path Is Invalid")
    end
  else
    loginfo(evtName, "dont have such row")
  end
end

-- Original source @SoundManager.lua, lines 451-480.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLootingAudio]
SoundManager.PlayLootingAudio = function(self, audioEvent)
  loginfo("SoundManager:PlayLootingAudio")
  if not audioEvent then
    logerror("audioEvent is nil")
    return
  end
  local path = FLuaHelper.SoftObjectPtrToString(audioEvent)
  loginfo("SoundManager:PlayLootingAudio", path)
  if path and path ~= "" then
    local audioAsset = self._audioResStub:TryGetResByPath(path)
    self._curGPSound = path
    if audioAsset and isvalid(audioAsset) then
      if ItemOperaTool.CheckRunWarehouseLogic() then
        UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
      else
        local character = InGameController:Get():GetGPCharacter()
        if not character then
          logerror("character is nil")
          return
        end
        UGPAudioStatics.PlayGPAudioAttachWithEnumType(audioAsset, character, EGPAudioBlueprintType.Character_Action, 0, true, true, 1, false)
      end
    else
      self:TryLoadLootingAudioAsset(path)
    end
  else
    logerror("Path Is Invalid")
  end
end

-- Original source @SoundManager.lua, lines 482-510.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:TryLoadLootingAudioAsset]
SoundManager.TryLoadLootingAudioAsset = function(self, resPath)
  loginfo("SoundManager:TryLoadLootingAudioAsset()", resPath)
  if resPath and resPath ~= "" then
    local function OnAudioResLoadFinished(resList)
      if resPath ~= self._curGPSound then
        return
      end
      loginfo("Asset Load Finished", resPath)
      local audioAsset = resList[resPath]
      if audioAsset and isvalid(audioAsset) then
        if ItemOperaTool.CheckRunWarehouseLogic() then
          UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
        else
          local character = InGameController:Get():GetGPCharacter()
          if not character then
            logerror("character is nil")
            return
          end
          UGPAudioStatics.PlayGPAudioAttachWithEnumType(audioAsset, character, EGPAudioBlueprintType.Character_Action, 0, true, true, 1, false)
        end
      else
        logerror("Load Failed!", resPath)
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(self._audioResStub, resPath, OnAudioResLoadFinished)
  else
    loginfo("Path Is Invalid,please ensure asset is valid!")
  end
end

-- Original source @SoundManager.lua, lines 514-539.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayGuideAudio]
SoundManager.PlayGuideAudio = function(self, audioEvent, bEndCallback)
  loginfo("SoundManager:PlayGuideAudio", audioEvent)
  if not audioEvent then
    loginfo("guide audio is nil")
    return
  end
  local path = FLuaHelper.SoftObjectPtrToString(audioEvent)
  if path and path ~= "" then
    local audioAsset = self._audioResStub:TryGetResByPath(path)
    self._curGuideSound = path
    if audioAsset and isvalid(audioAsset) then
      if bEndCallback then
        local UDFMGuideManager = import("DFMGuideManager")
        local guideMgrIns = UDFMGuideManager.Get(GetWorld())
        UGPAudioStatics.Play2DGlobalAudioWithEndCallback(audioAsset, guideMgrIns.AudioFinishedCallback)
      else
        UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
      end
    else
      self:TryLoadGuideAudioAsset(path)
    end
  else
    logerror("Path Is Invalid")
  end
end

-- Original source @SoundManager.lua, lines 541-555.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopGuideAudio]
SoundManager.StopGuideAudio = function(self, audioPathStr)
  loginfo("SoundManager:StopGuideAudio")
  local path = FLuaHelper.SoftObjectPtrToString(audioPathStr)
  if path and path ~= "" then
    local audioAsset = self._audioResStub:TryGetResByPath(path)
    if audioAsset and isvalid(audioAsset) then
      UGPAudioStatics.Play2DGlobalAudio(audioAsset, false)
    else
      self:TryLoadGuideAudioAsset(path)
    end
  else
    logerror("Path Is Invalid")
  end
end

-- Original source @SoundManager.lua, lines 557-576.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:TryLoadGuideAudioAsset]
SoundManager.TryLoadGuideAudioAsset = function(self, resPath)
  loginfo("SoundManager:TryLoadAudioAsset()", resPath)
  if resPath and resPath ~= "" then
    local function OnAudioResLoadFinished(resList)
      if resPath ~= self._curGuideSound then
        return
      end
      loginfo("Asset Load Finished", resPath)
      local audioEvent = resList[resPath]
      if audioEvent and isvalid(audioEvent) then
        UGPAudioStatics.Play2DGlobalAudio(audioEvent, false)
      else
        logerror("Load Failed!", resPath)
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(self._audioResStub, resPath, OnAudioResLoadFinished)
  else
    loginfo("Path Is Invalid,please ensure asset is valid!")
  end
end

-- Original source @SoundManager.lua, lines 581-641.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PreLoadAssetByName]
SoundManager.PreLoadAssetByName = function(self, evtName)
  loginfo("SoundManager:PreLoadAssetByName()", evtName)
  if self._audioPlayer and GEnableCPPAudioPlayer then
    self._audioPlayer:PreloadAssetsByName(evtName)
    return
  end
  if not self._audioResTable then
    self._audioResTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
  end
  if not evtName or evtName == "" then
    return
  end
  local audioConfig = self._audioResTable[evtName]
  if audioConfig then
    loginfo("Get audioConfig")
    local audioPlayEvent = audioConfig.AudioPlaySP
    local audioStopEvent = audioConfig.AudioStopSP
    local audioPlayPath = FLuaHelper.SoftObjectPtrToString(audioPlayEvent)
    local audioStopPath = FLuaHelper.SoftObjectPtrToString(audioStopEvent)
    local paths = {}
    if audioPlayPath and audioPlayPath ~= "" then
      local audioAsset = self._audioResStub:TryGetResByPath(audioPlayPath)
      if audioAsset and isvalid(audioAsset) then
        loginfo("Audio Asset Exist", audioPlayPath)
      else
        table.insert(paths, audioPlayPath)
      end
    else
      logerror(" AudioPlayPath Is Invalid")
    end
    if audioStopPath and audioStopPath ~= "" then
      local audioAsset = self._audioResStub:TryGetResByPath(audioStopPath)
      if audioAsset and isvalid(audioAsset) then
        loginfo("Audio Asset Exist", audioStopPath)
      else
        table.insert(paths, audioStopPath)
      end
    else
      logerror("AudioStopPath Is Invalid")
    end
    if table.nums(paths) > 0 then
      do
        local function fOnPreLoadFinished(mapPath2ResIns)
          for _, path in ipairs(paths) do
            local asset = mapPath2ResIns[path]
            
            if asset and isvalid(asset) then
            else
              logerror("Asset Load Failed!", path)
              break
            end
          end
        end
        
        Facade.ResourceManager:AsyncLoadResources(self._audioResStub, paths, fOnPreLoadFinished)
      end
    end
  else
    logerror(evtName, "dont have such row")
  end
end

-- Original source @SoundManager.lua, lines 643-653.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:GetAudioPlayAssetByName]
SoundManager.GetAudioPlayAssetByName = function(self, evtName)
  loginfo("SoundManager:GetPlayAudioAssetByName()", evtName)
  if not self._audioResTable then
    self._audioResTable = Facade.TableManager:GetTable("Audio/UIAudioTable")
  end
  local audioConfig = self._audioResTable[evtName]
  if audioConfig then
    return audioConfig.AudioPlaySP
  end
  return nil
end

-- Original source @SoundManager.lua, lines 655-658.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:Play2DRawEvent]
SoundManager.Play2DRawEvent = function(self, uievent)
  loginfo("Play2DRawEvent", uievent)
  UGPAudioStatics.Play2DGlobalAudio(uievent, false)
end

-- Original source @SoundManager.lua, lines 660-664.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLoginStartBGM]
SoundManager.PlayLoginStartBGM = function(self)
  loginfo("SoundManager: PlayLoginStartBGM")
  self:PlayOutgameMusicByName(GlobalMusicRes.Login)
end

-- Original source @SoundManager.lua, lines 666-668.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopLoginStartBGM]
SoundManager.StopLoginStartBGM = function(self)
  self:StopBGM()
end

-- Original source @SoundManager.lua, lines 670-674.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLobbyStartBGM]
SoundManager.PlayLobbyStartBGM = function(self)
  loginfo("SoundManager: PlayLobbyStartBGM()")
  self:PlayOutgameMusicByName(GlobalMusicRes.Lobby)
end

-- Original source @SoundManager.lua, lines 676-679.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopLobbyStartBGM]
SoundManager.StopLobbyStartBGM = function(self)
  loginfo("SoundManager: StopLobbyStartBGM()")
  self:StopBGM()
end

-- Original source @SoundManager.lua, lines 681-685.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlaySafeHouseStartBGM]
SoundManager.PlaySafeHouseStartBGM = function(self)
  loginfo("SoundManager: PlaySafeHouseStartBGM()")
  self:PlayOutgameMusicByName(GlobalMusicRes.LobbySOL)
end

-- Original source @SoundManager.lua, lines 687-690.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayBattlefieldStartBGM]
SoundManager.PlayBattlefieldStartBGM = function(self)
  loginfo("SoundManager:PlayBattlefieldStartBGM()")
  self:PlayOutgameMusicByName(GlobalMusicRes.LobbyBattleField)
end

-- Original source @SoundManager.lua, lines 692-695.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopSafeHouseStartBGM]
SoundManager.StopSafeHouseStartBGM = function(self)
  loginfo("SoundManager: StopSafeHouseStartBGM()")
  self:StopBGM()
end

-- Original source @SoundManager.lua, lines 697-700.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLoadingIn]
SoundManager.PlayLoadingIn = function(self)
  loginfo("SoundManager:PlayLoadingIn()")
  self:PlayIngameMusicByName(GlobalMusicRes.LoadingIn)
end

-- Original source @SoundManager.lua, lines 702-705.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLoadingOut]
SoundManager.PlayLoadingOut = function(self)
  loginfo("SoundManager:PlayerLoadingOut()")
  self:PlayIngameMusicByName(GlobalMusicRes.LoadingOut)
end

-- Original source @SoundManager.lua, lines 707-709.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:SetAKStateByName]
SoundManager.SetAKStateByName = function(self, StateGroup, State)
  UGPAudioStatics.SetAKStateByName(StateGroup, State)
end

-- Original source @SoundManager.lua, lines 713-715.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:SetDolbyPluginEnable]
SoundManager.SetDolbyPluginEnable = function(self, enable)
  UGPAudioStatics.SetDolbyPluginEnable(enable)
end

-- Original source @SoundManager.lua, lines 717-726.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:RemoveEndCallback]
SoundManager.RemoveEndCallback = function(self, evtName)
  loginfo("SoundManager:RemoveEndCallback()", evtName)
  local tempEvt = self._playendCallbacks[evtName]
  if tempEvt then
    tempEvt:RemoveAllListener()
    self._playendCallbacks[evtName] = nil
  else
    loginfo("Could not find evt callback listener!", evtName)
  end
end

-- Original source @SoundManager.lua, lines 728-735.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopMusicByName]
SoundManager.StopMusicByName = function(self, evtName, transitionMs)
  if not evtName then
    return
  end
  if self._musicPlayer and self._musicPlayer.StopMusicByName then
    return self._musicPlayer:StopMusicByName(evtName, transitionMs)
  end
end

-- Original source @SoundManager.lua, lines 737-741.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:GetMusicPlayPercent]
SoundManager.GetMusicPlayPercent = function(self, evtName)
  if self._musicPlayer then
    return self._musicPlayer:GetMusicPlayPercent(evtName)
  end
end

-- Original source @SoundManager.lua, lines 743-747.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:IsMusicPlaying]
SoundManager.IsMusicPlaying = function(self, evtName)
  if self._musicPlayer then
    return self._musicPlayer:IsMusicPlaying(evtName)
  end
end

-- Original source @SoundManager.lua, lines 749-753.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:SeekMusicToPercent]
SoundManager.SeekMusicToPercent = function(self, evtName, percent)
  if self._musicPlayer then
    return self._musicPlayer:SeekMusicToPercent(evtName, percent)
  end
end

-- Original source @SoundManager.lua, lines 755-759.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:StopAllMusicForce]
SoundManager.StopAllMusicForce = function(self, transitionTimeMs)
  if self._musicPlayer then
    return self._musicPlayer:StopAllMusicForce(transitionTimeMs)
  end
end

-- Original source @SoundManager.lua, lines 762-766.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayLobbyMusicByName]
SoundManager.PlayLobbyMusicByName = function(self, evtName)
  if self._musicPlayer.PlayLobbyMusicByName then
    self._musicPlayer:PlayLobbyMusicByName(evtName)
  end
end

-- Original source @SoundManager.lua, lines 768-772.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:GetLobbyMusicPlayerActor]
SoundManager.GetLobbyMusicPlayerActor = function(self)
  if self._musicPlayer.GetLobbyMusicPlayerActor then
    return self._musicPlayer:GetLobbyMusicPlayerActor()
  end
end

-- Original source @SoundManager.lua, lines 774-786.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:GetMusicDuration]
SoundManager.GetMusicDuration = function(self, evtName)
  if self._maxDurationChacheMap[evtName] then
    return self._maxDurationChacheMap[evtName]
  end
  if self._musicPlayer and self._musicPlayer.GetMusicDuration then
    local ret = self._musicPlayer:GetMusicDuration(evtName)
    if ret ~= 0 then
      self._maxDurationChacheMap[evtName] = ret
    end
    return ret
  end
  return 0
end

-- Original source @SoundManager.lua, lines 790-794.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PauseUIAudio]
SoundManager.PauseUIAudio = function(self, evtName)
  if self._audioPlayer then
    self._audioPlayer:PauseUIAudio(evtName)
  end
end

-- Original source @SoundManager.lua, lines 797-801.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:ResumeUIAudio]
SoundManager.ResumeUIAudio = function(self, evtName)
  if self._audioPlayer then
    self._audioPlayer:ResumeUIAudio(evtName)
  end
end

-- Original source @SoundManager.lua, lines 804-808.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:PlayUIEventWithSeek]
SoundManager.PlayUIEventWithSeek = function(self, evtName)
  if self._audioPlayer then
    self._audioPlayer:PlayUIEventWithSeek(evtName)
  end
end

-- Original source @SoundManager.lua, lines 811-815.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:SeekUIAudioToPercent]
SoundManager.SeekUIAudioToPercent = function(self, evtName, percent)
  if self._audioPlayer then
    self._audioPlayer:SeekUIAudioToPercent(evtName, percent)
  end
end

-- Original source @SoundManager.lua, lines 824-828.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:AddMainMusicPlayBeginListener]
SoundManager.AddMainMusicPlayBeginListener = function(self, fCallback, caller)
  if self._mainMusicPlayBeginCallback then
    self._mainMusicPlayBeginCallback:AddListener(fCallback, caller)
  end
end

-- Original source @SoundManager.lua, lines 830-834.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Sound.SoundManager][string:RemoveMainMusicPlayBeginListener]
SoundManager.RemoveMainMusicPlayBeginListener = function(self, fCallback, caller)
  if self._mainMusicPlayBeginCallback then
    self._mainMusicPlayBeginCallback:RemoveListener(fCallback, caller)
  end
end

return SoundManager
