-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InsuranceServer
-- Debug sources: @InsuranceServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceServer = {}

-- Original source @InsuranceServer.lua, lines 15-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:Ctor]
InsuranceServer.Ctor = function(self)
  self.Events = {
    evtERefreshAllSlots = LuaEvent:NewIns("InsuranceServer.evtERefreshAllSlots"),
    evtRefreshTotalPrice = LuaEvent:NewIns("InsuranceServer.evtRefreshTotalPrice"),
    evtClearBuyList = LuaEvent:NewIns("InsuranceServer.evtClearBuyList"),
    evtHasNewBatch = LuaEvent:NewIns("InsuranceServer.evtHasNewBatch"),
    evtUpdateRedDot = LuaEvent:NewIns("InsuranceServer.evtUpdateRedDot"),
    evtNewBatchTipChanged = LuaEvent:NewIns("InsuranceServer.evtNewBatchTipChanged")
  }
  self.slots = {}
  self.buyList = {}
  self.redDot = false
  Facade.ProtoManager:AddNtfListener("CSInsuranceHasNewBatchNtf", self.OnCSInsuranceHasNewBatchNtf, self)
end

-- Original source @InsuranceServer.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:OnDestoryServer]
InsuranceServer.OnDestoryServer = function(self)
  Facade.ProtoManager:RemoveNtfListener("CSInsuranceHasNewBatchNtf", self.OnCSInsuranceHasNewBatchNtf, self)
  self:RemoveAllLuaEvent()
end

-- Original source @InsuranceServer.lua, lines 35-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:CreateItemSlot]
InsuranceServer.CreateItemSlot = function(self, match_id, map_id, end_time, reason, prop_array, info_array, player_seen, expires_in)
  local slot = InsuranceSlotStruct:New(match_id, map_id, end_time, reason, prop_array, info_array, player_seen, expires_in)
  table.insert(self.slots, slot)
end

-- Original source @InsuranceServer.lua, lines 49-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:SendInsuranceMarkAsSeenReq]
InsuranceServer.SendInsuranceMarkAsSeenReq = function(self, matchIdArray)
end

-- Original source @InsuranceServer.lua, lines 52-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:OnCSInsuranceHasNewBatchNtf]
InsuranceServer.OnCSInsuranceHasNewBatchNtf = function(self)
  logwarning("InsuranceServer:OnCSInsuranceHasNewBatchNtf")
  self.Events.evtHasNewBatch:Invoke()
  self.Events.evtUpdateRedDot:Invoke()
  self:SendGetHasNewBatchReq_Promise():Then(function(state)
    if state then
      self:SetShowNewBatchTip(true)
    end
  end)
end

-- Original source @InsuranceServer.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:SendGetHasNewBatchReq]
InsuranceServer.SendGetHasNewBatchReq = function(self, fReslove, fReject)
end

-- Original source @InsuranceServer.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:SendGetHasNewBatchReq_Promise]
InsuranceServer.SendGetHasNewBatchReq_Promise = function(self)
  local function cWrappedFunc(...)
    SafeCallBack(InsuranceServer.SendGetHasNewBatchReq, self, ...)()
  end

  return Promise:NewIns(cWrappedFunc)
end

-- Original source @InsuranceServer.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:ShouldShowNewBatchTip]
InsuranceServer.ShouldShowNewBatchTip = function(self)
  return self.redDot
end

-- Original source @InsuranceServer.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:SetShowNewBatchTip]
InsuranceServer.SetShowNewBatchTip = function(self, flag)
  flag = setdefault(flag, false)
  self.redDot = flag
  self.Events.evtNewBatchTipChanged:Invoke(self.redDot)
end

-- Original source @InsuranceServer.lua, lines 94-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:BuySelectItems]
InsuranceServer.BuySelectItems = function(self, buylist)
end

-- Original source @InsuranceServer.lua, lines 97-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:RequestClearAllSlots]
InsuranceServer.RequestClearAllSlots = function(self)
end

-- Original source @InsuranceServer.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:GetAllSlots]
InsuranceServer.GetAllSlots = function(self)
  return self.slots
end

-- Original source @InsuranceServer.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:GetSlotByMatchId]
InsuranceServer.GetSlotByMatchId = function(self, matchID)
  for _, slot in pairs(self.slots) do
    if slot._matchId == matchID then
      return slot
    end
  end
end

-- Original source @InsuranceServer.lua, lines 112-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:GetItem]
InsuranceServer.GetItem = function(self, gid, match_id)
  if match_id ~= nil then
    if self.slots[match_id] then
      local slot = self.slots[match_id]
      local items = slot:GetAllItems()
      if items[gid] then
        return items[gid]
      end
    end
  else
    for _, slot in pairs(self.slots) do
      local items = slot:GetAllItems()
      for _, insuranceItem in pairs(items) do
        if insuranceItem._gid == gid then
          return insuranceItem
        end
      end
    end
  end
  return nil
end

-- Original source @InsuranceServer.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:CheckItemHasConfig]
InsuranceServer.CheckItemHasConfig = function(self, ItemId)
  return ItemConfigTool.GetItemConfigById(ItemId) ~= nil
end

return InsuranceServer
