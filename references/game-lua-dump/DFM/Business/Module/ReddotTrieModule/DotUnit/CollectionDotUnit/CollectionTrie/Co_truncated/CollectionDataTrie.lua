-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>
-- Debug sources: @CollectionDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Co_truncated = {}

-- Original source @CollectionDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:InitTrie]
Co_truncated.InitTrie = function(self)
  self:GenerateSubTrie(CollectionManifest)
end

-- Original source @CollectionDataTrie.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckCollectionUnlockList]
Co_truncated.CheckCollectionUnlockList = function()
  return CollectionDataTrie.CheckCollectionUnlockListByMainTab()
end

-- Original source @CollectionDataTrie.lua, lines 21-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckCollectionUnlockListByMainTab]
Co_truncated.CheckCollectionUnlockListByMainTab = function(reddotTreeMainId)
  local CollectionTabConfig = Facade.TableManager:GetTable("Collection/CollectionTab")
  local propRedDotsMap = Server.CollectionServer:GetPropRedDots()
  local taskRedDotsMap = Server.CollectionServer:GetTaskRedDots()
  local newArrivedTaskRedDotsMap = Server.CollectionServer:GetNewArrivedTaskRedDots()
  if not reddotTreeMainId then
    for key, tabRow in pairs(CollectionTabConfig) do
      if tabRow.SubTabId == 0 and tabRow.bHide ~= 1 then
        for propid, gidsMap in pairs(propRedDotsMap) do
          if 0 < table.nums(gidsMap) then
            local itemMainType = ItemHelperTool.GetMainTypeById(propid)
            local itemSubType = ItemHelperTool.GetSubTypeById(propid)
            if table.contains(tabRow.MainTabToMainTypes, itemMainType) and table.contains(tabRow.MainTabToSubTypes, itemSubType) then
              return true
            end
          end
        end
        if tabRow.MainTabId == 8 then
          for taskId, value in pairs(taskRedDotsMap) do
            if value == true then
              return true
            end
          end
          for taskId, value in pairs(newArrivedTaskRedDotsMap) do
            if value == true then
              return true
            end
          end
        end
      end
    end
  else
    local mainTabConfigRow
    for key, tabRow in pairs(CollectionTabConfig) do
      if tabRow.MainTabId == reddotTreeMainId and tabRow.bHide ~= 1 and tabRow.SubTabId == 0 then
        mainTabConfigRow = tabRow
      end
    end
    if mainTabConfigRow then
      for propid, gidsMap in pairs(propRedDotsMap) do
        if mainTabConfigRow.MainTabId == 8 then
          local skinTaskInfo = Server.CollectionServer:GetSkinTaskInfoBySkinId(propid)
          if skinTaskInfo and not Server.CollectionServer:IsOwnedWeaponSkin(propid) and (skinTaskInfo.MP_TaskInfo.bFinished or skinTaskInfo.SOL_TaskInfo.bFinished) then
            return true
          end
        elseif 0 < table.nums(gidsMap) then
          local itemMainType = ItemHelperTool.GetMainTypeById(propid)
          local itemSubType = ItemHelperTool.GetSubTypeById(propid)
          if table.contains(mainTabConfigRow.MainTabToMainTypes, itemMainType) and table.contains(mainTabConfigRow.MainTabToSubTypes, itemSubType) then
            return true
          end
        end
      end
      if mainTabConfigRow.MainTabId == 8 then
        for taskId, value in pairs(taskRedDotsMap) do
          if value == true then
            return true
          end
        end
        for taskId, value in pairs(newArrivedTaskRedDotsMap) do
          if value == true then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @CollectionDataTrie.lua, lines 93-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckCollectionUnlockListBySubTab]
Co_truncated.CheckCollectionUnlockListBySubTab = function(reddotTrieSubId)
  if reddotTrieSubId and 800 < reddotTrieSubId then
    local propRedDotsMap = Server.CollectionServer:GetPropRedDots()
    for propid, gidsMap in pairs(propRedDotsMap) do
      local skinTaskInfo = Server.CollectionServer:GetSkinTaskInfoBySkinId(propid)
      if skinTaskInfo and not Server.CollectionServer:IsOwnedWeaponSkin(propid) then
        if reddotTrieSubId == 801 and not skinTaskInfo.bIsMaster then
          return skinTaskInfo.MP_TaskInfo.bFinished or skinTaskInfo.SOL_TaskInfo.bFinished
        elseif reddotTrieSubId == 802 and skinTaskInfo.bIsMaster then
          return skinTaskInfo.MP_TaskInfo.bFinished or skinTaskInfo.SOL_TaskInfo.bFinished
        end
      end
    end
    local taskRedDotsMap = Server.CollectionServer:GetTaskRedDots()
    for taskId, value in pairs(taskRedDotsMap) do
      if taskId < 30000 and value == true then
        if reddotTrieSubId == 801 and taskId < 20000 then
          return true
        elseif reddotTrieSubId == 802 and 20000 <= taskId then
          return true
        end
      end
    end
    local newArrivedTaskRedDotsMap = Server.CollectionServer:GetNewArrivedTaskRedDots()
    for taskId, value in pairs(newArrivedTaskRedDotsMap) do
      if taskId < 30000 and value == true then
        if reddotTrieSubId == 801 and taskId < 20000 then
          return true
        elseif reddotTrieSubId == 802 and 20000 <= taskId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @CollectionDataTrie.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckNewCollectionPendant]
Co_truncated.CheckNewCollectionPendant = function()
  return Server.CollectionServer:GetNewCollectionPendantFlag()
end

-- Original source @CollectionDataTrie.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckNewCollectionPendantBySuitID]
Co_truncated.CheckNewCollectionPendantBySuitID = function(suitID)
  return Server.CollectionServer:GetNewCollectionPendantFlagBySuitID(suitID)
end

-- Original source @CollectionDataTrie.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.CollectionTrie.Co<truncated>][string:CheckNewPendantSuitActive]
Co_truncated.CheckNewPendantSuitActive = function(suitID)
  return Server.CollectionServer:GetNewPendantSuitActive(suitID)
end

return Co_truncated
