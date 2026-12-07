-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Core.Library.deque
-- Debug sources: @deque.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local deque = {}

-- Original source @deque.lua, lines 4-8.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:push_right]
deque.new_push_right = function(self, x)
  self.tail = self.tail + 1
  self[self.tail] = x
end

-- Original source @deque.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:push_left]
deque.new_push_left = function(self, x)
  self[self.head] = x
  self.head = self.head - 1
end

-- Original source @deque.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:peek_right]
deque.new_peek_right = function(self)
  return self[self.tail]
end

-- Original source @deque.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:peek_left]
deque.new_peek_left = function(self)
  return self[self.head + 1]
end

-- Original source @deque.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:pop_right]
deque.new_pop_right = function(self)
  if self:is_empty() then
    return nil
  end
  local r = self[self.tail]
  self[self.tail] = nil
  self.tail = self.tail - 1
  return r
end

-- Original source @deque.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:pop_left]
deque.new_pop_left = function(self)
  if self:is_empty() then
    return nil
  end
  self.head = self.head + 1
  local r = self[self.head]
  self[self.head] = nil
  return r
end

-- Original source @deque.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:rotate_right]
deque.new_rotate_right = function(self, n)
  n = n or 1
  if self:is_empty() then
    return nil
  end
  for i = 1, n do
    self:push_left(self:pop_right())
  end
end

-- Original source @deque.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:rotate_left]
deque.new_rotate_left = function(self, n)
  n = n or 1
  if self:is_empty() then
    return nil
  end
  for i = 1, n do
    self:push_right(self:pop_left())
  end
end

-- Original source @deque.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:remove_left].<upvalue:_remove_at_internal>
deque.new_remove_left = function(self, idx)
  for i = idx, self.tail do
    self[i] = self[i + 1]
  end
  self.tail = self.tail - 1
end

-- Original source @deque.lua, lines 57-65.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:remove_right]
deque.new_remove_right = function(self, x)
  for i = self.tail, self.head + 1, -1 do
    if self[i] == x then
      _remove_at_internal(self, i)
      return true
    end
  end
  return false
end

-- Original source @deque.lua, lines 67-75.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:remove_left]
deque.new_remove_left__L67_75 = function(self, x)
  for i = self.head + 1, self.tail do
    if self[i] == x then
      _remove_at_internal(self, i)
      return true
    end
  end
  return false
end

-- Original source @deque.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:length]
deque.new_length = function(self)
  return self.tail - self.head
end

-- Original source @deque.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:is_empty]
deque.new_is_empty = function(self)
  return self:length() == 0
end

-- Original source @deque.lua, lines 85-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:contents]
deque.new_contents = function(self)
  local r = {}
  for i = self.head + 1, self.tail do
    r[i - self.head] = self[i]
  end
  return r
end

-- Original source @deque.lua, lines 93-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:iter_right]
deque.new_iter_right = function(self)
  local i = self.tail + 1
  return function()
    if i > self.head + 1 then
      i = i - 1
      return self[i]
    end
  end
end

-- Original source @deque.lua, lines 103-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new].<upvalue:methods>[string:iter_left]
deque.new_iter_left = function(self)
  local i = self.head
  return function()
    if i < self.tail then
      i = i + 1
      return self[i]
    end
  end
end

-- Original source @deque.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Library.deque][string:new]
deque.new = function()
  local r = {head = 0, tail = 0}
  return setmetatable(r, {__index = methods})
end

return deque
