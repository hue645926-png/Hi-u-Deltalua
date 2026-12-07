-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DeepLinkModule.DeepLinkField
-- Debug sources: @DeepLinkField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeepLinkField = {}

-- Original source @DeepLinkField.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkField][string:Ctor]
DeepLinkField.Ctor = function(self)
  self._deepLinkMgr = nil
  self._callBackTable = {}
  self._index = 1
end

-- Original source @DeepLinkField.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkField][string:SetIsDeepLinkVar]
DeepLinkField.SetIsDeepLinkVar = function(self, bDeepLinkVar)
end

-- Original source @DeepLinkField.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkField][string:SetMainPanel]
DeepLinkField.SetMainPanel = function(self, mainPanel)
end

-- Original source @DeepLinkField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DeepLinkModule.DeepLinkField][string:GetMainPanel]
DeepLinkField.GetMainPanel = function(self)
end

return DeepLinkField
