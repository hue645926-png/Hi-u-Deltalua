-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.Logic.RewardViewLogic
-- Debug sources: @RewardViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardViewLogic = {}

-- Original source @RewardViewLogic.lua, lines 19-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowRewardPanel]
RewardViewLogic.ShowRewardPanel = function(title, tip, items, qualities, bShowOnlyInMP, bUseCustomSort, backgroundType)
  if (RewardViewLogic.CanShowReward() or Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOL or Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_TDM or Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_Arena) and (bShowOnlyInMP ~= true or bShowOnlyInMP == true and RewardViewLogic.IsInMp()) then
    if items and 0 < #items then
      local conversion, filterItems = RewardViewLogic.ExtractConversion(items)
      if bUseCustomSort ~= true then
        table.sort(filterItems, RewardViewLogic.UniversalSort)
      end
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.Reward, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RewardPanel, nil, nil, title, tip, filterItems, nil, nil, conversion, backgroundType)
        return popHandle
      end)
    end
  else
    local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.Reward)
    if oldCache then
      local bFound
      if oldCache[4] and 0 < oldCache[4] then
        for i = 9, 8 + oldCache[4] * 3, 3 do
          bFound = false
          for index, item in ipairs(items) do
            if oldCache[i] == item.id then
              bFound = true
              break
            end
          end
          if not bFound then
            table.insert(items, {
              id = oldCache[i],
              num = oldCache[i + 1],
              weaponId = oldCache[i + 2]
            })
          end
        end
      end
      if oldCache[5] and 0 < oldCache[5] then
        for i = 9 + oldCache[4] * 3, 8 + oldCache[4] * 3 + oldCache[5] * 2, 2 do
          bFound = false
          for index, quality in ipairs(qualities) do
            if oldCache[i] == quality.id then
              bFound = true
              break
            end
          end
          if not bFound then
            table.insert(qualities, {
              id = oldCache[i],
              num = oldCache[i + 1]
            })
          end
        end
      end
    end
    local cacheList = {}
    table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.Reward)
    table.insert(cacheList, title)
    table.insert(cacheList, tip)
    table.insert(cacheList, items ~= nil and #items or 0)
    table.insert(cacheList, qualities ~= nil and #qualities or 0)
    table.insert(cacheList, bShowOnlyInMP and 1 or 0)
    table.insert(cacheList, bUseCustomSort and 1 or 0)
    table.insert(cacheList, backgroundType)
    if items ~= nil then
      for index, item in ipairs(items) do
        table.insert(cacheList, item.id)
        table.insert(cacheList, item.num)
        table.insert(cacheList, item.weaponId)
      end
    end
    if qualities ~= nil then
      for index, quality in ipairs(qualities) do
        table.insert(cacheList, quality.id)
        table.insert(cacheList, quality.num)
      end
    end
    RewardViewLogic.AddCachePopAction(cacheList)
  end
end

-- Original source @RewardViewLogic.lua, lines 108-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSafehouseLevelUpRewardPanel]
RewardViewLogic.ShowSafehouseLevelUpRewardPanel = function(deviceId, fCallbackIns)
  if deviceId ~= nil then
    if RewardViewLogic.CanShowReward() and Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      local deviceData = Module.BlackSite:GetDeviceData(deviceId)
      if isvalid(deviceData) then
        do
          local currentLevel = deviceData:GetLevel() or 1
          local preLevel = currentLevel - 1
          local productionLine = deviceData:GetCanProduce() and deviceData:GetLevelProduceList(currentLevel) or {}
          local unlockNum = table.nums(productionLine)
          local infoList = {}
          local itemList = {}
          local MallInfo = Facade.TableManager:GetTable("Mall")
          local MallInfoRecord, item
          if 0 < unlockNum then
            local mallEntry
            for index, productionLine in pairs(productionLine) do
              for _, Product in pairs(productionLine:GetProductList()) do
                item = ItemBase:New(Product.Id)
                mallEntry = nil
                for key, entry in pairs(MallInfo) do
                  if entry.ItemId == Product.Id then
                    mallEntry = entry
                    break
                  end
                end
                item.order = mallEntry and mallEntry.order or -1
                table.insert(itemList, item)
              end
            end
          end
          if 0 < #itemList then
            table.sort(itemList, RewardViewLogic.QualitySort)
            table.insert(infoList, {
              IconPath = "",
              Description = string.format(Module.Reward.Config.Loc.ProductionFormulaUnlocked, string.format("%02d", itemList[1].quality - 1), itemList[1].name)
            })
          end
          if not deviceData:GetCanProduce() then
            local gainDescList = deviceData:GetLevelUnlockGainDescriptionList(currentLevel)
            table.append(infoList, gainDescList)
          end
          if 0 < #infoList then
            Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SafehouseLevelUpReward, function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SafehouseLevelUpRewardPanel, fCallbackIns, nil, deviceData, infoList, itemList)
              return popHandle
            end)
          end
        end
      end
    else
      RewardViewLogic.AddCachePopAction({
        Module.Reward.Config.EShowPopPanelType.SafehouseLevelUpReward,
        deviceId
      })
      if fCallbackIns then
        fCallbackIns()
      end
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 165-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowModuleUnlockPanel]
RewardViewLogic.ShowModuleUnlockPanel = function(moduleId)
  if moduleId ~= nil then
    if RewardViewLogic.CanShowReward() and Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      if moduleId == SwitchModuleID.ModuleABTLobbyMP then
        if DFHD_LUA == 1 then
          Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.ModuleUnlock, function()
            local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BattleFieldUnlockPanel, nil, nil)
            return popHandle
          end)
        end
      else
        local moduleUnlockConfig = Facade.TableManager:GetTable("Module/ModuleUnlockConfig")
        for key, moduleUnlockConfigRow in pairs(moduleUnlockConfig) do
          if moduleUnlockConfigRow.ID == tonumber(moduleId) then
            local newUnlock = {}
            newUnlock.description = moduleUnlockConfigRow.description
            newUnlock.iconPath = moduleUnlockConfigRow.iconPath
            newUnlock.unlockId = moduleUnlockConfigRow.ID
            Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.ModuleUnlock, function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LevelUpUnlockPanel, nil, nil, 1, newUnlock, nil)
              return popHandle
            end)
            break
          end
        end
      end
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.ModuleUnlock)
      local moduleNum = 1
      local moduleIds = {}
      if oldCache and oldCache[2] then
        moduleNum = oldCache[2]
        for i = 3, 2 + moduleNum do
          if oldCache[i] == nil then
            break
          end
          table.insert(moduleIds, oldCache[i])
          moduleNum = moduleNum + 1
        end
      end
      table.insert(moduleIds, moduleId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.ModuleUnlock)
      table.insert(cacheList, moduleNum)
      table.append(cacheList, moduleIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 217-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowBHDUnlockPop]
RewardViewLogic.ShowBHDUnlockPop = function()
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.ModuleUnlock, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BHDUnlockPop)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 225-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowReputationLevelUpPanel]
RewardViewLogic.ShowReputationLevelUpPanel = function(unlockedItems, merchantId)
  if unlockedItems ~= nil and merchantId ~= nil then
    local merchantStruct = Server.ShopServer:GetMerchantStructById(merchantId)
    if merchantStruct and merchantStruct.traderConfig then
      do
        local prestigeData = merchantStruct:GetPrestigeData()
        if prestigeData.level > 1 then
          if RewardViewLogic.CanShowReward() then
            table.sort(unlockedItems, RewardViewLogic.PriceSort)
            local MallInfo = Facade.TableManager:GetTable("Mall")
            local itemsInMall = {}
            local mallEntry
            for id, item in ipairs(unlockedItems) do
              mallEntry = nil
              for key, entry in pairs(MallInfo) do
                if entry.ItemId == item.id then
                  mallEntry = entry
                  break
                end
              end
              if mallEntry ~= nil then
                item.order = mallEntry.order
                table.insert(itemsInMall, item)
              end
            end
            unlockedItems = itemsInMall
            table.sort(unlockedItems, RewardViewLogic.OrderSort)
            local unlockedInfo = {}
            local infoText
            for id, item in ipairs(unlockedItems) do
              infoText = string.format(Module.Reward.Config.Loc.MerchandiseUnlocked, item.name or Module.Reward.Config.Loc.Unknown)
              table.insert(unlockedInfo, {Description = infoText})
            end
            Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.ReputationLevelUp, function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ReputationLevelUpPanel, nil, nil, merchantStruct, unlockedInfo)
              return popHandle
            end)
          else
            local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.ReputationLevelUp)
            if oldCache and oldCache[3] and tonumber(oldCache[3]) == merchantId then
              local bFound
              if oldCache[2] and oldCache[2] > 0 then
                for i = 4, 3 + oldCache[2] * 2, 2 do
                  bFound = false
                  for index, item in ipairs(unlockedItems) do
                    if oldCache[i] == item.id then
                      bFound = true
                      break
                    end
                  end
                  if not bFound then
                    table.insert(unlockedItems, {
                      id = oldCache[i],
                      num = oldCache[i + 1]
                    })
                  end
                end
              end
            end
            local cacheList = {}
            table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.ReputationLevelUp)
            table.insert(cacheList, unlockedItems ~= nil and #unlockedItems or 0)
            table.insert(cacheList, merchantId)
            if unlockedItems ~= nil then
              for index, item in ipairs(unlockedItems) do
                table.insert(cacheList, item.id)
                table.insert(cacheList, item.num)
              end
            end
            RewardViewLogic.AddCachePopAction(cacheList)
          end
        end
      end
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 304-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSystemOpenPanelProcess]
RewardViewLogic.ShowSystemOpenPanelProcess = function(title, name, systemImg, fCloseCb, questLineInfo, factOpen)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SystemOpen, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SystemOpenPanel, nil, nil, title, name, systemImg, fCloseCb, questLineInfo, factOpen)
    Module.Reward.Field:AddSyetemOpenHandle(popHandle)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 312-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowQuestDetailOpenPanelProcess]
