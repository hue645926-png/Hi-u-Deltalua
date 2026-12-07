-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.HeroModule
-- Debug sources: @HeroModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroModule = {}

-- Original source @HeroModule.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:Ctor]
HeroModule.Ctor = function(self)
end

-- Original source @HeroModule.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnInitModule]
HeroModule.OnInitModule = function(self)
  HeroLogic.AddListeners()
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:AddListener(self.OnPakDownloadResult, self)
  self.Config.Events.evtGMResultMessage:AddListener(self._OnGMResultMessage, self)
end

-- Original source @HeroModule.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnDestroyModule]
HeroModule.OnDestroyModule = function(self)
  HeroLogic.RemoveListeners()
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:RemoveListener(self.OnPakDownloadResult, self)
  self.Config.Events.evtGMResultMessage:RemoveListener(self._OnGMResultMessage, self)
end

-- Original source @HeroModule.lua, lines 43-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnPakDownloadResult]
HeroModule.OnPakDownloadResult = function(self, moduleName, bSuccess)
  loginfo("[gorden]HeroModule.OnPakDownloadResult", moduleName, " ", bSuccess)
  if LiteDownloadManager:GetModuleStateByModuleName("MiniWorldLong1") or LiteDownloadManager:GetModuleStateByModuleName("OtherSupplement") then
    local worldcomposition = GetWorld().Worldcomposition
    if worldcomposition then
      worldcomposition:Reinitialize()
    end
    logwarning("[gorden] HeroModule:OnPakDownloadResult worldcomposition:Reinitialize")
  end
end

-- Original source @HeroModule.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnLoadingLogin2Frontend]
HeroModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  HeroLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @HeroModule.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnLoadingGame2Frontend]
HeroModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  HeroLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @HeroModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:OnLoadingFrontend2Game]
HeroModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  HeroLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @HeroModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetCurShowHeroId]
HeroModule.GetCurShowHeroId = function(self, bIncludeAllSolMode)
  return self.Field:GetCurSelectHeroId(bIncludeAllSolMode)
end

-- Original source @HeroModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetCurShowHeroFashionSuitId]
HeroModule.GetCurShowHeroFashionSuitId = function(self)
  return self.Field:GetCurSelectHeroFashionSuitId()
end

-- Original source @HeroModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetCurShowHeroFashionSuitId]
HeroModule.SetCurShowHeroFashionSuitId = function(self, inFashionId)
  self.Field:SetCurSelectHeroFashionSuitId(inFashionId)
end

-- Original source @HeroModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroById]
HeroModule.ShowHeroById = function(self, heroItemId)
  return HeroLogic.ShowHeroByIdProcess(heroItemId)
end

-- Original source @HeroModule.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:UseHeroById]
HeroModule.UseHeroById = function(self, heroItemId, bossType)
  return HeroLogic.UseHeroByIdProcess(heroItemId, bossType)
end

-- Original source @HeroModule.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:UseHeroByBossType]
HeroModule.UseHeroByBossType = function(self, bossType, bIsBoss)
  return HeroLogic.UseHeroByBossType(bossType, bIsBoss)
end

-- Original source @HeroModule.lua, lines 112-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetCurShowHeroById]
HeroModule.SetCurShowHeroById = function(self, heroItemId)
  self.Field:SetCurSelectHeroId(heroItemId)
end

-- Original source @HeroModule.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ResetShowHeroId]
HeroModule.ResetShowHeroId = function(self)
  self.Field:ClearSelectedHero()
end

-- Original source @HeroModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:UseAccessoryById]
HeroModule.UseAccessoryById = function(self, heroId, accessoryId, slotId, isUnequipped)
  return HeroLogic.UseAccessoryByIdProcess(tonumber(heroId), tonumber(accessoryId), slotId, isUnequipped)
end

-- Original source @HeroModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetUsedAccessory]
HeroModule.GetUsedAccessory = function(self, heroIdStr, type)
  HeroLogic.GetUsedAccessory(tonumber(heroIdStr), type)
