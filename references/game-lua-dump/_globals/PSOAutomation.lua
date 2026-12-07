-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PSOAutomation.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PSOAutomation = {}

-- Original source @PSOAutomation.lua, lines 6-11.
-- First live path: PRIMARY._G[string:StartAutomation]
PSOAutomation.StartAutomation = function()
  require("DFM.YxFramework.Managers.Timer.Timer")
  local TimerHandle = Timer:NewIns(2)
  TimerHandle:AddListener(AutoEnterGunsmith)
  TimerHandle:Start()
end

-- Original source @PSOAutomation.lua, lines 13-36.
-- First live path: PRIMARY._G[string:ConnectDS]
PSOAutomation.ConnectDS = function()
  local UGameplayStatics = import("GameplayStatics")
  local UGPGameplayStatics = import("GPGameplayStatics")
  local UBlueprintPathsLibrary = import("BlueprintPathsLibrary")
  local map_name = "FrontEndStart"
  local out_port = 18888
  local project_path = UBlueprintPathsLibrary.GetProjectFilePath()
  local Params = string.format("%s %s -game -server -log PORT=%d", project_path, map_name, out_port)
  local url = string.format("%s:%d", "127.0.0.1", out_port)
  UGPGameplayStatics.StartLocalDS(Params)
  UGameplayStatics.OpenLevel(GetWorld(), url, true, "")
end

-- Original source @PSOAutomation.lua, lines 38-54.
-- First live path: PRIMARY._G[string:AutoLogin]
PSOAutomation.AutoLogin = function()
  require("DFM.YxFramework.Managers.Timer.Timer")
  local GMClient = require("FrontEnd.GM.GMClient")
  local UIrisWorldGameplayDelegates = import("IrisWorldGameplayDelegates")
  local ip = "175.24.208.46"
  local port = "65011"
  local OpenId = "423858823"
  GMClient.LoginByOpenId(ip, port, OpenId)

  local function OnSafeHouseComplete()
    local TimerHandle = Timer:NewIns(5)
    TimerHandle:AddListener(AutoEnterGunsmith)
    TimerHandle:Start()
  end

  UIrisWorldGameplayDelegates.Get().OnIrisSafeHouseReady:Add(OnSafeHouseComplete)
end

-- Original source @PSOAutomation.lua, lines 56-63.
-- First live path: PRIMARY._G[string:AutoEnterGunsmith]
PSOAutomation.AutoEnterGunsmith = function()
  Module.WeaponAssembly:ForceEnter()
  require("DFM.YxFramework.Managers.Timer.Timer")
  local TimerHandle = Timer:NewIns(7)
  TimerHandle:AddListener(AutoEnterGunsmithDetail)
  TimerHandle:Start()
end

-- Original source @PSOAutomation.lua, lines 65-78.
-- First live path: PRIMARY._G[string:AutoEnterGunsmithDetail]
PSOAutomation.AutoEnterGunsmithDetail = function()
  require("DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyConfig")
  local MainView = Facade.UIManager:GetCurrentStackUI()
  MainView:AutoSelectGun()
  require("DFM.YxFramework.Managers.Timer.Timer")
  local TimerHandle1 = Timer:NewIns(2)
  TimerHandle1:AddListener(AutoRotateCamera)
  TimerHandle1:Start()
  local TimerHandle = Timer:NewIns(7)
  TimerHandle:AddListener(EnterEquipment)
  TimerHandle:Start()
end

-- Original source @PSOAutomation.lua, lines 80-84.
-- First live path: PRIMARY._G[string:AutoRotateCamera]
PSOAutomation.AutoRotateCamera = function()
  local EAssemblerCameraType = import("EAssemblerCameraType")
  Module.WeaponAssembly:GetSceneViewData():GetCameraCtrlActor():SetCameraType(EAssemblerCameraType.AUTO_ROTATE)
end

-- Original source @PSOAutomation.lua, lines 87-96.
-- First live path: PRIMARY._G[string:EnterEquipment]
PSOAutomation.EnterEquipment = function()
  local ArmedForceConfig = require("DFM.Business.Module.ArmedForceModule.ArmedForceConfig")
  Module.WeaponAssembly:_ExitAssembly()
  require("DFM.YxFramework.Managers.Timer.Timer")
  local TimerHandle = Timer:NewIns(3)
  TimerHandle:AddListener(HideCharacter)
  TimerHandle:Start()
end

-- Original source @PSOAutomation.lua, lines 98-102.
-- First live path: PRIMARY._G[string:HideCharacter]
PSOAutomation.HideCharacter = function()
  require("MainStart")
  local AHallMainDisplayCtrl = import("HallMainDisplayCtrl")
  AHallMainDisplayCtrl.Get(GetGameInstance()):SetCharacterVisibility(false)
end

return PSOAutomation
