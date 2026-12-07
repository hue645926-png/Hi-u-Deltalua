-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>
-- Debug sources: @ASafeHouseBuildingProxyWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ASafeHouseBuildingProxy_truncated = {}

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 8-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:InitBuilding].<upvalue:GetFullBPPath>
ASafeHouseBuildingProxy_truncated.InitBuilding = function(bp, buildingId)
  if isvalid(bp) and bp ~= "" then
    if buildingId == 1001 then
      return "/Game/BluePrints/Interact/Safehouse_V2/Safehouse_Core/" .. bp .. "." .. bp .. "_C"
    elseif buildingId == 1016 then
      return "/Game/BluePrints/Interact/Safehouse_V2/Safehouse_Board/" .. bp .. "." .. bp .. "_C"
    else
      return "/Game/BluePrints/Interact/Safehouse_V2/" .. bp .. "." .. bp .. "_C"
    end
  end
  return bp
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Ctor]
ASafeHouseBuildingProxy_truncated.Ctor = function(self, cppIns)
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 25-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Imp_ReceiveBeginPlay]
ASafeHouseBuildingProxy_truncated.Imp_ReceiveBeginPlay = function(self)
  self._bIsAvailable = true
  if IsStandalone() then
    InitInGameDebugBusiness()
  end
  self:InitBuilding()
  if not IsStandalone() then
    self:AddLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteFirstGetInfoSuccess, self._OnDeviceLoaded, self)
    self:AddLuaEvent(Module.BlackSite.Config.Events.evtDeviceUpgradeSuccess, self._OnDeviceUpgrade, self)
    self:AddLuaEvent(Module.BlackSite.Config.Events.evtBlackSiteDeviceStartUpgrade, self._OnDeviceBeginUpgrade, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.UpdateInfo, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.UpdateInfo, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.UpdateInfo, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.UpdateInfo, self)
    self:AddLuaEvent(Server.AuctionServer.Events.evtBuyGoodSucceed, self.UpdateInfo, self)
    self:AddLuaEvent(Server.AuctionServer.Events.evtBatchBuyGoodPromiseAllProcess, self.UpdateInfo, self)
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.UpdateInfo, self)
    self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self.UpdateInfo, self)
    self:AddLuaEvent(Module.BlackSite.Config.Events.evtBlackSiteCultureChangedFinish, self._OnDeviceCultureChange, self)
  end
  Module.IrisSafeHouse.Field:AddBuilding(self.BuildingID, self)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Imp_ReceiveEndPlay]
ASafeHouseBuildingProxy_truncated.Imp_ReceiveEndPlay = function(self)
  self._bIsAvailable = false
  if not IsStandalone() then
    self:RemoveAllLuaEvent()
  end
  Module.IrisSafeHouse.Field:RemoveBuilding(self.BuildingID, self)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Imp_GetCameraFocusOffset]
ASafeHouseBuildingProxy_truncated.Imp_GetCameraFocusOffset = function(self)
  return FVector(50, 30, 0)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:_OnDeviceBeginUpgrade]
