-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonBubble.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonBubble = {}

-- Original source @DFCommonBubble.lua, lines 20-22.
-- First live path: PRIMARY._G[string:DFCommonBubble][string:Ctor]
DFCommonBubble.DFCommonBubble_Ctor = function(self)
  self._wtBubbleTxt = self:Wnd("DFTextBlock_35", UITextBlock)
end

-- Original source @DFCommonBubble.lua, lines 24-26.
-- First live path: PRIMARY._G[string:DFCommonBubble][string:OnOpen]
DFCommonBubble.DFCommonBubble_OnOpen = function(self)
end

-- Original source @DFCommonBubble.lua, lines 28-30.
-- First live path: PRIMARY._G[string:DFCommonBubble][string:Event]
DFCommonBubble.DFCommonBubble_Event = function(self, delegateName, fCallback, caller, ...)
end

-- Original source @DFCommonBubble.lua, lines 32-34.
-- First live path: PRIMARY._G[string:DFCommonBubble][string:RemoveEvent]
DFCommonBubble.DFCommonBubble_RemoveEvent = function(self, delegateName)
end

-- Original source @DFCommonBubble.lua, lines 45-47.
-- First live path: PRIMARY._G[string:DFCommonBubble][string:SetTxt]
DFCommonBubble.DFCommonBubble_SetTxt = function(self, txt)
  self._wtBubbleTxt:SetText(txt)
end

return DFCommonBubble
