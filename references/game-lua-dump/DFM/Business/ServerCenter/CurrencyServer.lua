-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.CurrencyServer
-- Debug sources: @CurrencyServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CurrencyServer = {}

-- Original source @CurrencyServer.lua, lines 15-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:Ctor]
CurrencyServer.Ctor = function(self)
  self.Events = {
    evtCurrencyNumChanged = LuaEvent:NewIns("CurrencyServer.evtCurrencyNumChanged"),
    evtCurrencyInitExchangeConfig = LuaEvent:NewIns("CurrencyServer.evtCurrencyInitExchangeConfig"),
    evtCurrencyExchangeFinished = LuaEvent:NewIns("CurrencyServer.evtCurrencyExchangeFinished"),
    evtCurrencyRefreshDiamondNum = LuaEvent:NewIns("CurrencyServer.evtCurrencyRefreshDiamondNum")
  }
  self._clientDataList = {}
  self._serverDataList = {}
  self._ItemIdCurrencyIdDic = {}
  self._bindGroupList = {}
end

-- Original source @CurrencyServer.lua, lines 33-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnInitServer]
CurrencyServer.OnInitServer = function(self)
  self._tableConfig = Facade.TableManager:GetTable("CurrencyConfig")
  self:_InitClientData()
  self._tableConfig = nil
  Facade.ProtoManager:AddNtfListener("CSCurrencyChangeNtf", self._OnCSCurrencyChangeNtf, self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtCurrencyDataInit)
  self:AddLuaEvent(Server.InventoryServer.Events.evtCurrencyDataInit, self.OnInitServerData_Inventory, self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtCurrencyDataUpdate)
  self:AddLuaEvent(Server.InventoryServer.Events.evtCurrencyDataUpdate, self.OnUpdateServerData_Inventory, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  self:_AddAgentCurrencyNumChange(true)
end

-- Original source @CurrencyServer.lua, lines 48-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_AddAgentCurrencyNumChange]
CurrencyServer.AddAgentCurrencyNumChange = function(self, isBool)
  if isBool == true then
    self:AddLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, self._OnAgentCurrencyNumChange, self)
  else
    self:RemoveLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData)
  end
end

-- Original source @CurrencyServer.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnAgentCurrencyNumChange]
CurrencyServer.OnAgentCurrencyNumChange = function(self)
  self.Events.evtCurrencyNumChanged:Invoke()
end

-- Original source @CurrencyServer.lua, lines 60-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnDestroyServer]
CurrencyServer.OnDestroyServer = function(self)
  self._clientDataList = {}
  self._serverDataList = {}
  self:_AddAgentCurrencyNumChange()
end

-- Original source @CurrencyServer.lua, lines 69-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:FetchServerData]
CurrencyServer.FetchServerData = function(self)
  self:ReqAllCurrencyData()
  self:ReqCurrencyExchangeConfig()
end

-- Original source @CurrencyServer.lua, lines 75-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:ReqAllCurrencyData]
CurrencyServer.ReqAllCurrencyData = function(self)
  local oldDiamondNum = self:GetNumByItemId(ECurrencyItemId.Diamond)

  local function fOnCSGetCurrencyRes(res)
    if res.result == 0 then
      self:OnInitServerData(res.currencys)
      local newDiamondNum = self:GetNumByItemId(ECurrencyItemId.Diamond)
      self.Events.evtCurrencyRefreshDiamondNum:Invoke(oldDiamondNum, newDiamondNum)
    else
      logerror("[Currency] Server ReqAllCurrencyData res.result:" .. tostring(res.result))
    end
  end

  local req = pb.CSGetCurrencyReq:New()
  req:Request(fOnCSGetCurrencyRes)
end

-- Original source @CurrencyServer.lua, lines 91-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:ReqCurrencyExchangeConfig]
CurrencyServer.ReqCurrencyExchangeConfig = function(self)
  local function fOnCSGetExchangeInfoRes(res)
    if res.result == 0 then
      self:OnInitServerExchangeConfig(res.infos, res.limits)
      
      self.Events.evtCurrencyInitExchangeConfig:Invoke()
    else
      logerror("[Currency] Server fOnMallGetCurrencyExchangeRes res.result:" .. tostring(res.result))
    end
  end

  local req = pb.CSGetExchangeInfoReq:New()
  req:Request(fOnCSGetExchangeInfoRes)
end

