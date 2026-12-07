-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.MossModule
-- Debug sources: @MossModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossModule = {}

-- Original source @MossModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:Ctor]
MossModule.Ctor = function(self)
end

-- Original source @MossModule.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnDestroyModule]
MossModule.OnDestroyModule = function(self)
  if self._audioResStub then
    self._audioResStub:Release()
    self._audioResStub = nil
  end
end

-- Original source @MossModule.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnGameFlowChangeLeave]
MossModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @MossModule.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnGameFlowChangeEnter]
MossModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if not Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    loginfo("[MossModule] clear moss mainPanel")
    self:SetMossMainPanel(nil)
  end
end

-- Original source @MossModule.lua, lines 60-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:OnSubStageChangeLeave]
MossModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.SafeHouse3D then
    self:DoSendMossUseLog()
  end
end

-- Original source @MossModule.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:SetMossMainPanel].<upvalue:trunkSetMossMainPanel>
MossModule.SetMossMainPanel = function(self, mainPanel)
  loginfo("[MossModule] set moss mainPanel:", isvalid(mainPanel))
  self.Field:SetMainPanel(mainPanel)
end

-- Original source @MossModule.lua, lines 73-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:ShowMoss].<upvalue:trunkShowMoss>
MossModule.ShowMoss = function(self)
  local panel = self.Field:GetMainPanel()
  if isvalid(panel) then
    panel:CheckShowMoss(true)
  else
    logerror("[MossModule] show moss mainPanel not exist!")
  end
end

-- Original source @MossModule.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:HideMoss]
MossModule.HideMoss = function(self)
  local panel = self.Field:GetMainPanel()
  if isvalid(panel) then
    panel:CheckShowMoss(false)
  else
    logerror("[MossModule] hide moss mainPanel not exist!")
  end
end

-- Original source @MossModule.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:DoSendMossUseLog]
MossModule.DoSendMossUseLog = function(self)
  self.Field:DoSendMossUseLog()
end

-- Original source @MossModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:SetInSafeHouse]
MossModule.SetInSafeHouse = function(self, bInSafeHouse)
  self.Field:SetInSafeHouse(bInSafeHouse)
end

-- Original source @MossModule.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:GetInSafeHouse]
MossModule.GetInSafeHouse = function(self)
  return self.Field:GetInSafeHouse()
end

-- Original source @MossModule.lua, lines 103-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:PlayMossVoice]
MossModule.PlayMossVoice = function(self, audioName, fEndCallback, caller)
  loginfo("[MossModule] PlayMossVoice:", audioName)
  local MossVoiceConfig = Facade.TableManager:GetTable("MossVoiceConfig")
  if MossVoiceConfig then
    local data = MossVoiceConfig[audioName]
    if data then
      local resPath = FLuaHelper.SoftObjectPtrToString(data.MossVoiceAsset)
      if not self._audioResStub then
        self._audioResStub = ResStub:NewIns("AudioResStub")
      end
      if resPath and resPath ~= "" then
        local audioAsset = self._audioResStub:TryGetResByPath(resPath)
        if audioAsset and isvalid(audioAsset) then
          local playingID = Facade.SoundManager:PlayMossAudioEvtWithEndCallback(audioAsset, fEndCallback, caller)
          self:SetMossVoicePlayingID(playingID)
          return true
        end
        
        local function OnAudioResLoadFinished(mapPath2ResIns)
          loginfo("[MossModule] Asset Load Finished", resPath)
          local audioEvent = mapPath2ResIns[resPath]
          if audioEvent and isvalid(audioEvent) then
            local playingID = Facade.SoundManager:PlayMossAudioEvtWithEndCallback(audioEvent, fEndCallback, caller)
            self:SetMossVoicePlayingID(playingID)
          else
            logerror("[MossModule] Load Failed!", resPath)
          end
        end
        
        Facade.ResourceManager:AsyncLoadResource(self._audioResStub, resPath, OnAudioResLoadFinished)
        return true
      else
        logerror("[MossModule] asset not exist:", audioName)
      end
    else
      logerror("[MossModule] asset data not exist:", audioName)
    end
  else
    logerror("[MossModule] get mossvoiceconfig failed!")
  end
  return false
end

-- Original source @MossModule.lua, lines 145-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:GetMossIsShowed]
MossModule.GetMossIsShowed = function(self)
  local panel = self.Field:GetMainPanel()
  if isvalid(panel) then
    return panel:GetMossIsShowed()
  else
    logerror("[MossModule] GetMossIsShowed moss mainPanel not exist!")
  end
  return false
end

-- Original source @MossModule.lua, lines 156-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:GetMossSwitchIsShowed]
MossModule.GetMossSwitchIsShowed = function(self)
  local panel = self.Field:GetMainPanel()
  if isvalid(panel) then
    return panel:GetMossSwitchIsShowed()
  else
    logerror("[MossModule] GetMossSwitchIsShowed moss mainPanel not exist!")
  end
  return false
end

-- Original source @MossModule.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:SetMossVoicePlayingID]
MossModule.SetMossVoicePlayingID = function(self, playingID)
  self.Field:SetMossVoicePlayingID(playingID)
end

-- Original source @MossModule.lua, lines 170-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:StopMossVoice]
MossModule.StopMossVoice = function(self, bRemoveEvt)
  local playingID = self.Field:GetMossVoicePlayingID()
  loginfo("[MossModule] StopMossVoice:", playingID)
  if playingID ~= -1 and playingID ~= 0 then
    loginfo("[MossModule]  start StopMossVoice:", playingID)
    bRemoveEvt = setdefault(bRemoveEvt, true)
    Facade.SoundManager:StopMossAudio(playingID, bRemoveEvt)
    self:SetMossVoicePlayingID(-1)
  end
end

-- Original source @MossModule.lua, lines 182-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.MossModule][string:GetSelectedAIIconPath]
MossModule.GetSelectedAIIconPath = function(self)
  local mossAI = self.Field:GetSelectAI()
  return self.Config.MossAIIcon[mossAI]
end

return MossModule