end

-- Original source @HeroModule.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetIsAccessoryUsing]
HeroModule.GetIsAccessoryUsing = function(self, heroId, accessoryId)
  return HeroLogic.IsAccessroyIdSelectedWithHeroId(heroId, accessoryId)
end

-- Original source @HeroModule.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetSelectedAccessory]
HeroModule.GetSelectedAccessory = function(self, heroId, accessoryId)
  return HeroLogic.GetSelectedAccessory(heroId, tonumber(accessoryId))
end

-- Original source @HeroModule.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetAllAccessoryByType]
HeroModule.GetAllAccessoryByType = function(self, heroIdStr, type)
  return HeroLogic.GetAllAccessoryByType(heroIdStr, type)
end

-- Original source @HeroModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetAccessoriesInRoulette]
HeroModule.GetAccessoriesInRoulette = function(self, heroId)
  return HeroLogic.GetAccessoriesInRoulette(heroId)
end

-- Original source @HeroModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetGoalRemark]
HeroModule.GetGoalRemark = function(self, goalId)
  return HeroLogic.GetGoalRemark(goalId)
end

-- Original source @HeroModule.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:IsAccessoryUnlocked]
HeroModule.IsAccessoryUnlocked = function(heroId, accessoryId)
  return HeroLogic.IsAccessoryUnlocked(heroId, accessoryId)
end

-- Original source @HeroModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:CalculateString]
HeroModule.CalculateString = function(self, str)
  return HeroLogic.CalculateString(str)
end

-- Original source @HeroModule.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:IsHighLevel]
HeroModule.IsHighLevel = function(self, inFashionId)
  return HeroLogic.IsHighLevel(inFashionId)
end

-- Original source @HeroModule.lua, lines 183-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:PlayCharacterAnimSeq]
HeroModule.PlayCharacterAnimSeq = function(self, heroId, shouldToEnd, MarkedFramePlayTo, shouldPlayVoice)
  shouldPlayVoice = setdefault(shouldPlayVoice, true)
  MarkedFramePlayTo = setdefault(MarkedFramePlayTo, "None")
  local heroFashionSuitIdStr = tostring(Server.HeroServer:GetFashionSuitIdByHeroId(heroId))
  self:PlayCharacterAnimSeqByFashionId(heroId, heroFashionSuitIdStr, shouldToEnd, MarkedFramePlayTo, shouldPlayVoice)
end

-- Original source @HeroModule.lua, lines 192-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:PlayCharacterAnimSeqByFashionId]
HeroModule.PlayCharacterAnimSeqByFashionId = function(self, heroId, heroFashionSuitIdStr, shouldToEnd, MarkedFramePlayTo, shouldPlayVoice, needCheckDownloadFashion)
  needCheckDownloadFashion = setdefault(needCheckDownloadFashion, true)
  local fashionDownloaded = true
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    local moduleName = Module.ExpansionPackCoordinator:GetDownloadCategary(heroFashionSuitIdStr)
    fashionDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(moduleName) == 1
    loginfo("[HeroModule]PlayCharacterAnimSeqByFashionId fashionDownloaded = ", fashionDownloaded, ", moduleName = ", moduleName)
  end
  local displayFashionId = heroFashionSuitIdStr
  if needCheckDownloadFashion and not fashionDownloaded then
    displayFashionId = HeroHelperTool.GetDefaultFashionIdByHeroId(tostring(heroId))
  end
  if heroId ~= 0 then
    HeroLogic.PlayVideoByLevel(tostring(heroId), displayFashionId)
  end
  shouldToEnd = setdefault(shouldToEnd, false)
  MarkedFramePlayTo = setdefault(MarkedFramePlayTo, "None")
  shouldPlayVoice = setdefault(shouldPlayVoice, true)
  self:SetCurShowHeroFashionSuitId(heroFashionSuitIdStr)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetDisplayType", "CharacterFar")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterRotation")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetActionShowCharacter")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  if UHallLevelSequenceManager then
    UHallLevelSequenceManager.Get(GetWorld()):SetLevelLoaded(false)
    UHallLevelSequenceManager.Get(GetWorld()):SetSeqLoaded(false)
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCurCharacterAvatarId", "")
  if fashionDownloaded then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StartCameraFade")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCharacterSuitAvatarWithSequence", heroFashionSuitIdStr, MarkedFramePlayTo)
  else
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
  end
  if shouldToEnd then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCurrentCharacterSeqEnd")
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopPlaySequenceVoice")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopPlay2DVoice")
  if shouldPlayVoice then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "PlaySequenceVoice", displayFashionId, "None")
  end
  HeroLogic.SetSceneSubStageLoad(displayFashionId, true)
