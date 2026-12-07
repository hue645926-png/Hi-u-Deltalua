-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIBackgroundBlurTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIBackgroundBlurTool = {}

-- Original source @UIBackgroundBlurTool.lua, lines 9-88.
-- First live path: PRIMARY._G[string:UIBackgroundBlurTool][string:UpdateConfig]
UIBackgroundBlurTool.UIBackgroundBlurTool_UpdateConfig = function(bIsInGame)
  loginfo("UIBackgroundBlurTool.UpdateConfig====", bIsInGame)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 0")
  if IsHD() then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.UseScreenShotBlur 0")
    return
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.UseScreenShotBlur 1")
  end
  if bIsInGame then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 0")
  end
  local GUILowMemoryEnable = UKismetSystemLibrary.GetConsoleVariableIntValue("r.GUILowMemoryEnable")
  if GUILowMemoryEnable == 1 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  end
  if 1 >= PerfGearPipelineInst:GetDeviceLevel() then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  end
  local PostProcessorEnable = UGPUserInterfaceUtil.IsSlatePostProcessorEnable()
  if PostProcessorEnable == false then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  end
  local bSupportsBackbufferSampling = UGPUserInterfaceUtil.IsSupportsBackbufferSampling()
  if bSupportsBackbufferSampling == false then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  end
  local CurDeviceName = string.lower(PerfGearPipelineInst:GetDeviceName())
  local bIsLowDeviceModel = false
  if LowDeviceModelList == nil then
    LowDeviceModelList = {}
    table.insert(LowDeviceModelList, string.lower("PDPM00"))
    table.insert(LowDeviceModelList, string.lower("M2002J9E"))
    table.insert(LowDeviceModelList, string.lower("Mi 10 Pro"))
    table.insert(LowDeviceModelList, string.lower("Mi 10"))
    table.insert(LowDeviceModelList, string.lower("IN2019"))
    table.insert(LowDeviceModelList, string.lower("DBY-W09"))
  end
  for _, LowDeviceModel in pairs(LowDeviceModelList) do
    if CurDeviceName == LowDeviceModel then
      bIsLowDeviceModel = true
    end
  end
  if bIsLowDeviceModel == true then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.ForceBackgroundBlurLowQualityOverride 1")
  end
  loginfo("UIBackgroundBlurTool.UpdateConfig====bIsInGame:", bIsInGame, "    GUILowMemoryEnable:", GUILowMemoryEnable, "    CurDeviceLevel:", PerfGearPipelineInst:GetDeviceLevel(), "    CurDeviceName:", CurDeviceName, "    bIsLowDeviceModel:", bIsLowDeviceModel, "    PostProcessorEnable:", PostProcessorEnable, "    bSupportsBackbufferSampling:", bSupportsBackbufferSampling)
end

return UIBackgroundBlurTool
