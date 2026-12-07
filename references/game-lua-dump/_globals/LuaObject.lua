-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaObject.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaObject = {}

-- Original source @LuaObject.lua, lines 4-6.
-- First live path: PRIMARY._G[string:LuaObject][string:Destroy]
LuaObject.LuaObject_Destroy = function(self)
  self:_ClearLuaEvent(true)
end

-- Original source @LuaObject.lua, lines 12-14.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:AddLuaEvent]
LuaObject.AirbrushView_Attributeri_AddLuaEvent = function(self, luaEvent, func, caller, bFollowEnableStatus)
  return trycall(self._AddLuaEvent, self, luaEvent, func, caller, bFollowEnableStatus)
end

-- Original source @LuaObject.lua, lines 16-35.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:_AddLuaEvent]
LuaObject.AirbrushView_Attributeri_AddLuaEvent__L16_35 = function(self, luaEvent, func, caller, bFollowEnableStatus)
  if not self._event_handle_map_ then
    self._event_handle_map_ = setmetatable({}, weakmeta)
  end
  local id
  local eventHandle = self._event_handle_map_[luaEvent]
  if not eventHandle then
    id, eventHandle = luaEvent:AddListener(func, caller, bFollowEnableStatus)
    self._event_handle_map_[luaEvent] = eventHandle
  end
  if eventHandle then
    eventHandle.enabled = true
    return eventHandle
  else
    logwarning("LuaObject:AddLuaEvent return nil for some reason, pls check.")
    return nil
  end
end

-- Original source @LuaObject.lua, lines 37-39.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:BindLuaEvent]
LuaObject.AirbrushView_Attributeri_BindLuaEvent = function(self, luaEvent, func, caller, bFollowEnableStatus)
  return trycall(self._BindLuaEvent, self, luaEvent, func, caller, bFollowEnableStatus)
end

-- Original source @LuaObject.lua, lines 41-60.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:_BindLuaEvent]
LuaObject.AirbrushView_Attributeri_BindLuaEvent__L41_60 = function(self, luaEvent, func, caller, bFollowEnableStatus)
  if not self._event_handle_map_ then
    self._event_handle_map_ = setmetatable({}, weakmeta)
  end
  local id
  local eventHandle = self._event_handle_map_[luaEvent]
  if not eventHandle then
    id, eventHandle = luaEvent:Bind(func, caller, bFollowEnableStatus)
    self._event_handle_map_[luaEvent] = eventHandle
  end
  if eventHandle then
    eventHandle.enabled = true
    return eventHandle
  else
    logwarning("LuaObject:AddLuaEvent return nil for some reason, pls check.")
    return nil
  end
end

-- Original source @LuaObject.lua, lines 62-64.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:RemoveLuaEvent]
LuaObject.AirbrushView_Attributeri_RemoveLuaEvent = function(self, luaEvent, bClear)
  return trycall(self._RemoveLuaEvent, self, luaEvent, bClear)
end

-- Original source @LuaObject.lua, lines 66-81.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:_RemoveLuaEvent]
LuaObject.AirbrushView_Attributeri_RemoveLuaEvent__L66_81 = function(self, luaEvent, bClear)
  if not self._event_handle_map_ then
    return
  end
  local eventHandle = self._event_handle_map_[luaEvent]
  if eventHandle then
    if bClear then
      luaEvent:RemoveListenerByHandle(eventHandle.id)
      self._event_handle_map_[luaEvent] = nil
    else
      eventHandle.enabled = false
    end
  end
end

-- Original source @LuaObject.lua, lines 83-85.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:UnbindLuaEvent]
LuaObject.AirbrushView_Attributeri_UnbindLuaEvent = function(self, luaEvent, bClear)
  return trycall(self._UnbindLuaEvent, self, luaEvent, bClear)
end

-- Original source @LuaObject.lua, lines 87-102.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:_UnbindLuaEvent]
LuaObject.AirbrushView_Attributeri_UnbindLuaEvent__L87_102 = function(self, luaEvent, bClear)
  if not self._event_handle_map_ then
    return
  end
  local eventHandle = self._event_handle_map_[luaEvent]
  if eventHandle then
    if bClear then
      luaEvent:UnbindByHandle(eventHandle.id)
      self._event_handle_map_[luaEvent] = nil
    else
      eventHandle.enabled = false
    end
  end
end

-- Original source @LuaObject.lua, lines 104-106.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:RemoveAllLuaEvent]
LuaObject.AirbrushView_Attributeri_RemoveAllLuaEvent = function(self, bClear)
  self:_ClearLuaEvent(bClear)
end

-- Original source @LuaObject.lua, lines 108-129.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:_ClearLuaEvent]
LuaObject.AirbrushView_Attributeri_ClearLuaEvent = function(self, bClear)
  if self._event_handle_map_ then
    for luaEvent, eventHandle in pairs(self._event_handle_map_) do
      if luaEvent and not hasdestroy(luaEvent) then
        if bClear then
          if luaEvent:IsMulticast() then
            luaEvent:RemoveListenerByHandle(eventHandle.id)
          else
            luaEvent:UnbindByHandle(eventHandle.id)
          end
        else
          eventHandle.enabled = false
        end
      end
    end
    if bClear then
      self._event_handle_map_ = setmetatable({}, weakmeta)
    end
  end
end

return LuaObject
