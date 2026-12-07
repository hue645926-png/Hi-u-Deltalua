-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.HallScene.HallSceneManager
-- Debug sources: @HallSceneManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallSceneManager = {}

-- Original source @HallSceneManager.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallAllTeammateCharacterBySubstage].<upvalue:log>
HallSceneManager.CallAllTeammateCharacterBySubstage = function(...)
  loginfo("[HallSceneManager]:", ...)
end

-- Original source @HallSceneManager.lua, lines 31-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:Ctor]
HallSceneManager.Ctor = function(self)
  self._WeaponCtrlItemId = 0
  self._newOffset = 0
  self._meshName = ""
  self._sceneRootName = ""
  self._offsetType = 0
  self._hallDisplaySubStage = nil
  LuaGlobalEvents.evtStageChangeLeave:AddListener(self.OnSubStageChangeLeave, self)
  LuaGlobalEvents.evtStageChangeEnterBefore:AddListener(self.OnSubStageChangeEnter, self)
  local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
  if HallDisplayCtrlManager and not self._displayCtrlReadyHandle then
    self._displayCtrlReadyHandle = HallDisplayCtrlManager.OnDisplayCtrlReadyEvent:Add(CreateCPlusCallBack(self.OnDisplayCtrlReady, self))
  end
  local LightSystem = UDFMLightCoordinateSubsystem.Get(GetWorld())
  if LightSystem and not self._lightSystemReadyHandle then
    self._lightSystemReadyHandle = LightSystem.OnLightGroupReadyEvent:Add(CreateCPlusCallBack(self.OnLightSystemReady, self))
  end
  if DFMGameNotch:IsFoldDevice() then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
  local HeightFogSystem = UDFHeightFogSubsystem.Get(GetWorld())
  if HeightFogSystem and not self._heightFogSystemReadyHandle then
    self._heightFogSystemReadyHandle = HeightFogSystem.OnHeightFogReadyEvent:Add(CreateCPlusCallBack(self.OnHeightFogSystemReady, self))
  end
end

-- Original source @HallSceneManager.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:Reset]
HallSceneManager.Reset = function(self)
  loginfo("HallSceneManager Reset()")
end

-- Original source @HallSceneManager.lua, lines 75-106.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:Destroy]
HallSceneManager.Destroy = function(self)
  logwarning("HallSceneManager Destroy()")
  LuaGlobalEvents.evtStageChangeLeave:RemoveListener(self.OnSubStageChangeLeave, self)
  LuaGlobalEvents.evtStageChangeEnterBefore:RemoveListener(self.OnSubStageChangeEnter, self)
  local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
  if HallDisplayCtrlManager and self._displayCtrlReadyHandle then
    HallDisplayCtrlManager.OnDisplayCtrlReadyEvent:Remove(self._displayCtrlReadyHandle)
    self._displayCtrlReadyHandle = nil
  end
  local LightSystem = UDFMLightCoordinateSubsystem.Get(GetWorld())
  if LightSystem and self._lightSystemReadyHandle then
    LightSystem.OnLightGroupReadyEvent:Remove(self._lightSystemReadyHandle)
    self._lightSystemReadyHandle = nil
  end
  if HeightFogSystem and self._heightFogSystemReadyHandle then
    HeightFogSystem.OnHeightFogReadyEvent:Remove(self._heightFogSystemReadyHandle)
    self._heightFogSystemReadyHandle = nil
  end
  if DFMGameNotch:IsFoldDevice() and self.statusHandle then
    loginfo("HallSceneManager:remove fold status")
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
end

-- Original source @HallSceneManager.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnGameFlowChangeLeave]
HallSceneManager.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @HallSceneManager.lua, lines 114-134.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnGameFlowChangeEnter]
HallSceneManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.SafeHouse then
    local LightSystem = UDFMLightCoordinateSubsystem.Get(GetWorld())
    if LightSystem then
      if self._lightSystemReadyHandle then
        LightSystem.OnLightGroupReadyEvent:Remove(self._lightSystemReadyHandle)
        self._lightSystemReadyHandle = nil
      end
      self._lightSystemReadyHandle = LightSystem.OnLightGroupReadyEvent:Add(CreateCPlusCallBack(self.OnLightSystemReady, self))
    end
    local HeightFogSystem = UDFHeightFogSubsystem.Get(GetWorld())
    if HeightFogSystem then
      if self._heightFogSystemReadyHandle then
        HeightFogSystem.OnHeightFogReadyEvent:Remove(self._heightFogSystemReadyHandle)
        self._heightFogSystemReadyHandle = nil
      end
      self._heightFogSystemReadyHandle = HeightFogSystem.OnHeightFogReadyEvent:Add(CreateCPlusCallBack(self.OnHeightFogSystemReady, self))
    end
  end