-- Original source @CurrencyServer.lua, lines 106-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:ReqCurrencyExchange]
CurrencyServer.ReqCurrencyExchange = function(self, srcId, srcNum, dstId, callback)
  local function fCSCurrencyExchangeRes(res)
    local bSuccess = false
    
    if res.result == 0 and res.changes then
      bSuccess = true
      self:OnUpdateServerData(res.changes.currency_changes)
      self.Events.evtCurrencyNumChanged:Invoke()
      self.Events.evtCurrencyExchangeFinished:Invoke(true)
    else
      self.Events.evtCurrencyExchangeFinished:Invoke(false)
      logerror("[Currency] Server fOnMallCurrencyExchangeRes res.result:" .. tostring(res.result))
    end
    if callback then
      callback(bSuccess)
    end
  end

  local exchangeItemId, exchangeRatio = self:GetExchangeInfoByItemId(dstId)
  local src_prop = pb.CurrencyDesc:New()
  src_prop.id = srcId or 0
  src_prop.num = srcNum or 0
  local dst_prop = pb.CurrencyDesc:New()
  dst_prop.id = dstId or 0
  dst_prop.num = src_prop.num * exchangeRatio
  local req = pb.CSCurrencyExchangeReq:New()
  req.src_currency = src_prop
  req.dst_currency = dst_prop
  req:Request(fCSCurrencyExchangeRes)
end

-- Original source @CurrencyServer.lua, lines 142-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_InitClientData]
CurrencyServer.InitClientData = function(self)
  if self._tableConfig == nil then
    logerror("[Currency] Server InitClientData self._tableConfig is nil")
    return
  end
  CurrencyClientStruct.New = LuaObject.New
  for k, v in pairs(self._tableConfig) do
    if self._clientDataList[v.CurrencyID] then
      logwarning("[Currency] Server InitClientData CurrencyID exist:" .. tostring(v.CurrencyID))
    else
      self._clientDataList[v.CurrencyID] = CurrencyClientStruct:New(v)
      if v.ItemId > 0 and v.CurrencyType == ECurrencyType.Fake then
        self._serverDataList[v.ItemId] = CurrencyServerStruct:New(v.ItemId)
      end
      if v.ItemId > 0 then
        if self._ItemIdCurrencyIdDic[v.ItemId] then
          logwarning("[Currency] Server InitClientData ItemId exist:" .. tostring(v.ItemId))
        else
          self._ItemIdCurrencyIdDic[v.ItemId] = v.CurrencyID
        end
      end
      if v.BindType == ECurrencyBindType.BindAndUnbind then
        if self._bindGroupList[v.CurrencyID] then
          logwarning("[Currency] Server InitClientData BindAndUnbind CurrencyID exist:" .. tostring(v.CurrencyID))
        else
          self._bindGroupList[v.CurrencyID] = {
            [ECurrencyBindType.Unbind] = v.UnbindCurrencyId,
            [ECurrencyBindType.Bind] = v.BindCurrencyId,
            [ECurrencyBindType.BindAndUnbind] = v.CurrencyID
          }
        end
      end
    end
  end
end

-- Original source @CurrencyServer.lua, lines 182-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnInitServerData_Inventory]
CurrencyServer.OnInitServerData_Inventory = function(self, data)
  for _, currency in pairs(data) do
    if currency.id == ECurrencyItemId.UnBindBankNote then
      self:_OnInitServerDataInternal(currency.id, currency.num, currency.last_update_time)
      loginfo("CurrencyServer OnInitServerData_Inventory id:", tostring(currency.id), " num:", tostring(currency.num))
    elseif currency.id == ECurrencyItemId.SOLChallengeCoin then
      self:_OnInitServerDataInternal(currency.id, currency.num, currency.last_update_time)
      loginfo("CurrencyServer OnInitServerData_Inventory id:", tostring(currency.id), " num:", tostring(currency.num))
    elseif currency.id == ECurrencyItemId.ToDelete then
      logerror("CurrencyServer OnInitServerData_Inventory 下发了已被删除的绑定纸币，请检查 id:", tostring(currency.id), " num:", tostring(currency.num))
    end
  end
  self.Events.evtCurrencyNumChanged:Invoke()
end

