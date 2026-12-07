-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.ShopStationLogic
-- Debug sources: @ShopStationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopStationLogic = {}

-- Original source @ShopStationLogic.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.ShopStationLogic][string:GetCurrencyComponent]
ShopStationLogic.GetCurrencyComponent = function()
  local character = Facade.GameFlowManager:GetCharacter()
  return character and character.CurrencyInGameComponent or nil
end

-- Original source @ShopStationLogic.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.ShopStationLogic][string:GetPlayerCurrency]
ShopStationLogic.GetPlayerCurrency = function()
  local currencyComp = ShopStationLogic.GetCurrencyComponent()
  if currencyComp then
    return currencyComp.CurrencyInGame
  end
  return 0
end

-- Original source @ShopStationLogic.lua, lines 23-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.ShopStationLogic][string:GetDeadbodyCurrency]
ShopStationLogic.GetDeadbodyCurrency = function()
  local currentDeadbody = Server.LootingServer:GetCurrentInteractingBox()
  if currentDeadbody then
    return currentDeadbody:GetDeadbodyCurrency()
  end
  return 0
end

return ShopStationLogic
