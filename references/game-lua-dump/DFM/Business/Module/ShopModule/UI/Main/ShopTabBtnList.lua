-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList
-- Debug sources: @ShopTabBtnList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopTabBtnList = {}

-- Original source @ShopTabBtnList.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:Ctor]
ShopTabBtnList.Ctor = function(self)
  self._wtScrollForTabs = self:Wnd("ScrollBox_ForTabs", UIScrollBox)
end

-- Original source @ShopTabBtnList.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnOpen]
ShopTabBtnList.OnOpen = function(self)
  self:GenLiveTabList()
  self:AddLuaEvent(Server.ShopServer.Events.evtShopOptTypeChanged, self.OnShopOptTypeChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self.RefreshShopItems, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.RefreshShopItems, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self.OnTargetExchangeIdChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self.OnTargetMerchantIdChanged, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.RefreshShopItems, self)
end

-- Original source @ShopTabBtnList.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:GenLiveTabList]
ShopTabBtnList.GenLiveTabList = function(self)
  self:_PreInitSubTabList()
  self:_InitFilter()
end

-- Original source @ShopTabBtnList.lua, lines 32-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_PreInitSubTabList]
ShopTabBtnList.PreInitSubTabList = function(self)
  self._tabStartIndexToJump = 1
  self._tabSubStartIndexToJump = 1
  Facade.UIManager:RemoveSubUIByParent(self, self._wtScrollForTab)
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.FliterFunction then
    local fShopItemFilterFunc = Module.Shop.Field:GetShopItemFliterFunc()
    self:_PreInitSubTabListByFlitFunc(fShopItemFilterFunc)
  elseif curShopFlitType == EShopFlitType.ExchangeId then
    local curTargetExchangeId = Module.Shop.Field:GetTargetExchangeId()
    self:_PreInitSubTabListByExchangeId(curTargetExchangeId)
  else
    local curTargetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    self:_PreInitSubTabListByMerchantId(curTargetMerchantId)
  end
end

-- Original source @ShopTabBtnList.lua, lines 51-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_PreInitSubTabListByFlitFunc]
ShopTabBtnList.PreInitSubTabListByFlitFunc = function(self, fShopItemFilterFunc)
  if fShopItemFilterFunc then
    local weakUIIns, instanceId = Module.CommonWidget:CreateMainTabLiveS2V1(self, self._wtScrollForTabs, nil, -1)
    local commonMainTabLive = getfromweak(weakUIIns)
    if commonMainTabLive then
      commonMainTabLive:SetTabTitle(Module.Shop.Config.Loc.ExchangeFliter)
      local weakUIIns, instanceId = Module.CommonWidget:CreateSubTabLiveS2V1(self, commonMainTabLive.newVerticalBox, nil, 0)
      local commonSubTabLive = getfromweak(weakUIIns)
      commonMainTabLive:AddSubTabLiveToList(commonSubTabLive)
      commonSubTabLive:SetItemSymbolByPath(Module.CommonWidget.Config.ResList.CommonAllTabImgPath)
    end
  end
end

-- Original source @ShopTabBtnList.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_PreInitSubTabListByExchangeId]
ShopTabBtnList.PreInitSubTabListByExchangeId = function(self, curTargetExchangeId)
  if curTargetExchangeId then
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangeId)
    local curTargetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    assertlog(curTargetMerchantId == shopItem.merchantId, "要跳转的商品不符合当前选中商人,请检查")
    self:_CommonInitSubTabListByParams(curTargetMerchantId, shopItem)
  end
end

-- Original source @ShopTabBtnList.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_PreInitSubTabListByMerchantId]
ShopTabBtnList.PreInitSubTabListByMerchantId = function(self, curTargetMerchantId)
  self:_CommonInitSubTabListByParams(curTargetMerchantId)
end