end

-- Original source @HeroModule.lua, lines 261-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ResetOperatorSequence]
HeroModule.ResetOperatorSequence = function(self)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopPlaySequenceVoice")
end

-- Original source @HeroModule.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetCanRotate]
HeroModule.SetCanRotate = function(self, bCanRotate)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCharacterInteractEnable", bCanRotate)
end

-- Original source @HeroModule.lua, lines 275-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:PlayActionShowAnim]
HeroModule.PlayActionShowAnim = function(self, heroId, actionId)
  local heroFashionSuitIdStr = tostring(Server.HeroServer:GetFashionSuitIdByHeroId(tostring(heroId)))
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetExtraLightEnabled", true)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCurCharacterAvatarId", heroFashionSuitIdStr)
  HeroLogic.SetSceneSubStageLoad(heroFashionSuitIdStr, true)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterRotation")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetActionShowCharacter")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCameraAppearanceDisplayType", "CharacterShow", heroFashionSuitIdStr)
  local bActionItemDownloaded = true
  if (IsMobile() or IsInEditor()) and Module.ExpansionPackCoordinator:IsSupportLitePackage() and actionId then
    local moduleKey = Module.ExpansionPackCoordinator:GetDownloadCategary(actionId)
    if moduleKey ~= nil and moduleKey ~= "None" and not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleKey) then
      bActionItemDownloaded = false
      logwarning("[HeroModule:PlayActionShowAnim] ActionItem not downloaded, moduleKey=" .. moduleKey .. ", itemID=" .. actionId .. ",stacktrace=" .. debug.traceback())
    end
  end
  if actionId and bActionItemDownloaded == true then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCharacterActionShow", heroFashionSuitIdStr, actionId)
  end
  local isVideoStopped = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "IsVideoStopped")
  if not isVideoStopped then
    local curShowHeroId = self:GetCurShowHeroId()
    local curShowFashionId = self:GetCurShowHeroFashionSuitId()
    if tostring(curShowFashionId) == heroFashionSuitIdStr then
      return
    end
    self:SetCurShowHeroFashionSuitId(heroFashionSuitIdStr)
  end
  HeroLogic.PlayVideoByLevel(heroId, heroFashionSuitIdStr)
end

-- Original source @HeroModule.lua, lines 320-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:PlayActionShowAnimByFashionId]
HeroModule.PlayActionShowAnimByFashionId = function(self, fashionId, actionId)
  local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(fashionId))
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCurCharacterAvatarId", fashionId)
  HeroLogic.SetSceneSubStageLoad(fashionId, true)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterRotation")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetActionShowCharacter")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCameraAppearanceDisplayType", "CharacterShow", fashionId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "SetCharacterActionShow", fashionId, actionId)
  local isVideoStopped = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "IsVideoStopped")
  if not isVideoStopped then
    local curShowHeroId = self:GetCurShowHeroId()
    local curShowFashionId = self:GetCurShowHeroFashionSuitId()
    if tostring(curShowFashionId) == fashionId then
      return
    end
    if tostring(curShowHeroId) == HeroId then
      return
    end
  end
  HeroLogic.PlayVideoByLevel(HeroId, fashionId)
