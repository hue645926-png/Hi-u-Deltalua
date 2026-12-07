-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GPMModule.GPMLogic
-- Debug sources: @GPMLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GPMLogic = {}

-- Original source @GPMLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMLogic][string:CallGameGPMStaticFunc].<upvalue:log>
GPMLogic.CallGameGPMStaticFunc = function(...)
  loginfo("[GPMLogic]", ...)
end

-- Original source @GPMLogic.lua, lines 14-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMLogic][string:CallGameGPMFunc]
GPMLogic.CallGameGPMFunc = function(funcName, ...)
  log("GPMLogic.CallGameGPMFunc", funcName)
  local gameGPMIns = UGameGPM.Get(GetWorld())
  log(gameGPMIns)
  if gameGPMIns then
    local func = gameGPMIns[funcName]
    if func then
      func(...)
    else
      log(funcName, "找不到方法")
    end
  else
    log("GPMModule:GPM Error NogameGPM")
  end
end

-- Original source @GPMLogic.lua, lines 30-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMLogic][string:CallGameGPMStaticFunc]
GPMLogic.CallGameGPMStaticFunc__L30_38 = function(funcName, ...)
  log("GPMLogic.CallGameGPMStaticFunc")
  if UGameGPM[funcName] then
    UGameGPM[funcName](...)
  else
    logerror(funcName, "GPMLogic找不到方法")
  end
end

-- Original source @GPMLogic.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GPMModule.GPMLogic][string:Init]
GPMLogic.Init = function()
  if PLATFORM_ANDROID and UGameGPM then
    loginfo("GPMLogic.Init GetOAID")
    UGameGPM.GetOAID()
  end
end

return GPMLogic
