-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopStationServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopStationServer = {}

-- Original source @ShopStationServer.lua, lines 398-420.
-- First live path: PRIMARY.debug.registry[number:1147]
ShopStationServer.ShopStationServer = function(self, bSuccess, newCurrency)
  if bSuccess then
    local simulationMoves = self:_CollectPreviewSimulationMoves()
    self._bpShopStation:UpdateRequestPruchseInfo(self._lastBuyRequest)
    self:_InitBuyListData()
    Server.LootingServer:AddPendingItemMoveEvents(simulationMoves)
  else
  end
  self._lastBuyRequest = nil
  local character = Facade.GameFlowManager:GetCharacter()
  local comp = character.CurrencyInGameComponent
  comp.CurrencyInGame = newCurrency
  self.Events.evtPostClientNotifyBuyResult:Invoke(bSuccess)
end

return ShopStationServer
