-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActQQPrivilegeModule.OpActQQPrivilegeModule
-- Debug sources: @OpActQQPrivilegeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActQQPrivilegeModule = {}

-- Original source @OpActQQPrivilegeModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQPrivilegeModule.OpActQQPrivilegeModule][string:Ctor]
OpActQQPrivilegeModule.Ctor = function(self)
end

-- Original source @OpActQQPrivilegeModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQPrivilegeModule.OpActQQPrivilegeModule][string:OnDestroyModule]
OpActQQPrivilegeModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActQQPrivilegeModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQPrivilegeModule.OpActQQPrivilegeModule][string:OnLoadingFrontend2Game]
OpActQQPrivilegeModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActQQPrivilegeModule.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQPrivilegeModule.OpActQQPrivilegeModule][string:OpenQQPrivilegePage]
OpActQQPrivilegeModule.OpenQQPrivilegePage = function(self)
  Module.GCloudSDK:OpenUrl("https://speed.gamecenter.qq.com/pushgame/v1/inner-game/privilege?launchqq=1", 3, false, true, "", false)
end

return OpActQQPrivilegeModule