-- Original source @CurrencyServer.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnInitServerData]
CurrencyServer.OnInitServerData = function(self, data)
  for _, currency in pairs(data) do
    if currency.id then
      self:_OnInitServerDataInternal(currency.id, currency.num, currency.last_update_time)
      loginfo("CurrencyServer OnInitServerData id:", tostring(currency.id), " num:", tostring(currency.num))
    end
  end
  self.Events.evtCurrencyNumChanged:Invoke()
end

-- Original source @CurrencyServer.lua, lines 207-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnInitServerDataInternal]
CurrencyServer.OnInitServerDataInternal = function(self, id, num, last_update_time)
  if self._serverDataList[id] then
    self._serverDataList[id]:InitNum(num, last_update_time)
  else
    self._serverDataList[id] = CurrencyServerStruct:New(id)
    self._serverDataList[id]:InitNum(num, last_update_time)
  end
end

-- Original source @CurrencyServer.lua, lines 226-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnUpdateServerData]
CurrencyServer.OnUpdateServerData = function(self, data)
  for _, currency in pairs(data) do
    if currency.currency_id then
      self:_OnUpdateServerDataInternal(currency.currency_id, currency.delta, currency.current_num)
    end
  end
  self.Events.evtCurrencyNumChanged:Invoke()
end

-- Original source @CurrencyServer.lua, lines 235-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnUpdateServerDataInternal]
CurrencyServer.OnUpdateServerDataInternal = function(self, id, delta, num)
  if self._serverDataList[id] then
    self._serverDataList[id]:OnUpdateNum(delta, num)
  else
    CurrencyServerStruct.New = LuaObject.New
    self._serverDataList[id] = CurrencyServerStruct:New(id)
    self._serverDataList[id]:OnUpdateNum(delta, num)
  end
end

-- Original source @CurrencyServer.lua, lines 245-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:OnInitServerExchangeConfig]
CurrencyServer.OnInitServerExchangeConfig = function(self, infos, limits)
  for _, info in pairs(infos) do
    self:_OnInitServerExchangeConfigInternal(info)
  end
  for _, limit in pairs(limits) do
    self:_OnInitServerCurrencyLimitInternal(limit)
  end
end

-- Original source @CurrencyServer.lua, lines 255-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnInitServerExchangeConfigInternal]
CurrencyServer.OnInitServerExchangeConfigInternal = function(self, info)
  if info == nil or info.item_id == nil or info.item_id == 0 then
    logerror("[Currency] Server _onInitServerExchangeConfigInternal info error")
    return
  end
  if self._serverDataList[info.item_id] then
    self._serverDataList[info.item_id]:SetExchangeInfo(info)
  else
    CurrencyServerStruct.New = LuaObject.New
    self._serverDataList[info.item_id] = CurrencyServerStruct:New(info.item_id)
    self._serverDataList[info.item_id]:SetExchangeInfo(info)
  end
end

-- Original source @CurrencyServer.lua, lines 270-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnInitServerCurrencyLimitInternal]
CurrencyServer.OnInitServerCurrencyLimitInternal = function(self, limit)
  if limit == nil or limit.id == nil or limit.id == 0 then
    logerror("[Currency] Server _OnInitServerCurrencyLimitInternal info error")
    return
  end
  if self._serverDataList[limit.id] then
    self._serverDataList[limit.id]:SetLimitInfo(limit.limit)
  else
    logwarning("[Currency] Server _OnInitServerCurrencyLimitInternal not have limit.id:", limit.id)
    return
  end
end

-- Original source @CurrencyServer.lua, lines 283-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetNum]
CurrencyServer.GetNum = function(self, id)
  local num = 0
  local clientData = self._clientDataList[id]
  if clientData then
    if clientData.BindType == ECurrencyBindType.BindAndUnbind then
      local unbindClientData = self._clientDataList[clientData.UnbindCurrencyId]
      if unbindClientData then
        num = self:GetNumByItemId(unbindClientData.ItemId)
      end
      local bindClientData = self._clientDataList[clientData.BindCurrencyId]
      if bindClientData then
        num = num + self:GetNumByItemId(bindClientData.ItemId)
      end
    else
      num = self:GetNumByItemId(clientData.ItemId)
    end
  else
    logerror("[CurrencyServer] GetNum _clientDataList can not find:" .. tostring(id))
  end
  return num
end

