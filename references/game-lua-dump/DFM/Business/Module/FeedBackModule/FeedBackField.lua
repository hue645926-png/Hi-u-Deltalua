-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FeedBackModule.FeedBackField
-- Debug sources: @FeedBackField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeedBackField = {}

-- Original source @FeedBackField.lua, lines 5-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackField][string:Ctor]
FeedBackField.Ctor = function(self)
  self._mainPanel = nil
end

-- Original source @FeedBackField.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackField][string:SetIsFeedBackVar]
FeedBackField.SetIsFeedBackVar = function(self, bFeedBackVar)
end

-- Original source @FeedBackField.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackField][string:SetMainPanel]
FeedBackField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @FeedBackField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackField][string:GetMainPanel]
FeedBackField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @FeedBackField.lua, lines 44-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FeedBackModule.FeedBackField][string:OnDestroyField]
FeedBackField.OnDestroyField = function(self)
end

return FeedBackField
