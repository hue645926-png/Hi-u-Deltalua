-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonDragDropMask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDragDropMask = {}

-- Original source @CommonDragDropMask.lua, lines 14-16.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:Destroy]
CommonDragDropMask.CommonDragDropMask_Destroy = function(self)
end

-- Original source @CommonDragDropMask.lua, lines 22-24.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:BindDragEnter]
CommonDragDropMask.CommonDragDropMask_BindDragEnter = function(self, fEnterDelegate)
  self._fEnterDelegate = fEnterDelegate
end

-- Original source @CommonDragDropMask.lua, lines 26-28.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:BindDragOver]
CommonDragDropMask.CommonDragDropMask_BindDragOver = function(self, fOverDelegate)
  self._fOverDelegate = fOverDelegate
end

-- Original source @CommonDragDropMask.lua, lines 30-32.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:BindDragLeave]
CommonDragDropMask.CommonDragDropMask_BindDragLeave = function(self, fLeaveDelegate)
  self._fLeaveDelegate = fLeaveDelegate
end

-- Original source @CommonDragDropMask.lua, lines 34-36.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:BindDrop]
CommonDragDropMask.CommonDragDropMask_BindDrop = function(self, fDropDelegate)
  self._fDropDelegate = fDropDelegate
end

-- Original source @CommonDragDropMask.lua, lines 38-42.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:OnDragEnter]
CommonDragDropMask.CommonDragDropMask_OnDragEnter = function(self, InGeometry, InDragDropEvent, Operation)
  if self._fEnterDelegate then
    self._fEnterDelegate(InGeometry, InDragDropEvent, Operation)
  end
end

-- Original source @CommonDragDropMask.lua, lines 44-48.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:OnDragOver]
CommonDragDropMask.CommonDragDropMask_OnDragOver = function(self, InGeometry, InDragDropEvent, InOperation)
  if self._fOverDelegate then
    self._fOverDelegate(InGeometry, InDragDropEvent, InOperation)
  end
end

-- Original source @CommonDragDropMask.lua, lines 50-54.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:OnDragLeave]
CommonDragDropMask.CommonDragDropMask_OnDragLeave = function(self, InDragDropEvent, Operation)
  if self._fLeaveDelegate then
    self._fLeaveDelegate(InDragDropEvent, Operation)
  end
end

-- Original source @CommonDragDropMask.lua, lines 56-60.
-- First live path: PRIMARY._G[string:CommonDragDropMask][string:OnDrop]
CommonDragDropMask.CommonDragDropMask_OnDrop = function(self, InGeometry, InDragDropEvent, Operation)
  if self._fDropDelegate then
    self._fDropDelegate(InGeometry, InDragDropEvent, Operation)
  end
end

return CommonDragDropMask
