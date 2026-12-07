-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule
-- Debug sources: @OpActWeChatVideoChannelModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatVideoChannelModule = {}

-- Original source @OpActWeChatVideoChannelModule.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:OnInitModule]
OpActWeChatVideoChannelModule.OnInitModule = function(self)
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:OnDestroyModule]
OpActWeChatVideoChannelModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:OnGameFlowChangeLeave]
OpActWeChatVideoChannelModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 62-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:OnLoadingLogin2Frontend]
OpActWeChatVideoChannelModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:ShowMainPanel]
OpActWeChatVideoChannelModule.ShowMainPanel = function(self, ...)
  return OpActWeChatVideoChannelLogic.ShowMainPanelProcess(...)
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:CloseMainPanel]
OpActWeChatVideoChannelModule.CloseMainPanel = function(self)
  return OpActWeChatVideoChannelLogic.CloseMainPanelProcess()
end

-- Original source @OpActWeChatVideoChannelModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatVideoChannelModule.OpActWeChatVideoChannelModule][string:DoSomeThing]
OpActWeChatVideoChannelModule.DoSomeThing = function(self, ...)
  return OpActWeChatVideoChannelLogic.DoSomeThingProcess(...)
end

return OpActWeChatVideoChannelModule
