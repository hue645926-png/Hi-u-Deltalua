-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActMinorProtectionModule.OpActMinorProtectionModule
-- Debug sources: @OpActMinorProtectionModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActMinorProtectionModule = {}

-- Original source @OpActMinorProtectionModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMinorProtectionModule.OpActMinorProtectionModule][string:Ctor]
OpActMinorProtectionModule.Ctor = function(self)
end

-- Original source @OpActMinorProtectionModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMinorProtectionModule.OpActMinorProtectionModule][string:OnDestroyModule]
OpActMinorProtectionModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActMinorProtectionModule.lua, lines 61-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMinorProtectionModule.OpActMinorProtectionModule][string:OnLoadingFrontend2Game]
OpActMinorProtectionModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActMinorProtectionModule.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActMinorProtectionModule.OpActMinorProtectionModule][string:OpenMinorProtectionPage]
OpActMinorProtectionModule.OpenMinorProtectionPage = function(self)
  Module.GCloudSDK:OpenUrl("https://jz.game.qq.com/cgi-bin/Gateway.fcgi?method=msdkLogin&localParams=1", 3, false, true, "", false)
end

return OpActMinorProtectionModule