end

-- Original source @HeroModule.lua, lines 350-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SwitchBackgroundVideo]
HeroModule.SwitchBackgroundVideo = function(self, heroId)
  local heroFashionSuitIdStr = tostring(Server.HeroServer:GetFashionSuitIdByHeroId(heroId))
  HeroLogic.SetSceneSubStageLoad(heroFashionSuitIdStr, true)
  HeroLogic.PlayVideoByLevel(heroId, heroFashionSuitIdStr)
end

-- Original source @HeroModule.lua, lines 359-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowOperatorWatch]
HeroModule.ShowOperatorWatch = function(self, itemId, checkSubLevel)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.OperatorWatch, "SetDisplayType", "Main")
  HeroLogic.ShowOperatorWatch(itemId, checkSubLevel)
end

-- Original source @HeroModule.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetFashionMusicName]
HeroModule.GetFashionMusicName = function(self, inFashionId)
  return HeroLogic.GetMusicName(inFashionId)
end

-- Original source @HeroModule.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetImagesAndTextsInRoulette]
HeroModule.GetImagesAndTextsInRoulette = function(self, heroId)
  return HeroLogic.GetImagesAndTextsInRoulette(heroId)
end

-- Original source @HeroModule.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetSortedHeroListByMode]
HeroModule.GetSortedHeroListByMode = function(self, eArmedForceMode)
  return HeroLogic.GetSortedHeroListByMode(eArmedForceMode)
end

-- Original source @HeroModule.lua, lines 385-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:Jump]
HeroModule.Jump = function(self)
  local openUINavIdList = {}
  self:ShowHeroMainPanel()
  table.insert(openUINavIdList, UIName2ID.HeroMainPanel)
  return openUINavIdList
end

-- Original source @HeroModule.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroMainPanel]
HeroModule.ShowHeroMainPanel = function(self)
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @HeroModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroSkillPanel]
HeroModule.ShowHeroSkillPanel = function(self, fOnSkillPanelCreateCallback, heroId, fOnSkillPanelHideBegin, bHideTopBar)
  return HeroLogic.ShowHeroSkillPanel(fOnSkillPanelCreateCallback, heroId, fOnSkillPanelHideBegin, bHideTopBar)
end

-- Original source @HeroModule.lua, lines 401-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroListPanel]
HeroModule.ShowHeroListPanel = function(self, fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, needFlitArmId, heroListTopPanelMode)
  return HeroLogic.ShowHeroListPanel(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, needFlitArmId, heroListTopPanelMode)
end

-- Original source @HeroModule.lua, lines 405-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroCommercialPanel]
HeroModule.ShowHeroCommercialPanel = function(self, subViewType, ...)
  loginfo("[HeroModule] ShowHeroCommercialPanel.")
  subViewType = setdefault(subViewType, HeroConfig.ESubViewType.HeroAppearance)
  local params = {
    n = select("#", ...),
    ...
  }

  local function fReqFinishCallbackFun()
    HeroLogic.ShowHeroCommercialPanel(subViewType, unpack(params, 1, params.n))
  end

  if self._showHeroCommercialPanelCDTimer then
    fReqFinishCallbackFun()
  else
    Server.HeroServer:DoLoadHeroListReq(fReqFinishCallbackFun)
    self._showHeroCommercialPanelCDTimer = Timer.DelayCall(ShowHeroCommercialPanel_CD, function()
      if self then
        self._showHeroCommercialPanelCDTimer = nil
      end
    end)
  end
end

-- Original source @HeroModule.lua, lines 427-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:CloseHeroCommercialPanel]
HeroModule.CloseHeroCommercialPanel = function(self)
  HeroLogic.CloseHeroCommercialPanel()
end

-- Original source @HeroModule.lua, lines 431-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroEmotionRoulette]
HeroModule.ShowHeroEmotionRoulette = function(self, itemId, icon, level)
  itemId = setdefault(itemId, "0000")
  level = setdefault(level, 0)
  return HeroLogic.ShowHeroEmotionRoulette(itemId, icon, level)