RewardViewLogic.ShowQuestDetailOpenPanelProcess = function(title, fCloseCb, questInfos)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.QuestDetailOpen, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.QuestDetailOpenPanel, nil, nil, title, fCloseCb, questInfos)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 319-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowInvestigationBoardCluePopProcess]
RewardViewLogic.ShowInvestigationBoardCluePopProcess = function(popupItems)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.InvestigationBoardCluePop, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.QuestSeasonInvestigationBoardCluePop, nil, nil, popupItems)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 326-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CloseSystemOpenPanelProcess]
RewardViewLogic.CloseSystemOpenPanelProcess = function()
  local sysOpenPanelHandle = Module.Reward.Field:PopSyetemOpenHandle()
  if sysOpenPanelHandle then
    Facade.UIManager:CloseUIByHandle(sysOpenPanelHandle)
  end
end

-- Original source @RewardViewLogic.lua, lines 333-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSOLPathOfGrowthLevelUpPanel]
RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanel = function(seasonLv, preSeasonLv, solData)
  loginfo("azhengzheng:Server.RoleInfoServer.deltaExp is " .. Server.RoleInfoServer.deltaExp)
  if seasonLv ~= nil and preSeasonLv ~= nil and RewardViewLogic.CanShowReward() == true then
    logwarning(string.format("RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanel CurrentGameFlow:%s", Facade.GameFlowManager:GetCurrentGameFlow()))
    local unlockInfo = {}
    local rewardItems = {}
    local SOLData = Server.GrowthRoadServer:GetSOLData()
    for key, value in pairs(SOLData or {}) do
      if value and value[1] and value[1].isEmpty == true then
        value[1].itemName = Module.Reward.Config.Loc.NoPathOfGrowthUnlock
        value[1].iconPath = Module.Gunsmith.Config.MainUIConfig.GrowthRoadImage.EmptyIconPath
      end
      local unlockItems = {}
      for index, data in ipairs(value) do
        table.insert(unlockItems, data)
        if data.isReward == true and seasonLv >= key and preSeasonLv < key then
          table.insert(rewardItems, data.itemData)
        end
      end
      table.insert(unlockInfo, {items = unlockItems, level = key})
    end
    table.sort(unlockInfo, function(a, b)
      return a.level < b.level
    end)
    Facade.SoundManager:PreLoadAssetByName("UI_Settlement_Bar_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success")
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SOLPathOfGrowthLevelUp, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PathOfGrowthLevelUpPanel, nil, nil, false, seasonLv, preSeasonLv, unlockInfo, Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOL and #rewardItems <= 0, solData)
      return popHandle
    end)
    if 0 < #rewardItems then
      RewardViewLogic.ShowRewardPanel(Module.Reward.Config.Loc.PathOfGrowthReward, nil, rewardItems, nil, false, nil)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 376-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSOLPathOfGrowthLevelUpPanelV2]
RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanelV2 = function(seasonLv, preSeasonLv, solData)
  loginfo("azhengzheng:Server.RoleInfoServer.deltaExp V2 is " .. Server.RoleInfoServer.deltaExp)
  if seasonLv ~= nil and preSeasonLv ~= nil and RewardViewLogic.CanShowReward() == true then
    logwarning(string.format("RewardViewLogic.ShowSOLPathOfGrowthLevelUpPanelV2 CurrentGameFlow:%s", Facade.GameFlowManager:GetCurrentGameFlow()))
    local unlockInfo = {}
    local rewardItems = {}
    local SOLData = Server.GrowthRoadServer:GetSOLData()
    for key, value in pairs(SOLData or {}) do
      local unlockItems = {}
      for index, data in ipairs(value) do
        table.insert(unlockItems, data)
        if data.isReward == true and seasonLv >= key and preSeasonLv < key then
          table.insert(rewardItems, data.itemData)
        end
      end
      table.insert(unlockInfo, {items = unlockItems, level = key})
    end
    table.sort(unlockInfo, function(a, b)
      return a.level < b.level
    end)
    Facade.SoundManager:PreLoadAssetByName("UI_Settlement_Bar_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success")
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SOLPathOfGrowthLevelUpV2, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SOLPathOfGrowthLevelUpPanel, nil, nil, seasonLv, preSeasonLv, unlockInfo, Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOL and #rewardItems <= 0, solData)
      return popHandle
    end)
    if 0 < #rewardItems then
      RewardViewLogic.ShowRewardPanel(Module.Reward.Config.Loc.PathOfGrowthReward, nil, rewardItems, nil, false, nil)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 413-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSOLRebornPathOfGrowthLevelUpPanel]
RewardViewLogic.ShowSOLRebornPathOfGrowthLevelUpPanel = function(solData)
  loginfo("RewardViewLogic.ShowSOLRebornPathOfGrowthLevelUpPanel ")
  if RewardViewLogic.CanShowReward() == true then
    logwarning(string.format("RewardViewLogic.ShowSOLRebornPathOfGrowthLevelUpPanel CurrentGameFlow:%s", Facade.GameFlowManager:GetCurrentGameFlow()))
    Facade.SoundManager:PreLoadAssetByName("UI_Settlement_Bar_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success_Loop")
    Facade.SoundManager:PreLoadAssetByName("UI_Growing_Success")
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SOLRebornPathOfGrowthLevelUp, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RebornPathOfGrowthLevelUpPanel, nil, nil, Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOL, solData)
      return popHandle
    end)
  end
end

-- Original source @RewardViewLogic.lua, lines 427-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowMPPathOfGrowthLevelUpPanel]
RewardViewLogic.ShowMPPathOfGrowthLevelUpPanel = function(accountLv, preAccountLv, tdmData)
  if accountLv ~= nil and preAccountLv ~= nil and RewardViewLogic.CanShowReward() == true then
    logwarning(string.format("RewardViewLogic.ShowMPPathOfGrowthLevelUpPanel CurrentGameFlow:%s", Facade.GameFlowManager:GetCurrentGameFlow()))
    local unlockInfo = {}
    local rewardItems = {}
    local MPData = Server.GrowthRoadServer:GetMPData()
    for key, value in pairs(MPData or {}) do
      if value and value[1] and value[1].isEmpty == true then
        value[1].itemName = Module.Reward.Config.Loc.NoPathOfGrowthUnlock
        value[1].iconPath = Module.Gunsmith.Config.MainUIConfig.GrowthRoadImage.EmptyIconPath
      end
      local unlockItems = {}
      for index, data in ipairs(value) do
        table.insert(unlockItems, data)
        if data.isReward == true and accountLv >= key and preAccountLv < key then
          table.insert(rewardItems, data.itemData)
        end
      end
      table.insert(unlockInfo, {items = unlockItems, level = key})
    end
    table.sort(unlockInfo, function(a, b)
      return a.level < b.level
    end)
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.MPPathOfGrowthLevelUp, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PathOfGrowthLevelUpPanel, nil, nil, true, accountLv, preAccountLv, unlockInfo, Server.SettlementServer:CheckOutsideSettlementEnd() == true and #rewardItems <= 0, tdmData)
      return popHandle
    end)
    if 0 < #rewardItems then
      RewardViewLogic.ShowRewardPanel(Module.Reward.Config.Loc.PathOfGrowthReward, nil, rewardItems, nil, false, nil)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 467-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:OpenBPSettlementPanel]
RewardViewLogic.OpenBPSettlementPanel = function(iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum, bCache)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.BattlePassSettlement, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BattlePassSettlement, nil, nil, iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, iExpSourceType, iExpChgNum, bCache)
    Server.BattlePassServer:ClearSettleInfoCacheInFront()
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 476-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:OpenBPUnlockPanel]
RewardViewLogic.OpenBPUnlockPanel = function(eType)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.BattlePassUnlock, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BattlePassBuyBP, nil, nil, eType)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 483-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:OpenGameletPop]
RewardViewLogic.OpenGameletPop = function(nameID, fLoadFinish, args)
  Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.GameletPop, function()
    local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID[nameID], fLoadFinish, nil, args)
    return popHandle
  end)
end