end

-- Original source @HallSceneManager.lua, lines 136-144.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnFoldStatusChanged]
HallSceneManager.OnFoldStatusChanged = function(self, foldState)
  loginfo("HallSceneManager:OnFoldStatusChanged ")
  Timer.DelayCall(0.25, function()
    self:SetBackgroundScaleBySubstage(self._hallDisplaySubStage)
  end)
end

-- Original source @HallSceneManager.lua, lines 147-160.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnDisplayCtrlReady]
HallSceneManager.OnDisplayCtrlReady = function(self, dispalyType)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlByStr(dispalyType)
  local curCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(self._hallDisplaySubStage)
  log("HallSceneManager.OnDisplayCtrlReady DispalyType :" .. "   dispalyType = " .. tostring(self._hallDisplaySubStage))
  if ctrl == curCtrl then
    if self._hallDisplaySubStage == ESubStage.MainFlowLobby then
      LuaGlobalEvents.evtLobbySceneLoaded:Invoke(self._hallDisplaySubStage)
    else
      LuaGlobalEvents.evtSceneLoaded:Invoke(self._hallDisplaySubStage)
    end
  end
end

-- Original source @HallSceneManager.lua, lines 162-176.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnLightSystemReady]
HallSceneManager.OnLightSystemReady = function(self, lightGroupName)
  local cppDisplayTypeStr = SubStaget2DisplayType[self._hallDisplaySubStage]
  if self._hallDisplaySubStage == ESubStage.MainFlowLobby then
    cppDisplayTypeStr = HallLobbyHelperTool.GetLobbySceneDisplay()
  end
  local name = string.format("%s_Main", cppDisplayTypeStr)
  log("OnLightSystemReady: lightGroupName=" .. tostring(lightGroupName) .. " expectedName=" .. tostring(name) .. " match=" .. tostring(lightGroupName == name))
  if lightGroupName == name then
    FogUtil.SetMiniWorldFog(true, name)
    LightUtil.SetMiniWorld(true, name)
    LightUtil.SetSafeHouseHeightFog(false)
  end
end

-- Original source @HallSceneManager.lua, lines 178-193.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnHeightFogSystemReady]
HallSceneManager.OnHeightFogSystemReady = function(self, heightFogName)
  Timer.DelayCall(0, function()
    local cppDisplayTypeStr = SubStaget2DisplayType[self._hallDisplaySubStage]
    if self._hallDisplaySubStage == ESubStage.MainFlowLobby then
      cppDisplayTypeStr = HallLobbyHelperTool.GetLobbySceneDisplay()
    end
    local name = string.format("%s_Main", cppDisplayTypeStr)
    logerror("OnHeightFogSystemReady: heightFogName=" .. tostring(heightFogName) .. " expectedName=" .. tostring(name) .. " match=" .. tostring(heightFogName == name))
    if heightFogName == name then
      FogUtil.SetMiniWorldFog(true, name)
      LightUtil.SetSafeHouseHeightFog(false)
    end
  end)
end

-- Original source @HallSceneManager.lua, lines 196-205.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnSubStageChangeLeave]
HallSceneManager.OnSubStageChangeLeave = function(self, preSubStageType)
  local cppDisplayTypeStr = SubStaget2DisplayType[preSubStageType]
  if preSubStageType == ESubStage.MainFlowLobby then
    cppDisplayTypeStr = HallLobbyHelperTool.GetLobbySceneDisplay()
  end
  if cppDisplayTypeStr then
    local FogName = string.format("%s_Main", cppDisplayTypeStr)
    FogUtil.DeactiveHeightFog(FogName)
  end
end

-- Original source @HallSceneManager.lua, lines 208-213.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:OnSubStageChangeEnter]
HallSceneManager.OnSubStageChangeEnter = function(self, curSubStageType)
  self._hallDisplaySubStage = curSubStageType
  if curSubStageType ~= ESubStage.None then
    self:SetEnvironment(curSubStageType)
  end
end