end

-- Original source @HeroModule.lua, lines 437-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroFilePanel]
HeroModule.ShowHeroFilePanel = function(self, heroId, fOnHeroFileOpenCallback)
  local isUnlock = Server.HeroServer:IsCanUseHero(heroId)
  if not isUnlock then
    Module.CommonTips:ShowSimpleTip(HeroConfig.Loc.TipHeroLock)
  else
    return HeroLogic.ShowHeroProfile(heroId, fOnHeroFileOpenCallback)
  end
end

-- Original source @HeroModule.lua, lines 447-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowUnLockHeroPanel]
HeroModule.ShowUnLockHeroPanel = function(self, heroInfo, heroData)
  Facade.UIManager:AsyncShowUI(UIName2ID.HeroUnLockPanel, nil, nil, heroInfo, heroData)
end

-- Original source @HeroModule.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetFlagDisableClickBgCloseHeroSkill]
HeroModule.SetFlagDisableClickBgCloseHeroSkill = function(self, newState)
  self.Field.bDisableCloseHeroSkillPanel = newState
end

-- Original source @HeroModule.lua, lines 457-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:PlayHero2DVoice]
HeroModule.PlayHero2DVoice = function(self, heroId, voiceId)
  loginfo("[echewzhu]PlayHero2DVoice: heroId = ", heroId, "voiceId = ", voiceId)
  UHallFunctionStatics.Play2DHeroAudio(GetWorld(), heroId, voiceId)
end

-- Original source @HeroModule.lua, lines 463-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:StopPlayHero2DVoice]
HeroModule.StopPlayHero2DVoice = function(self)
  loginfo("[echewzhu]StopPlayHero2DVoice")
  UHallFunctionStatics.Stop2DHeroAudio()
end

-- Original source @HeroModule.lua, lines 471-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetShareCDNIdByHeroId]
HeroModule.GetShareCDNIdByHeroId = function(self, fashionId)
  local configData = self:ShareIsFashionId(fashionId)
  local targetCdnId = configData.SocialShareCDN or nil
  if targetCdnId then
    return targetCdnId
  end
  return ""
end

-- Original source @HeroModule.lua, lines 482-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShareIsFashionId]
HeroModule.ShareIsFashionId = function(self, fashionId)
  if not self.mShareHeroFashionData then
    self.mShareHeroFashionData = Facade.TableManager:GetTable("Hero/HeroFashionData")
  end
  for key, value in pairs(self.mShareHeroFashionData or {}) do
    if value and fashionId and value.FashionID and tonumber(value.FashionID) == tonumber(fashionId) then
      return value
    end
  end
  return nil
end

-- Original source @HeroModule.lua, lines 500-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetFirstEnterUsedHeroId]
HeroModule.SetFirstEnterUsedHeroId = function(self, firstHeroId)
  self.Field:SetFirstEnterUsedHeroId(firstHeroId)
end

-- Original source @HeroModule.lua, lines 504-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetFirstEnterUsedHeroId]
HeroModule.GetFirstEnterUsedHeroId = function(self)
  return self.Field:GetFirstEnterUsedHeroId()
end

-- Original source @HeroModule.lua, lines 508-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroRecruitmentPanel]
HeroModule.ShowHeroRecruitmentPanel = function(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroId)
  return HeroLogic.ShowHeroRecruitmentPanel(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroId)
end

-- Original source @HeroModule.lua, lines 513-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetCurShowRecruitmentHeroId]
HeroModule.SetCurShowRecruitmentHeroId = function(self, inHeroId)
  HeroField:SetCurShowRecruitmentHeroId(inHeroId)
end

-- Original source @HeroModule.lua, lines 517-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetCurShowRecruitmentHeroId]
HeroModule.GetCurShowRecruitmentHeroId = function(self)
  return HeroField:GetCurShowRecruitmentHeroId()