-- Original source @RewardViewLogic.lua, lines 494-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowHeroStuffUnlockPanel]
RewardViewLogic.ShowHeroStuffUnlockPanel = function(heroStuffId)
  if heroStuffId ~= nil then
    local isInFrontEnd = RewardViewLogic.CanShowReward()
    loginfo(string.format("RewardViewLogic.ShowHeroStuffUnlockPanel : heroStuffId = %s , CheckIsInFrontEnd = %s", tostring(heroStuffId), tostring(isInFrontEnd)))
    if isInFrontEnd then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.HeroUnlock, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.HeroStuffUnlockPanel, nil, nil, heroStuffId)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.HeroUnlock)
      local heroStuffNum = 1
      local heroStuffIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(heroStuffIds, oldCache[i])
          heroStuffNum = heroStuffNum + 1
        end
      end
      table.insert(heroStuffIds, heroStuffId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.HeroUnlock)
      table.insert(cacheList, heroStuffNum)
      table.append(cacheList, heroStuffIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 525-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowWatchUnlockPanel]
RewardViewLogic.ShowWatchUnlockPanel = function(watchId)
  if watchId ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WatchUnlock, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WatchUnlockPanel, nil, nil, watchId)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.WatchUnlock)
      local watchNum = 1
      local watchIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(watchIds, oldCache[i])
          watchNum = watchNum + 1
        end
      end
      table.insert(watchIds, watchId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.WatchUnlock)
      table.insert(cacheList, watchNum)
      table.append(cacheList, watchIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 553-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowStuffGainPop]
RewardViewLogic.ShowStuffGainPop = function(type, stuffId)
  if type ~= nil and stuffId ~= nil then
    local lastActionWrapper = Module.Reward.Field:GetLastStuffActionWrapper()
    if lastActionWrapper and lastActionWrapper.stuffId == stuffId then
      loginfo(string.format("[jobsjunlin]RewardViewLogic.ShowStuffGainPop lastActionWrapper is exist, type = %s, stuffId = %s", tostring(type), tostring(stuffId)))
      return
    end
    local isExist = RewardViewLogic.IsExistPopUIActionQueue(Module.Reward.Config.EShowPopPanelType.StuffUnlock, stuffId)
    if isExist then
      loginfo(string.format("[jobsjunlin]RewardViewLogic.ShowStuffGainPop isExist, type = %s, stuffId = %s", tostring(type), tostring(stuffId)))
      return
    end
    if RewardViewLogic.CanShowReward() then
      local function action()
        if 5 < type then
          local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.GestureGainPop, nil, nil, stuffId)
          
          return popHandle
        else
          local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.StuffGainPop, nil, nil, type, stuffId)
          return popHandle
        end
      end
      
      local actionWrapper = {stuffId = stuffId, subType = type}
      local actionWrapper_meta = {
        __call = function(self, ...)
          loginfo(string.format("[jobsjunlin]RewardViewLogic.ShowStuffGainPop actionWrapper call, type = %s, stuffId = %s", tostring(self.subType), tostring(self.stuffId)))
          Module.Reward.Field:SetLastStuffActionWrapper(actionWrapper)
          return action(...)
        end
      }
      setmetatable(actionWrapper, actionWrapper_meta)
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.StuffUnlock, actionWrapper)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.StuffUnlock)
      local stuffNum = 1
      local types = {}
      local stuffIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2], 2 do
          table.insert(types, oldCache[i])
          table.insert(stuffIds, oldCache[i + 1])
          stuffNum = stuffNum + 1
        end
      end
      table.insert(types, type)
      table.insert(stuffIds, stuffId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.StuffUnlock)
      table.insert(cacheList, stuffNum)
      for i = 1, #types do
        table.insert(cacheList, types[i])
        table.insert(cacheList, stuffIds[i])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 614-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowPendantGainPop]
RewardViewLogic.ShowPendantGainPop = function(pendantItem)
  if pendantItem ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.PendantGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PendantGainPop, nil, nil, pendantItem)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.PendantGain)
      local pendantNum = 1
      local pendantIds = {}
      local pendantGids = {}
      if oldCache and oldCache[2] then
        pendantNum = oldCache[2]
        for i = 3, 2 + pendantNum * 2, 2 do
          if oldCache[i] == nil then
            break
          end
          table.insert(pendantIds, oldCache[i])
          table.insert(pendantGids, oldCache[i + 1])
          pendantNum = pendantNum + 1
        end
      end
      table.insert(pendantIds, pendantItem.id)
      table.insert(pendantGids, pendantItem.gid)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.PendantGain)
      table.insert(cacheList, pendantNum)
      for index, pendantId in ipairs(pendantIds) do
        table.insert(cacheList, pendantIds[index])
        table.insert(cacheList, pendantGids[index])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 653-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowMandelBrickGainPop]
RewardViewLogic.ShowMandelBrickGainPop = function(mandelBrickId, settlementData)
  if mandelBrickId ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.MandelBrickGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.MandelBrickGainPop, nil, nil, mandelBrickId, settlementData)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.MandelBrickGain)
      local mandelBrickNum = 1
      local mandelBrickIds = {}
      local settlementDatas = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] * 2, 2 do
          table.insert(mandelBrickIds, oldCache[i])
          table.insert(settlementDatas, oldCache[i + 1])
          mandelBrickNum = mandelBrickNum + 1
        end
      end
      table.insert(mandelBrickIds, mandelBrickId)
      table.insert(settlementDatas, settlementData)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.MandelBrickGain)
      table.insert(cacheList, mandelBrickNum)
      for i = 1, #mandelBrickIds do
        table.insert(cacheList, mandelBrickIds[i])
        table.insert(cacheList, settlementDatas[i])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 686-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:OpenVehicleSkinGainPop]
RewardViewLogic.OpenVehicleSkinGainPop = function(vehicleSkinItem)
  if vehicleSkinItem then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.VehicleSkinGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.VehicleSkinGainPop, nil, nil, vehicleSkinItem)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.VehicleSkinGain)
      local skinNum = 1
      local skinIds = {}
      local skinGids = {}
      if oldCache and oldCache[2] then
        skinNum = oldCache[2]
        for i = 3, 2 + skinNum * 2, 2 do
          if oldCache[i] == nil then
            break
          end
          table.insert(skinIds, oldCache[i])
          table.insert(skinGids, oldCache[i + 1])
          skinNum = skinNum + 1
        end
      end
      table.insert(skinIds, vehicleSkinItem.id)
      table.insert(skinGids, vehicleSkinItem.gid)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.VehicleSkinGain)
      table.insert(cacheList, skinNum)
      for index, skinId in ipairs(skinIds) do
        table.insert(cacheList, skinIds[index])
        table.insert(cacheList, skinGids[index])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 726-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowWeaponSkinGainPop]
RewardViewLogic.ShowWeaponSkinGainPop = function(weaponSkinItem, bHasMore)
  if weaponSkinItem then
    logerror("[v_dzhanshen] RewardViewLogic.ShowWeaponSkinGainPop skindItemid=" .. tostring(weaponSkinItem.id) .. " gid=" .. tostring(weaponSkinItem.gid))
    if RewardViewLogic.CanShowReward() and Module.Reward:GetShowRewardScene() == false then
      local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
      local lotteryBoxGroupConfig = Module.Reward.Config.lotteryBoxGroupConfig
      local lotteryBoxPropConfig = Module.Reward.Config.lotteryBoxPropConfig
      local bIsTopQuality = true
      if weaponSkinItem.itemSubType ~= ItemConfig.EWeaponItemType.Melee and weaponSkinItem.quality < ItemConfig.EWeaponSkinQualityType.Orange and bHasMore == true then
        local groupId
        for key, configRow in pairs(lotteryBoxPropConfig) do
          if configRow.PropID == weaponSkinItem.id then
            groupId = configRow.GroupID
            break
          end
        end
        if groupId then
          local boxId
          for key, lotteryBoxGroupConfigRow in pairs(lotteryBoxGroupConfig) do
            if lotteryBoxGroupConfigRow.GroupID == groupId then
              boxId = lotteryBoxGroupConfigRow.BoxID
              break
            end
          end
          if boxId then
            local lotteryBoxGroupConfigRows = Server.StoreServer:GetLotteryBoxGroupConfigByID(boxId)
            for index, lotteryBoxGroupConfigRow in ipairs(lotteryBoxGroupConfigRows) do
              local lotteryBoxPropConfigRows = {}
              Server.StoreServer:GetLotteryBoxPropConfigByID(lotteryBoxGroupConfigRow.GroupID, lotteryBoxPropConfigRows)
              for index, lotteryBoxPropConfigRow in ipairs(lotteryBoxPropConfigRows) do
                local itemConfig = ItemConfigTool.GetItemConfigById(lotteryBoxPropConfigRow.PropID)
                if itemConfig and itemConfig.Quality > weaponSkinItem.quality then
                  bIsTopQuality = false
                  break
                end
              end
              if bIsTopQuality == false then
                break
              end
            end
          end
        end
      end
      if weaponSkinItem.quality >= ItemConfig.EWeaponSkinQualityType.Orange then
        local function fNormalNextActionCallback()
          Module.Reward.Field:PopShowPopUIAction({
            type = Module.Reward.Config.EShowPopPanelType.WeaponSkinGain,
            
            action = function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinGainPop, nil, nil, weaponSkinItem)
              return popHandle
            end
          })
        end
        
        local function fMysticalNextActionCallback()
          Module.Reward.Field:PopShowPopUIAction({
            type = Module.Reward.Config.EShowPopPanelType.WeaponSkinGain,
            action = function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.MysticalWeaponSkinGainPop, nil, nil, weaponSkinItem)
              return popHandle
            end
          })
        end
        
        if weaponSkinItem.itemSubType == ItemConfig.EWeaponItemType.Melee then
          local videoID
          if meleeSkinDataTable[weaponSkinItem.id] then
            videoID = meleeSkinDataTable[weaponSkinItem.id].UnlockVideoPath
          end
          if videoID and videoID ~= "" then
            Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain, function()
              local bSuccess, uiHandle = Module.CommonWidget:ShowFullScreenVideoView(videoID, false, true, fNormalNextActionCallback, nil, 0, 0)
              return uiHandle
            end)
          else
            Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain, function()
              local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinGainPop, nil, nil, weaponSkinItem)
              return popHandle
            end)
          end
        elseif weaponSkinItem.gid ~= 0 then
          Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain, function()
            local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.MysticalWeaponSkinGainPop, nil, nil, weaponSkinItem)
            return popHandle
          end)
        else
          Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain, function()
            local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinGainPop, nil, nil, weaponSkinItem)
            return popHandle
          end)
        end
      elseif bIsTopQuality == true then
        Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain, function()
          local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinGainPop, nil, nil, weaponSkinItem)
          return popHandle
        end)
      end
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain)
      local skinNum = 1
      local skinIds = {}
      local skinGids = {}
      if oldCache and oldCache[2] then
        skinNum = oldCache[2]
        for i = 3, 2 + skinNum * 2, 2 do
          if oldCache[i] == nil then
            break
          end
          table.insert(skinIds, oldCache[i])
          table.insert(skinGids, oldCache[i + 1])
          skinNum = skinNum + 1
        end
      end
      table.insert(skinIds, weaponSkinItem.id)
      table.insert(skinGids, weaponSkinItem.gid)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.WeaponSkinGain)
      table.insert(cacheList, skinNum)
      for index, skinId in ipairs(skinIds) do
        table.insert(cacheList, skinIds[index])
        table.insert(cacheList, skinGids[index])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 876-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowWeaponSkinRenamedPage]
RewardViewLogic.ShowWeaponSkinRenamedPage = function(weaponSkinItem)
  if weaponSkinItem ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinRenamed, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinRenamedPage, nil, nil, weaponSkinItem)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.WeaponSkinRenamed)
      local skinNum = 1
      local skinIds = {}
      local skinGids = {}
      if oldCache and oldCache[2] then
        skinNum = oldCache[2]
        for i = 3, 2 + skinNum * 2, 2 do
          if oldCache[i] == nil then
            break
          end
          table.insert(skinIds, oldCache[i])
          table.insert(skinGids, oldCache[i + 1])
          skinNum = skinNum + 1
        end
      end
      if weaponSkinItem ~= nil then
        table.insert(skinIds, weaponSkinItem.id)
        table.insert(skinGids, weaponSkinItem.gid)
      end
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.WeaponSkinRenamed)
      table.insert(cacheList, skinNum)
      for index, skinId in ipairs(skinIds) do
        table.insert(cacheList, skinIds[index])
        table.insert(cacheList, skinGids[index])
      end
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 919-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowWeaponGainPop]
RewardViewLogic.ShowWeaponGainPop = function(weaponItems)
  if weaponItems ~= nil and 0 < #weaponItems then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponGainPop, nil, nil, weaponItems)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.WeaponGain)
      local weaponNum = 1
      local weaponIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(weaponIds, oldCache[i])
          weaponNum = weaponNum + 1
        end
      end
      for index, weaponItem in ipairs(weaponItems) do
        table.insert(weaponIds, weaponItem.id)
      end
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.WeaponGain)
      table.insert(cacheList, weaponNum)
      table.append(cacheList, weaponIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 949-998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowWeaponAdapterGainPop]
RewardViewLogic.ShowWeaponAdapterGainPop = function(adapterItem)
  if adapterItem ~= nil then
    if RewardViewLogic.CanShowReward() then
      local weaponItems = {}
      local weaponIds = UE.AssembleWeaponDataLibrary.GetPartInstallReceiverList(adapterItem.id)
      local presetId
      for index, id in ipairs(weaponIds) do
        presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(id, RewardViewLogic.IsInMp() and EArmedForceMode.MP or EArmedForceMode.SOL)
        local weaponItem = ItemBase:NewIns(presetId)
        if weaponItem then
          table.insert(weaponItems, weaponItem)
        end
      end
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.WeaponAccessoryGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponAdapterGainPop, nil, nil, adapterItem, weaponItems)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.WeaponAccessoryGain)
      local adapterNum = 1
      local adapterIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(adapterIds, oldCache[i])
          adapterNum = adapterNum + 1
        end
      end
      table.insert(adapterIds, adapterItem.id)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.WeaponAdapterGain)
      table.insert(cacheList, adapterNum)
      table.append(cacheList, adapterIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 1001-1026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowSafeBoxGainPop]
RewardViewLogic.ShowSafeBoxGainPop = function(safeBoxId)
  if safeBoxId ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.SafeBoxGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxGainPop, nil, nil, safeBoxId)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.SafeBoxGain)
      local safeBoxNum = 1
      local safeBoxIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(safeBoxIds, oldCache[i])
          safeBoxNum = safeBoxNum + 1
        end
      end
      table.insert(safeBoxIds, safeBoxId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.SafeBoxGain)
      table.insert(cacheList, safeBoxNum)
      table.append(cacheList, safeBoxIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 1029-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowBestCollectableGainPop]
RewardViewLogic.ShowBestCollectableGainPop = function(propItem)
  if propItem ~= nil then
    if RewardViewLogic.CanShowReward() then
      Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.BestCollectableGain, function()
        local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.BestCollectableGainPop, nil, nil, propItem)
        return popHandle
      end)
    else
      local oldCache = RewardViewLogic.GetCachePopAction(Module.Reward.Config.EShowPopPanelType.BestCollectableGain)
      local propNum = 1
      local propIds = {}
      if oldCache and oldCache[2] then
        for i = 3, 2 + oldCache[2] do
          table.insert(propIds, oldCache[i])
          propNum = propNum + 1
        end
      end
      table.insert(propIds, propId)
      local cacheList = {}
      table.insert(cacheList, Module.Reward.Config.EShowPopPanelType.BestCollectableGain)
      table.insert(cacheList, propNum)
      table.append(cacheList, propIds)
      RewardViewLogic.AddCachePopAction(cacheList)
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 1061-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:DoCachePopAction].<upvalue:getCacheEntries>
RewardViewLogic.DoCachePopAction = function(cache, type, entrySize)
  local ret = {}
  if not cache or #cache == 0 then
    return ret
  end
  if cache[1] ~= type then
    logwarning("getCacheEntries: cache type is not match")
    return ret
  end
  local size = cache[2] or 0
  for i = 3, #cache, entrySize do
    local entry = {}
    for j = 0, entrySize - 1 do
      if cache[i + j] == nil then
        break
      end
      table.insert(entry, cache[i + j])
    end
    if #entry == entrySize then
      table.insert(ret, entry)
    end
  end
  if #ret ~= size then
    logwarning("getCacheEntries: size mismatch, expected " .. size .. " but got " .. #ret)
  end
  return ret
end

-- Original source @RewardViewLogic.lua, lines 1098-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowHonorMarkGainPop].<upvalue:addCacheEntry>
RewardViewLogic.ShowHonorMarkGainPop = function(cache, type, entry)
  local newCache = {}
  local currentSize = 0
  if cache and 0 < #cache and cache[1] == type then
    table.insert(newCache, cache[1])
    currentSize = cache[2] or 0
    table.insert(newCache, currentSize + 1)
    for i = 3, #cache do
      table.insert(newCache, cache[i])
    end
  else
    table.insert(newCache, type)
    table.insert(newCache, 1)
  end
  for _, field in ipairs(entry) do
    table.insert(newCache, field)
  end
  return newCache
end

-- Original source @RewardViewLogic.lua, lines 1125-1148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowHeroWeaponGainPop]
RewardViewLogic.ShowHeroWeaponGainPop = function(heroWeaponItem)
  if heroWeaponItem == nil then
    return
  end
  if RewardViewLogic.CanShowReward() then
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.HeroWeapon, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.HeroWeaponGainPop, nil, nil, heroWeaponItem)
      return popHandle
    end)
  else
    local cacheType = Module.Reward.Config.EShowPopPanelType.HeroWeapon
    local oldCache = RewardViewLogic.GetCachePopAction(cacheType)
    local entry = {
      heroWeaponItem.id,
      heroWeaponItem.gid
    }
    local newCache = addCacheEntry(oldCache, cacheType, entry)
    RewardViewLogic.AddCachePopAction(newCache)
  end
end

-- Original source @RewardViewLogic.lua, lines 1150-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowPlayerTitleGainPop]
RewardViewLogic.ShowPlayerTitleGainPop = function(titleItem)
  if titleItem == nil then
    return
  end
  if RewardViewLogic.CanShowReward() then
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.PlayerTitleGain, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PlayerTitleGainPop, nil, nil, titleItem.id)
      return popHandle
    end)
  else
    local cacheType = Module.Reward.Config.EShowPopPanelType.PlayerTitleGain
    local oldCache = RewardViewLogic.GetCachePopAction(cacheType)
    local entry = {
      titleItem.id
    }
    local newCache = addCacheEntry(oldCache, cacheType, entry)
    RewardViewLogic.AddCachePopAction(newCache)
  end
