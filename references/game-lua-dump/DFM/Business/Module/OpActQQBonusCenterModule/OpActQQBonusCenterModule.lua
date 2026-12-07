-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActQQBonusCenterModule.OpActQQBonusCenterModule
-- Debug sources: @OpActQQBonusCenterModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActQQBonusCenterModule = {}

-- Original source @OpActQQBonusCenterModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQBonusCenterModule.OpActQQBonusCenterModule][string:Ctor]
OpActQQBonusCenterModule.Ctor = function(self)
end

-- Original source @OpActQQBonusCenterModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQBonusCenterModule.OpActQQBonusCenterModule][string:OnDestroyModule]
OpActQQBonusCenterModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActQQBonusCenterModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQBonusCenterModule.OpActQQBonusCenterModule][string:OnLoadingFrontend2Game]
OpActQQBonusCenterModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActQQBonusCenterModule.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQBonusCenterModule.OpActQQBonusCenterModule][string:OpenQQBonusCenterPage]
OpActQQBonusCenterModule.OpenQQBonusCenterPage = function(self)
  Module.GCloudSDK:OpenUrl("https://speed.gamecenter.qq.com/pushgame/v1/gift/game?_wv=18950115&_wwv=393&appid=1110543085&adtag=10007", 3, false, false, "", false)
end

return OpActQQBonusCenterModule