-- Original source @HallSceneManager.lua, lines 215-239.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetEnvironment]
HallSceneManager.SetEnvironment = function(self, curSubStageType)
  local cppDisplayTypeStr = SubStaget2DisplayType[curSubStageType]
  if curSubStageType == ESubStage.HallMain then
    FogUtil.SetMiniWorldFog(false)
  elseif curSubStageType == ESubStage.MainFlowLobby or curSubStageType == ESubStage.MPModeSelector then
    local display = HallLobbyHelperTool.GetLobbySceneDisplay()
    local name = string.format("%s_Main", display)
    FogUtil.SetMiniWorldFog(true, name)
    LightUtil.SetMiniWorld(true, name)
    LightUtil.SetSafeHouseHeightFog(false)
  elseif curSubStageType == ESubStage.CollectionRoom then
  elseif cppDisplayTypeStr then
    local name = string.format("%s_Main", cppDisplayTypeStr)
    FogUtil.SetMiniWorldFog(true, name)
    LightUtil.SetMiniWorld(true, name)
    LightUtil.SetSafeHouseHeightFog(false)
  end
  self:SetFogTemporalReprojectionState(true)
  self:SetBackgroundScaleBySubstage(curSubStageType)
end

-- Original source @HallSceneManager.lua, lines 241-258.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetBackgroundScaleBySubstage]
HallSceneManager.SetBackgroundScaleBySubstage = function(self, curSubStageType)
  if not IsHD() and (curSubStageType == ESubStage.OperatorItem or curSubStageType == ESubStage.WeaponDisplay or curSubStageType == ESubStage.HallWeaponShow or curSubStageType == ESubStage.HallMall) then
    local meshName = ""
    if curSubStageType == ESubStage.HallWeaponShow or curSubStageType == ESubStage.HallMall then
      meshName = "WeaponShowBG"
    elseif curSubStageType == ESubStage.OperatorItem then
      meshName = "OperatorItemBG"
    elseif curSubStageType == ESubStage.WeaponDisplay then
      meshName = "WeaponDisplayBoardBG"
    end
    self:SetBackgroundScale(meshName)
  end
end

-- Original source @HallSceneManager.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetCurSubStageType]
HallSceneManager.GetCurSubStageType = function(self)
  return self._hallDisplaySubStage
end

-- Original source @HallSceneManager.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetCurSubStageType]
HallSceneManager.SetCurSubStageType = function(self, curSubStageType)
  self._hallDisplaySubStage = curSubStageType
end

-- Original source @HallSceneManager.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetSceneCtrlByStr]
HallSceneManager.GetSceneCtrlByStr = function(self, cppDisplayTypeStr)
  local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
  if HallDisplayCtrlManager then
    return HallDisplayCtrlManager:GetHallDisplayCtrl(cppDisplayTypeStr)
  end
end

-- Original source @HallSceneManager.lua, lines 276-296.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetSceneCtrlBySubStage]
HallSceneManager.GetSceneCtrlBySubStage = function(self, curSubStageType)
  if curSubStageType == ESubStage.HallMain then
    local displayCtrl = AHallMainDisplayCtrl.Get(GetGameInstance())
    return displayCtrl
  end
  if curSubStageType == ESubStage.MainFlowLobby or curSubStageType == ESubStage.MPModeSelector then
    return HallLobbyHelperTool.GetLobbyCtrl()
  end
  local cppDisplayTypeStr = SubStaget2DisplayType[curSubStageType]
  if cppDisplayTypeStr then
    local HallDisplayCtrl = self:GetSceneCtrlByStr(cppDisplayTypeStr)
    if HallDisplayCtrl then
      return HallDisplayCtrl
    else
      log("HallSceneManager.GetSceneCtrlBySubStage HallDisplayCtrl is nil " .. "   substage = " .. tostring(curSubStageType))
    end
  else
    log("HallSceneManager.GetSceneCtrlBySubStage cppDisplayTypeStr is nil ,cppDisplayTypeStr: nil" .. tostring(curSubStageType))
  end
  return nil
end

-- Original source @HallSceneManager.lua, lines 299-306.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:FoceCallSceneCtrlFunctionBySubstage]
HallSceneManager.FoceCallSceneCtrlFunctionBySubstage = function(self, curSubStageType, funcName, ...)
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not sceneCtrl then
    logwarning("[HallSceneManager] FoceCallSceneCtrlFunctionBySubstage: sceneCtrl is nil for subStage:", curSubStageType)
    return nil
  end
  return self:CallSceneCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 309-316.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCtrlFunctionBySubstage]
HallSceneManager.CallSceneCtrlFunctionBySubstage = function(self, curSubStageType, funcName, ...)
  if not self:_IsSceneCtrlActive(curSubStageType) then
    log("[HallSceneManager] sceneCtrl is not active")
    return
  end
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  return self:CallSceneCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 319-336.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCtrlFunction]
HallSceneManager.CallSceneCtrlFunction = function(self, sceneCtrl, funcName, ...)
  if not sceneCtrl then
    return
  end
  if not isvalid(sceneCtrl) then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  loginfo("HallSceneManager.CallSceneCtrlFunction CallFunc", funcName, ...)
  local func = sceneCtrl[funcName]
  if func then
    return func(sceneCtrl, ...)
  end
end

-- Original source @HallSceneManager.lua, lines 338-341.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallHallLobbyCtrlFunctionByGameFlow]
HallSceneManager.CallHallLobbyCtrlFunctionByGameFlow = function(self, GameFlow, funcName, ...)
  local sceneCtrl = HallLobbyHelperTool.GetLobbyCtrlByGameFlow(GameFlow)
  self:CallSceneCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 344-351.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCharacterCtrlFunctionBySubstage]
HallSceneManager.CallSceneCharacterCtrlFunctionBySubstage = function(self, curSubStageType, funcName, ...)
  if not self:_IsSceneCtrlActive(curSubStageType) then
    log("[HallSceneManager] sceneCtrl is not active")
    return
  end
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  return self:CallSceneCharacterCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 353-357.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:_IsSceneCtrlActive]
HallSceneManager.IsSceneCtrlActive = function(self, targetSubStage)
  local target = self:GetSceneCtrlBySubStage(targetSubStage)
  local current = self:GetSceneCtrlBySubStage(self._hallDisplaySubStage)
  return target and current and target == current
end

-- Original source @HallSceneManager.lua, lines 361-382.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCharacterCtrlFunction]
HallSceneManager.CallSceneCharacterCtrlFunction = function(self, sceneCtrl, funcName, ...)
  if not sceneCtrl then
    return
  end
  if not isvalid(sceneCtrl) then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  local characterCtrl = sceneCtrl.CharacterCtrlComponent
  if not ULuautils.IsObjValid(characterCtrl) then
    return
  end
  loginfo("HallSceneManager.CallSceneCharacterCtrlFunction CallFunc", funcName, ...)
  local func = characterCtrl[funcName]
  if func then
    return func(characterCtrl, ...)
  end
end

-- Original source @HallSceneManager.lua, lines 385-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCharacterAvatarFunctionBySubstage]
HallSceneManager.CallSceneCharacterAvatarFunctionBySubstage = function(self, curSubStageType, funcName, ...)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:CallSceneCharacterAvatarFunctionBySubstage substage is not match")
    return
  end
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  return self:CallSceneCharacterAvatarFunction(sceneCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 394-401.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetSceneCharacterAvatarBySubstage]
HallSceneManager.GetSceneCharacterAvatarBySubstage = function(self, curSubStageType)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:GetSceneCharacterAvatarBySubstage substage is not match")
    return
  end
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  return self:GetSceneCharacterAvatar(sceneCtrl)
end

-- Original source @HallSceneManager.lua, lines 403-427.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetSceneCharacterAvatar]
HallSceneManager.GetSceneCharacterAvatar = function(self, sceneCtrl)
  if not sceneCtrl then
    return
  end
  if not isvalid(sceneCtrl) then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  local characterCtrl = sceneCtrl.CharacterCtrlComponent
  if not ULuautils.IsObjValid(characterCtrl) then
    return
  end
  local character = characterCtrl:GetPlayerCharacter()
  if not character then
    return
  end
  if not ULuautils.IsObjValid(character) then
    return
  end
  return character
end

-- Original source @HallSceneManager.lua, lines 430-457.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneCharacterAvatarFunction]
HallSceneManager.CallSceneCharacterAvatarFunction = function(self, sceneCtrl, funcName, ...)
  if not sceneCtrl then
    return
  end
  if not isvalid(sceneCtrl) then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  local characterCtrl = sceneCtrl.CharacterCtrlComponent
  if not ULuautils.IsObjValid(characterCtrl) then
    return
  end
  local character = characterCtrl:GetPlayerCharacter()
  if not ULuautils.IsObjValid(character) then
    return
  end
  loginfo("HallSceneManager.CallSceneCharacterAvatarFunction CallFunc", funcName, ...)
  if character then
    local func = character[funcName]
    if func then
      return func(character, ...)
    end
  end