-- Original source @CurrencyServer.lua, lines 305-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetRealNum]
CurrencyServer.GetRealNum = function(self, id)
  local num = 0
  local clientData = self._clientDataList[id]
  if clientData then
    if clientData.BindType == ECurrencyBindType.BindAndUnbind then
      local unbindClientData = self._clientDataList[clientData.UnbindCurrencyId]
      if unbindClientData then
        num = self:GetRealNumByItemId(unbindClientData.ItemId)
      end
      local bindClientData = self._clientDataList[clientData.BindCurrencyId]
      if bindClientData then
        num = num + self:GetRealNumByItemId(bindClientData.ItemId)
      end
    elseif id == ECurrencyClientId.ConsumerCoupon then
      num = StoreLogic.GetConsumerCouponNum()
    else
      num = self:GetRealNumByItemId(clientData.ItemId)
    end
  else
    logerror("[CurrencyServer] GetNum _clientDataList can not find:" .. tostring(id))
  end
  return num
end

-- Original source @CurrencyServer.lua, lines 329-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetAllNum]
CurrencyServer.GetAllNum = function(self, id)
  local allNum = 0
  local unbindNum = 0
  local bindNum = 0
  local clientData = self._clientDataList[id]
  if clientData then
    if clientData.BindType == ECurrencyBindType.BindAndUnbind then
      local unbindClientData = self._clientDataList[clientData.UnbindCurrencyId]
      if unbindClientData then
        unbindNum = self:GetNumByItemId(unbindClientData.ItemId)
        allNum = allNum + unbindNum
      end
      local bindClientData = self._clientDataList[clientData.BindCurrencyId]
      if bindClientData then
        bindNum = self:GetNumByItemId(bindClientData.ItemId)
        allNum = allNum + bindNum
      end
    else
      allNum = self:GetNumByItemId(clientData.ItemId)
    end
  end
  return allNum, unbindNum, bindNum
end

-- Original source @CurrencyServer.lua, lines 353-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetNumByItemId]
CurrencyServer.GetNumByItemId = function(self, itemId)
  local num = 0
  if self._serverDataList[itemId] then
    num = self._serverDataList[itemId]:GetNum()
  else
    logerror("[CurrencyServer] GetNumByItemId _serverDataList can not find:" .. tostring(itemId))
  end
  return num
end

-- Original source @CurrencyServer.lua, lines 363-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetRealNumByItemId]
CurrencyServer.GetRealNumByItemId = function(self, itemId)
  local num = 0
  if self._serverDataList[itemId] then
    num = self._serverDataList[itemId]:GetRealNum()
  else
    logerror("[CurrencyServer] GetRealNumByItemId _serverDataList can not find:" .. tostring(itemId))
  end
  return num
end

-- Original source @CurrencyServer.lua, lines 373-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetNumLimitByItemId]
CurrencyServer.GetNumLimitByItemId = function(self, itemId)
  local limit = 0
  if self._serverDataList[itemId] then
    limit = self._serverDataList[itemId]:GetNumLimit()
  end
  return limit
end

-- Original source @CurrencyServer.lua, lines 381-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetName]
CurrencyServer.GetName = function(self, id)
  local name = ""
  if self._clientDataList[id] then
    name = self._clientDataList[id].CurrencyName
  end
  return name
end

-- Original source @CurrencyServer.lua, lines 389-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetCurrencyType]
CurrencyServer.GetCurrencyType = function(self, id)
  local currencyType = 0
  if self._clientDataList[id] then
    currencyType = self._clientDataList[id].CurrencyType
  end
  return currencyType
end

-- Original source @CurrencyServer.lua, lines 397-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetItemId]
CurrencyServer.GetItemId = function(self, id)
  local itemId = 0
  if self._clientDataList[id] then
    itemId = self._clientDataList[id].ItemId
  end
  return itemId
end

-- Original source @CurrencyServer.lua, lines 405-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetBindType]
CurrencyServer.GetBindType = function(self, id)
  local bindType = 0
  if self._clientDataList[id] then
    bindType = self._clientDataList[id].BindType
  end
  return bindType
end

-- Original source @CurrencyServer.lua, lines 413-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetUnbindId]
CurrencyServer.GetUnbindId = function(self, id)
  local unbindId = 0
  if self._clientDataList[id] then
    unbindId = self._clientDataList[id].UnbindCurrencyId
  end
  return unbindId
end

-- Original source @CurrencyServer.lua, lines 421-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetBindId]
CurrencyServer.GetBindId = function(self, id)
  local bindId = 0
  if self._clientDataList[id] then
    bindId = self._clientDataList[id].BindCurrencyId
  end
  return bindId
end

