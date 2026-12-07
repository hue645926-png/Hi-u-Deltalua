-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView
-- Debug sources: @BaseItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BaseItemView = {}

-- Original source @BaseItemView.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView][string:InitItem]
BaseItemView.InitItem = function(self, Item)
  self.item = Item
  self:RefreshView()
end

-- Original source @BaseItemView.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView][string:RefreshView]
BaseItemView.RefreshView = function(self)
end

-- Original source @BaseItemView.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView][string:LuaCall_OnItemDragged]
BaseItemView.LuaCall_OnItemDragged = function(self, operation)
  if not bIsDragging then
    loginfo("LuaCall_OnDragStart")
    bIsDragging = true
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
    local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
    CommonWidgetConfig.Events.evtGlobalItemDragStart:Invoke(curDragDropInfo, operation)
  end
end

-- Original source @BaseItemView.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView][string:LuaCall_OnItemDrop]
BaseItemView.LuaCall_OnItemDrop = function(self, operation)
  if bIsDragging then
    loginfo("LuaCall_OnItemDrop")
    bIsDragging = false
    local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
    CommonWidgetConfig.Events.evtGlobalItemDrop:Invoke(curDragDropInfo, operation)
  end
end

-- Original source @BaseItemView.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView][string:LuaCall_OnItemDragCancelled]
BaseItemView.LuaCall_OnItemDragCancelled = function(self, operation)
  if bIsDragging then
    loginfo("LuaCall_OnItemDragCancelled")
    bIsDragging = false
    local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
    CommonWidgetConfig.Events.evtGlobalItemDragCancelled:Invoke(curDragDropInfo, operation)
  end
end

return BaseItemView
