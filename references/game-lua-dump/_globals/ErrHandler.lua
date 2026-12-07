-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ErrHandler.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ErrHandler = {}

-- Original source @ErrHandler.lua, lines 10-12.
-- First live path: PRIMARY._G[string:ErrHandler][string:Ctor]
ErrHandler.ErrHandler_Ctor = function(self)
  self.OnErrHandleShowTip = LuaEvent:NewIns("ErrHandler.OnErrHandleShowTip", false)
end

-- Original source @ErrHandler.lua, lines 14-16.
-- First live path: PRIMARY._G[string:ErrHandler][string:HandleNetError]
ErrHandler.ErrHandler_HandleNetError = function(self, errcode, req)
  self.OnErrHandleShowTip:Invoke(errcode, req.__name)
end

-- Original source @ErrHandler.lua, lines 18-20.
-- First live path: PRIMARY._G[string:ErrHandler][string:HandleProtoError]
ErrHandler.ErrHandler_HandleProtoError = function(self, errcode, msgName)
  self.OnErrHandleShowTip:Invoke(errcode, msgName)
end

-- Original source @ErrHandler.lua, lines 22-24.
-- First live path: PRIMARY._G[string:ErrHandler][string:HandleClientError]
ErrHandler.ErrHandler_HandleClientError = function(self, req, errcode)
end

-- Original source @ErrHandler.lua, lines 26-28.
-- First live path: PRIMARY._G[string:ErrHandler][string:HandleMSDKError]
ErrHandler.ErrHandler_HandleMSDKError = function(self, errcode)
  self.OnErrHandleShowTip:Invoke(errcode, "MSDK")
end

return ErrHandler