-- Original source @CurrencyServer.lua, lines 429-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetImgPath]
CurrencyServer.GetImgPath = function(self, id)
  local imgPath = ""
  if self._clientDataList[id] then
    imgPath = self._clientDataList[id].ImgPath
  end
  return imgPath
end

-- Original source @CurrencyServer.lua, lines 437-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetRichTxtImgId]
CurrencyServer.GetRichTxtImgId = function(self, id)
  local txt = ""
  if self._clientDataList[id] then
    txt = self._clientDataList[id].RichTxtImgId
  end
  return txt
end

-- Original source @CurrencyServer.lua, lines 445-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetTransactionDesc]
CurrencyServer.GetTransactionDesc = function(self, id)
  local transactionDesc = ""
  if self._clientDataList[id] then
    transactionDesc = self._clientDataList[id].TransactionDesc
  end
  return transactionDesc
end

-- Original source @CurrencyServer.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:IsCurrencyExist]
CurrencyServer.IsCurrencyExist = function(self, id)
  return self._clientDataList[id] ~= nil
end

-- Original source @CurrencyServer.lua, lines 457-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:ConvertCurrencyIdByItemId]
CurrencyServer.ConvertCurrencyIdByItemId = function(self, itemId)
  local currecyId = 0
  itemId = itemId or 0
  if 0 < itemId and self._ItemIdCurrencyIdDic[itemId] then
    currecyId = self._ItemIdCurrencyIdDic[itemId]
  end
  return currecyId
end

-- Original source @CurrencyServer.lua, lines 466-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:ConvertCurrencyId]
CurrencyServer.ConvertCurrencyId = function(self, id, bindType)
  if self:GetBindType(id) == ECurrencyBindType.None then
    return id
  end
  local convertId = id
  local convertSuc = false
  if id and bindType then
    for _, bindGroup in pairs(self._bindGroupList) do
      for tmpbindType, currencyId in pairs(bindGroup) do
        if currencyId == id then
          if bindGroup[bindType] then
            convertId = bindGroup[bindType]
            convertSuc = true
          end
          break
        end
      end
    end
  end
  return convertId, convertSuc
end

-- Original source @CurrencyServer.lua, lines 488-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetExchangeInfoByItemId]
CurrencyServer.GetExchangeInfoByItemId = function(self, itemId)
  local exchangeItemId = 0
  local exchangeRatio = 0
  local serverData = self._serverDataList[itemId]
  if serverData then
    exchangeItemId, exchangeRatio = serverData:GetExchangeInfo()
  end
  return exchangeItemId, exchangeRatio
end

-- Original source @CurrencyServer.lua, lines 498-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:GetStoreBuyItemId]
CurrencyServer.GetStoreBuyItemId = function(self, id)
  local storeItemId = 0
  if self._clientDataList[id] then
    storeItemId = self._clientDataList[id].StoreBuyItemId
  end
  return storeItemId
end

-- Original source @CurrencyServer.lua, lines 506-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnCSCurrencyChangeNtf]
CurrencyServer.OnCSCurrencyChangeNtf = function(self, ntf)
  if ntf.result == 0 and ntf.deposit_change and ntf.deposit_change.currency_changes then
    self:OnUpdateServerData_Inventory(ntf.deposit_change.currency_changes)
  end
end

-- Original source @CurrencyServer.lua, lines 513-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:_OnRelayConnected]
CurrencyServer.OnRelayConnected = function(self)
  self:ReqAllCurrencyData()
end

-- Original source @CurrencyServer.lua, lines 521-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:RefreshCurrencyNum]
CurrencyServer.RefreshCurrencyNum = function(self, itemId, delta, num)
  if self._serverDataList[itemId] then
    self._serverDataList[itemId]:OnUpdateNum(delta, num)
  end
  self.Events.evtCurrencyNumChanged:Invoke()
end

-- Original source @CurrencyServer.lua, lines 531-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:SetCurrencyLimit]
CurrencyServer.SetCurrencyLimit = function(self, itemId, limit)
  if self._serverDataList[itemId] then
    self._serverDataList[itemId]:SetLimitInfo(limit)
  end
end

-- Original source @CurrencyServer.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CurrencyServer][string:RegisterFakeCurrency]
CurrencyServer.RegisterFakeCurrency = function(self, id, itemId)
  self._serverDataList[itemId] = CurrencyServerStruct:New(itemId)
end

return CurrencyServer
