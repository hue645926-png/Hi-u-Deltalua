-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @VideoEnhancementSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoEnhancementSettingLogicHD = {}

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 98-103.
-- First live path: PRIMARY.debug.registry[number:892].<upvalue:_UDLssLibrary>
VideoEnhancementSettingLogicHD.UDLssLibrary = function()
  if not UDLssLibrary then
    UDLssLibrary = import("DLssLibrary")
  end
  return UDLssLibrary
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1636-1654.
-- First live path: PRIMARY.debug.registry[number:892]
VideoEnhancementSettingLogicHD.VideoEnhancementSettingLogicHD = function(bMinimize)
  if bMinimize then
    if _UDLssLibrary().IsDLSSSupported() then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
    end
  else
    VideoSettingLogicHD._ApplyDisplayModesAllInOne()
    local frameCount = 0
    Timer.DelayCallSomeTimes(0.1, 4, function()
      frameCount = frameCount + 1
      if frameCount == 4 then
        VideoSettingLogicHD._SuperResolutionMethodApplyFunc(_videoSetting, "SuperResolutionMethod", CommonSettingLogicHD.GetDataByID("SuperResolutionMethod"))
      end
    end)
  end
end

return VideoEnhancementSettingLogicHD
