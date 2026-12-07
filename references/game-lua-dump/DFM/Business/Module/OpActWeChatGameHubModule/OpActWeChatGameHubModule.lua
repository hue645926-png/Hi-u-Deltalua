-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule
-- Debug sources: @OpActWeChatGameHubModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatGameHubModule = {}

-- Original source @OpActWeChatGameHubModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule][string:Ctor]
OpActWeChatGameHubModule.Ctor = function(self)
end

-- Original source @OpActWeChatGameHubModule.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule][string:OnDestroyModule]
OpActWeChatGameHubModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActWeChatGameHubModule.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule][string:OnGameFlowChangeLeave]
OpActWeChatGameHubModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @OpActWeChatGameHubModule.lua, lines 68-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule][string:OnLoadingFrontend2Game]
OpActWeChatGameHubModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActWeChatGameHubModule.lua, lines 76-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatGameHubModule.OpActWeChatGameHubModule][string:OpenWeChatGameHubPage]
OpActWeChatGameHubModule.OpenWeChatGameHubPage = function(self)
  if RuntimeHttpRequest and RuntimeHttpRequest.GetRuntimeHttpRequest then
    local RuntimeHttpRequestIns = RuntimeHttpRequest.GetRuntimeHttpRequest()
    if RuntimeHttpRequestIns then
      RuntimeHttpRequestIns:HttpRequest(GenerateURL("https://game.weixin.qq.com/cgi-bin/gamediscoverywap/checkwxcommunitystatus"))
    end
  end
  Module.GCloudSDK:OpenUrl("https://game.weixin.qq.com/cgi-bin/h5/static/gamecommunity/home.html?appid=wx39308a0a1bd83d22&game_channel_id=" .. Server.SDKInfoServer:GetConfigChannelId(), 3, true, true, "", false)
end

return OpActWeChatGameHubModule
