-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic
-- Debug sources: @PreCompilePSOLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreCompilePSOLogic = {}

-- Original source @PreCompilePSOLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:ShouldPreCompilePSOOnProcess]
PreCompilePSOLogic.ShouldPreCompilePSOOnProcess = function()
  return true
end

-- Original source @PreCompilePSOLogic.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:ClearPSODoneVersion]
PreCompilePSOLogic.ClearPSODoneVersion = function()
  logwarning("PreCompilePSOLogic.ClearPSODoneVersion()")
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager then
    DFGameLaunchManager:SetPSODoneVersion("")
  end
end

-- Original source @PreCompilePSOLogic.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:ShouldPrecompilePSO]
PreCompilePSOLogic.ShouldPrecompilePSO = function()
  if DebugMode then
    return true
  end
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager and DFGameLaunchManager.ShouldPreCompilePSO then
    return DFGameLaunchManager:ShouldPreCompilePSO()
  end
  return false
end

-- Original source @PreCompilePSOLogic.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:ShouldPrecompilePSOOnDownloading]
PreCompilePSOLogic.ShouldPrecompilePSOOnDownloading = function()
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager and DFGameLaunchManager.IsEnablePreCompilePSOOnDownloading then
    return DFGameLaunchManager:IsEnablePreCompilePSOOnDownloading() and PreCompilePSOLogic.ShouldPrecompilePSO()
  end
  return false
end

-- Original source @PreCompilePSOLogic.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:GetPSOState]
PreCompilePSOLogic.GetPSOState = function()
  return UDFMPSOCacheSystem.Get():GetPrecompileState()
end

-- Original source @PreCompilePSOLogic.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:UpdatePreCompileAllPercent]
PreCompilePSOLogic.UpdatePreCompileAllPercent = function()
  local preCompilePSOState = UDFMPSOCacheSystem.Get():GetPrecompileState()
  if preCompilePSOState == EPSOCachePrecompileState.PrecompiledAll then
    Module.GCloudSDK.Field.preCompilePSOBegin = false
  end
  return math.clamp(UDFMPSOCacheSystem.Get():GetPrecompileAllPercent(), 0.0, 1.0)
end

-- Original source @PreCompilePSOLogic.lua, lines 65-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:PreCompileAll]
PreCompilePSOLogic.PreCompileAll = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.GameLaunch.EnableGameLaunchPreCompilePSO 1", nil)
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager then
    DFGameLaunchManager:StartPreCompilePSO()
  end
  Module.GCloudSDK.Field:SetPreCompilePSOBegin(true)
end

-- Original source @PreCompilePSOLogic.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:SecretPreCompileAll]
PreCompilePSOLogic.SecretPreCompileAll = function()
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager then
    DFGameLaunchManager:StartPreCompilePSO()
  end
  Module.GCloudSDK.Field:SetPreCompilePSOBegin(true)
end

-- Original source @PreCompilePSOLogic.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.PreCompilePSOLogic][string:UpdatePSODoneVersion]
PreCompilePSOLogic.UpdatePSODoneVersion = function()
  logwarning("PreCompilePSOLogic.UpdatePSODoneVersion", build_version)
  local DFGameLaunchManager = UDFGameLaunchManager.GetGameLaunchManager(GetGameInstance())
  if DFGameLaunchManager then
    DFGameLaunchManager:SetPSODoneVersion(build_version)
  end
end

return PreCompilePSOLogic