-- Original source @ShopTabBtnList.lua, lines 79-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_CommonInitSubTabListByParams]
ShopTabBtnList.CommonInitSubTabListByParams = function(self, curTargetMerchantId, shopItem)
  if curTargetMerchantId then
    local mapMainId2PageInfoList = Module.Shop.Field:GetPageInfoMapByMid(curTargetMerchantId)
    editordump(mapMainId2PageInfoList)
    local sortTabList = {}
    for mainId, pageInfoRowList in pairs(mapMainId2PageInfoList) do
      table.insert(sortTabList, {mainId = mainId, pageInfoRowList = pageInfoRowList})
    end
    table.sort(sortTabList, function(a, b)
      return a.mainId < b.mainId
    end)
    local bNeedFindJumpIdx = shopItem ~= nil
    for mainIdx, sortTabInfo in ipairs(sortTabList) do
      local mainId = sortTabInfo.mainId
      local pageInfoRowList = sortTabInfo.pageInfoRowList
      local weakUIIns, instanceId = Module.CommonWidget:CreateMainTabLiveS2V1(self, self._wtScrollForTabs, nil, pageInfoRowList[1].LabelNo1)
      local commonMainTabLive = getfromweak(weakUIIns)
      commonMainTabLive:SetTabTitle(pageInfoRowList[1].LabelNo1Name)
      local length = #pageInfoRowList
      if 1 < length then
        local weakUIIns, instanceId = Module.CommonWidget:CreateSubTabLiveS2V1(self, commonMainTabLive.newVerticalBox, nil, 0)
        local commonSubTabLive = getfromweak(weakUIIns)
        commonMainTabLive:AddSubTabLiveToList(commonSubTabLive)
        commonMainTabLive:SetArrowDisplay(true)
        commonSubTabLive:SetItemSymbolByPath(Module.CommonWidget.Config.ResList.CommonAllTabImgPath)
        for subIdx, pageInfoRow in ipairs(pageInfoRowList) do
          local subId = pageInfoRow.LabelNo2
          loginfo("当前商店页签:", mainId, subId, "Order:", pageInfoRow.PageOrder)
          if subId then
            local weakUIIns, instanceId = Module.CommonWidget:CreateSubTabLiveS2V1(self, commonMainTabLive.newVerticalBox, nil, pageInfoRow.LabelNo2)
            local commonSubTabLive = getfromweak(weakUIIns)
            commonMainTabLive:AddSubTabLiveToList(commonSubTabLive)
            commonSubTabLive:SetTabTitle(pageInfoRow.LabelNo2Name)
          end
          if bNeedFindJumpIdx and shopItem.labelNo1 == mainId and shopItem.labelNo2 == subId then
            self._tabStartIndexToJump = mainIdx
            self._tabSubStartIndexToJump = subIdx + 1
            bNeedFindJumpIdx = false
            logwarning("ShopModuleJump 当前需要跳转到目标页签[父子]：", mainIdx, subIdx)
          end
        end
      else
        commonMainTabLive:SetArrowDisplay(false)
        if bNeedFindJumpIdx and shopItem.labelNo1 == mainId then
          self._tabStartIndexToJump = mainIdx
          self._tabSubStartIndexToJump = 1
          bNeedFindJumpIdx = false
          logwarning("ShopModuleJump 当前需要跳转到目标页签[只有父]：", mainIdx, 1)
        end
      end
    end
  end
end

-- Original source @ShopTabBtnList.lua, lines 155-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_InitFilter]
ShopTabBtnList.InitFilter = function(self)
  self._mainTabs = {}
  self._subTabs = {}
  for idx, mainTab in pairs(self:Wnd("ScrollBox_ForTabs", UIScrollBox):GetAllChildren()) do
    local mainTabIdx = idx + 1
    self._mainTabs[mainTabIdx] = mainTab
    local subTabIdx = 0
    if mainTab.GetSubTabLiveList then
      for _, subTab in pairs(mainTab:GetSubTabLiveList()) do
        subTabIdx = subTabIdx + 1
        self._subTabs[mainTabIdx] = self._subTabs[mainTabIdx] or {}
        self._subTabs[mainTabIdx][subTabIdx] = subTab
      end
    end
  end
  local tabsParams = {
    mainTabList = self._mainTabs,
    subTabList = self._subTabs,
    tabStartIndex = self._tabStartIndexToJump,
    tabSubStartIndex = self._tabSubStartIndexToJump,
    fMainTabCallback = self._OnMainTabClicked,
    fSubTabCallback = self._OnSubTabClicked,
    caller = self,
    bAllowClickOnSameTab = true,
    bCallOnCreate = true
  }
  self._wtTabComponent = Module.CommonWidget:CreateTabComponent(tabsParams)