end

-- Original source @HallSceneManager.lua, lines 460-481.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallSceneLightCtrlFunction]
HallSceneManager.CallSceneLightCtrlFunction = function(self, sceneCtrl, funcName, ...)
  if not sceneCtrl then
    return
  end
  if not isvalid(sceneCtrl) then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  local lightCtrl = sceneCtrl.LightCtrlComponent
  if not ULuautils.IsObjValid(lightCtrl) then
    return
  end
  loginfo("HallSceneManager.CallSceneLightCtrlFunction CallFunc", funcName, ...)
  local func = lightCtrl[funcName]
  if func then
    return func(lightCtrl, ...)
  end
end

-- Original source @HallSceneManager.lua, lines 483-494.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:GetSceneCtrlParamBySubStage]
HallSceneManager.GetSceneCtrlParamBySubStage = function(self, curSubStageType, paramName)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] Facade.HallSceneManager:GetSceneCtrlParamBySubStage substage is not match")
    return
  end
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return
  end
  local param = displayCtrl[paramName]
  return param
end

-- Original source @HallSceneManager.lua, lines 498-517.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:TryGetSceneCameraMovedDone]
HallSceneManager.TryGetSceneCameraMovedDone = function(self, curSubStageType)
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return nil
  end
  if not ULuautils.IsObjValid(displayCtrl) then
    return nil
  end
  loginfo("HallSceneManager.TryListenHallCameraMovedDone add to delegate")
  local cameraCtrl = displayCtrl.CameraCtrlComponent
  if not ULuautils.IsObjValid(cameraCtrl) then
    return nil
  end
  local delegate = cameraCtrl.HallCameraMovedDone
  return delegate
end

-- Original source @HallSceneManager.lua, lines 520-527.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallCharacterAvatarFunctionUseSlotBySubstage]
HallSceneManager.CallCharacterAvatarFunctionUseSlotBySubstage = function(self, curSubStageType, slot, funcName, ...)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:CallCharacterAvatarFunctionUseSlotBySubstage substage is not match")
    return
  end
  local sceneCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  return self:CallCharacterAvatarFunctionBySlot(sceneCtrl, slot, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 531-549.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallCharacterAvatarFunctionBySlot]
HallSceneManager.CallCharacterAvatarFunctionBySlot = function(self, sceneCtrl, slot, funcName, ...)
  if not sceneCtrl then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  if slot then
    local character = sceneCtrl.CharacterCtrlComponent:GetTeammateCharacter(slot)
    if character then
      local func = character[funcName]
      if func then
        return func(character, ...)
      end
    end
  else
    logerror("HallSceneManager.CallCharacterAvatarFunctionBySlot slot is nil")
  end
end

-- Original source @HallSceneManager.lua, lines 552-567.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallCharacterAvatarFunction]
HallSceneManager.CallCharacterAvatarFunction = function(self, Character, funcName, ...)
  if Character then
    if not ULuautils.IsObjValid(Character) then
      loginfo("HallSceneManager:CallCharacterAvatarFunction, no Character")
      return
    end
    loginfo("HallSceneManager:CallCharacterAvatarFunction, funcName:" .. funcName)
    local func = Character[funcName]
    if func then
      return func(Character, ...)
    else
      loginfo("HallSceneManager:CallCharacterAvatarFunction, funcName is nil")
    end
  end
end

-- Original source @HallSceneManager.lua, lines 570-580.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallAllTeammateCharacterBySubstage]
HallSceneManager.CallAllTeammateCharacterBySubstage__L570_580 = function(self, curSubStageType, funcName, ...)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:CallAllTeammateCharacterBySubstage substage is not match")
    return
  end
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return
  end
  return self:CallAllTeammateCharacter(displayCtrl, funcName, ...)
end

-- Original source @HallSceneManager.lua, lines 582-592.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:CallAllTeammateCharacter]
HallSceneManager.CallAllTeammateCharacter = function(self, sceneCtrl, funcName, ...)
  local result = {}
  for slot = 1, Server.TeamServer.MAX_TEAMMATE_NUM do
    if slot then
      result[slot] = self:CallCharacterAvatarFunctionBySlot(sceneCtrl, slot, funcName, ...)
    else
      logerror("HallSceneManager.CallAllTeammateCharacter slot is nil")
    end
  end
  return result
end

