-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic
-- Debug sources: @CrackedSettlementDisplayLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CrackedSettlementDisplayLogic = {}

-- Original source @CrackedSettlementDisplayLogic.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_PlaySettlementTeamOrMVPCamera].<upvalue:_PlayCharacterWalkAnim>
CrackedSettlementDisplayLogic.PlaySettlementTeamOrMVPCamera = function(character)
  Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetActorHiddenInGame", false)
  Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetCharacterAnimStateMechine", "CrackedSettlement")
  Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetCharacterAnimState", "CrackedSettlementWalk")
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_PlaySettlementTeamOrMVPCamera].<upvalue:_SetCharacterPos>
CrackedSettlementDisplayLogic.PlaySettlementTeamOrMVPCamera__L21_27 = function(isTeam, character, posId)
  if isTeam then
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetSettlementTeamCharacterPosId", posId)
  else
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetSettlementCharacterPosId", posId)
  end
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_PlaySettlementTeamOrMVPCamera].<upvalue:_MPAnimResourceAvailable>
CrackedSettlementDisplayLogic.PlaySettlementTeamOrMVPCamera__L29_35 = function()
  local animResourceAvailable = true
  if (IsBuildRegionGlobal() or IsBuildRegionGA()) and LiteDownloadManager:GetModuleStateByModuleName("MPAnim") ~= 1 then
    animResourceAvailable = false
  end
  return animResourceAvailable
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 37-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_PlaySettlementTeamOrMVPCamera].<upvalue:_NoResHideCharacter>
CrackedSettlementDisplayLogic.PlaySettlementTeamOrMVPCamera__L37_47 = function(isTeam, character)
  if isTeam then
    local rotate = Facade.HallSceneManager:CallCharacterAvatarFunction(character, "GetOriginalRotation")
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetRotation", FRotator(rotate.Pitch, rotate.Yaw - 90, rotate.Roll))
    local location = Facade.HallSceneManager:CallCharacterAvatarFunction(character, "GetOriginalLocation")
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetLocation", FVector(location.X, location.Y, location.Z + 6))
  else
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetActorHiddenInGame", true)
  end
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 49-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_InitialSetUpCharacters].<upvalue:_FashionInfoToFashionID>
CrackedSettlementDisplayLogic.InitialSetUpCharacters = function(fashionInfo)
  local fashionID = 0
  if fashionInfo then
    for _, v in ipairs(fashionInfo) do
      if v.slot == eHeroFashionPosition.FashionSuit then
        fashionID = v.id
        break
      end
    end
  end
  return fashionID
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 63-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_InitialSetUpCharacters].<upvalue:_EquipInfoToMainWeaponDesc>
CrackedSettlementDisplayLogic.InitialSetUpCharacters__L63_73 = function(equipInfo)
  local weaponDesc
  for _, equipinfo in ipairs(equipInfo) do
    if equipinfo.load_props[1] and equipinfo.load_props[1].position == ESlotType.MP_MainWeapon then
      weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(equipinfo.load_props[1])
    end
  end
  return weaponDesc
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:OnSettlementEnd]
CrackedSettlementDisplayLogic.OnSettlementEnd = function(self)
  self.CrackedSettlementEndFlag = true
  loginfo("CrackedSettlementDisplayLogic:_OnSettlementEnd")
  Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "OnSettlementEnd")
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 93-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_LoadLevel]
CrackedSettlementDisplayLogic.LoadLevel = function(self)
  local p = Promise.New()
  local levelName = "SettlementConfig"
  if not IsHD() then
    local world = GetWorld()
    if world and isvalid(world) and UGameplayStatics.GetStreamingLevel(world, "SettlementConfig_Mobile") then
      levelName = "SettlementConfig_Mobile"
    end
  end
  loginfo("CrackedSettlementDisplayLogic:_LoadLevel", levelName)
  Facade.LevelLoadManager:AsyncOperateStreamLevels({levelName}, {}, true, nil, p.fResolve, false, 30)
  return p
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 109-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:StartSequence]
CrackedSettlementDisplayLogic.StartSequence = function(self, OnlyFocusBaseActor, bUseLevelMemoryOpt)
  OnlyFocusBaseActor = setdefault(OnlyFocusBaseActor, 0)
  bUseLevelMemoryOpt = setdefault(bUseLevelMemoryOpt, false)
  loginfo("CrackedSettlementDisplayLogic:StartSequence", OnlyFocusBaseActor)
  self.CrackedSettlementEndFlag = false
  self.AllLevelLoaded = false
  self.PlayTeam = false
  self.PlayMVP = false
  self.CrackedSettlementDisplayCtrl = nil
  self.MVPCharacterList = {}
  self.TeammateCharacterList = {}
  self:_LoadLevel():Then(function(levelList, result)
    loginfo("CrackedSettlementDisplayLogic _LoadLevel finish - result = " .. tostring(result))
    if result == EOperateStreamLevelReason.Success then
      self.AllLevelLoaded = true
    end
    local pPreloadCharsDone = Promise.New()
    local dispCtrl = self:GetCrackedSettlementDisplayCtrl()
    if dispCtrl then
      local evtHandle
      evtHandle = dispCtrl.OnHallSettlementResReadyEvent:Add(CreateCPlusCallBack(function()
        if isvalid(dispCtrl) then
          dispCtrl.OnHallSettlementResReadyEvent:Remove(evtHandle)
        end
        pPreloadCharsDone:Resolve()
      end, Module.Settlement))
    end
    if bUseLevelMemoryOpt then
      Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "PreLoadSettlementLevelSequenceActors")
    else
      Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "DoPreloadSettlement", OnlyFocusBaseActor)
    end
    return pPreloadCharsDone
  end):Then(function()
    loginfo("CrackedSettlementDisplayLogic Preload characters done")
    self:_InitialSetUpCharacters()
  end)
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 162-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_InitialSetUpCharacters]
CrackedSettlementDisplayLogic.InitialSetUpCharacters__L162_221 = function(self)
  loginfo("CrackedSettlementDisplayLogic:_InitialSetUpCharacters")
  if self.CrackedSettlementEndFlag then
    loginfo("CrackedSettlementDisplayLogic:_InitialSetUpCharacters, self.CrackedSettlementEndFlag = true")
    Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "OnSettlementEnd")
    return
  end
  Facade.HallSceneManager:CallSceneCharacterAvatarFunction(self.CrackedSettlementDisplayCtrl, "DestroyPlayerCharacter")
  self.MVPCharacterList = {}
  self.TeammateCharacterList = {}
  self.MVPEquipInfo, self.MVPHeroInfo, self.MVPHeroFashionInfo = Server.SettlementServer:GetTDMSettlementMVPTeamInfo()
  self.TeamEquipInfo, self.TeamHeroInfo, self.TeamHeroFashionInfo = Server.SettlementServer:GetTDMSettlementTeamMemberInfo()

  local function CreateAndInitCharacter(equipInfo, fashionInfo, isTeam, posId)
    local character = self:SpawnCharacterWithSlot((isTeam and 4 or 0) + posId)
    if character then
      character:SetIsSettlementCharacter(true)
      character.HallCharacterSetup:Add(CreateCPlusCallBack(function()
        self:OnHallCharacterSetup(character, posId, isTeam)
      end, Module.Settlement))
    end
    local fashionID = _FashionInfoToFashionID(fashionInfo)
    local weaponDesc = _EquipInfoToMainWeaponDesc(equipInfo)
    local characterList = isTeam and self.TeammateCharacterList or self.MVPCharacterList
    characterList[posId] = {}
    characterList[posId].EquipInfo = equipInfo
    characterList[posId].Character = character
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetAvatar", fashionID)
    Facade.HallSceneManager:CallCharacterAvatarFunction(character, "SetActorHiddenInGame", true)
    if weaponDesc then
      Facade.HallSceneManager:CallCharacterAvatarFunction(character, "EquipWeapon", weaponDesc)
    end
  end

  if self.MVPEquipInfo then
    for i = 1, #self.MVPEquipInfo do
      local equipInfo = self.MVPEquipInfo[i]
      local fashionInfo = self.MVPHeroFashionInfo[i]
      CreateAndInitCharacter(equipInfo, fashionInfo, false, i)
    end
  end
  if self.TeamEquipInfo then
    for i = 1, #self.TeamEquipInfo do
      local equipInfo = self.TeamEquipInfo[i]
      local fashionInfo = self.TeamHeroFashionInfo[i]
      CreateAndInitCharacter(equipInfo, fashionInfo, true, i)
    end
  end
  loginfo("CrackedSettlementDisplayLogic:_InitialSetUpCharacters Invoke Event")
  Server.SettlementServer.Events.evtCameraMovementGetReadyBroadCast:Invoke()
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 223-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:OnHallCharacterSetup]
CrackedSettlementDisplayLogic.OnHallCharacterSetup = function(self, Character, slot, isTeam)
  loginfo("CrackedSettlementDisplayLogic:OnHallCharacterSetup slot = " .. tostring(slot))
  if Character then
    local equipInfo
    local isPlay = false
    if isTeam then
      equipInfo = self.TeamEquipInfo[slot]
      isPlay = self.PlayTeam
    else
      equipInfo = self.MVPEquipInfo[slot]
      isPlay = self.PlayMVP
    end
    local weaponDesc = _EquipInfoToMainWeaponDesc(equipInfo)
    if weaponDesc then
      Facade.HallSceneManager:CallCharacterAvatarFunction(Character, "UnequipWeapon")
      Facade.HallSceneManager:CallCharacterAvatarFunction(Character, "EquipWeapon", weaponDesc)
    end
    if isPlay then
      if IsBuildRegionGlobal() or IsBuildRegionGA() then
        local moduleState = LiteDownloadManager:GetModuleStateByModuleName("MPAnim")
        if moduleState == 1 then
          _SetCharacterPos(isTeam, Character, slot)
          _PlayCharacterWalkAnim(Character)
        else
          _NoResHideCharacter(isTeam, Character)
        end
      else
        _SetCharacterPos(isTeam, Character, slot)
        _PlayCharacterWalkAnim(Character)
      end
    end
  end
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 259-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:_PlaySettlementTeamOrMVPCamera]
CrackedSettlementDisplayLogic.PlaySettlementTeamOrMVPCamera__L259_287 = function(self, isTeam)
  if not self.AllLevelLoaded then
    loginfo("CrackedSettlementDisplayLogic:_PlaySettlementTeamOrMVPCamera Return : SettlementConfig not loaded isTeam=", isTeam)
    return
  end
  loginfo("CrackedSettlementDisplayLogic:_PlaySettlementTeamOrMVPCamera isTeam=", isTeam)
  self.PlayMVP = not isTeam
  self.PlayTeam = isTeam
  Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "OnDisplayCtrlInit")
  Facade.HallSceneManager:CallSceneCtrlFunction(self.CrackedSettlementDisplayCtrl, "PlayLevelSeqActor", isTeam and "SettlementTeam" or "SettlementMVP")
  local charactersList = isTeam and self.TeammateCharacterList or self.MVPCharacterList
  if not charactersList then
    return
  end
  local hasAnimRes = _MPAnimResourceAvailable()
  for i, character in ipairs(charactersList) do
    if hasAnimRes or isTeam then
      _SetCharacterPos(isTeam, character.Character, i)
      _PlayCharacterWalkAnim(character.Character)
    end
    if not hasAnimRes then
      _NoResHideCharacter(isTeam, character.Character)
    end
  end
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:StartPlayCrackedSettlementMVPCamera]
CrackedSettlementDisplayLogic.StartPlayCrackedSettlementMVPCamera = function(self)
  self:_PlaySettlementTeamOrMVPCamera(false)
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:StartPlayCrackedSettlementTeamCamera]
CrackedSettlementDisplayLogic.StartPlayCrackedSettlementTeamCamera = function(self)
  self:_PlaySettlementTeamOrMVPCamera(true)
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:OnHallSettlementSeqEnd]
CrackedSettlementDisplayLogic.OnHallSettlementSeqEnd = function(self)
  Server.SettlementServer.Events.evtStartCameraMovementBroadCast:Invoke(0)
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:SpawnCharacterWithSlot]
CrackedSettlementDisplayLogic.SpawnCharacterWithSlot = function(self, SlotID)
  return Facade.HallSceneManager:CallSceneCharacterCtrlFunction(self.CrackedSettlementDisplayCtrl, "SpawnPlayerCharacterWithSlot", SlotID)
end

-- Original source @CrackedSettlementDisplayLogic.lua, lines 306-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.Logic.CrackedSettlementDisplayLogic][string:GetCrackedSettlementDisplayCtrl]
CrackedSettlementDisplayLogic.GetCrackedSettlementDisplayCtrl = function(self)
  self.CrackedSettlementDisplayCtrl = Facade.HallSceneManager:GetSceneCtrlByStr("Settlement")
  return self.CrackedSettlementDisplayCtrl
end

return CrackedSettlementDisplayLogic
