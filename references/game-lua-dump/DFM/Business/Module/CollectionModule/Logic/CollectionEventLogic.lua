-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic
-- Debug sources: @CollectionEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionEventLogic = {}

-- Original source @CollectionEventLogic.lua, lines 15-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:AddListeners]
CollectionEventLogic.AddListeners = function(...)
  Server.CollectionServer.Events.evtCollectionUsePropSucess:AddListener(CollectionEventLogic.OnUsePropSucess)
  Server.CollectionServer.Events.evtCollectionOpenBoxSuccess:AddListener(CollectionEventLogic.OnOpenBoxSucess)
  Server.CollectionServer.Events.evtCollectionPropReachMaxNum:AddListener(CollectionEventLogic.OnPropReachMaxNum)
  Server.CollectionServer.Events.evtUpdateCollectionData:AddListener(CollectionEventLogic.OnUpdateCollectionData)
  Server.CollectionServer.Events.evtFetchCollectionData:AddListener(CollectionEventLogic.OnFetchCollectionData)
  Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes:AddListener(CollectionEventLogic.OnWeaponSkinApplied)
  Server.MatchServer.Events.evtStartMatching:AddListener(CollectionEventLogic.OnStartMatching)
  Server.RewardServer.Events.evtOpenBlindBoxWithBoxItem:AddListener(CollectionEventLogic.OnOpenBlindBoxWithBoxItem)
end

-- Original source @CollectionEventLogic.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:RemoveListeners]
CollectionEventLogic.RemoveListeners = function(...)
  Server.CollectionServer.Events.evtCollectionUsePropSucess:RemoveListener(CollectionEventLogic.OnUsePropSucess)
  Server.CollectionServer.Events.evtCollectionOpenBoxSuccess:RemoveListener(CollectionEventLogic.OnOpenBoxSucess)
  Server.CollectionServer.Events.evtCollectionPropReachMaxNum:RemoveListener(CollectionEventLogic.OnPropReachMaxNum)
  Server.CollectionServer.Events.evtUpdateCollectionData:RemoveListener(CollectionEventLogic.OnUpdateCollectionData)
  Server.CollectionServer.Events.evtFetchCollectionData:RemoveListener(CollectionEventLogic.OnFetchCollectionData)
  Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes:RemoveListener(CollectionEventLogic.OnWeaponSkinApplied)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(CollectionEventLogic.OnStartMatching)
  Server.RewardServer.Events.evtOpenBlindBoxWithBoxItem:RemoveListener(CollectionEventLogic.OnOpenBlindBoxWithBoxItem)
end

-- Original source @CollectionEventLogic.lua, lines 37-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnOpenBoxSucess]
CollectionEventLogic.OnOpenBoxSucess = function(res)
  local dataChange = res.change
  local itemList = {}
  for i, propChange in ipairs(dataChange.prop_changes) do
    if propChange.prop.num > 0 and (propChange.change_type == PropChangeType.Add or propChange.change_type == PropChangeType.Modify or propChange.change_type == PropChangeType.PropChangeNone) then
      local item = ItemBase:NewIns(propChange.prop.id)
      item:SetRawPropInfo(propChange.prop)
      item.num = propChange.delta_num or propChange.prop.num
      table.insert(itemList, item)
    end
  end
  if res.send_by_mail == true then
  end
  for _, change in pairs(dataChange.currency_changes) do
    if change.delta and 0 < change.delta and change.currency_id then
      local item = ItemBase:NewIns(change.currency_id, change.delta)
      item.src_id = change.src_id
      table.insert(itemList, item)
    end
  end
  Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, nil, itemList, nil, false, false, true)
end

-- Original source @CollectionEventLogic.lua, lines 64-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnUsePropSucess]
CollectionEventLogic.OnUsePropSucess = function(res, usedItems)
  if usedItems then
    for index, item in ipairs(usedItems) do
      local itemConfigRow = ItemConfigTool.GetItemConfigById(item.id)
      if itemConfigRow and itemConfigRow.UsageTip ~= nil and itemConfigRow.UsageTip ~= "" then
        Module.CommonTips:ShowSimpleTip(itemConfigRow.UsageTip)
      end
    end
  end
  local itemList = {}
  if res.related_change then
    local relatedChange = res.related_change.prop_changes
    for i, propChange in ipairs(relatedChange) do
      if propChange.prop.num > 0 and (propChange.change_type == PropChangeType.Add or propChange.change_type == PropChangeType.PropChangeNone) then
        local item = ItemBase:NewIns(propChange.prop.id)
        item:SetRawPropInfo(propChange.prop)
        item.num = propChange.delta_num or propChange.prop.num
        table.insert(itemList, item)
      end
    end
  end
  if res.data_change then
    local dataChange = res.data_change
    for i, propChange in ipairs(dataChange) do
      if propChange.prop.num > 0 and (propChange.change_type == PropChangeType.Add or propChange.change_type == PropChangeType.PropChangeNone) then
        local item = ItemBase:NewIns(propChange.prop.id)
        item:SetRawPropInfo(propChange.prop)
        item.num = propChange.delta_num or propChange.prop.num
        table.insert(itemList, item)
      end
    end
  end
  Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, nil, itemList, nil, false, false, true)
