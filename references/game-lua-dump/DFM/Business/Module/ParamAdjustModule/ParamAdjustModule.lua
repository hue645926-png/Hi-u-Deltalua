-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ParamAdjustModule.ParamAdjustModule
-- Debug sources: @ParamAdjustModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ParamAdjustModule = {}

-- Original source @ParamAdjustModule.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnLogin].<upvalue:log>
ParamAdjustModule.OnLogin = function(...)
  print("Rayqiu", "[ParamAdjustModule]", ...)
end

-- Original source @ParamAdjustModule.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:Ctor]
ParamAdjustModule.Ctor = function(self)
  self.RecordTable = {}
end

-- Original source @ParamAdjustModule.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:AddParamRecord]
ParamAdjustModule.AddParamRecord = function(self, keyStr, valueStr)
  self.RecordTable[keyStr] = valueStr
end

-- Original source @ParamAdjustModule.lua, lines 32-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:SetupConfigByTotalVideoMemory]
ParamAdjustModule.SetupConfigByTotalVideoMemory = function(self, totalVideoMemoryMB)
  if 7200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 6", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "6")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 10", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "10")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "2")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 3", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "3")
  elseif 5200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 4", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "4")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 8", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "8")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "2")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 3", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "3")
  elseif 3200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 3", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "3")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 5", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "5")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 1", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "2")
  end
  if 7200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "D3D12.DynamicHeapAllocator.MinNumPools 24", nil)
    self:AddParamRecord("D3D12.DynamicHeapAllocator.MinNumPools", "24")
  elseif 5200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "D3D12.DynamicHeapAllocator.MinNumPools 16", nil)
    self:AddParamRecord("D3D12.DynamicHeapAllocator.MinNumPools", "16")
  end
end

-- Original source @ParamAdjustModule.lua, lines 72-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:SetupConfigByTotalVideoMemoryInGame]
ParamAdjustModule.SetupConfigByTotalVideoMemoryInGame = function(self, totalVideoMemoryMB)
  if 7200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 16", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "16")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 13", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "13")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "2")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 3", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "3")
  elseif 5200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 12", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "12")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 10", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "10")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "2")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 3", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "3")
  elseif 3200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.FastAllocator.MinPagesToRetain 8", nil)
    self:AddParamRecord("d3d12.FastAllocator.MinPagesToRetain", "8")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.Uniform.MinNumPools 8", nil)
    self:AddParamRecord("d3d12.UploadHeap.Uniform.MinNumPools", "8")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.BigBlock.MinNumPools 1", nil)
    self:AddParamRecord("d3d12.UploadHeap.BigBlock.MinNumPools", "1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "d3d12.UploadHeap.AsyncBlock.MinNumPools 2", nil)
    self:AddParamRecord("d3d12.UploadHeap.AsyncBlock.MinNumPools", "2")
  end
  if 7200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "D3D12.DynamicHeapAllocator.MinNumPools 24", nil)
    self:AddParamRecord("D3D12.DynamicHeapAllocator.MinNumPools", "24")
  elseif 5200 <= totalVideoMemoryMB then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "D3D12.DynamicHeapAllocator.MinNumPools 16", nil)
    self:AddParamRecord("D3D12.DynamicHeapAllocator.MinNumPools", "16")
  end
end

-- Original source @ParamAdjustModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:SetupConfigByHardDriveType]
ParamAdjustModule.SetupConfigByHardDriveType = function(self, isHDD)
  logerror("[ParamAdjustModule]dont switch pakcache runtime")
end

-- Original source @ParamAdjustModule.lua, lines 119-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnEnterGameDo]
ParamAdjustModule.OnEnterGameDo = function(self)
  if DFHD_LUA == 1 and _WITH_EDITOR == 0 then
    Timer.DelayCall(5, function()
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ReleaseProbeMem 1", nil)
    end)
  end
end

-- Original source @ParamAdjustModule.lua, lines 131-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnGameToSafeHouseDo]
ParamAdjustModule.OnGameToSafeHouseDo = function(self)
  if DFHD_LUA == 1 and _WITH_EDITOR == 0 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "pso.clean 1", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ReleaseProbeMem 0", nil)
  end
end

