-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReconnectModule.ReconnectField
-- Debug sources: @ReconnectField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReconnectField = {}

-- Original source @ReconnectField.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:Ctor].<upvalue:log>
ReconnectField.Ctor = function(...)
  print("[ReconnectField]", ...)
end

-- Original source @ReconnectField.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:Ctor]
ReconnectField.Ctor__L19_25 = function(self)
  log("ReconnectField:Ctor")
  self._reconnectWindowHandle = nil
  self._dsInterfaceHandler = nil
  self._reconnectBHDTipView = nil
end

-- Original source @ReconnectField.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:GetReconnectWindowHandle]
ReconnectField.GetReconnectWindowHandle = function(self)
  loginfo("ReconnectField:GetReconnectWindowHandle", self._reconnectWindowHandle)
  return self._reconnectWindowHandle
end

-- Original source @ReconnectField.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:SetReconnectWindowHandle]
ReconnectField.SetReconnectWindowHandle = function(self, handle)
  loginfo("ReconnectField:SetReconnectWindowHandle", handle)
  self._reconnectWindowHandle = handle
end

-- Original source @ReconnectField.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:GetReconnectBHDTipView]
ReconnectField.GetReconnectBHDTipView = function(self)
  loginfo("ReconnectField:GetReconnectBHDTipView", self._reconnectBHDTipView)
  if self._reconnectBHDTipView then
    local bhdTipView = getfromweak(self._reconnectBHDTipView)
    return bhdTipView
  else
    return nil
  end
end

-- Original source @ReconnectField.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:SetReconnectBHDTipView]
ReconnectField.SetReconnectBHDTipView = function(self, bhdTipView)
  loginfo("ReconnectField:SetReconnectBHDTipView", bhdTipView)
  self._reconnectBHDTipView = makeweak(bhdTipView)
end

-- Original source @ReconnectField.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:GetDsInterfaceHandler]
ReconnectField.GetDsInterfaceHandler = function(self)
  return self._dsInterfaceHandler
end

-- Original source @ReconnectField.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:SetDsInterfaceHandler]
ReconnectField.SetDsInterfaceHandler = function(self, handle)
  self._dsInterfaceHandler = handle
end

-- Original source @ReconnectField.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectField][string:OnClearField]
ReconnectField.OnClearField = function(self)
  self._reconnectBHDTipView = nil
end

return ReconnectField