end

-- Original source @RewardViewLogic.lua, lines 1170-1188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowHonorMarkGainPop]
RewardViewLogic.ShowHonorMarkGainPop__L1170_1188 = function(honorMarkItem)
  if honorMarkItem == nil then
    return
  end
  if RewardViewLogic.CanShowReward() then
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.HonorMarkGain, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.HonorMarkGainPop, nil, nil, honorMarkItem.id)
      return popHandle
    end)
  else
    local cacheType = Module.Reward.Config.EShowPopPanelType.HonorMarkGain
    local oldCache = RewardViewLogic.GetCachePopAction(cacheType)
    local entry = {
      honorMarkItem.id
    }
    local newCache = addCacheEntry(oldCache, cacheType, entry)
    RewardViewLogic.AddCachePopAction(newCache)
  end
end

-- Original source @RewardViewLogic.lua, lines 1191-1209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowDeathBoxSkinGainPop]
RewardViewLogic.ShowDeathBoxSkinGainPop = function(deathBoxSkinItem)
  if deathBoxSkinItem == nil then
    return
  end
  if RewardViewLogic.CanShowReward() then
    Module.Reward.Field:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain, function()
      local popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.DeathBoxSkinGainPop, nil, nil, deathBoxSkinItem)
      return popHandle
    end)
  else
    local cacheType = Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain
    local oldCache = RewardViewLogic.GetCachePopAction(cacheType)
    local entry = {
      deathBoxSkinItem.id
    }
    local newCache = addCacheEntry(oldCache, cacheType, entry)
    RewardViewLogic.AddCachePopAction(newCache)
  end
end

-- Original source @RewardViewLogic.lua, lines 1212-1214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:EnablePopUI]
RewardViewLogic.EnablePopUI = function(bEnable)
  Module.Reward.Field:EnablePopUI(bEnable)
end

-- Original source @RewardViewLogic.lua, lines 1216-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:EnableNTFCall]
RewardViewLogic.EnableNTFCall = function(key, bEnable)
  Module.Reward.Field:EnableNTFCall(key, bEnable)
end

-- Original source @RewardViewLogic.lua, lines 1220-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:IsNTFCallEnabled]
RewardViewLogic.IsNTFCallEnabled = function(key)
  return Module.Reward.Field:GetIsNTFCallEnabled(key)
end

-- Original source @RewardViewLogic.lua, lines 1224-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetPendingPopUINum]
RewardViewLogic.GetPendingPopUINum = function()
  return Module.Reward.Field:GetPendingPopUINum()
end

-- Original source @RewardViewLogic.lua, lines 1228-1230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetPendingPopUINumByType]
RewardViewLogic.GetPendingPopUINumByType = function(showPopPanelType)
  return Module.Reward.Field:GetPendingPopUINumByType(showPopPanelType)
end

-- Original source @RewardViewLogic.lua, lines 1234-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowRewardsIfPossible]
RewardViewLogic.ShowRewardsIfPossible = function()
  Module.ItemDetail:CloseAllPopUI()

  local function _delay()
    if not Module.Reward.Field:IsCurrentPopHandleValid() then
      Module.Reward.Field:PopShowPopUIAction()
    end
    if Module.Reward:IsPopupIdle() then
      Module.Reward.Config.Events.evtRewardPopupIdle:Invoke()
    end
  end

  Timer.DelayCall(0.01, _delay)
end

-- Original source @RewardViewLogic.lua, lines 1249-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ShowNextRewards]
RewardViewLogic.ShowNextRewards = function(bStopPopup, bAlreadyClosed, callerUIIns)
  Module.ItemDetail:CloseAllPopUI()

  local function _delay()
    Module.Reward.Field:PopShowPopUIAction(nil, bStopPopup, bAlreadyClosed, callerUIIns)
    if Module.Reward:IsPopupIdle() then
      Module.Reward.Config.Events.evtRewardPopupIdle:Invoke()
    end
  end

  Timer.DelayCall(0.01, _delay)
  RewardConfig.Events.evtGeneralRewardPanelClosed:Invoke()
end

-- Original source @RewardViewLogic.lua, lines 1263-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ClearActionByType]
RewardViewLogic.ClearActionByType = function(showPopPanelType)
  Module.Reward.Field:ClearActionByType(showPopPanelType)
end

-- Original source @RewardViewLogic.lua, lines 1267-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ContainsSpecialPanelInQueue]
RewardViewLogic.ContainsSpecialPanelInQueue = function()
  return Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.MandelBrickGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.PendantGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.HeroUnlock) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.StuffUnlock) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.VehicleSkinGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.WatchUnlock) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.VehicleGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.WeaponGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.WeaponAdapterGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.SafeBoxGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.BestCollectableGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.HeroWeapon) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.PlayerTitleGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.HonorMarkGain) or Module.Reward:HasActionInQueue(Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain)
end

-- Original source @RewardViewLogic.lua, lines 1286-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:HasActionInQueue]
RewardViewLogic.HasActionInQueue = function(showPopPanelType)
  return Module.Reward.Field:HasActionInQueue(showPopPanelType)
end

-- Original source @RewardViewLogic.lua, lines 1290-1307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:SkipAllSpecialPanels]
RewardViewLogic.SkipAllSpecialPanels = function()
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.MandelBrickGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.PendantGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.HeroUnlock)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.StuffUnlock)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.VehicleSkinGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.WatchUnlock)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.WeaponSkinGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.VehicleGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.WeaponGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.WeaponAdapterGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.SafeBoxGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.BestCollectableGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.HeroWeapon)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.PlayerTitleGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.HonorMarkGain)
  Module.Reward:ClearActionByType(Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain)
end

-- Original source @RewardViewLogic.lua, lines 1309-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:IsInMp]
RewardViewLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @RewardViewLogic.lua, lines 1314-1317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ToggleStackUI]
RewardViewLogic.ToggleStackUI = function(bEnable)
  RewardViewLogic.ToggleStackUILayer(bEnable)
  RewardViewLogic.ToggleStackUILevel(bEnable)
end

-- Original source @RewardViewLogic.lua, lines 1320-1322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ToggleStackUILayer]
RewardViewLogic.ToggleStackUILayer = function(bVisible)
  Facade.UIManager:SetBelowPopUILayerVisible(bVisible, ELayerRuleChangeReason.BusinessPending)
end

-- Original source @RewardViewLogic.lua, lines 1325-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ToggleStackUILevel]
RewardViewLogic.ToggleStackUILevel = function(bEnable)
  local curLevel
  if bEnable == true then
    curLevel = Module.Reward.Field:GetCurrentStackUILevel()
    Module.Reward.Field:SetCurrentStackUILevel(nil)
    if curLevel then
      Module.LobbyDisplay.Config.Events.evtPOPUISwitchLevel:Invoke(curLevel)
    end
  else
    curLevel = Facade.GameFlowManager:GetCurrentSubStage()
    Module.Reward.Field:SetCurrentStackUILevel(curLevel)
  end
end

-- Original source @RewardViewLogic.lua, lines 1340-1343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:HasStoreStackUILevel]
RewardViewLogic.HasStoreStackUILevel = function()
  local curLevel, bTopBarVisible = Module.Reward.Field:GetCurrentStackUILevel()
  return curLevel ~= nil
end

-- Original source @RewardViewLogic.lua, lines 1349-1356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:AddCachePopAction]
RewardViewLogic.AddCachePopAction = function(actionParam)
  local cachePopAction = RewardViewLogic.GetCachePopAction(actionParam[1])
  cachePopAction = actionParam
  logwarning(string.format("RewardViewLogic.AddCachePopAction : EShowPopPanelType = %s, %s-->%s", actionParam[1], actionParam[2], actionParam[3]))
  RewardViewLogic.SetCachePopAction(cachePopAction)
end