-- Original source @HallSceneManager.lua, lines 594-604.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsInteractEnabledBuSubstage]
HallSceneManager.SetIsInteractEnabledBuSubstage = function(self, curSubStageType, bEnabled)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:SetIsInteractEnabledBuSubstage substage is not match")
    return
  end
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return
  end
  self:SetIsInteractEnabled(displayCtrl, bEnabled)
end

-- Original source @HallSceneManager.lua, lines 606-614.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsInteractEnabled]
HallSceneManager.SetIsInteractEnabled = function(self, sceneCtrl, bEnabled)
  if not sceneCtrl then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  sceneCtrl.bIsInteractEnabled = bEnabled
end

-- Original source @HallSceneManager.lua, lines 616-626.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsCharacterRotatableBySubstage]
HallSceneManager.SetIsCharacterRotatableBySubstage = function(self, curSubStageType, bCanRotate)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:SetIsCharacterRotatableBySubstage substage is not match")
    return
  end
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return
  end
  self:SetIsCharacterRotatable(displayCtrl, bCanRotate)
end

-- Original source @HallSceneManager.lua, lines 628-636.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsCharacterRotatable]
HallSceneManager.SetIsCharacterRotatable = function(self, sceneCtrl, bCanRotate)
  if not sceneCtrl then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  sceneCtrl.bCanRotate = bCanRotate
end

-- Original source @HallSceneManager.lua, lines 638-648.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsCharacterScaleableBySubstage]
HallSceneManager.SetIsCharacterScaleableBySubstage = function(self, curSubStageType, bCanScale)
  if self._hallDisplaySubStage ~= curSubStageType then
    log("[HallSceneManager] HallSceneManager:SetIsCharacterScaleableBySubstage substage is not match")
    return
  end
  local displayCtrl = self:GetSceneCtrlBySubStage(curSubStageType)
  if not displayCtrl then
    return
  end
  self:SetIsCharacterScaleable(displayCtrl, bCanScale)
end

-- Original source @HallSceneManager.lua, lines 650-658.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetIsCharacterScaleable]
HallSceneManager.SetIsCharacterScaleable = function(self, sceneCtrl, bCanScale)
  if not sceneCtrl then
    return
  end
  if not ULuautils.IsObjValid(sceneCtrl) then
    return
  end
  sceneCtrl.bCanScale = bCanScale
end

-- Original source @HallSceneManager.lua, lines 666-668.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroundAssetBySwitchTexture]
HallSceneManager.SetSceneBackgroundAssetBySwitchTexture = function(self, InMatIndex, InName, InParamName, InValue)
  UHallSceneBGManager.Get(GetWorld()):SwitchBGMatTextureParam(InMatIndex, InName, InParamName, InValue)
end

-- Original source @HallSceneManager.lua, lines 675-678.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroundAssetBySwitchTextureByPath]
HallSceneManager.SetSceneBackgroundAssetBySwitchTextureByPath = function(self, InMatIndex, InName, InParamName, InValue, InDefaultTex)
  InDefaultTex = setdefault(InDefaultTex, FSoftObjectPath())
  return UHallSceneBGManager.Get(GetWorld()):SwitchBGMatTextureParamByPath(InMatIndex, InName, InParamName, InValue, InDefaultTex)
end

-- Original source @HallSceneManager.lua, lines 683-685.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroundDynamicMaterialInstance]
HallSceneManager.SetSceneBackgroundDynamicMaterialInstance = function(self, InMatIndex, InName, InValue)
  UHallSceneBGManager.Get(GetWorld()):SwitchBackgroundMat(InMatIndex, InName, InValue)
end

-- Original source @HallSceneManager.lua, lines 691-693.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroundDynamicMaterialInstanceByPath]
HallSceneManager.SetSceneBackgroundDynamicMaterialInstanceByPath = function(self, InMatIndex, InName, InMatPath)
  UHallSceneBGManager.Get(GetWorld()):SwitchBackgroundMatByPath(InMatIndex, InName, InMatPath)
end

-- Original source @HallSceneManager.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroundMatByPathNoUnloadLast]
HallSceneManager.SetSceneBackgroundMatByPathNoUnloadLast = function(self, InMatIndex, InName, InMatPath)
  UHallSceneBGManager.Get(GetWorld()):SwitchBackgroundMatByPathNoUnloadLast(InMatIndex, InName, InMatPath)
end