ASafeHouseBuildingProxy_truncated.OnDeviceBeginUpgrade = function(self, deviceID)
  if self.BuildingID == deviceID then
    self:UpdateInfo()
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:_OnDeviceLoaded]
ASafeHouseBuildingProxy_truncated.OnDeviceLoaded = function(self)
  logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper OnDeviceLoaded deviceId=" .. tostring(self.BuildingID))
  self:InitBuilding()
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 85-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:_OnDeviceUpgrade]
ASafeHouseBuildingProxy_truncated.OnDeviceUpgrade = function(self, deviceID)
  if self.BuildingID == deviceID then
    Timer.DelayCall(0.1, function()
      self:InitBuilding()
    end, self)
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 93-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:InitBuilding]
ASafeHouseBuildingProxy_truncated.InitBuilding__L93_160 = function(self)
  if not self:IsValidActor() then
    return
  end
  if self.BuildingID == 1019 and not IsBuildRegionCN() then
    return
  end
  local buildingLevel = 1
  local newBuildingBP = GetFullBPPath("BP_Safehouse_CommonNoMesh")
  local newDeviceData = Module.BlackSite:GetDeviceData(self.BuildingID)
  logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper InitBuilding deviceId=" .. tostring(self.BuildingID) .. " newDeviceData is valid=" .. tostring(isvalid(newDeviceData)))
  if isvalid(newDeviceData) then
    self._deviceData = newDeviceData
    buildingLevel = math.max(self._deviceData:GetLevel(), 1)
  end
  if not IsStandalone() then
    if self.bMeshVisible == true then
      local deviceUpgradeData = Module.BlackSite:GetDeviceUpgradeDataRow(self.BuildingID, math.max(buildingLevel, 1))
      if deviceUpgradeData ~= nil and deviceUpgradeData.BuildingBP ~= "" then
        newBuildingBP = GetFullBPPath(deviceUpgradeData.BuildingBP, self.BuildingID)
        if not newBuildingBP then
          logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper BuildingBP Not Exists in server table buildingID=" .. tostring(self.BuildingID) .. " Level=" .. tostring(deviceUpgradeData.Level))
        end
      end
    end
  elseif self.bMeshVisible == true then
    local UpgradeTable = Facade.TableManager:GetTable("SafeHouse/SafeHouseUpgrade")
    if UpgradeTable ~= nil then
      for _, deviceUpgradeData in pairs(UpgradeTable) do
        if deviceUpgradeData.DeviceId == self.BuildingID and deviceUpgradeData.Level == 1 and deviceUpgradeData.BuildingBP ~= "" then
          newBuildingBP = GetFullBPPath(deviceUpgradeData.BuildingBP, self.BuildingID)
          if not newBuildingBP then
            logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper BuildingBP Not Exists in local table buildingID=" .. tostring(self.BuildingID) .. " Level=" .. tostring(value.Level))
          end
          break
        end
      end
    end
  end
  if isvalid(self._deviceData) and isvalid(newBuildingBP) then
    logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper InitBuilding device and BP valid buildingID=" .. tostring(self.BuildingID))
    Facade.ResourceManager:AsyncLoadResource(nil, newBuildingBP, function(mapUrl2ResIns)
      if not self:IsValidActor() then
        logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper InitBuilding resource loaded but actor is invalid buildingID=" .. tostring(self.BuildingID))
        return
      end
      local bpClass = mapUrl2ResIns[newBuildingBP]
      logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper InitBuilding buildingID=" .. tostring(self.BuildingID) .. " bpClass is valid=" .. tostring(isvalid(bpClass)))
      if bpClass then
        self:SwitchBuilding(bpClass, buildingLevel)
      end
      local deviceType = self._deviceData:GetType()
      self._bOnlyUpgrade = deviceType == 1
      self._bCannotUpgrade = deviceType == 2
      Timer.DelayCall(0.1, function()
        if isvalid(self.BuildingIns) then
          local widgetComponent = UE.GameplayBlueprintHelper.FindComponentByClass(self.BuildingIns, UE.WidgetComponent)
          if isvalid(widgetComponent) then
            widgetComponent:SetTickWhenOffscreen(false)
          end
        end
        self:UpdateInfo()
      end, self)
    end)
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 162-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:StartCountDown]
ASafeHouseBuildingProxy_truncated.StartCountDown = function(self)
  local deviceData = Module.BlackSite:GetDeviceData(self.BuildingID)
  if deviceData:CheckIsUpgrading() then
    self:StartPlayUpgradeParticle()
    self:SetCountDownVisible(true)
    self:SetCountDownText(TimeUtil.GetServerRemainTimeFormatHHMMSSString(deviceData:GetUpgradeEndTime()))
    self._timer = Timer:NewIns(1, 0)
    self._timer:AddListener(self._CountDownTick, self)
    self._timer:Start()
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 174-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:StopCountDown]
ASafeHouseBuildingProxy_truncated.StopCountDown = function(self)
  self:StopPlayUpgradeParticle()
  self:SetCountDownVisible(false)
  if self._timer then
    self._timer:Stop()
    self._timer = nil
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 183-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:_CountDownTick]
ASafeHouseBuildingProxy_truncated.CountDownTick = function(self)
  local deviceData = Module.BlackSite:GetDeviceData(self.BuildingID)
  if deviceData:CheckIsUpgrading() then
    self:StartPlayUpgradeParticle()
    self:SetCountDownVisible(true)
    self:SetCountDownText(TimeUtil.GetServerRemainTimeFormatHHMMSSString(deviceData:GetUpgradeEndTime()))
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 193-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:StartInteract]
ASafeHouseBuildingProxy_truncated.StartInteract = function(self)
  if not self:IsValidActor() then
    return
  end
  if self._bIsAvailable == false then
    return
  end
  LogAnalysisTool.SetBlackSiteEfficientAction(false)
  local unlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleSafehouse)
  if not unlockInfo.bIsUnlocked then
    return
  end
  if self.BuildingID == 1021 then
    LogAnalysisTool.AddBlackSiteDeviceInteraction(100002)
  else
    LogAnalysisTool.AddBlackSiteDeviceInteraction(self.BuildingID)
  end
  if self.BuildingID == 1019 then
    if not Server.MossServer:CheckIsOnOpen() then
      unlockInfo = {
        bIsUnlocked = false,
        unlocktips = Module.IrisSafeHouse.Config.Loc.Locked
      }
    end
  elseif self.BuildingID == 1017 then
    unlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleAuctionBuy)
  else
    unlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(self._bOnlyUpgrade and SwitchModuleID.ModuleSafehouseUpgrade or SwitchModuleID.ModuleSafehouseProduce)
  end
  if not unlockInfo.bIsUnlocked then
    Module.CommonTips:ShowSimpleTip(unlockInfo.unlocktips)
    return
  end
  if self._bOnlyUpgrade then
    self:_UpgradeProcess()
  elseif IsStandalone() then
    Module.BlackSite:Jump(self.BuildingID)
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1013 then
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SOLDefault()
    Module.Gunsmith:OpenInspectorMainUI(uiParam)
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1010 then
    Module.Inventory:ShowMainPanel()
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1014 then
    Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.BackActionToSafeHouseHUD)
    Module.IrisSafeHouse:Leave3DSafeHouse(true)
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1017 then
    Module.Auction:ShowMainPanel()
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1019 then
    Module.Moss:ShowMoss()
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  elseif self.BuildingID == 1021 then
    local deviceData = Module.BlackSite:GetDeviceData(self.BuildingID)
    if Module.BlackSite:CheckDeviceIsOpenByID(self.BuildingID) and deviceData and deviceData:GetLevel() > 0 then
      Module.CollectionRoom:EnterCollectionRoom(ECollectionRoomEnterFrom.Interactor)
      LogAnalysisTool.SetBlackSiteEfficientAction(true)
      LogAnalysisTool.SetBlackSiteEfficient(true)
      LogAnalysisTool.DoSendBlackSiteInteractionLog()
    else
      Module.BlackSite:Jump(self.BuildingID, nil, nil, function(res)
        if res then
          LogAnalysisTool.SetBlackSiteEfficientAction(true)
          LogAnalysisTool.SetBlackSiteEfficient(true)
          LogAnalysisTool.DoSendBlackSiteInteractionLog()
        end
      end)
    end
  else
    Module.BlackSite:Jump(self.BuildingID, nil, nil, function(res)
      if res then
        LogAnalysisTool.SetBlackSiteEfficientAction(true)
        LogAnalysisTool.SetBlackSiteEfficient(true)
        LogAnalysisTool.DoSendBlackSiteInteractionLog()
      end
    end)
  end
  LogAnalysisTool.SetIsBlackSite3DInteraction(true)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 311-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:_UpgradeProcess]
