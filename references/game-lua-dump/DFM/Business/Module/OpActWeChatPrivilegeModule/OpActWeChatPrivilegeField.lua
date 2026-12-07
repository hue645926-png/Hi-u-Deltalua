-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField
-- Debug sources: @OpActWeChatPrivilegeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActWeChatPrivilegeField = {}

-- Original source @OpActWeChatPrivilegeField.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField][string:Ctor]
OpActWeChatPrivilegeField.Ctor = function(self)
  self._mainPanel = nil
end

-- Original source @OpActWeChatPrivilegeField.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField][string:SetIsOpActWeChatPrivilegeVar]
OpActWeChatPrivilegeField.SetIsOpActWeChatPrivilegeVar = function(self, bOpActWeChatPrivilegeVar)
end

-- Original source @OpActWeChatPrivilegeField.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField][string:SetMainPanel]
OpActWeChatPrivilegeField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @OpActWeChatPrivilegeField.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField][string:GetMainPanel]
OpActWeChatPrivilegeField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @OpActWeChatPrivilegeField.lua, lines 51-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActWeChatPrivilegeModule.OpActWeChatPrivilegeField][string:OnDestroyField]
OpActWeChatPrivilegeField.OnDestroyField = function(self)
end

return OpActWeChatPrivilegeField
