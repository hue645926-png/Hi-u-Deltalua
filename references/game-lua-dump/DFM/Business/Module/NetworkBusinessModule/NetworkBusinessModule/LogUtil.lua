-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkBusinessModule = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:SetEchoAddressByHostInfo].<upvalue:logwarning>
NetworkBusinessModule.SetEchoAddressByHostInfo = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkBusinessModule.NetworkBusinessModule][string:OnApplicationActive].<upvalue:logerror>
NetworkBusinessModule.OnApplicationActive = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return NetworkBusinessModule
