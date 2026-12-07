-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActQQGameHubModule.OpActQQGameHubModule
-- Debug sources: @OpActQQGameHubModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActQQGameHubModule = {}

-- Original source @OpActQQGameHubModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQGameHubModule.OpActQQGameHubModule][string:Ctor]
OpActQQGameHubModule.Ctor = function(self)
end

-- Original source @OpActQQGameHubModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQGameHubModule.OpActQQGameHubModule][string:OnDestroyModule]
OpActQQGameHubModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActQQGameHubModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQGameHubModule.OpActQQGameHubModule][string:OnLoadingFrontend2Game]
OpActQQGameHubModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActQQGameHubModule.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActQQGameHubModule.OpActQQGameHubModule][string:OpenQQGameHubPage]
OpActQQGameHubModule.OpenQQGameHubPage = function(self)
  Module.GCloudSDK:OpenUrl("https://speed.gamecenter.qq.com/pushgame/v1/detail?appid=1110543085&_wv=2164260896&_wwv=448&adtag=10025", 3, false, false, "", false)
end

return OpActQQGameHubModule