end

-- Original source @HeroModule.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroMysticalItemPanel]
HeroModule.ShowHeroMysticalItemPanel = function(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroPropsId)
  return HeroLogic.ShowHeroMysticalItemPanel(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroPropsId)
end

-- Original source @HeroModule.lua, lines 528-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroMysticalItemStorageSavePanel]
HeroModule.ShowHeroMysticalItemStorageSavePanel = function(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroPropsId)
  return HeroLogic.ShowHeroMysticalItemStorageSavePanel(fOnHeroPanelCreateCallback, fOnHeroPanelHideBegin, inHeroPropsId)
end

-- Original source @HeroModule.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:ShowHeroItemVideoPanel]
HeroModule.ShowHeroItemVideoPanel = function(self, fOnHeroItemVideoPanelCreateCallback, itemId, ItemList, isMystical)
  HeroLogic.ShowHeroItemVideoPanel(fOnHeroItemVideoPanelCreateCallback, itemId, ItemList, isMystical)
end

-- Original source @HeroModule.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetHeroCardIDByHeroIdStr]
HeroModule.GetHeroCardIDByHeroIdStr = function(self, heroIdStr)
  return HeroLogic.GetHeroCardIDByHeroIdStr(heroIdStr)
end

-- Original source @HeroModule.lua, lines 548-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetDefaultHeroCardIdByHeroId]
HeroModule.GetDefaultHeroCardIdByHeroId = function(self, heroId)
  return HeroLogic.GetDefaultHeroCardIdByHeroId(heroId)
end

-- Original source @HeroModule.lua, lines 553-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:DoesHeroItemHasVideo]
HeroModule.DoesHeroItemHasVideo = function(self, itemId)
  return HeroLogic.DoesHeroItemHasVideo(itemId)
end

-- Original source @HeroModule.lua, lines 558-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GetCurShowHeroPropsMysticalLotteryId]
HeroModule.GetCurShowHeroPropsMysticalLotteryId = function(self)
  return HeroField:GetCurShowHeroPropsMysticalLotteryId()
end

-- Original source @HeroModule.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:SetCurShowHeroPropsMysticalLotteryId]
HeroModule.SetCurShowHeroPropsMysticalLotteryId = function(self, inLotteryId)
  HeroField:SetCurShowHeroPropsMysticalLotteryId(inLotteryId)
end

-- Original source @HeroModule.lua, lines 572-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:_OnGMResultMessage]
HeroModule.OnGMResultMessage = function(self, inMessage, ...)
  if self.Field:IsGMCommandLocked() then
    if inMessage then
      Module.CommonTips:ShowSimpleTip(inMessage, ...)
    else
      logerror("[HeroModule] OnGMResultMessage: inMessage is nil")
    end
    self.Field:ResetGMCommandLockCount()
  end
end

-- Original source @HeroModule.lua, lines 588-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.HeroModule][string:GMSetHeroCard]
HeroModule.GMSetHeroCard = function(self, cardId)
  self.Field:LockGMCommand()
  local heroCardId = tonumber(cardId)
  if not heroCardId then
    logerror("[HeroModule] GMSetHeroCard: cardId is nil > ", cardId)
    self.Config.Events.evtGMResultMessage:Invoke(self.Config.Loc.GMMissingRequiredParams)
    return
  end
  local bHasCardBound = self.Config.Events.evtOnHeroCardItemSelected and self.Config.Events.evtOnHeroCardItemSelected:HasAnyListener()
  if bHasCardBound then
    loginfo("[HeroModule] GMSetHeroCard:", cardId)
    self.Config.Events.evtOnHeroCardItemSelected:Invoke(heroCardId)
    self.Field:UnlockGMCommand()
  else
    logwarning("[HeroModule] GMSetHeroCard: evtOnHeroCardItemSelected is nil")
    self.Config.Events.evtGMResultMessage:Invoke(self.Config.Loc.GMCommandNotInValidView)
  end
end

return HeroModule
