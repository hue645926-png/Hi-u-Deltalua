-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie
-- Debug sources: @ShopDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopDataTrie = {}

-- Original source @ShopDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:InitTrie]
ShopDataTrie.InitTrie = function(self)
  self:GenerateSubTrie(ShopManifest)
end

-- Original source @ShopDataTrie.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:CheckNewUnlockListByMid]
ShopDataTrie.CheckNewUnlockListByMid = function(id)
  return Server.ShopServer:GetIsUnlockNewByMid(id)
end

-- Original source @ShopDataTrie.lua, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:CheckNewUnlockListByMidAndLabelNo1]
ShopDataTrie.CheckNewUnlockListByMidAndLabelNo1 = function(id)
  return Server.ShopServer:GetIsUnlockNewByLabelNo1(id)
end

-- Original source @ShopDataTrie.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:IsOpenedSOLChallengShopView]
ShopDataTrie.IsOpenedSOLChallengShopView = function()
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return false
  end
  return not Server.ShopArenaServer:IsOpenedSOLChallengShopView()
end

-- Original source @ShopDataTrie.lua, lines 47-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:CheckIfRaffled]
ShopDataTrie.CheckIfRaffled = function()
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    loginfo("ShopDataTrie.CheckIfRaffled:SOLChallenge not doraff ")
    return false
  end
  if not Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleMallResearchStore).bIsUnlocked then
    loginfo("ShopDataTrie.CheckIfRaffled: ModuleMallResearchStore is not unlock")
    return false
  end
  if not Server.ShopServer:CheckIsLabelNo1Available(MysteryLabelNo1) then
    loginfo("ShopDataTrie.CheckIfRaffled: MysteryLabelNo1 is not available")
    return false
  end
  local raffleState = Server.ShopMysteryServer:GetMysteryState()
  local hintList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ShopMysteryRaffleHintShownMap, 1)
  if hintList then
    if 0 < #hintList and #hintList < 3 then
      table.sort(hintList)
      local lastHintTime = os.date("!*t", hintList[#hintList])
      local curTime = os.date("!*t", Facade.ClockManager:GetLocalTimestamp())
      if curTime.year ~= lastHintTime.year or curTime.month ~= lastHintTime.month and 1 < curTime.day - lastHintTime.day then
        return false
      end
      local refreshTable = Facade.TableManager:GetTable("ShopMysteryRefresh")
      if ShopDataTrie.firstRefrshHour == nil and ShopDataTrie.secondRefrshHour == nil then
        ShopDataTrie.GenerateRefreshTime()
      end
      if curTime.day == lastHintTime.day then
        if lastHintTime.hour >= ShopDataTrie.firstRefrshHour and lastHintTime.hour < ShopDataTrie.secondRefrshHour then
          if curTime.hour < ShopDataTrie.secondRefrshHour then
            return false
          else
            return true
          end
        elseif lastHintTime.hour < ShopDataTrie.firstRefrshHour then
          if curTime.hour >= ShopDataTrie.firstRefrshHour then
            return true
          else
            return false
          end
        else
          return false
        end
      elseif lastHintTime.hour > ShopDataTrie.secondRefrshHour and curTime.hour < ShopDataTrie.firstRefrshHour then
        return false
      else
        return true
      end
      if lastHintTime.hour >= ShopDataTrie.firstRefrshHour and curTime.hour < ShopDataTrie.secondRefrshHour then
        return false
      elseif lastHintTime.hour >= ShopDataTrie.firstRefrshHour and curTime.hour >= ShopDataTrie.secondRefrshHour then
        return true
      end
    elseif #hintList == 0 then
      return true
    elseif 3 < #hintList then
      return false
    end
  end
  return false
end

-- Original source @ShopDataTrie.lua, lines 114-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:CheckIfRaffledByMerchantId]
ShopDataTrie.CheckIfRaffledByMerchantId = function(id)
  if id == 5 then
    return ShopDataTrie.CheckIfRaffled()
  else
    return false
  end
end

-- Original source @ShopDataTrie.lua, lines 122-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.ShopTrie.ShopDataTrie][string:GenerateRefreshTime]
ShopDataTrie.GenerateRefreshTime = function()
  ShopDataTrie.firstRefrshHour = setdefault(ShopDataTrie.firstRefrshHour, 4)
  ShopDataTrie.secondRefreshTime = setdefault(ShopDataTrie.secondRefrshHour, 12)
  local refreshTable = Facade.TableManager:GetTable("ShopMysteryRefresh")
  if refreshTable then
    for _, setting in pairs(refreshTable) do
      if setting.FirstRefreshTime then
        local firstRefreshTimeStrList = string.split(setting.FirstRefreshTime, ":")
        ShopDataTrie.firstRefrshHour = tonumber(firstRefreshTimeStrList[1]) - 8
      end
      if setting.secondRefreshTime then
        local secondRefreshTimeStrList = string.split(setting.secondRefreshTime, ":")
        ShopDataTrie.secondRefrshHour = tonumber(secondRefreshTimeStrList[1]) - 8
      end
    end
  end
end

return ShopDataTrie