-- Original source @ParamAdjustModule.lua, lines 142-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnLogin]
ParamAdjustModule.OnLogin__L142_180 = function(self)
  if DFHD_LUA == 1 and _WITH_EDITOR == 0 then
    UHardwareParamHelper.IsMeetMemoryStandards()
    UVideoSettingHelper.LogSystemInfo()
    UHardwareParamHelper.LogMemoryStat()
    CVar_TimeLimitIfEnergySavingMode = UHardwareParamHelper.GetConsoleVariableRefFloatValue("s.TimeLimitIfEnergySavingMode")
    CVar_AsyncFileReadSizeLimit = UHardwareParamHelper.GetConsoleVariableRefIntValue("s.AsyncFileReadSizeLimit")
    self:AddParamRecord("s.TimeLimitIfEnergySavingMode", tostring(CVar_TimeLimitIfEnergySavingMode))
    self:AddParamRecord("s.AsyncFileReadSizeLimit", tostring(CVar_AsyncFileReadSizeLimit))
    if isinvalid(UAdvancedVideoSetting) then
      log("Error : UAdvancedVideoSetting is not valid")
    else
      RTKayStr = "RayTracing"
      RTValueStr = ""
      if UAdvancedVideoSetting:IsRayTracingEnabled() then
        RTValueStr = "1"
      else
        RTValueStr = "0"
      end
      UHardwareParamHelper.CrashSightSetCustomKeyValTypeI(RTKayStr, RTValueStr)
    end
  end
end

-- Original source @ParamAdjustModule.lua, lines 183-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnModeHall]
ParamAdjustModule.OnModeHall = function(self)
  print("ParamAdjustModule:OnModeHall")
  if DFHD_LUA == 1 and _WITH_EDITOR == 0 and UE_BUILD_DEVELOPMENT == 1 and not hasWriteModuleInfo then
    print("Lua try MemoryAnalysis.WriteModuleInfo")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "MemoryAnalysis.WriteModuleInfo", nil)
    hasWriteModuleInfo = true
  end
end

-- Original source @ParamAdjustModule.lua, lines 196-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:UpdateAPM]
ParamAdjustModule.UpdateAPM = function(self)
  print("ParamAdjustModule.UploadAPM()")
  for key, value in pairs(self.RecordTable) do
    print(key .. " " .. value)
    UDFMGameGPM.ReportStringParam("ParamAdjust", key, value, 0)
  end
end

-- Original source @ParamAdjustModule.lua, lines 211-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnInitModule]
ParamAdjustModule.OnInitModule = function(self)
  self:SetupConfigByTotalVideoMemory(UHardwareParamHelper.GetTotalBudgetVideoMemoryMB())
  self:SetupConfigByHardDriveType(UHardwareParamHelper.IsHardDriveHDD())
end

-- Original source @ParamAdjustModule.lua, lines 220-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnLoadModule]
ParamAdjustModule.OnLoadModule = function(self)
end

-- Original source @ParamAdjustModule.lua, lines 231-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnDestroyModule]
ParamAdjustModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @ParamAdjustModule.lua, lines 237-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnGameFlowChangeLeave]
ParamAdjustModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @ParamAdjustModule.lua, lines 245-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnGameFlowChangeEnter]
ParamAdjustModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  log("OnGameFlowChangeEnter")
  if gameFlowType == EGameFlowStageType.Game then
    log("OnGameFlowChangeEnter Game")
    self:SetupConfigByTotalVideoMemoryInGame(UHardwareParamHelper.GetTotalBudgetVideoMemoryMB())
    self:OnEnterGameDo()
    self:UpdateAPM()
  elseif gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    log("OnGameFlowChangeEnter GameToSafeHouse")
    self:SetupConfigByTotalVideoMemory(UHardwareParamHelper.GetTotalBudgetVideoMemoryMB())
    self:OnGameToSafeHouseDo()
    self:UpdateAPM()
  elseif gameFlowType == EGameFlowStageType.GameToLobby then
    log("OnGameFlowChangeEnter GameToLobby")
    self:SetupConfigByTotalVideoMemory(UHardwareParamHelper.GetTotalBudgetVideoMemoryMB())
    self:OnGameToSafeHouseDo()
    self:UpdateAPM()
  elseif gameFlowType == EGameFlowStageType.Login then
    log("OnGameFlowChangeEnter Login")
    self:OnLogin()
    self:UpdateAPM()
  elseif gameFlowType == EGameFlowStageType.ModeHall then
    self:OnModeHall()
  end
end

-- Original source @ParamAdjustModule.lua, lines 277-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:OnLoadingLogin2Frontend]
ParamAdjustModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @ParamAdjustModule.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:ShowMainPanel]
ParamAdjustModule.ShowMainPanel = function(self, ...)
  return ParamAdjustLogic.ShowMainPanelProcess(...)
end

-- Original source @ParamAdjustModule.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:CloseMainPanel]
ParamAdjustModule.CloseMainPanel = function(self)
  return ParamAdjustLogic.CloseMainPanelProcess()
end

-- Original source @ParamAdjustModule.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.ParamAdjustModule][string:DoSomeThing]
ParamAdjustModule.DoSomeThing = function(self, ...)
  return ParamAdjustLogic.DoSomeThingProcess(...)
end

return ParamAdjustModule