-- Original source @RewardViewLogic.lua, lines 1359-1578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:DoCachePopAction]
RewardViewLogic.DoCachePopAction__L1359_1578 = function()
  local typeInOrder = {}
  local typeDoNotRequireSort = {}
  for key, type in pairs(Module.Reward.Config.EShowPopPanelType) do
    if Module.Reward.Config.ESortPopPanelType[type] then
      table.insert(typeInOrder, type)
    else
      table.insert(typeDoNotRequireSort, type)
    end
  end
  table.sort(typeInOrder, function(a, b)
    return Module.Reward.Config.ESortPopPanelType[a] < Module.Reward.Config.ESortPopPanelType[b]
  end)
  table.append(typeInOrder, typeDoNotRequireSort)
  for _, showPopPanelType in ipairs(typeInOrder) do
    local cachePopAction = RewardViewLogic.GetCachePopAction(showPopPanelType)
    if not table.isempty(cachePopAction) then
      logwarning(string.format("RewardViewLogic.DoCachePopAction : EShowPopPanelType = %s, %s-->%s", cachePopAction[1], cachePopAction[2], cachePopAction[3]))
      RewardViewLogic.RemoveCachePopAction(showPopPanelType)
      if showPopPanelType == Module.Reward.Config.EShowPopPanelType.ModuleUnlock then
        local moduleNum = cachePopAction[2] or 0
        for i = 3, 2 + moduleNum do
          if cachePopAction[i] == nil then
            break
          end
          RewardViewLogic.ShowModuleUnlockPanel(cachePopAction[i])
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.HeroUnlock then
        local heroStuffNum = cachePopAction[2] or 0
        for i = 3, 2 + heroStuffNum do
          if cachePopAction[i] ~= nil then
            RewardViewLogic.ShowHeroStuffUnlockPanel(cachePopAction[i])
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.WatchUnlock then
        local heroStuffNum = cachePopAction[2] or 0
        for i = 3, 2 + heroStuffNum do
          if cachePopAction[i] ~= nil then
            RewardViewLogic.ShowWatchUnlockPanel(cachePopAction[i])
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.StuffUnlock then
        local stuffNum = cachePopAction[2] or 0
        for i = 3, 2 + stuffNum * 2, 2 do
          if cachePopAction[i] ~= nil and cachePopAction[i + 1] ~= nil then
            RewardViewLogic.ShowStuffGainPop(cachePopAction[i], cachePopAction[i + 1])
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.MandelBrickGain then
        local mandelBrickNum = cachePopAction[2] or 0
        for i = 3, 2 + mandelBrickNum * 2, 2 do
          if cachePopAction[i] ~= nil then
            RewardViewLogic.ShowMandelBrickGainPop(cachePopAction[i], cachePopAction[i + 1])
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.PendantGain then
        local pendantNum = cachePopAction[2] or 0
        for i = 3, 2 + pendantNum * 2 do
          if cachePopAction[i] == nil then
            break
          end
          local pendantItem = Server.CollectionServer:GetHangingIfOwned(cachePopAction[i], cachePopAction[i + 1])
          RewardViewLogic.ShowPendantGainPop(pendantItem)
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.SafehouseLevelUpReward then
        RewardViewLogic.ShowSafehouseLevelUpRewardPanel(cachePopAction[2])
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.Reward then
        local title = tostring(cachePopAction[2])
        local tip = tostring(cachePopAction[3])
        local itemsNum = tonumber(cachePopAction[4])
        local qualitiesNum = tonumber(cachePopAction[5])
        local bShowOnlyInMP = 0 < cachePopAction[6]
        local bUseCustomSort = 0 < cachePopAction[7]
        local backgroudType = cachePopAction[8]
        local items = {}
        local qualities = {}
        if 0 < itemsNum then
          for i = 9, 8 + itemsNum * 3, 3 do
            local newItem = ItemBase:New(cachePopAction[i], cachePopAction[i + 1])
            newItem.weaponId = cachePopAction[i + 2]
            table.insert(items, newItem)
          end
        end
        if 0 < qualitiesNum then
          for i = 9 + itemsNum, 8 + itemsNum + qualitiesNum * 2, 2 do
            table.insert(qualities, {
              id = cachePopAction[i],
              num = cachePopAction[i + 1]
            })
          end
        end
        RewardViewLogic.ShowRewardPanel(title, tip, items, qualities, bShowOnlyInMP, bUseCustomSort)
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.WeaponSkinGain then
        local skinNum = cachePopAction[2] or 0
        local bHasMore = false
        for i = 3, 2 + skinNum * 2 do
          if cachePopAction[i] == nil then
            break
          end
          local weaponSkinItem = Server.CollectionServer:GetWeaponSkinIfOwned(cachePopAction[i], cachePopAction[i + 1])
          RewardViewLogic.ShowWeaponSkinGainPop(weaponSkinItem, bHasMore)
          bHasMore = true
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.WeaponSkinRenamed then
        local skinNum = cachePopAction[2] or 0
        local weaponSkinItems = {}
        for i = 3, 2 + skinNum * 2 do
          if cachePopAction[i] == nil then
            break
          end
          local weaponSkinItem = Server.CollectionServer:GetWeaponSkinIfOwned(cachePopAction[i], cachePopAction[i + 1])
          RewardViewLogic.ShowWeaponSkinRenamedPage(weaponSkinItem)
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.ReputationLevelUp then
        local unlockedItemsNum = tonumber(cachePopAction[2])
        local merchantId = tonumber(cachePopAction[3])
        if merchantId ~= nil and 0 < unlockedItemsNum then
          local unlockedItems = {}
          for i = 4, 3 + unlockedItemsNum * 2, 2 do
            table.insert(unlockedItems, ItemBase:New(cachePopAction[i], cachePopAction[i + 1]))
          end
          RewardViewLogic.ShowReputationLevelUpPanel(unlockedItems, merchantId)
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.VehicleSkinGain then
        local skinNum = cachePopAction[2] or 0
        for i = 3, 2 + skinNum * 2 do
          if cachePopAction[i] == nil then
            break
          end
          local vehicleSkinItem = Server.CollectionServer:GetCollectionItemById(cachePopAction[i], cachePopAction[i + 1])
          RewardViewLogic.OpenVehicleSkinGainPop(vehicleSkinItem)
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.VehicleGain then
        local itemNum = cachePopAction[2] or 0
        for i = 3, 2 + itemNum * 2 do
          if cachePopAction[i] == nil then
            break
          end
          local vehicleItem = Server.CollectionServer:GetCollectionItemById(cachePopAction[i], cachePopAction[i + 1])
          RewardViewLogic.OpenVehicleSkinGainPop(vehicleItem)
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.WeaponGain then
        local weaponNum = cachePopAction[2] or 0
        local weaponItems = {}
        for i = 3, 2 + weaponNum do
          if cachePopAction[i] ~= nil then
            local newItem = ItemBase:New(cachePopAction[i])
            table.insert(weaponItems, newItem)
          end
        end
        RewardViewLogic.ShowWeaponGainPop(weaponItems)
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.WeaponAdapterGain then
        local adapterNum = cachePopAction[2] or 0
        for i = 3, 2 + adapterNum do
          if cachePopAction[i] ~= nil then
            local newItem = ItemBase:New(cachePopAction[i])
            RewardViewLogic.ShowWeaponAdapterGainPop(newItem)
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.SafeBoxGain then
        local safeBoxNum = cachePopAction[2] or 0
        for i = 3, 2 + safeBoxNum * 2, 2 do
          if cachePopAction[i] ~= nil and cachePopAction[i + 1] ~= nil then
            RewardViewLogic.ShowSafeBoxGainPop(cachePopAction[i])
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.BestCollectableGain then
        local propNum = cachePopAction[2] or 0
        for i = 3, 2 + propNum * 2, 2 do
          if cachePopAction[i] ~= nil and cachePopAction[i + 1] ~= nil then
            local newItem = ItemBase:New(cachePopAction[i])
            RewardViewLogic.ShowBestCollectableGainPop(newItem)
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.HeroWeapon then
        local entries = getCacheEntries(cachePopAction, Module.Reward.Config.EShowPopPanelType.HeroWeapon, 2)
        for i, entry in pairs(entries) do
          local itemID = entry[1]
          local itemGID = entry[2]
          if itemID and itemGID then
            local newItem = ItemBase:New(itemID)
            RewardViewLogic.ShowHeroWeaponGainPop(newItem)
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.PlayerTitleGain then
        local entries = getCacheEntries(cachePopAction, Module.Reward.Config.EShowPopPanelType.PlayerTitleGain, 1)
        for i, entry in pairs(entries) do
          local itemID = entry[1]
          if itemID then
            local newItem = ItemBase:New(itemID)
            RewardViewLogic.ShowPlayerTitleGainPop(newItem)
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.HonorMarkGain then
        local entries = getCacheEntries(cachePopAction, Module.Reward.Config.EShowPopPanelType.HonorMarkGain, 1)
        for i, entry in pairs(entries) do
          local itemID = entry[1]
          if itemID then
            local newItem = ItemBase:New(itemID)
            RewardViewLogic.ShowHonorMarkGainPop(newItem)
          end
        end
      elseif showPopPanelType == Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain then
        local entries = getCacheEntries(cachePopAction, Module.Reward.Config.EShowPopPanelType.DeathBoxSkinGain, 1)
        for i, entry in pairs(entries) do
          local itemID = entry[1]
          if itemID then
            local newItem = ItemBase:New(itemID)
            RewardViewLogic.ShowDeathBoxSkinGainPop(newItem)
          end
        end
      end
    end
  end
end

-- Original source @RewardViewLogic.lua, lines 1582-1584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ClearCachePopAction].<upvalue:getCacheSeverKey>
RewardViewLogic.ClearCachePopAction = function()
  return Facade.ConfigManager:GetString("LastServerKey", "") or "UnkownServerKey"
end

-- Original source @RewardViewLogic.lua, lines 1586-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:SetCachePopAction].<upvalue:getCachePopPanelKey>
RewardViewLogic.SetCachePopAction = function(showPopPanelType)
  return string.format("%s_CachePopAction_%s", getCacheSeverKey(), showPopPanelType)
end

