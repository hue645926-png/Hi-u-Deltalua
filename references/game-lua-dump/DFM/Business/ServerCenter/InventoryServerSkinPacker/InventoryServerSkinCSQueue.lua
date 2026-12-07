-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue
-- Debug sources: @InventoryServerSkinCSQueue.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServerSkinCSQueue = {}

-- Original source @InventoryServerSkinCSQueue.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:Ctor]
InventoryServerSkinCSQueue.Ctor = function(self, callback)
  self._sending = {}
  self._recived = {}
  self._callback = callback
end

-- Original source @InventoryServerSkinCSQueue.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:Destroy]
InventoryServerSkinCSQueue.Destroy = function(self)
  self._sending = nil
  self._recived = nil
  self._callback = nil
end

-- Original source @InventoryServerSkinCSQueue.lua, lines 23-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:Req]
InventoryServerSkinCSQueue.Req = function(self, id)
  if id == nil then
    return
  end
  self._sending[id] = true
  self._recived[id] = false
  logwarning("InventoryServerSkinCSQueue, req", id)
end

-- Original source @InventoryServerSkinCSQueue.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:Res]
InventoryServerSkinCSQueue.Res = function(self, id)
  self._sending[id] = false
  self._recived[id] = true
  logwarning("InventoryServerSkinCSQueue, res", id)
  self:OnProcessCompleted()
end

-- Original source @InventoryServerSkinCSQueue.lua, lines 41-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:OnProcessCompleted]
InventoryServerSkinCSQueue.OnProcessCompleted = function(self)
  local bCompleted = self:GetCompleted()
  if not bCompleted then
    return
  end
  if self._callback == nil then
    return
  end
  self._callback()
end

-- Original source @InventoryServerSkinCSQueue.lua, lines 54-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServerSkinPacker.InventoryServerSkinCSQueue][string:GetCompleted]
InventoryServerSkinCSQueue.GetCompleted = function(self)
  if self._recived == nil then
    return false
  end
  for key, value in pairs(InventoryServerSkinCSQueue.IDs) do
    local flag = self._recived[value]
    if flag == nil or flag == false then
      return false
    end
  end
  return true
end

return InventoryServerSkinCSQueue
