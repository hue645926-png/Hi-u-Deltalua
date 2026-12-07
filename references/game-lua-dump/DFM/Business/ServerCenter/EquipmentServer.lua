-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.EquipmentServer
-- Debug sources: @EquipmentServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EquipmentServer = {}

-- Original source @EquipmentServer.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EquipmentServer][string:Ctor]
EquipmentServer.Ctor = function(self)
  self.Events = {
    evtSelectionChangeFinished = LuaEvent:NewIns("EquipmentServer.evtSelectionChangeFinished")
  }
end

-- Original source @EquipmentServer.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EquipmentServer][string:DoEquipPlaceItemsReq]
EquipmentServer.DoEquipPlaceItemsReq = function(self, fOnRefreshCallback)
  local function fOnReqCallback(res)
    if fOnRefreshCallback then
      fOnRefreshCallback(res.result == 0)
    end
    self.Events.evtSelectionChangeFinished:Invoke()
  end

  Server.InventoryServer:SyncInventoryChanged(fOnReqCallback, {allow_partly = true})
end

-- Original source @EquipmentServer.lua, lines 38-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EquipmentServer][string:DoSelectionOnlySyncItemsReq]
EquipmentServer.DoSelectionOnlySyncItemsReq = function(self, fOnRefreshCallback)
  local function fOnReqCallback(res)
    if fOnRefreshCallback then
      fOnRefreshCallback(res.result == 0)
    end
  end

  Server.InventoryServer:SyncInventoryChanged(fOnReqCallback, {allow_partly = true})
end

-- Original source @EquipmentServer.lua, lines 47-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EquipmentServer][string:DoSelectionBatchBuyReq]
EquipmentServer.DoSelectionBatchBuyReq = function(self, mallProps, totalPrice, fOnRefreshCallback)
  local req = pb.CSMallBatchBuyReq:New()
  req.props = mallProps
  req.total_prices = Server.ShopServer:GenTotalPricesForReq(totalPrice)
  req.exchange_type = EShopOptType.Purchase
  req.entrance_type = LogAnalysisTool.EMallExtranceType.Selection

  local function OnBatchBuyRes(res)
    if fOnRefreshCallback then
      fOnRefreshCallback(res.result == 0)
    end
    self.Events.evtSelectionChangeFinished:Invoke()
    for _, mallProp in ipairs(mallProps) do
      local shopItem = Server.ShopServer:GetShopItemByExchangeId(mallProp.exchange_id)
      if shopItem and shopItem:GetRawItemNum() ~= -1 then
        Server.ShopServer:_FetchGoodsLimit()
        break
      end
    end
  end

  req:Request(OnBatchBuyRes)
end

-- Original source @EquipmentServer.lua, lines 69-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EquipmentServer][string:OnDestroyServer]
EquipmentServer.OnDestroyServer = function(self)
end

return EquipmentServer
