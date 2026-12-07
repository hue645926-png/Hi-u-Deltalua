-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopServer = {}

-- Original source @ShopServer.lua, lines 506-533.
-- First live path: PRIMARY.debug.registry[number:23156]
ShopServer.ShopServer = function(self, dt)
  if self.lastBuyPanicSItem and self.lastBuyPanicSItem:GetIsPanicSItem() then
    local data = self:_Data()
    if table.contains(data.curMixShopItems, self.lastBuyPanicSItem) then
      self:_DoFreshPansicShopItem(self.lastBuyPanicSItem.exchangeId)
    end
  end
  if self._shopType == Server.ShopServer.ShopType.Normal then
    self:SyncServerLimitGoods()
  end
  self:SyncServerGuidPrice()
  self:SyncServerGoodsVersion()
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameflow ~= EGameFlowStageType.Login and gameflow ~= EGameFlowStageType.None and gameflow ~= EGameFlowStageType.Game then
    self:RefreshCacheLabelConfig()
    self:RefreshCacheSItemList()
    self:SyncSItemAndLabelNo1Info()
  end
end

return ShopServer
