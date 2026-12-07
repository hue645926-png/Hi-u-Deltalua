-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule
-- Debug sources: @OpActWeChatWelfareModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatWelfareModule = {}

-- Original source @OpActWeChatWelfareModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule][string:Ctor]
OpActWeChatWelfareModule.Ctor = function(self)
end

-- Original source @OpActWeChatWelfareModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule][string:OnDestroyModule]
OpActWeChatWelfareModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @OpActWeChatWelfareModule.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule][string:OnGameFlowChangeLeave]
OpActWeChatWelfareModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @OpActWeChatWelfareModule.lua, lines 67-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule][string:OnLoadingFrontend2Game]
OpActWeChatWelfareModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActWeChatWelfareModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatWelfareModule.OpActWeChatWelfareModule][string:OpenWeChatWelfarePage]
OpActWeChatWelfareModule.OpenWeChatWelfarePage = function(self)
  Module.GCloudSDK:OpenUrl("https://g0wx.cn/s/2fDiNrNDJ", 3, false, false, "", false)
end

return OpActWeChatWelfareModule