-- Original source @HallSceneManager.lua, lines 707-709.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroudAssetBySwitchScalarParam]
HallSceneManager.SetSceneBackgroudAssetBySwitchScalarParam = function(self, InMatIndex, InName, InParamName, InValue)
  UHallSceneBGManager.Get(GetWorld()):SwitchBGMatScalarParam(InMatIndex, InName, InParamName, InValue)
end

-- Original source @HallSceneManager.lua, lines 716-718.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetSceneBackgroudAssetBySwitchVectorParam]
HallSceneManager.SetSceneBackgroudAssetBySwitchVectorParam = function(self, InMatIndex, InName, InParamName, InValue)
  UHallSceneBGManager.Get(GetWorld()):SwitchBGMatVectorParam(InMatIndex, InName, InParamName, InValue)
end

-- Original source @HallSceneManager.lua, lines 721-805.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:TrySetBackgroundImageById]
HallSceneManager.TrySetBackgroundImageById = function(self, itemId, isBundle, meshName)
  if not isBundle then
    local mallgiftDataTable = Facade.TableManager:GetTable("StoreMallGiftConfig")
    local findIndex
    for key, value in mallgiftDataTable:LessGCPairs() do
      findIndex = string.find(value.Items, tostring(itemId))
      if findIndex then
        itemId = value.GoodsId
        isBundle = true
        break
      end
    end
    if findIndex == nil then
      local bundleDataTable = Facade.TableManager:GetTable("StoreHotRecommendation")
      for key, value in bundleDataTable:LessGCPairs() do
        findIndex = string.find(value.BundleItem, tostring(itemId))
        if findIndex then
          itemId = value.TabId
          isBundle = true
          break
        end
      end
    end
    if findIndex == nil then
      local alphaCardBundleDataTable = Facade.TableManager:GetTable("AlphaCardBundle")
      for key, value in alphaCardBundleDataTable:LessGCPairs() do
        findIndex = string.find(value.BundleItem, tostring(itemId))
        if findIndex then
          itemId = value.TabId
          isBundle = true
          break
        end
      end
    end
  end
  local ThemeBackgroundData = Facade.TableManager:GetTable("ThemeBackgroundData")
  isBundle = setdefault(isBundle, true)
  meshName = setdefault(meshName, "WeaponShowBG")
  if tonumber(itemId) == 1 or tonumber(itemId) == 0 then
    loginfo("[echewzhu]TrySetBackgroundImageById: itemId invalid Set default Background")
    return Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, meshName, "Texture", ThemeBackgroundData[tostring(1)].SceneBGPath)
  end
  local Path = FSoftObjectPath()
  local isDefaultBG = true
  if ThemeBackgroundData then
    for _, data in pairs(ThemeBackgroundData) do
      if data then
        if isBundle then
          if data.BundleThemeId and data.BundleThemeId == tonumber(itemId) then
            loginfo("[echewzhu]TrySetBackgroundImageById: Set Background, meshName = ", meshName, "ItemId = ", itemId)
            if data.SceneBGPath == FSoftObjectPath() then
              Path = ThemeBackgroundData[tostring(1)].SceneBGPath
            else
              Path = data.SceneBGPath
            end
            return Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, meshName, "Texture", Path, ThemeBackgroundData[tostring(1)].SceneBGPath)
          end
        elseif data.CollectionWeaponIds then
          for index, value in ipairs(data.CollectionWeaponIds) do
            if value == tonumber(itemId) then
              isDefaultBG = false
              loginfo("[echewzhu]TrySetBackgroundImageById: Set Background, meshName = ", meshName, "ItemId = ", itemId)
              return Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, meshName, "Texture", data.SceneBGPath, ThemeBackgroundData[tostring(1)].SceneBGPath)
            end
          end
        end
      end
    end
    if isDefaultBG then
      loginfo("[echewzhu]TrySetBackgroundImageById: Set default Background")
      return Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, meshName, "Texture", ThemeBackgroundData[tostring(1)].SceneBGPath)
    end
  else
    logwarning("[echewzhu]ThemeBackgroundData is nil, itemId = ", itemId)
    return false
  end
end

-- Original source @HallSceneManager.lua, lines 808-818.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetWatchBackgroundImage]
HallSceneManager.SetWatchBackgroundImage = function(self, itemId)
  local DFWatchData = Facade.TableManager:GetTable("HeroDFWatchData")
  if DFWatchData then
    local WatchData = DFWatchData[tostring(itemId)]
    if WatchData then
      Facade.HallSceneManager:SetSceneBackgroundAssetBySwitchTextureByPath(0, "WeaponShowBG", "Texture", WatchData.DFWatchBgImage)
    else
      logwarning("[echewzhu]WatchData is nil, itemId = ", itemId)
    end
  end