-- Original source @RewardViewLogic.lua, lines 1590-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ClearCachePopAction]
RewardViewLogic.ClearCachePopAction__L1590_1601 = function()
  for _, showPopPanelType in pairs(Module.Reward.Config.EShowPopPanelType) do
    RewardViewLogic.RemoveCachePopAction(showPopPanelType)
  end
  local safeHouseDeviceTable = Facade.TableManager:GetTable("SafeHouse/SafeHouseDevice")
  if safeHouseDeviceTable then
    for i, row in pairs(safeHouseDeviceTable) do
      Facade.ConfigManager:SetUserArray(string.format("%s_CacheBuildingEffectAction_%s", getCacheSeverKey(), tostring(row.DeviceId)), {})
    end
  end
  Facade.ConfigManager:SetUserArray(string.format("%s_CacheCollectionPropReachMaxNum", getCacheSeverKey()), {})
end

-- Original source @RewardViewLogic.lua, lines 1604-1607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetCachePopAction]
RewardViewLogic.GetCachePopAction = function(showPopPanelType)
  local key = getCachePopPanelKey(showPopPanelType)
  return Facade.ConfigManager:GetUserArray(key, {})
end

-- Original source @RewardViewLogic.lua, lines 1609-1615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:SetCachePopAction]
RewardViewLogic.SetCachePopAction__L1609_1615 = function(actionParam)
  logwarning(string.format("RewardViewLogic.SetCachePopAction : EShowPopPanelType = %s, %s-->%s", actionParam[1], actionParam[2], actionParam[3]))
  local panelType = actionParam[1]
  local key = getCachePopPanelKey(panelType)
  Facade.ConfigManager:SetUserArray(key, actionParam)
end

-- Original source @RewardViewLogic.lua, lines 1618-1623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:RemoveCachePopAction]
RewardViewLogic.RemoveCachePopAction = function(showPopPanelType)
  logwarning(string.format("RewardViewLogic.RemoveCachePopAction : EShowPopPanelType = %s", showPopPanelType))
  local key = getCachePopPanelKey(showPopPanelType)
  Facade.ConfigManager:SetUserArray(key, {})
end

-- Original source @RewardViewLogic.lua, lines 1625-1633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:UniversalSort]
RewardViewLogic.UniversalSort = function(a, b)
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.sortWeight ~= b.sortWeight then
    return a.sortWeight > b.sortWeight
  end
  return a.id > b.id
end

-- Original source @RewardViewLogic.lua, lines 1636-1644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:QualitySort]
RewardViewLogic.QualitySort = function(a, b)
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  if a.price ~= b.price then
    return a.price > b.price
  end
  return a.id > b.id
end

-- Original source @RewardViewLogic.lua, lines 1646-1651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:PriceSort]
RewardViewLogic.PriceSort = function(a, b)
  if a.price ~= b.price then
    return a.price > b.price
  end
  return a.id > b.id
end

-- Original source @RewardViewLogic.lua, lines 1653-1697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:TypeSort]
RewardViewLogic.TypeSort = function(a, b)
  if a.itemMainType ~= b.itemMainType then
    if a.itemMainType == EItemType.WeaponSkin or a.itemMainType == EItemType.Weapon or a.itemMainType == EItemType.Receiver or a.itemMainType == EItemType.PoorWeapon or a.itemMainType == EItemType.ThrowWeapon then
      if b.itemMainType == EItemType.WeaponSkin or b.itemMainType == EItemType.Weapon or b.itemMainType == EItemType.Receiver or b.itemMainType == EItemType.PoorWeapon or b.itemMainType == EItemType.ThrowWeapon then
        if a.itemMainType == EItemType.ThrowWeapon then
          if b.itemMainType == EItemType.ThrowWeapon then
            return a.id > b.id
          else
            return true
          end
        elseif b.itemMainType == EItemType.ThrowWeapon then
          return false
        else
          return a.id > b.id
        end
      else
        return true
      end
    elseif b.itemMainType == EItemType.WeaponSkin or b.itemMainType == EItemType.Weapon or b.itemMainType == EItemType.Receiver or b.itemMainType == EItemType.PoorWeapon or b.itemMainType == EItemType.ThrowWeapon then
      return false
    else
      return a.id > b.id
    end
  end
  return a.id > b.id
end

-- Original source @RewardViewLogic.lua, lines 1699-1701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:OrderSort]
RewardViewLogic.OrderSort = function(a, b)
  return a.order < b.order
end

-- Original source @RewardViewLogic.lua, lines 1706-1713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsWeapon]
RewardViewLogic.CheckIsWeapon = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.PoorWeapon or itemMainType == EItemType.ThrowWeapon
end

-- Original source @RewardViewLogic.lua, lines 1717-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsWeaponSkin]
RewardViewLogic.CheckIsWeaponSkin = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.WeaponSkin and (itemSubType <= 10 or itemSubType == 15)
end

-- Original source @RewardViewLogic.lua, lines 1724-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsProfilePhoto]
RewardViewLogic.CheckIsProfilePhoto = function(itemId)
  local socialDataTable = Facade.TableManager:GetTable("SocialAvatarDataTable")
  return RewardViewLogic.CheckIslegalItemId(itemId) and socialDataTable[itemId] and socialDataTable[itemId].AvatarType == 1
end

-- Original source @RewardViewLogic.lua, lines 1730-1733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsBrand]
RewardViewLogic.CheckIsBrand = function(itemId)
  local socialDataTable = Facade.TableManager:GetTable("SocialAvatarDataTable")
  return RewardViewLogic.CheckIslegalItemId(itemId) and socialDataTable[itemId] and socialDataTable[itemId].AvatarType == 2
end

-- Original source @RewardViewLogic.lua, lines 1736-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHero]
RewardViewLogic.CheckIsHero = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Hero
end

-- Original source @RewardViewLogic.lua, lines 1743-1747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHeroFashion]
RewardViewLogic.CheckIsHeroFashion = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Fashion
end

-- Original source @RewardViewLogic.lua, lines 1750-1754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHeroAnim]
RewardViewLogic.CheckIsHeroAnim = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.AnimShow
end

-- Original source @RewardViewLogic.lua, lines 1757-1759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHeroCard]
RewardViewLogic.CheckIsHeroCard = function(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and HeroHelperTool.GetHeroCardDataRow(tostring(itemId)) ~= nil
end

-- Original source @RewardViewLogic.lua, lines 1762-1766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsWatch]
RewardViewLogic.CheckIsWatch = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.Watch
end

-- Original source @RewardViewLogic.lua, lines 1769-1773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsExecution]
RewardViewLogic.CheckIsExecution = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.Execution
end

-- Original source @RewardViewLogic.lua, lines 1776-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsGesture]
RewardViewLogic.CheckIsGesture = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.Gesture
end

-- Original source @RewardViewLogic.lua, lines 1783-1787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsKillline]
RewardViewLogic.CheckIsKillline = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and (itemSubType == EHeroAccessroy.Lines or itemSubType == EHeroAccessroy.KillaLines)
end

-- Original source @RewardViewLogic.lua, lines 1790-1794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsSprayPaint]
RewardViewLogic.CheckIsSprayPaint = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.SparyPaint
end

-- Original source @RewardViewLogic.lua, lines 1797-1801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsWeaponAdapter]
RewardViewLogic.CheckIsWeaponAdapter = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Adapter and itemSubType ~= ItemConfig.EAdapterItemType.Pendant
end

-- Original source @RewardViewLogic.lua, lines 1804-1808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsPendant]
RewardViewLogic.CheckIsPendant = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant
end

-- Original source @RewardViewLogic.lua, lines 1811-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsVehicleSkin]
RewardViewLogic.CheckIsVehicleSkin = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.VehicleSkin
end

-- Original source @RewardViewLogic.lua, lines 1818-1822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsVehicle]
RewardViewLogic.CheckIsVehicle = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Vehicle
end

-- Original source @RewardViewLogic.lua, lines 1825-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsMandelBrick]
RewardViewLogic.CheckIsMandelBrick = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Gift and itemSubType == ECollectableType.LotteryBox
end

-- Original source @RewardViewLogic.lua, lines 1834-1840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsMoneyPaper]
RewardViewLogic.CheckIsMoneyPaper = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Token and itemSubType == ETokenType.Currency
end

-- Original source @RewardViewLogic.lua, lines 1843-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsSafeBox]
RewardViewLogic.CheckIsSafeBox = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and (itemMainType == EItemType.Equipment and itemSubType == EEquipmentType.SafeBox or itemMainType == EItemType.Box and itemSubType == 1)
end

-- Original source @RewardViewLogic.lua, lines 1853-1857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsBestCollectable]
RewardViewLogic.CheckIsBestCollectable = function(itemId, quality)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  quality = quality or 0
  return itemMainType == EItemType.CollectableItem and 6 <= quality
end

-- Original source @RewardViewLogic.lua, lines 1859-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHeroWeapon]
RewardViewLogic.CheckIsHeroWeapon = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return itemMainType == EItemType.WeaponSkin and itemSubType == ItemConfig.EWeaponItemType.HeroProp
end

