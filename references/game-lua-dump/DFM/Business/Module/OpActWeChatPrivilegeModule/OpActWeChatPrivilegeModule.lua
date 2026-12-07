-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule
-- Debug sources: @OpActWeChatPrivilegeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatPrivilegeModule = {}

-- Original source @OpActWeChatPrivilegeModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:Ctor]
OpActWeChatPrivilegeModule.Ctor = function(self)
end

-- Original source @OpActWeChatPrivilegeModule.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:OnDestroyModule]
OpActWeChatPrivilegeModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @OpActWeChatPrivilegeModule.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:OnGameFlowChangeLeave]
OpActWeChatPrivilegeModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @OpActWeChatPrivilegeModule.lua, lines 68-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:OnLoadingFrontend2Game]
OpActWeChatPrivilegeModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @OpActWeChatPrivilegeModule.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:ShowMainPanel]
OpActWeChatPrivilegeModule.ShowMainPanel = function(self, ...)
  return Facade.UIManager:AsyncShowUI(UIName2ID.OpActWeChatPrivilegeMainPanel, function(uiIns)
    self.Field:SetMainPanel(uiIns)
  end, nil, ...)
end

-- Original source @OpActWeChatPrivilegeModule.lua, lines 80-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeModule][string:CloseMainPanel]
OpActWeChatPrivilegeModule.CloseMainPanel = function(self)
  local mainPanel = self.Field:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
  end
end

return OpActWeChatPrivilegeModule
