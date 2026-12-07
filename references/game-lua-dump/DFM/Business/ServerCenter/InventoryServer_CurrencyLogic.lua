-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_CurrencyLogic
-- Debug sources: @InventoryServer_CurrencyLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_CurrencyLogic = {}

-- Original source @InventoryServer_CurrencyLogic.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:Ctor]
InventoryServer_CurrencyLogic.Ctor = function(self)
  self._currencyId2Num = {}
  self._currencyId2OriNum = {}
  self._mapCurrencyId2MaxLimit = {}
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:_FetchServerProcessCurrencyNum]
InventoryServer_CurrencyLogic.FetchServerProcessCurrencyNum = function(self, currency, currency_limit)
  self._currencyId2Num = {}
  self._mapCurrencyId2MaxLimit = {
    [ECurrencyItemId.UnBindBankNote] = currency_limit
  }
  for _, CurrencyInfo in ipairs(currency) do
    self._currencyId2OriNum[CurrencyInfo.id] = CurrencyInfo.num
    local correctNum = self:CheckCurrencyLimit(CurrencyInfo.id, CurrencyInfo.num)
    self._currencyId2Num[CurrencyInfo.id] = correctNum
    CurrencyInfo.num = correctNum
  end
  self.Events.evtCurrencyDataInit:Invoke(currency)
  self.Events.evtCurrencyUpdated:Invoke()
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 36-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:ProcessPbCurrencyChange_Delta]
InventoryServer_CurrencyLogic.ProcessPbCurrencyChange_Delta = function(self, currencyChange)
  for _, change in pairs(currencyChange) do
    if change.delta and change.currency_id then
      self:_InternalProcessCurrencyNum(change)
    end
  end
  editordump(self._currencyId2Num)
  self.Events.evtCurrencyDataUpdate:Invoke(currencyChange)
  self.Events.evtCurrencyUpdated:Invoke()
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 50-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:_InternalProcessCurrencyNum]
InventoryServer_CurrencyLogic.InternalProcessCurrencyNum = function(self, change)
  local svrCurrentNum = change.current_num
  local changeValue = change.delta
  local currencyId = change.currency_id
  currencyId = setdefault(currencyId, ECurrencyItemId.UnBindBankNote)
  self._currencyId2OriNum[currencyId] = svrCurrentNum
  local correctNum = self:CheckCurrencyLimit(currencyId, svrCurrentNum)
  self._currencyId2Num[currencyId] = correctNum
  change.current_num = correctNum
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:CheckCurrencyLimit]
InventoryServer_CurrencyLogic.CheckCurrencyLimit = function(self, id, num)
  return num
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:TryGetCurrencyLimitById]
InventoryServer_CurrencyLogic.TryGetCurrencyLimitById = function(self, currencyItemId)
  return self._mapCurrencyId2MaxLimit and self._mapCurrencyId2MaxLimit[currencyItemId] or nil
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 82-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:TryInvokeCurrencyLimitById]
InventoryServer_CurrencyLogic.TryInvokeCurrencyLimitById = function(self, currencyItemId, verifyNum)
  local maxLimitNum = self:TryGetCurrencyLimitById(currencyItemId)
  local fillPercent = verifyNum / maxLimitNum
  local bNotify = false
  if 1 <= fillPercent then
    fillPercent = 1
    bNotify = true
  end
  if bNotify then
    self.Events.evtCurrencyMaxLimitKeyFrame:Invoke(currencyItemId, fillPercent)
  end
end

-- Original source @InventoryServer_CurrencyLogic.lua, lines 99-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_CurrencyLogic][string:GetPlayerCurrencyNum]
InventoryServer_CurrencyLogic.GetPlayerCurrencyNum = function(self, currencyClientType)
  currencyClientType = setdefault(currencyClientType, ECurrencyClientType.OnlyUnBind)
  local currencyIds = MapCurrencyClientType2Ids[currencyClientType]
  local currencyNum = 0
  for _, currencyId in pairs(currencyIds) do
    currencyNum = currencyNum + (Server.CurrencyServer:GetNumByItemId(currencyId) or 0)
  end
  return currencyNum
end

return InventoryServer_CurrencyLogic