-- Original source @RewardViewLogic.lua, lines 1866-1869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsPlayerTitle]
RewardViewLogic.CheckIsPlayerTitle = function(itemId)
  local socialDataTable = Facade.TableManager:GetTable("SocialAvatarDataTable")
  return RewardViewLogic.CheckIslegalItemId(itemId) and socialDataTable[itemId] ~= nil and socialDataTable[itemId].AvatarType == 3
end

-- Original source @RewardViewLogic.lua, lines 1872-1875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsHonorMark]
RewardViewLogic.CheckIsHonorMark = function(itemId)
  local socialDataTable = Facade.TableManager:GetTable("SocialAvatarDataTable")
  return RewardViewLogic.CheckIslegalItemId(itemId) and socialDataTable[itemId] ~= nil and socialDataTable[itemId].AvatarType == 4
end

-- Original source @RewardViewLogic.lua, lines 1878-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIsDeathBoxSkin]
RewardViewLogic.CheckIsDeathBoxSkin = function(itemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  return RewardViewLogic.CheckIslegalItemId(itemId) and itemMainType == EItemType.Box and itemSubType == 2
end

-- Original source @RewardViewLogic.lua, lines 1887-1890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CheckIslegalItemId]
RewardViewLogic.CheckIslegalItemId = function(itemId)
  local itemConfigRow = ItemConfigTool.GetItemConfigById(itemId)
  return itemConfigRow ~= nil
end

-- Original source @RewardViewLogic.lua, lines 1893-1917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:SplitReward]
RewardViewLogic.SplitReward = function(itemList)
  local bUseSplitByWeapon = true
  local bUseSplitByBlueprint = true
  for index, item in ipairs(itemList) do
    if item.itemMainType == EItemType.Adapter then
      if not item.weaponId then
        bUseSplitByWeapon = false
      end
      if not item.attachToBlueprintId then
        bUseSplitByBlueprint = false
      end
    else
      bUseSplitByWeapon = false
      bUseSplitByBlueprint = false
      break
    end
  end
  if bUseSplitByWeapon then
    return RewardViewLogic.SplitByWeapon(itemList)
  elseif bUseSplitByBlueprint then
    return RewardViewLogic.SplitByBlueprint(itemList)
  else
    return RewardViewLogic.SplitByInventory(itemList)
  end
end

-- Original source @RewardViewLogic.lua, lines 1921-1956.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:SplitByInventory]
RewardViewLogic.SplitByInventory = function(itemList)
  InventoryIdToTitle = {
    [0] = Module.Reward.Config.Loc.PropReward,
    [1] = Module.Reward.Config.Loc.SOLReward,
    [3] = Module.Reward.Config.Loc.CollectionReward,
    [10] = Module.Reward.Config.Loc.ExpReward,
    [11] = Module.Reward.Config.Loc.ExpReward,
    [12] = Module.Reward.Config.Loc.ReputationReward
  }
  local inventoryGroups = {}
  if RewardViewLogic.IsInMp() then
    local itemToInventoryDataTable = Facade.TableManager:GetTable("GameItemToInventory")
    for index, item in ipairs(itemList) do
      local entry, inventoryId
      if itemToInventoryDataTable ~= nil then
        entry = itemToInventoryDataTable[item.id] or itemToInventoryDataTable[item.itemMainType * 100 + item.itemSubType] or itemToInventoryDataTable[item.itemMainType]
        if entry then
          inventoryId = entry.Inventory
        end
      end
      if not inventoryId or not InventoryIdToTitle[inventoryId] then
        inventoryId = 0
      end
      declare_if_nil(inventoryGroups, inventoryId, {})
      declare_if_nil(inventoryGroups[inventoryId], "items", {})
      table.insert(inventoryGroups[inventoryId].items, item)
      declare_if_nil(inventoryGroups[inventoryId], "title", InventoryIdToTitle[inventoryId] or InventoryIdToTitle[3])
    end
  else
    declare_if_nil(inventoryGroups, 0, {})
    declare_if_nil(inventoryGroups[0], "items", itemList)
    declare_if_nil(inventoryGroups[0], "title", InventoryIdToTitle[0])
  end
  return inventoryGroups
end

-- Original source @RewardViewLogic.lua, lines 1961-1976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetWeaponPartsByBlueprint]
RewardViewLogic.GetWeaponPartsByBlueprint = function(weaponSkins)
  local skinToPartsMap = {}
  for index, item in ipairs(weaponSkins) do
    if item.itemMainType == EItemType.WeaponSkin then
      local weaponParts = RewardViewLogic.GetWeaponPartsBySkinId(item.id)
      if weaponParts and 0 < #weaponParts then
        declare_if_nil(skinToPartsMap, item.id, {})
        declare_if_nil(skinToPartsMap[item.id], "items", weaponParts)
        local gameItemRow = ItemConfigTool.GetItemConfigById(tostring(item.id))
        local names = string.split(gameItemRow.Name, "-")
        skinToPartsMap[item.id].title = string.format(Module.Reward.Config.Loc.PartsUnlockedBySkin, string.format("%02d", item.quality - 1), gameItemRow.Name, names[1])
      end
    end
  end
  return skinToPartsMap
end

-- Original source @RewardViewLogic.lua, lines 1980-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:ExtractConversion]
RewardViewLogic.ExtractConversion = function(itemList)
  local conversion = {}
  local filterItems = {}
  for index, item in ipairs(itemList) do
    if item.src_id and item.src_id ~= 0 then
      table.insert(filterItems, ItemBase:NewIns(item.src_id))
      local currencyClientType = MapCurrencyId2ClientType[item.id]
      if currencyClientType then
        local richTextFmt = ECurrencyClientType2RichIconTxtV3[currencyClientType]
        filterItems[#filterItems].conversionTxt = string.format(richTextFmt, 48, 48) .. tostring(item.num)
      else
        filterItems[#filterItems].conversionTxt = "x" .. tostring(item.num)
      end
      declare_if_nil(conversion, item.id, 0)
      conversion[item.id] = conversion[item.id] + item.num
    else
      table.insert(filterItems, item)
    end
  end
  return 0 < #table.keys(conversion) and conversion or nil, filterItems
end

-- Original source @RewardViewLogic.lua, lines 2006-2027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetWeaponPartsBySkinId]
RewardViewLogic.GetWeaponPartsBySkinId = function(weaponSkinId)
  local weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
  if weaponSkinDataTable[weaponSkinId] then
    local presetId = weaponSkinDataTable[blueprintId].BlueprintId
    local weaponParts = {}
    local gunDescTable = Facade.TableManager:GetTable("WeaponPart/GunDescTable")
    for _, gunDesc in pairs(gunDescTable) do
      if gunDesc.DesId == presetId and gunDesc.Index > 1 then
        local itemConfig = ItemConfigTool.GetItemConfigById(tostring(gunDesc.ItemId))
        if itemConfig and not itemConfig.IsModelOnly then
          table.insert(weaponParts, ItemBase:New(gunDesc.ItemId))
        end
      end
    end
    return weaponParts
  else
    return {}
  end
end

-- Original source @RewardViewLogic.lua, lines 2029-2043.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetGlobalPosAndSizeByWidget]
RewardViewLogic.GetGlobalPosAndSizeByWidget = function(widget)
  if widget == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  if not widget.GetCachedGeometry then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local alignWidgetGeometry = widget:GetCachedGeometry()
  local itemScreenPosLT = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local itemScreenPosRB = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  return itemScreenPosLT, FVector2D(itemScreenPosRB.X - itemScreenPosLT.X, itemScreenPosRB.Y - itemScreenPosLT.Y)
end

-- Original source @RewardViewLogic.lua, lines 2046-2059.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:GetLocalPosAndSize]
RewardViewLogic.GetLocalPosAndSize = function(parentWidget, globalPos, globalSize)
  if parentWidget == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local parentWidgetGeometry = parentWidget:GetCachedGeometry()
  if parentWidgetGeometry == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local localPos = parentWidgetGeometry:AbsoluteToLocal(globalPos)
  local localSize = parentWidgetGeometry:AbsoluteToLocal(globalPos + globalSize) - localPos
  return localPos, localSize
end

-- Original source @RewardViewLogic.lua, lines 2061-2063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:CanShowReward]
RewardViewLogic.CanShowReward = function()
  return Facade.GameFlowManager:CheckIsInFrontEnd() and not Server.MatchServer:GetIsWaitForGotoGame()
end

-- Original source @RewardViewLogic.lua, lines 2066-2091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.Logic.RewardViewLogic][string:IsExistPopUIActionQueue]
RewardViewLogic.IsExistPopUIActionQueue = function(panelType, ...)
  local ret = false
  if panelType == Module.Reward.Config.EShowPopPanelType.StuffUnlock then
    local stuffId = unpack({
      ...
    })
    if not stuffId then
      return ret
    end
    local queue = Module.Reward.Field:GetPopUIActionQueue()
    if not queue then
      return ret
    end
    for _, actionInfo in ipairs(queue) do
      if actionInfo.type == Module.Reward.Config.EShowPopPanelType.StuffUnlock and actionInfo.action and actionInfo.action.stuffId and actionInfo.action.stuffId == stuffId then
        ret = true
        break
      end
    end
  end
  return ret
end

return RewardViewLogic
