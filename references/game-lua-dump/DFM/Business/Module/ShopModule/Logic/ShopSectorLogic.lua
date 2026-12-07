-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopSectorLogic
-- Debug sources: @ShopSectorLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopSectorLogic = {}

-- Original source @ShopSectorLogic.lua, lines 9-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopSectorLogic][string:GetSectorTypeByMid]
ShopSectorLogic.GetSectorTypeByMid = function(mid)
  local sectorTypeInfo = ShopSectorLogic.GetSectorInfoByMid(mid)
  if not sectorTypeInfo then
    logerror("ShopSectorLogic.GetSectorTypeByMid sectorTypeInfo is nil, mid:%s", mid)
    return nil
  end
  return sectorTypeInfo.TraderSectorID
end

-- Original source @ShopSectorLogic.lua, lines 18-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopSectorLogic][string:GetSectorInfoByMid]
ShopSectorLogic.GetSectorInfoByMid = function(mid)
  local bArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
  local merchantStruct = Server.ShopServer:GetMerchantStructById(mid)
  if not merchantStruct then
    logerror("ShopSectorLogic.GetSectorInfoByMid merchantStruct is nil, mid:%s", mid)
    return nil
  end
  local traderSectorType = bArenaShop and Module.Shop.Config.tabTraderSectorTypeArena or Module.Shop.Config.tabTraderSectorType
  for k, sectorInfo in pairs(traderSectorType) do
    if sectorInfo.QualityID == merchantStruct:GetPrestigeId() then
      return sectorInfo
    end
  end
  logerror("ShopSectorLogic.GetSectorInfoByMid not found, mid:%s", mid)
  return nil
end

-- Original source @ShopSectorLogic.lua, lines 35-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopSectorLogic][string:GetMidbySectorType]
ShopSectorLogic.GetMidbySectorType = function(sectorType)
  local bArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
  local traderSectorType = bArenaShop and Module.Shop.Config.tabTraderSectorTypeArena or Module.Shop.Config.tabTraderSectorType
  for k, sectorInfo in pairs(traderSectorType) do
    if sectorInfo.TraderSectorID == sectorType then
      local merchantStruct = Server.ShopServer:GetMerchantStructByPid(sectorInfo.QualityID)
      return merchantStruct and merchantStruct.merchantId or nil
    end
  end
end

-- Original source @ShopSectorLogic.lua, lines 46-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopSectorLogic][string:GetSectorTypeOrderIdxByMid]
ShopSectorLogic.GetSectorTypeOrderIdxByMid = function(mid)
  local merchantIdList = Server.ShopServer:GetMerchantIdList()
  for idx, v in ipairs(merchantIdList) do
    if mid == v then
      return idx
    end
  end
end

return ShopSectorLogic