end

-- Original source @HallSceneManager.lua, lines 823-833.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetHighLevelBackgroundImage]
HallSceneManager.SetHighLevelBackgroundImage = function(self, bgId, bgActorName)
  local HighLevelBGData = Facade.TableManager:GetTable("HighLevelBackgroundData")
  if HighLevelBGData then
    local HighLevelBGData = HighLevelBGData[tostring(bgId)]
    if HighLevelBGData then
      Facade.HallSceneManager:SetSceneBackgroundMatByPathNoUnloadLast(0, bgActorName, HighLevelBGData.SceneBGPath)
    else
      logwarning("[echewzhu]HighLevelBGData is nil, bgId = ", bgId)
    end
  end
end

-- Original source @HallSceneManager.lua, lines 842-864.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetDisplayBackground]
HallSceneManager.SetDisplayBackground = function(self, itemId, isBundle, meshName)
  meshName = setdefault(meshName, "WeaponShowBG")
  if self._meshName ~= meshName then
    self._WeaponCtrlItemId = 111
    self._meshName = meshName
    loginfo("[echewzhu]SetDisplayBackground: self._meshName = meshName, reset self._WeaponCtrlItemId")
  end
  if self._WeaponCtrlItemId == itemId then
    loginfo("[echewzhu]SetDisplayBackground: same item id, just return, itemid = ", self._WeaponCtrlItemId)
    return
  end
  local bSusccess = self:TrySetBackgroundImageById(itemId, isBundle, meshName)
  if bSusccess then
    self._WeaponCtrlItemId = itemId
  else
    loginfo("[echewzhu]SetDisplayBackground: set background failed, set default background, itemid = ", itemId)
    self._WeaponCtrlItemId = 111
  end
end

-- Original source @HallSceneManager.lua, lines 867-923.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetBackgroundScale]
HallSceneManager.SetBackgroundScale = function(self, meshName)
  local curHallDisplaySubStage = Facade.HallSceneManager:GetCurSubStageType()
  local sceneCtrl = self:GetSceneCtrlBySubStage(curHallDisplaySubStage)
  if sceneCtrl then
    if sceneCtrl.VideoMeshName then
      sceneCtrl.VideoMeshName = meshName
    end
    self:CallSceneCtrlFunction(sceneCtrl, "FitMeshToCamera")
  end
end

-- Original source @HallSceneManager.lua, lines 929-947.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetRootActorOffset]
HallSceneManager.SetRootActorOffset = function(self, meshName, offset, offsetType)
  self._newOffset = offset
  self._sceneRootName = meshName
  self._offsetType = offsetType
  local rootActor = UHallSceneBGManager.Get(GetWorld()):GetRegisteredSceneActor(meshName)
  local newOffset = FVector(0, 0, 0)
  if offsetType == EOffsetType.XOffset then
    newOffset = FVector(offset, 0, 0)
  elseif offsetType == EOffsetType.YOffset then
    newOffset = FVector(0, offset, 0)
  elseif offsetType == EOffsetType.ZOffset then
    newOffset = FVector(0, 0, offset)
  end
  local hitRes = FHitResult()
  if rootActor then
    local position = rootActor:K2_GetActorLocation()
    rootActor:K2_SetActorRelativeLocation(newOffset + position, false, hitRes, false)
  end
end

-- Original source @HallSceneManager.lua, lines 950-958.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:ResetRootActorOffset]
HallSceneManager.ResetRootActorOffset = function(self)
  if not (self._newOffset and self._sceneRootName) or not self._offsetType then
    return
  end
  if self._newOffset ~= 0 then
    self:SetRootActorOffset(self._sceneRootName, -self._newOffset, self._offsetType)
    self._newOffset = 0
  end
end

-- Original source @HallSceneManager.lua, lines 960-963.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetEmptyCamera]
HallSceneManager.SetEmptyCamera = function(self)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.None, "SetDisplayType", "Main")
end

-- Original source @HallSceneManager.lua, lines 965-971.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.HallScene.HallSceneManager][string:SetFogTemporalReprojectionState]
HallSceneManager.SetFogTemporalReprojectionState = function(self, state)
  if state then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VolumetricFog.TemporalReprojection 1", nil)
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VolumetricFog.TemporalReprojection 0", nil)
  end
end

return HallSceneManager