end

-- Original source @CollectionEventLogic.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnPropReachMaxNum]
CollectionEventLogic.OnPropReachMaxNum = function(reachMaxNumPropId)
  Facade.ConfigManager:SetUserArray(string.format("%s_CacheCollectionPropReachMaxNum", Facade.ConfigManager:GetString("LastServerKey", "") or "UnkownServerKey"), {})
  Module.CommonTips:ShowSimpleTip(Module.Collection.Config.Loc.PropReachMaxNum)
end

-- Original source @CollectionEventLogic.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnStartMatching]
CollectionEventLogic.OnStartMatching = function()
  local skinPropInfoList = Module.Collection:GetWeaponSkinsCarring()
  Server.CollectionServer:SetWeaponSkinsCarring(skinPropInfoList)
end

-- Original source @CollectionEventLogic.lua, lines 109-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnUpdateCollectionData]
CollectionEventLogic.OnUpdateCollectionData = function(itemsChanged)
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  local uiIns = getfromweak(currentStackUI)
  if not uiIns or uiIns and uiIns.UINavID ~= UIName2ID.CollectionMainPanel then
    local alreadyProcessSkinInstance = {}
    for index, item in ipairs(itemsChanged) do
      if not alreadyProcessSkinInstance[item.id] and item.itemMainType == EItemType.WeaponSkin and item.itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        Module.Collection.Field:SetSkinList()
        if ItemHelperTool.IsMysticalSkin(item.id) then
          Module.Collection.Field:SetMysticalSkinInstanceList(item.id, nil)
          alreadyProcessSkinInstance[item.id] = true
        end
      end
    end
  end
end

-- Original source @CollectionEventLogic.lua, lines 126-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnFetchCollectionData]
CollectionEventLogic.OnFetchCollectionData = function()
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  local uiIns = getfromweak(currentStackUI)
  if not uiIns or uiIns and uiIns.UINavID ~= UIName2ID.CollectionMainPanel then
    Module.Collection.Field:SetSkinList()
    Module.Collection.Field:ClearMysticalSkinInstanceList()
  end
end

-- Original source @CollectionEventLogic.lua, lines 135-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnWeaponSkinApplied]
CollectionEventLogic.OnWeaponSkinApplied = function(res)
  if res and res.result == 0 then
    local skinApplied = {}
    local itemMainType, itemSubType
    for index, propChange in ipairs(res.changes.prop_changes) do
      itemMainType = ItemHelperTool.GetMainTypeById(propChange.prop.id)
      itemSubType = ItemHelperTool.GetSubTypeById(propChange.prop.id)
      if propChange.type == PropChangeType.Modify and itemMainType == EItemType.WeaponSkin and itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        skinApplied[propChange.prop.id] = true
      end
    end
    for index, setup in ipairs(res.changes.weapon_skin_setup) do
      itemSubType = ItemHelperTool.GetSubTypeById(setup.skin_id)
      if 0 < setup.skin_id and itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        skinApplied[setup.skin_id] = true
      end
    end
    for index, propChange in ipairs(res.mp_change.prop_changes) do
      itemSubType = ItemHelperTool.GetSubTypeById(propChange.prop.weapon.skin_id)
      if propChange.type == PropChangeType.Modify and 0 < propChange.prop.weapon.skin_id and itemSubType ~= ItemConfig.EWeaponItemType.Melee then
        skinApplied[propChange.prop.weapon.skin_id] = true
      end
    end
    local allMysticalSkinInstanceList = Module.Collection.Field:GetAllMysticalSkinInstanceList()
    local allSkinListToClear = {}
    for skinId, value in pairs(skinApplied) do
      for skinListId, skinInstanceList in pairs(allMysticalSkinInstanceList) do
        if CollectionLogic.GetBaseWeaponIdFromSkinId(skinId) == CollectionLogic.GetBaseWeaponIdFromSkinId(skinListId) then
          Module.Collection.Field:SetSkinList()
          table.insert(allSkinListToClear, skinListId)
        end
      end
    end
    for index, skinListId in ipairs(allSkinListToClear) do
      Module.Collection.Field:SetMysticalSkinInstanceList(skinListId, nil)
    end
  end
end

-- Original source @CollectionEventLogic.lua, lines 175-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.Logic.CollectionEventLogic][string:OnOpenBlindBoxWithBoxItem]
CollectionEventLogic.OnOpenBlindBoxWithBoxItem = function(boxItem)
  local mandelItem = Server.CollectionServer:GetCollectionItemById(boxItem.id)
  if not mandelItem then
    Module.Collection:RemoveRedDots({boxItem})
  end
end

return CollectionEventLogic
