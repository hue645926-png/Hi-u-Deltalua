-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopEventLogic
-- Debug sources: @ShopEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopEventLogic = {}

-- Original source @ShopEventLogic.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:AddLobbyShopListeners]
ShopEventLogic.AddLobbyShopListeners = function()
  Server.RoleInfoServer.Events.evtPrestigeLvUpgraded:AddListener(ShopEventLogic.OnPrestigeLvUpgraded)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:AddListener(ShopEventLogic.UpdateMerchantIsUnlock)
  Server.ShopServer.Events.evtShopFinished:AddListener(ShopEventLogic.OnShopFinished)
  Server.ShopServer.Events.evtLabelNo1ConfigUpdated:AddListener(ShopEventLogic.OnLabelNo1ConfigUpdated)
  Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo:AddListener(ShopEventLogic.OnGetSOLChallengePlayerRollRoundInfo)
end

-- Original source @ShopEventLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:RemoveLobbyShopListeners]
ShopEventLogic.RemoveLobbyShopListeners = function()
  Server.RoleInfoServer.Events.evtPrestigeLvUpgraded:RemoveListener(ShopEventLogic.OnPrestigeLvUpgraded)
  Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock:RemoveListener(ShopEventLogic.UpdateMerchantIsUnlock)
  Server.ShopServer.Events.evtShopFinished:RemoveListener(ShopEventLogic.OnShopFinished)
  Server.ShopServer.Events.evtLabelNo1ConfigUpdated:RemoveListener(ShopEventLogic.OnLabelNo1ConfigUpdated)
  Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo:RemoveListener(ShopEventLogic.OnGetSOLChallengePlayerRollRoundInfo)
end

-- Original source @ShopEventLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OnPrestigeLvUpgraded]
ShopEventLogic.OnPrestigeLvUpgraded = function(mapPid2LvChange)
  ShopEventLogic.OpenPrestigeUnlockShopItemWindow(mapPid2LvChange)
end

-- Original source @ShopEventLogic.lua, lines 33-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OpenPrestigeUnlockShopItemWindow]
ShopEventLogic.OpenPrestigeUnlockShopItemWindow = function(mapPid2LvChange)
  local mapMid2UnlockedShopItems = Server.ShopServer:GeUnlockShopItemMapByPrestigeLvUp(mapPid2LvChange)
  if next(mapMid2UnlockedShopItems) then
    for merchantId, shopItemList in pairs(mapMid2UnlockedShopItems) do
      local shopItemsUnlockedMap = {}
      for _, shopItem in ipairs(shopItemList) do
        declare_if_nil(shopItemsUnlockedMap, shopItem.item.id, shopItem.item)
      end
      local shopItemsUnlocked = {}
      for id, item in pairs(shopItemsUnlockedMap) do
        table.insert(shopItemsUnlocked, item)
      end
      Module.Reward:OpenReputationLevelUpPanel(shopItemsUnlocked, merchantId, nil, nil)
    end
  end
end

-- Original source @ShopEventLogic.lua, lines 50-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:UpdateMerchantIsUnlock]
ShopEventLogic.UpdateMerchantIsUnlock = function(moduleType)
  local isUnlockedNew = false
  local mid = table.keyof(Module.Shop.Config.EUnlockId2MerchantId, moduleType)
  if mid ~= 0 then
    local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(moduleType)
    if moduleUnlockInfo and moduleUnlockInfo.bIsUnlocked and moduleUnlockInfo.unlock1Condition and 0 < moduleUnlockInfo.unlock1Condition then
      isUnlockedNew = moduleUnlockInfo.bIsUnlocked
    end
    Module.Shop.Field:SetIsMerchantUnlockNew(mid, isUnlockedNew)
  end
end

-- Original source @ShopEventLogic.lua, lines 62-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OnShopFinished]
ShopEventLogic.OnShopFinished = function(singlePropMsg)
  if singlePropMsg then
    local shopItemBuyInfo = singlePropMsg.shopItemBuyInfo
    local shopItem = shopItemBuyInfo.shopItem
    local needShowRewardPanel = ShopHelperTool.CheckIsNeedPopRewardPanel(shopItem)
    if needShowRewardPanel then
      if singlePropMsg.bSuccess then
        local title = ""
        if shopItem:GetExchangeType() == EShopOptType.Exchange then
          title = Module.Shop.Config.Loc.ExchangeSucceedTitle
        else
          title = Module.Shop.Config.Loc.ShopSucceedTitle
        end
        local change = singlePropMsg.prop_changes
        local gid = 0
        if change then
          for _, value in ipairs(change.prop_changes or {}) do
            local e = PropChangeType
            local t = value.change_type
            if value.prop and t == e.Add and value.prop.id == shopItem.item.id then
              gid = value.prop.gid
            end
          end
        end
        local tempItem = ItemHelperTool.LazyCreateCreateItemByPropInfo(shopItem.item:GetRawPropInfo())
        tempItem.num = shopItemBuyInfo.curBuyNum
        tempItem.gid = gid
        Module.Reward:OpenRewardPanel(title, nil, {tempItem}, nil, nil, nil, true)
      end
      Module.Reward:EnableNTFCall("Hero", true)
    end
    local bExtendItem = ShopHelperTool.CheckIsExtendItem(shopItem)
    if bExtendItem then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.ExtendItemTip, shopItem.item.name))
    end
    ShopEventLogic.OnExtItemChanged(shopItemBuyInfo)
  end
end

-- Original source @ShopEventLogic.lua, lines 106-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OnLabelNo1ConfigUpdated]
ShopEventLogic.OnLabelNo1ConfigUpdated = function(serverLabelNo1List)
  Module.Shop.Field:GenMid2PageInfoList()
  Module.Shop.Config.evtLabelNo1ConfigUpdated:Invoke(serverLabelNo1List or {})
end

-- Original source @ShopEventLogic.lua, lines 111-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OnExtItemChanged]
ShopEventLogic.OnExtItemChanged = function(shopItemBuyInfo)
  local shopItem = shopItemBuyInfo.shopItem and shopItemBuyInfo.shopItem.item
  local equipmentFeature = shopItem and shopItem:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  if bExtendItem and shopItem then
    local extInfoList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ExtIDByShop, 1)
    extInfoList = setdefault(extInfoList, {})
    table.insert(extInfoList, shopItem.id)
    Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.ExtIDByShop, extInfoList)
  end
end

-- Original source @ShopEventLogic.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopEventLogic][string:OnGetSOLChallengePlayerRollRoundInfo]
ShopEventLogic.OnGetSOLChallengePlayerRollRoundInfo = function()
  Server.ShopServer:FetchServerData()
end

return ShopEventLogic
