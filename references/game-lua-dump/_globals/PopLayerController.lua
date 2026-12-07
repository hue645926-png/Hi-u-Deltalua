-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PopLayerController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopLayerController = {}

-- Original source @PopLayerController.lua, lines 491-507.
-- First live path: PRIMARY.debug.registry[number:951]
PopLayerController.PopLayerController = function(self, mouseEvent)
  local curPopView = self:TryGetLastPopUI()
  if curPopView == nil or curPopView.bNotAutoClose then
    return
  end
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideViewport(curPopView, absolutePoint)
  if not bInside then
    self:RemoveUI(curPopView)
    logframe("[LayerControll Debug] _OnHandleMouseButtonUpEvent 点击外部区域关闭当前Pop", curPopView)
  else
    logframe("[LayerControll Debug] _OnHandleMouseButtonUpEvent 点击当前Pop区域，不关闭", curPopView)
  end
end

return PopLayerController
