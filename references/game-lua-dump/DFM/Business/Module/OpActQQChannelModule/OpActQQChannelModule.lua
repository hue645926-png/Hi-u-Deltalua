-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActQQChannelModule.OpActQQChannelModule
-- Debug sources: @OpActQQChannelModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActQQChannelModule = {}

-- Original source @OpActQQChannelModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQChannelModule.OpActQQChannelModule][string:Ctor]
OpActQQChannelModule.Ctor = function(self)
end

-- Original source @OpActQQChannelModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQChannelModule.OpActQQChannelModule][string:OnDestroyModule]
OpActQQChannelModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActQQChannelModule.lua, lines 61-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQChannelModule.OpActQQChannelModule][string:OnLoadingFrontend2Game]
OpActQQChannelModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActQQChannelModule.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQChannelModule.OpActQQChannelModule][string:OpenQQChannelPage]
OpActQQChannelModule.OpenQQChannelPage = function(self)
  Module.GCloudSDK:OpenUrl("https://pd.qq.com/g/638169483993861808?mode=1&utm_source=ingame", 3, false, true, "", false)
end

return OpActQQChannelModule