end

-- Original source @ShopTabBtnList.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_OnMainTabClicked]
ShopTabBtnList.OnMainTabClicked = function(self, mainIndex, subIndex, component)
  logwarning("_OnMainTabClicked(mainIndex, subIndex, component)", mainIndex, subIndex, component)
  self:_FetchShopItemsByTab(mainIndex, subIndex)
end

-- Original source @ShopTabBtnList.lua, lines 192-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_OnSubTabClicked]
ShopTabBtnList.OnSubTabClicked = function(self, mainIndex, subIndex, component)
  self:_FetchShopItemsByTab(mainIndex, subIndex)
end

-- Original source @ShopTabBtnList.lua, lines 197-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnShopOptTypeChanged]
ShopTabBtnList.OnShopOptTypeChanged = function(self, optType)
  if not Module.Shop.Field:GetTargetExchangeId() then
    self:GenLiveTabList()
  end
end

-- Original source @ShopTabBtnList.lua, lines 203-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnTargetExchangeIdChanged]
ShopTabBtnList.OnTargetExchangeIdChanged = function(self, curTargetExchangId)
  if curTargetExchangId then
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangId)
    local curTargetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    if shopItem.merchantId ~= curTargetMerchantId then
      Module.Shop.Field:SetCurTargetMerchantId(shopItem.merchantId)
    end
    self:GenLiveTabList()
  end
end

-- Original source @ShopTabBtnList.lua, lines 214-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnTargetMerchantIdChanged]
ShopTabBtnList.OnTargetMerchantIdChanged = function(self, curTargetMerchantId)
  if curTargetMerchantId then
    self:GenLiveTabList()
  end
end

-- Original source @ShopTabBtnList.lua, lines 220-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:RefreshShopItems]
ShopTabBtnList.RefreshShopItems = function(self)
  local mainIndex, subIndex = self._wtTabComponent:GetCurrentIndex()
  self:_FetchShopItemsByTab(mainIndex, subIndex)
end

-- Original source @ShopTabBtnList.lua, lines 225-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:_FetchShopItemsByTab]
ShopTabBtnList.FetchShopItemsByTab = function(self, mainIndex, subIndex)
  local fShopItemFilterFunc = Module.Shop.Field:GetShopItemFliterFunc()
  if fShopItemFilterFunc then
    logwarning("_FetchShopItemsByTab 筛选兑换")
    local allPageIdList = Module.Shop.Field:GetAllTabPageIdList()
    Server.ShopServer:FreshFliterPageShopItems(allPageIdList, fShopItemFilterFunc)
  elseif self._mainTabs and self._subTabs then
    local mainTab = self._mainTabs[mainIndex]
    local subTab = self._subTabs[mainIndex] and self._subTabs[mainIndex][subIndex] or nil
    if mainTab and subTab then
      logwarning("_FetchShopItemsByTab mainTab.tabId, subTab.tabId", mainTab.tabId, subTab.tabId, hasdestroy(mainTab), hasdestroy(subTab))
      Server.ShopServer:FreshPageShopItems(mainTab.tabId, subTab.tabId)
    elseif mainTab then
      logwarning("_FetchShopItemsByTab mainTab.tabId, subTab.tabId", mainTab.tabId, hasdestroy(mainTab))
      Server.ShopServer:FreshPageShopItems(mainTab.tabId, 0)
    end
  end
end

-- Original source @ShopTabBtnList.lua, lines 246-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnShopFinished]
ShopTabBtnList.OnShopFinished = function(self, singlePropMsg)
  if singlePropMsg.bSuccess then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopBuySuccess)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopBuyError)
  end
  local shopItem = singlePropMsg.shopItemBuyInfo.shopItem
  if shopItem:GetRawItemNum() == -1 then
    self:RefreshShopItems()
  end
end

-- Original source @ShopTabBtnList.lua, lines 259-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopTabBtnList][string:OnClose]
ShopTabBtnList.OnClose = function(self)
end

return ShopTabBtnList
