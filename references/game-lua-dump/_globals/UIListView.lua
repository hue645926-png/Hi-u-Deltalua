-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIListView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIListView = {}

-- Original source @UIListView.lua, lines 11-16.
-- First live path: PRIMARY._G[string:UIListView][string:AddItemIndex]
UIListView.UIListView_AddItemIndex = function(self, Index)
  local ItemObject = ULuaListItemObject()
  ItemObject.ItemIndex = Index
  UListView.AddItem(self, ItemObject)
end

return UIListView
