-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SelectionAssemblyDeposCellV1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionAssemblyDeposCellV1 = {}

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 351-357.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:OnClicked].<upvalue:cb>.<upvalue:callDelegate>[string:callback]
SelectionAssemblyDeposCellV1.OnClicked_callback = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  if self._fOnItemViewdClicked and self._position then
    self._fOnItemViewdClicked(self._position)
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 363-365.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:OnLongPressed]
SelectionAssemblyDeposCellV1.OnLongPressed = function(uiIns)
  self._wtItemView:SetIsPressedState(true)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 367-372.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:ReleaseLongPress]
SelectionAssemblyDeposCellV1.ReleaseLongPress = function()
  if self._wtItemView._bLongPress then
    self._wtItemView:SetIsPressedState(false)
    self._wtItemView._bLongPress = false
  end
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 373-375.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:OnNativeOnTouchEnded]
SelectionAssemblyDeposCellV1.OnNativeOnTouchEnded = function(uiIns, inGeometry, inGestureEvent)
  self._wtItemView:SetIsPressedState(false)
end

-- Original source @SelectionAssemblyDeposCellV1.lua, lines 376-378.
-- First live path: PRIMARY.debug.registry[number:7][number:7816][string:_OnHandleMouseButtonUpEvent]
SelectionAssemblyDeposCellV1.OnHandleMouseButtonUpEvent = function(uiIns)
  self._wtItemView:SetIsPressedState(false)
end

return SelectionAssemblyDeposCellV1
