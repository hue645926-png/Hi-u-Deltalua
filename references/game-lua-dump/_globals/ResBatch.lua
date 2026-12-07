-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResBatch.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResBatch = {}

-- Original source @ResBatch.lua, lines 11-18.
-- First live path: PRIMARY._G[string:ResBatch][string:Ctor]
ResBatch.ResBatch_Ctor = function(self, batchName)
  self.batchName = batchName
  self.batchId = 0
  self.stubId = 0
  self.evtOnBatchComplete = LuaEvent:NewIns("ResBatch.evtOnBatchComplete", false)
  self.mapPath2Idx = {}
end

-- Original source @ResBatch.lua, lines 20-22.
-- First live path: PRIMARY._G[string:ResBatch][string:SetMapPath2Idx]
ResBatch.ResBatch_SetMapPath2Idx = function(self, mapPath2Idx)
  self.mapPath2Idx = mapPath2Idx
end

-- Original source @ResBatch.lua, lines 24-30.
-- First live path: PRIMARY._G[string:ResBatch][string:BindLoadCallback]
ResBatch.ResBatch_BindLoadCallback = function(self, fCallback, caller)
  if fCallback then
    self.evtOnBatchComplete:Bind(fCallback, caller)
    self.fCallback = fCallback
    self.caller = caller
  end
end

-- Original source @ResBatch.lua, lines 32-38.
-- First live path: PRIMARY._G[string:ResBatch][string:UnBindLoadCallback]
ResBatch.ResBatch_UnBindLoadCallback = function(self)
  if self.fCallback then
    self.evtOnBatchComplete:Unbind(self.fCallback, self.caller)
    self.fCallback = nil
    self.caller = nil
  end
end

-- Original source @ResBatch.lua, lines 40-46.
-- First live path: PRIMARY._G[string:ResBatch][string:Destroy]
ResBatch.ResBatch_Destroy = function(self)
  if not hasdestroy(self.evtOnBatchComplete) and self.evtOnBatchComplete:IsOwnerAlive() then
    self.evtOnBatchComplete:RemoveAllListener()
  end
  self.evtOnBatchComplete:Release()
end

return ResBatch
