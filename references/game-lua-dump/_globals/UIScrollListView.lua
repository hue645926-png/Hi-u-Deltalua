-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIScrollListView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIScrollListView = {}

-- Original source @UIScrollListView.lua, lines 9-13.
-- First live path: PRIMARY._G[string:UIScrollListView][string:OnClose]
UIScrollListView.UIScrollListView_OnClose = function(self)
  self:RemoveAllLuaEvent()
  self:InternalClearChildren()
  loginfo("[ Lua GC Debug ] ******* UIScrollListView:OnClose()")
end

-- Original source @UIScrollListView.lua, lines 15-19.
-- First live path: PRIMARY._G[string:UIScrollListView][string:InternalClearChildren]
UIScrollListView.UIScrollListView_InternalClearChildren = function(self)
  if self.RefreshAllItems then
    self:RefreshAllItems()
  end
end

return UIScrollListView
