-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.Logic.StorePrizeLogic
-- Debug sources: @StorePrizeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StorePrizeLogic = {}

-- Original source @StorePrizeLogic.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StorePrizeLogic][string:IsInMp]
StorePrizeLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @StorePrizeLogic.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StorePrizeLogic][string:PrizeGroupSort]
StorePrizeLogic.PrizeGroupSort = function(a, b)
  if a.core_flag then
    return a.core_flag
  else
    return false
  end
end

-- Original source @StorePrizeLogic.lua, lines 30-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StorePrizeLogic][string:LoadBlindboxPrizes]
StorePrizeLogic.LoadBlindboxPrizes = function(boxId, callbackIns, isAlphaCard)
  local function FOnPrizesLoaded(data)
    local prizeGroups = {}
    
    if data ~= nil and data.group_list ~= nil then
      local groupProbTotal = 0
      local prizeGroupsMap = {}
      local sumPercentProp = 0
      for id, giftGroupInfo in ipairs(data.group_list) do
        local titleSubCore = Module.Store.Config.Loc.CorePrizeCurrentProb
        local titleSubOther = Module.Store.Config.Loc.OtherPrizeCurrentProb
        if isAlphaCard == true then
          titleSubCore = Module.Store.Config.Loc.AlphaCardCoreTitle
          titleSubOther = Module.Store.Config.Loc.AlphaCardOtherTitle
        end
        groupProbTotal = groupProbTotal + giftGroupInfo.prob
        declare_if_nil(prizeGroupsMap, giftGroupInfo.group_id, {})
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "items", {})
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "core_flag", giftGroupInfo.core_flag)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "prob", giftGroupInfo.prob)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "real_prob", giftGroupInfo.real_prob)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "time_assured", giftGroupInfo.time_assured)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_main", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and Module.Store.Config.Loc.CorePrize or Module.Store.Config.Loc.OtherPrize)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_sub", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and titleSubCore or titleSubOther)
        for _, propInfo in ipairs(giftGroupInfo.prop_list) do
          local item = ItemHelperTool.CreateItemByPropInfo(propInfo.prop_info)
          item.prob = propInfo.real_prob * 100
          item.percentDisplayProb = StorePrizeLogic.FormatNumberAsStr(item.prob, 2, 3)
          if ItemHelperTool.IsMysticalSkin(item.id) then
            ItemBaseTool.SetMysticalSkinItemBestAppearance(item)
          end
          local newSumPercentProp = sumPercentProp + item.percentDisplayProb
          if 100 < newSumPercentProp then
            item.percentDisplayProb = StorePrizeLogic.FormatNumberAsStr(100 - sumPercentProp, 2)
            sumPercentProp = 100
          else
            sumPercentProp = newSumPercentProp
          end
          item.group_id = giftGroupInfo.group_id
          local isPicked = not propInfo.restore_flag and 0 < propInfo.hit_sum
          local ownedWeaponSkin = Server.CollectionServer:IsOwnedWeaponSkin(item.id, item.gid)
          local ownedMeleeSkin = Server.CollectionServer:IsOwnedMeleeSkin(item.id, item.gid)
          local ownedHangingSkin = false
          local ownedMandelBrick = false
          local isOwned = ownedWeaponSkin or ownedMeleeSkin or ownedHangingSkin or ownedMandelBrick
          if isOwned and propInfo.real_prob ~= 0 then
            logwarning(string.format("[StorePrizeLogic] LoadBlindboxPrizes found owned item with non-zero prob_showed,trigger boxinfo fix. boxId:%d, itemId:%d", boxId, item.id))
            Server.StoreServer:ClearBoxInfoCacheByMandelId(boxId)
            StorePrizeLogic.LoadBlindboxPrizes(boxId, callbackIns)
            return
          end
          item.owned = isPicked or isOwned
          item.restore_flag = propInfo.restore_flag
          item.sub_props_info = {}
          for _, subPropInfo in ipairs(propInfo.sub_props_info or {}) do
            local subItem = ItemHelperTool.CreateItemByPropInfo(subPropInfo)
            table.insert(item.sub_props_info, subItem)
          end
          item.prob_showed = propInfo.prob_showed ~= nil and propInfo.prob_showed * 100 or nil
          item.acquisition_guaranteed = propInfo.acquisition_guaranteed
          item.bound_flag = propInfo.bound_flag
          item.is_chosen = propInfo.is_chosen
          item.num_id = propInfo.num_id
          if item.id == data.show_id1 then
            item.show_id1 = true
          end
          if item.id == data.show_id2 then
            item.show_id2 = true
          end
          table.insert(prizeGroupsMap[item.group_id].items, item)
        end
      end
      if isAlphaCard == true then
        local sortedKeys = {}
        for key in pairs(prizeGroupsMap) do
          table.insert(sortedKeys, key)
        end
        table.sort(sortedKeys, function(a, b)
          return a < b
        end)
        for _, key in ipairs(sortedKeys) do
          table.insert(prizeGroups, prizeGroupsMap[key])
        end
      else
        for key in pairs(prizeGroupsMap) do
          table.insert(prizeGroups, prizeGroupsMap[key])
        end
        table.sort(prizeGroups, StorePrizeLogic.PrizeGroupSort)
      end
      local upRewardID = Server.StoreServer:GetMandelIDUpReward(boxId)
      local bHasUpReward = upRewardID ~= nil and upRewardID ~= 0
      if isAlphaCard == true and bHasUpReward == true then
        for _, group in ipairs(prizeGroups) do
          if group.core_flag == true then
            for _, it in ipairs(group.items or {}) do
              it.prob_showed = 1
            end
          end
        end
      end
      local lastItem = prizeGroups[#prizeGroups]
      lastItem = lastItem and lastItem.items and lastItem.items[#lastItem.items]
      if lastItem then
        local coreSum = 0
        local hasCore = false
        local otherSumExceptLast = 0
        for _, group in ipairs(prizeGroups) do
          for _, it in ipairs(group.items or {}) do
            if bHasUpReward == true and it.prob_showed and 0 < it.prob_showed then
              coreSum = coreSum + (tonumber(it.percentDisplayProb) or 0)
              hasCore = true
            elseif it ~= lastItem then
              otherSumExceptLast = otherSumExceptLast + (tonumber(it.percentDisplayProb) or 0)
            end
          end
        end
        if hasCore == true then
          local coreSumRounded = tonumber(StorePrizeLogic.FormatNumberAsStr(coreSum, 2, 3)) or 0
          local remain = 100 - coreSumRounded - otherSumExceptLast
          if remain < 0 then
            remain = 0
          elseif 100 < remain then
            remain = 100
          end
          lastItem.percentDisplayProb = StorePrizeLogic.FormatNumberAsStr(remain, 2, 3)
        else
          local othersSum = 0
          for _, group in ipairs(prizeGroups) do
            for _, it in ipairs(group.items or {}) do
              if it ~= lastItem then
                othersSum = othersSum + (tonumber(it.percentDisplayProb) or 0)
              end
            end
          end
          local remain = 100 - othersSum
          if remain < 0 then
            remain = 0
          elseif 100 < remain then
            remain = 100
          end
          lastItem.percentDisplayProb = StorePrizeLogic.FormatNumberAsStr(remain, 2, 2)
        end
      end
    else
      logwarning("[StorePrizeLogic] LoadBlindboxPrizes data is nil. boxId:" .. boxId)
    end
    if callbackIns ~= nil then
      callbackIns(prizeGroups)
    end
  end

  Server.StoreServer:GetStoreBoxItemWithCallback(boxId, FOnPrizesLoaded, nil, isAlphaCard)
end

-- Original source @StorePrizeLogic.lua, lines 213-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StorePrizeLogic][string:LoadBlindboxPrizesWithOtherInfo]
StorePrizeLogic.LoadBlindboxPrizesWithOtherInfo = function(boxId, callbackIns, isAlphaCard)
  local function FOnPrizesLoaded(data)
    local prizeGroups = {}
    
    if data ~= nil and data.group_list ~= nil then
      local groupProbTotal = 0
      local prizeGroupsMap = {}
      for id, giftGroupInfo in ipairs(data.group_list) do
        groupProbTotal = groupProbTotal + giftGroupInfo.prob
        declare_if_nil(prizeGroupsMap, giftGroupInfo.group_id, {})
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "items", {})
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "core_flag", giftGroupInfo.core_flag)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "prob", giftGroupInfo.prob)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "time_assured", giftGroupInfo.time_assured)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_main", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and Module.Store.Config.Loc.CorePrize or Module.Store.Config.Loc.OtherPrize)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "title_sub", prizeGroupsMap[giftGroupInfo.group_id].core_flag == true and Module.Store.Config.Loc.CorePrizeCurrentProb or Module.Store.Config.Loc.OtherPrizeCurrentProb)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "has_chosen_up", giftGroupInfo.has_chosen_up)
        declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "group_filters", {})
        for _, propInfo in ipairs(giftGroupInfo.prop_list) do
          local item = ItemBase:NewIns(propInfo.prop_id)
          if item.itemMainType ~= EItemType.Weapon then
            item:SetRawPropInfo(propInfo.prop_info)
          end
          item.prob = propInfo.real_prob * 100
          item.group_id = giftGroupInfo.group_id
          item.owned = not propInfo.restore_flag and 0 < propInfo.hit_sum
          item.restore_flag = propInfo.restore_flag
          item.prob_showed = propInfo.prob_showed ~= nil and propInfo.prob_showed * 100 or nil
          item.acquisition_guaranteed = propInfo.acquisition_guaranteed
          item.bound_flag = propInfo.bound_flag
          item.is_chosen = propInfo.is_chosen
          item.num_id = propInfo.num_id
          if item.id == data.show_id1 then
            item.show_id1 = true
          end
          if item.id == data.show_id2 then
            item.show_id2 = true
          end
          table.insert(prizeGroupsMap[item.group_id].items, item)
        end
        if giftGroupInfo.group_fillers then
          for _, filterInfo in ipairs(giftGroupInfo.group_fillers) do
            table.insert(prizeGroupsMap[giftGroupInfo.group_id].group_filters, filterInfo)
          end
        end
      end
      for key in pairs(prizeGroupsMap) do
        table.insert(prizeGroups, prizeGroupsMap[key])
      end
      table.sort(prizeGroups, StorePrizeLogic.PrizeGroupSort)
    end
    if callbackIns ~= nil and data ~= nil then
      callbackIns(prizeGroups, data.open_count)
    end
  end

  Server.StoreServer:GetStoreBoxItemWithCallback(boxId, FOnPrizesLoaded, nil, isAlphaCard)