ASafeHouseBuildingProxy_truncated.UpgradeProcess = function(self)
  if IsStandalone() then
    Module.BlackSite:Jump(self.BuildingID, true)
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  else
    Module.BlackSite:Jump(self.BuildingID, true, nil, function(res)
      if res then
        LogAnalysisTool.SetBlackSiteEfficientAction(true)
        LogAnalysisTool.SetBlackSiteEfficient(true)
        LogAnalysisTool.DoSendBlackSiteInteractionLog()
      end
    end)
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 335-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:CallStartFocusOnBuilding]
ASafeHouseBuildingProxy_truncated.CallStartFocusOnBuilding = function(self)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isvalid(localCtrl) and localCtrl.PlayerStopRequest then
    localCtrl:PlayerStopRequest()
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 365-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:OnPreClientSeamlessTravel]
ASafeHouseBuildingProxy_truncated.OnPreClientSeamlessTravel = function(self)
  local bIsSafehouseStage = Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow())
  if bIsSafehouseStage == true then
    self:AddSeamlessFlag()
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 372-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:UpdateInfo]
ASafeHouseBuildingProxy_truncated.UpdateInfo = function(self)
  if not self:IsValidActor() then
    return
  end
  if self._bIsUpdatingInfo == true then
    return
  end
  self._bIsUpdatingInfo = true
  logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper UpdateInfo deviceId=" .. tostring(self.BuildingID) .. " BuildingIns is valid=" .. tostring(isvalid(self.BuildingIns)))
  self._deviceData = Module.BlackSite:GetDeviceData(self.BuildingID) or self._deviceData
  if isvalid(self._deviceData) then
    local buildingIconImagPath
    if isvalid(self._deviceData:GetLittleIconPath()) then
      buildingIconImagPath = self._deviceData:GetLittleIconPath()
    else
      buildingIconImagPath = FSoftObjectPath()
      buildingIconImagPath:SetPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0005.CommonHall_SafeRoom3D_Icon_0005'")
    end
    self:SetInfo(buildingIconImagPath, self._deviceData:GetName(), Module.IrisSafeHouse.Config.Loc.Loading, Module.IrisSafeHouse.Config.Loc.Loading, 1)
    local BuildingNameText = not self._bOnlyUpgrade and self._deviceData:GetName() or string.format(Module.IrisSafeHouse.Config.Loc.Upgrade, self._deviceData:GetName())
    local DeviceLevelText = string.format(Module.IrisSafeHouse.Config.Loc.Level, tostring(self._deviceData:GetLevel()))
    local CapDeviceLevelText = ""
    local UIType = 0
    if self._bCannotUpgrade then
      UIType = 1
    elseif self._deviceData:CheckIsUpgrading() then
      UIType = 6
    else
      local bIsUnlocked = false
      if self.BuildingID == 1021 then
        if Module.BlackSite:CheckDeviceIsOpenByID(self.BuildingID) then
          bIsUnlocked = true
        end
      else
        local unlockInfo
        if self.BuildingID == 1017 then
          unlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleAuctionBuy)
        else
          unlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(self._bOnlyUpgrade and SwitchModuleID.ModuleSafehouseUpgrade or SwitchModuleID.ModuleSafehouseProduce)
        end
        bIsUnlocked = unlockInfo and unlockInfo.bIsUnlocked or bIsUnlocked
      end
      if self._deviceData:GetLevel() <= 0 then
        bIsUnlocked = false
      end
      if not bIsUnlocked then
        DeviceLevelText = Module.IrisSafeHouse.Config.Loc.Locked
        UIType = 2
      elseif self.BuildingID ~= 1017 then
        if self._deviceData:GetLevel() == self._deviceData:GetMaxLevel() and not self._bCannotUpgrade then
          DeviceLevelText = Module.IrisSafeHouse.Config.Loc.Max
        elseif self._deviceData:GetLevel() ~= self._deviceData:GetMaxLevel() and self._deviceData:IsPreconditionsEnough() then
          UIType = 5
        end
      end
    end
    self:SetInfo(buildingIconImagPath, BuildingNameText, DeviceLevelText, CapDeviceLevelText, UIType)
    logerror("[v_dzhanshen] ASafeHouseBuildingProxyWrapper UpdateInfo success deviceId=" .. tostring(self.BuildingID))
  end
  self._bIsUpdatingInfo = false
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 474-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Imp_UpdateInteraction]
ASafeHouseBuildingProxy_truncated.Imp_UpdateInteraction = function(self, bCanOperate, distance, distanceToScreenCenter)
  if bCanOperate then
    Module.IrisSafeHouse.Field:AddOperator(self, Module.IrisSafeHouse.Config.EInteractorType.Device, distance, distanceToScreenCenter)
  else
    Module.IrisSafeHouse.Field:RemoveOperator(self)
  end
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:Imp_MeshUpgradeEffectPlayed]
ASafeHouseBuildingProxy_truncated.Imp_MeshUpgradeEffectPlayed = function(self)
end

-- Original source @ASafeHouseBuildingProxyWrapper.lua, lines 488-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.ASafeHouseBuildingProxy<truncated>][string:IsValidActor]
ASafeHouseBuildingProxy_truncated.IsValidActor = function(self)
  return isvalid(self) and isvalid(self.__cppinst) and self._bIsAvailable == true
end

return ASafeHouseBuildingProxy_truncated