end

-- Original source @StorePrizeLogic.lua, lines 280-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.Logic.StorePrizeLogic][string:FormatNumberAsStr]
StorePrizeLogic.FormatNumberAsStr = function(number, precision, hanldeType)
  local handlePrecision = 5
  local value = number
  local ret = string.format("%.10f", value):gsub("%.?0+$", "")
  local dotRight = string.split(ret, ".")
  if 1 < #dotRight then
    dotRight = dotRight[2]
  else
    dotRight = nil
  end
  local pos = 1
  if dotRight then
    for i = 1, #dotRight do
      local ch = dotRight:sub(i, i)
      if ch ~= "0" then
        break
      end
      pos = pos + 1
    end
  end
  if handlePrecision < pos then
    pos = precision
  end
  local finalPrcision = pos + precision - 1
  local ret = tonumber(ret)
  local finalValue
  if hanldeType == 1 then
    finalValue = math.ceil(ret * 10 ^ finalPrcision) / 10 ^ finalPrcision
  elseif hanldeType == 2 then
    finalValue = math.floor(ret * 10 ^ finalPrcision) / 10 ^ finalPrcision
  elseif hanldeType == 3 then
    finalValue = math.round(ret * 10 ^ finalPrcision) / 10 ^ finalPrcision
  else
    finalValue = ret
  end
  ret = string.format("%.10f", finalValue):gsub("%.?0+$", "")
  return ret
end

return StorePrizeLogic
